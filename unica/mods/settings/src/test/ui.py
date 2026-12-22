#!/usr/bin/env python3
"""UI behaviour of the K4 Settings pages, run on the real method bodies against small stand-ins: the GPU driver
activity across recreation, the spinner of both wait dialogs, the pending summary colour and the built-in kernel list.
Usage: ui.py <src dir> <tmp dir> <javac> <java>"""
import re
import subprocess
import sys
from pathlib import Path

src, tmp, javac, java = Path(sys.argv[1]).resolve(), Path(sys.argv[2]) / 'ui', sys.argv[3], sys.argv[4]
base = src / 'com/samsung/android/settings'
activity = (base / 'display/gpudriver/GpuDriverActivity.java').read_text()
selector = (base / 'extended/kernel/KernelSelectorActivity.java').read_text()
gpu = (base / 'display/gpudriver/GpuDriverPreferenceController.java').read_text()
kernel = (base / 'extended/kernel/KernelPreferenceController.java').read_text()
tmp.mkdir(parents=True)


def method(text, head):
    m = re.search(r'^    (?:@Override\n    )?(?:private |protected |public )[\w\[\] ]*\b' + re.escape(head) + r'\(.*?^    }', text, re.M | re.S)
    return m.group(0).replace('@Override\n', '') if m else ''


def between(text, start, end):
    a = text.index(start)
    return text[a:text.index(end, a) + len(end)]


COMMON = '''
import java.util.*;
import java.io.File;
class Bundle {
    final Map<String, Object> m = new HashMap<>();
    void putBoolean(String k, boolean v) { m.put(k, v); }
    boolean getBoolean(String k) { return Boolean.TRUE.equals(m.get(k)); }
}
class Uri {}
class Intent {
    static final String ACTION_OPEN_DOCUMENT = "open", CATEGORY_OPENABLE = "openable";
    Uri uri;
    Intent() {}
    Intent(String a) {}
    Intent addCategory(String c) { return this; }
    Intent setType(String t) { return this; }
    Uri getData() { return uri; }
}
class Context {}
class Dialog { boolean spinner, shown, cancelable = true; String message;
    void show() { shown = true; } void dismiss() {} }
class AlertDialog extends Dialog {
    static class Builder {
        final AlertDialog d = new AlertDialog();
        Builder setMessage(String m) { d.message = m; return this; }
        Builder setCancelable(boolean c) { d.cancelable = c; return this; }
        Builder setView(Object v) { d.spinner = v instanceof ProgressBar; return this; }
        Context getContext() { return new Context(); }
        AlertDialog create() { return d; }
    }
}
class ProgressBar {}
class ProgressDialog extends AlertDialog {
    ProgressDialog(Context c) { spinner = true; }
    void setMessage(String m) { message = m; }
    void setCancelable(boolean c) { cancelable = c; }
}
class Activity extends Context {
    static final int RESULT_OK = -1;
    boolean finished; int pickers; String action = "add";
    protected void onCreate(Bundle b) {}
    protected void onSaveInstanceState(Bundle b) {}
    protected void onActivityResult(int q, int r, Intent d) {}
    void finish() { finished = true; }
    Intent getIntent() { return new Intent() { String getAction() { return action; } }; }
    void startActivityForResult(Intent i, int q) { pickers++; }
    void runOnUiThread(Runnable r) {}
}
'''
fields = '\n'.join(re.findall(r'^    private (?:static final )?(?:boolean|String|int) \w+(?: = [^;]+)?;', activity, re.M))
harness = COMMON.replace('class Intent {', 'class Intent {\n    String getAction() { return null; }') + '''
class OwnerOnly { static boolean isOwner(Context c) { return true; } }
class Utils { static Intent getFilePickerOpenIntent(Context c, String[] a, String[] b) { return new Intent(); } }
class GpuDriverModel {
    GpuDriverModel(Object p, java.io.File f) {}
    boolean rootFree() { return false; } boolean available() { return true; }
}
class GpuDriverPreferenceController { static class SystemProps {} }
public class GpuUi extends Activity {
    static final String ACTION_ADD = "add", ACTION_REMOVE = "remove";
''' + fields + '''
    GpuDriverModel mModel; AlertDialog mDialog; int lists;
    AlertDialog.Builder builder() { return new AlertDialog.Builder(); }
    String str(String n, Object... a) { return n; }
    void showRemoveList() { lists++; }
    String[] stage(Uri u) { return null; }
    void showResult(String[] r) {}
''' + '\n'.join(method(activity, h) for h in ('onCreate', 'onSaveInstanceState', 'onActivityResult')) + '''
    static void check(boolean ok, String what) { if (!ok) { System.err.println("FAIL " + what); bad++; } }
    static int bad;
    static GpuUi start(String action, Bundle saved) {
        GpuUi a = new GpuUi(); a.action = action; a.onCreate(saved); return a;
    }
    static Bundle save(GpuUi a) { Bundle b = new Bundle(); a.onSaveInstanceState(b); return b; }
    public static void main(String[] args) {
        GpuUi add = start("add", null);
        check(add.pickers == 1 && !add.finished, "first start opens the picker");
        GpuUi again = start("add", save(add));
        check(again.pickers == 0 && !again.finished, "recreated under the picker: keeps waiting for its result");
        GpuUi twice = start("add", save(again));
        check(twice.pickers == 0 && !twice.finished, "recreated twice under the picker: still waiting");
        Intent data = new Intent(); data.uri = new Uri();
        twice.onActivityResult(1, RESULT_OK, data);
        check(twice.mDialog != null && twice.mDialog.shown && !twice.mDialog.cancelable, "checking dialog is shown");
        check(twice.mDialog.spinner, "checking dialog has a spinner");
        check(start("add", save(twice)).finished, "recreated while checking or showing the result: closes");
        GpuUi remove = start("remove", null);
        check(remove.lists == 1 && !remove.finished, "remove opens its list");
        check(start("remove", save(remove)).finished, "recreated under the remove dialog: closes");
        if (bad != 0) System.exit(1);
        System.out.println("GPU driver activity: recreation and checking spinner OK");
        System.exit(0);
    }
}
'''
(tmp / 'GpuUi.java').write_text(harness)

# The statements that build the kernel wait dialog
body = method(selector, 'run')
wait = between(body, 'ProgressDialog wait' if 'ProgressDialog wait' in body else 'mDialog =', 'mDialog.show();')
(tmp / 'WaitUi.java').write_text('''
public class WaitUi {
    static AlertDialog.Builder builder() { return new AlertDialog.Builder(); }
    static String str(String n) { return n; }
    public static void main(String[] args) {
        AlertDialog mDialog;
''' + wait + '''
        if (!mDialog.shown || mDialog.cancelable || !mDialog.spinner) {
            System.err.println("FAIL kernel wait dialog has no spinner"); System.exit(1);
        }
        System.out.println("Kernel wait dialog: spinner OK");
    }
}
''')

# The GPU row's summary and its colour, pending or not, light and dark
colours = between(gpu, 'mPref.setValue(selected);', 'if (mActive != null) mActive.setSummary(label(active));')
constants = '\n'.join(re.findall(r'^    private static final int COLOR_\w+ = .*;', gpu, re.M))
extra = base / 'extended/integrity/SummaryColors.java'
helper = ''
if extra.exists():
    helper = re.sub(r'^(package|import) .*\n', '', extra.read_text(), flags=re.M).replace('public final class', 'final class')
(tmp / 'ColorUi.java').write_text('''
final class Color { static final int GRAY = 0xff888888;
    static int rgb(int r, int g, int b) { return 0xff000000 | r << 16 | g << 8 | b; } }
class Configuration { static final int UI_MODE_NIGHT_MASK = 0x30, UI_MODE_NIGHT_YES = 0x20; int uiMode; }
class Resources { final Configuration c = new Configuration(); Configuration getConfiguration() { return c; } }
class TypedArray { final int v; TypedArray(int v) { this.v = v; } int getColor(int i, int d) { return v; }
    void recycle() {} }
class android { static class R { static class attr { static final int textColorSecondary = 1; } } }
class Ctx { final Resources r = new Resources(); Resources getResources() { return r; }
    TypedArray obtainStyledAttributes(int[] a) {
        return new TypedArray((r.c.uiMode & 0x30) == 0x20 ? 0xffb0b0b0 : 0xff6e6e6e); } }
''' + helper.replace('Context ', 'Ctx ').replace('android.content.res.TypedArray', 'TypedArray') + '''
class Pref { Integer color; void setValue(String v) {} void setSummary(String s) {}
    void seslSetSummaryColor(int c) { color = c; } void setVisible(boolean v) {} }
class Model { boolean hasUserEntries() { return false; } }
public class ColorUi {
''' + constants + '''
    static final Model mModel = new Model();
    static String string(String n, Object... a) { return n; }
    static String label(String id) { return id; }
    static String root() { return ""; }
    static void row(Ctx mContext, Pref mPref, String selected, String active, String ext) {
        boolean pending = !selected.equals(active);
        Pref mActive = null, mRemove = null;
''' + colours + '''
    }
    static double channel(int v) { double s = v / 255.0; return s <= 0.03928 ? s / 12.92 : Math.pow((s + 0.055) / 1.055, 2.4); }
    static double lum(int c) { return 0.2126 * channel(c >> 16 & 255) + 0.7152 * channel(c >> 8 & 255) + 0.0722 * channel(c & 255); }
    static double contrast(int a, int b) {
        double x = lum(a), y = lum(b); return (Math.max(x, y) + 0.05) / (Math.min(x, y) + 0.05);
    }
    public static void main(String[] args) {
        int bad = 0;
        for (boolean night : new boolean[] {false, true}) {
            Ctx c = new Ctx(); c.r.c.uiMode = night ? 0x20 : 0x10;
            int card = night ? 0xff252525 : 0xfffcfcfc, secondary = c.obtainStyledAttributes(null).v;
            Pref p = new Pref();
            row(c, p, "b", "a", "");
            double r = p.color == null ? 0 : contrast(p.color, card);
            if (r < 4.5) { System.err.printf("FAIL pending summary contrast %.2f, night %b%n", r, night); bad++; }
            for (String ext : new String[] {"", "m_x"}) {
                row(c, p, "b", "a", "");
                row(c, p, "a", "a", ext);
                if (p.color != null && p.color != secondary) {
                    System.err.println("FAIL pending colour stays after the choice is undone, night " + night); bad++;
                }
            }
        }
        if (bad != 0) System.exit(1);
        System.out.println("GPU pending summary: contrast and reset OK");
    }
}
''')

# Built-in kernel summary, with the real labels and format string
join = between(kernel, 'StringBuilder labels', 'mPref.setSummary(string("sec_ext_kernel_summary", labels));')
root = src.parents[3]
conf = root / 'target/a52sxq/patches/kernel_selector/kernels.conf'
labels = re.findall(r'^label=(.*)$', conf.read_text(), re.M) if conf.exists() else []
assert len(labels) > 1, 'no kernel labels in %s' % conf
fmt = re.search(r'name="sec_ext_kernel_summary">([^<]*)<',
                (src.parent / 'SecSettings.apk/res/values/strings.xml').read_text()).group(1)
(tmp / 'KernelList.java').write_text('''
public class KernelList {
    static final class KernelModel { static final class Entry { final String label; Entry(String l) { label = l; } } }
    static final class Model { java.util.List<KernelModel.Entry> choices() { java.util.List<KernelModel.Entry> l = new java.util.ArrayList<>();
        for (String s : new String[] {%s}) l.add(new KernelModel.Entry(s)); return l; } }
    static final class Pref { String summary; void setSummary(String s) { summary = s; } }
    static String string(String n, Object... a) { return String.format("%s", a); }
    public static void main(String[] args) {
        Model m = new Model(); Pref mPref = new Pref();
        %s
        int bad = 0;
        for (KernelModel.Entry e : m.choices()) {
            boolean own = false;
            for (String line : mPref.summary.split("\\n")) own |= line.equals("\\u2022 " + e.label);
            if (!own) { System.err.println("FAIL not on its own bulleted line: " + e.label); bad++; }
        }
        if (bad != 0) System.exit(1);
        System.out.println("Built-in kernel summary: " + m.choices().size() + " kernels on their own lines");
    }
}
''' % (', '.join('"%s"' % l.replace('\\', '\\\\').replace('"', '\\"') for l in labels), fmt.replace('%1$s', '%s'), join))

failed = []
for name in ('GpuUi', 'WaitUi', 'ColorUi', 'KernelList'):
    out = tmp / name
    files = [str(tmp / (name + '.java'))]
    if name == 'WaitUi':
        (tmp / 'Common.java').write_text(COMMON)
        files.append(str(tmp / 'Common.java'))
    ok = subprocess.run([javac, '--release', '11', '-nowarn', '-encoding', 'UTF-8', '-d', str(out)] + files).returncode == 0
    ok = ok and subprocess.run([java, '-cp', str(out), name]).returncode == 0
    if not ok:
        failed.append(name)

# Every fixed text colour of these pages lives in SummaryColors, which knows the theme
fixed = [p.name for p in sorted(base.rglob('*.java')) if p.name != 'SummaryColors.java' and 'Color.rgb(' in p.read_text()]
if fixed:
    print('FAIL theme-blind colours in ' + ', '.join(fixed), file=sys.stderr)
    failed.append('fixed colours')
if extra.exists():
    pairs = re.findall(r'night\(c\) \? (0x\w+) : (0x\w+)', extra.read_text())
    assert len(pairs) == 2, pairs

    def lum(h):
        ch = [int(h[i:i + 2], 16) / 255 for i in (4, 6, 8)]
        ch = [s / 12.92 if s <= 0.03928 else ((s + 0.055) / 1.055) ** 2.4 for s in ch]
        return 0.2126 * ch[0] + 0.7152 * ch[1] + 0.0722 * ch[2]
    for dark, light in pairs:
        for fg, bg in ((dark, '0xFF252525'), (light, '0xFFFCFCFC')):
            a, b = sorted((lum(fg), lum(bg)), reverse=True)
            assert (a + 0.05) / (b + 0.05) >= 4.5, ('contrast', fg, bg)
    print('SummaryColors: 4 colours reach 4.5:1')
if failed:
    sys.exit('UI checks failed: ' + ', '.join(failed))
