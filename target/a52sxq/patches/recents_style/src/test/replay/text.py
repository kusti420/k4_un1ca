"""Run real Slim labels with a mutable window configuration. No Android runtime."""
from pathlib import Path
import re
import subprocess
import tempfile

root = Path(__file__).resolve().parents[2]
pkg = 'com/android/systemui/recents/slim'
src = root / pkg
card = (src / 'SlimCardView.java').read_text()
panel = (src / 'SlimPanel.java').read_text()
recents = (src / 'SlimRecents.java').read_text()
sidebar = (src / 'SlimSidebar.java').read_text()
fling = sidebar[sidebar.index('boolean cancel = mQueued == e;'):sidebar.index('mToast.show();') + len('mToast.show();')]
pin = re.search(r'^\s+what = (.*?);', card, re.M).group(1)
bar = panel[panel.index('bar.setElevation('):panel.index('mContent.addView(bar,')].split(';', 1)[1]
bar = re.sub(r'new View.OnLongClickListener.*?\n +}\);', 'true);', bar, flags=re.S)
free = re.search(r'mMemText\.setText\((.*)\);', panel).group(1)
helper = src / 'SlimText.java'
probe = '''
import java.util.Locale;
class Probe {
    static Context mCtx = new Context();
    static Context getContext() { return mCtx; }
    static class Context {
        Locale locale;
        Context getResources() { return this; }
        Context getConfiguration() { return this; }
        Context getLocales() { return this; }
        Locale get(int i) { if (i != 0) throw new AssertionError(); return locale; }
    }
    static class Entry {
        CharSequence label = new StringBuilder("Maps خرائط 100% %s $5");
    }
    static class Toast {
        static final int LENGTH_SHORT = 0;
        String message;
        boolean shown, cancelled;
        static Toast makeText(Context c, String text, int length) {
            Toast t = new Toast();
            t.message = text;
            return t;
        }
        void cancel() { cancelled = true; }
        void show() { shown = true; }
    }
    Entry mQueued;
    Toast mToast;
    void fling(Entry e) {
        FLING
    }
    void checkFling(String tag, boolean fallback) {
        Entry e = new Entry();
        fling(e);
        Toast queued = mToast;
        String english = "Launch " + e.label + " after closing recents";
        if (!queued.shown || mQueued != e || fallback != queued.message.equals(english)
                || !queued.message.contains(e.label)
                || queued.message.indexOf(e.label.toString()) != queued.message.lastIndexOf(e.label.toString()))
            throw new AssertionError(tag + " queued: " + queued.message);
        fling(e);
        if (!queued.cancelled || !mToast.shown || mQueued != null || mToast.message.contains(e.label)
                || fallback != mToast.message.equals("Canceled app launch"))
            throw new AssertionError(tag + " cancelled: " + mToast.message);
    }
    String hint;
    boolean action;
    void setContentDescription(String value) { hint = value; }
    void setOnLongClickListener(boolean value) { action = value; }
    static void checkMemory(boolean mMemClear) {
        Probe bar = new Probe();
        MEMORY
        if (bar.action != mMemClear || (bar.hint != null) != mMemClear)
            throw new AssertionError("Close all enabled: " + mMemClear + ", hint: " + bar.hint);
    }
    public static void main(String[] args) {
        for (String tag : new String[]{"de-DE","ja-JP","tr-TR","ru-RU","es-MX","ar-EG","en-GB","fr-FR"}) {
            mCtx.locale = Locale.forLanguageTag(tag);
            boolean fallback = tag.startsWith("en");
            String pin = PIN_EXPR;
            if (tag.equals("de-DE") && !pin.equals("Diese App anheften"))
                throw new AssertionError(tag + " pin: " + pin);
            new Probe().checkFling(tag, fallback);
            int mMemFree = 1234;
            String ram = FREE_EXPR;
            String digits = String.format(mCtx.locale, "%d", mMemFree);
            if (!ram.contains(digits))
                throw new AssertionError(tag + " free memory digits: " + ram);
            checkMemory(false);
            checkMemory(true);
            for (String label : args) {
                String value = TRANSLATE;
                if (value.isBlank() || fallback != label.equals(value) && !(tag.equals("fr-FR") && label.equals("Options")) ||
                        value.split("%s", -1).length != label.split("%s", -1).length)
                    throw new AssertionError(tag + ": " + label + " -> " + value);
            }
        }
    }
    HELPER
}
'''
code = helper.read_text().split('final class SlimText {', 1)[1].rsplit('}', 1)[0] if helper.exists() else ''
probe = (probe.replace('FLING', fling).replace('MEMORY', bar).replace('PIN_EXPR', pin).replace('FREE_EXPR', free).replace('TRANSLATE', 'SlimText.get(mCtx, label)' if code else 'label')
         .replace('HELPER', 'static class SlimText {' + code + '}'))
labels = re.findall(r'SlimText.get\([^,]+, "([^"]+)"\)', card + panel + sidebar)
labels += re.findall(r'toast\("([^"]+)"\)', panel)
labels += re.findall(r'(?:KEYGUARD|PINNED) = "([^"]+)"', recents)
labels += re.findall(r'restriction = "([^"]+)"', panel)
with tempfile.TemporaryDirectory() as d:
    java = Path(d) / 'Probe.java'
    java.write_text(probe)
    subprocess.run(['java', str(java), *labels], check=True)

assert len(set(labels)) == 23, labels
assert 'msg.setText(SlimText.get(mCtx, restriction))' in panel
assert 'Toast.makeText(mApp, SlimText.get(mApp, text),' in panel
for name, count in [('SlimCardView', 9), ('SlimPanel', 7), ('SlimSidebar', 2)]:
    smali = (root.parent / 'smali' / pkg / (name + '.smali')).read_text()
    assert smali.count('SlimText;->get(') == count, name
print('Slim text: 23 labels, 8 locales, queue and cancel with mixed-script app name passed')
