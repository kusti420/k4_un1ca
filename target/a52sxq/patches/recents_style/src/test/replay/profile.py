"""Replay the panel's real card, lock, frame delivery and unlock paths with host UI sinks."""
from pathlib import Path
import subprocess
import tempfile

src = Path(__file__).resolve().parents[2] / 'com/android/systemui/recents/slim'
panel = (src / 'SlimPanel.java').read_text()
card = (src / 'SlimCardView.java').read_text()
tasks = (src / 'SlimTasks.java').read_text()
assert 'if (SlimThumbs.cached(id) != b) return;' in panel
assert 'onTaskProfileLocked(' in panel and 'mMain.post(() -> profileLocked(userId))' in panel

def method(source, name):
    start = source.index('    ' + name)
    return source[start:source.index('\n    }', start) + 6]

methods = panel[panel.index('private void profileLocked('):panel.index('private void profileChanged(')]
methods += method(panel, 'private SlimCardView addCard(') + method(panel, 'private void applyPending(')
item = method(tasks, 'static final class Item {')
binding = ''
if 'void bindHeader(' in card:
    assert 'bindHeader();' in card.split('private void bindHeader(')[0]
    assert 'if (card.item.top || !guardCard(card)) return;' in panel
    assert 'filter.addAction(Intent.ACTION_MANAGED_PROFILE_UNLOCKED);' in panel
    assert 'guardCard(card);' in method(panel, 'private void announceClosed(')
    assert 'announceClosed(card);' in method(panel, 'private void removeCard(')
    assert 'announceClosed(card);' in method(panel, 'public void dismissed(')
    assert 'guardCard(card);' in method(panel, 'public void pin(')
    binding = (method(card, 'private void bindHeader(') + method(card, 'private void speakFavorite(')
               + method(card, 'void redact('))
    initial = 'bindHeader();'
else:
    initial = '\n'.join(line for line in card.splitlines() if 'item.label' in line or 'item.icon' in line)

probe = """
import java.util.*;
class LockProbe {
    static class Intent {}
    static class Drawable {}
    static class Bitmap {}
    static class SlimTasks { """ + item + """ }
    static class Sink {
        String description, text;
        Drawable icon;
        int color;
        void setImageDrawable(Drawable d) { icon = d; }
        void setText(CharSequence s) { text = s.toString(); }
        void setContentDescription(CharSequence s) { description = String.valueOf(s); }
        void setStateDescription(CharSequence s) {}
        void setBackgroundColor(int c) { color = c; }
        void setTextColor(int c) {}
    }
    static class SlimTheme { int card = 5, title = 6; }
    static class GradientDrawable { int color; void setColor(int c) { color = c; } }
    static class SlimCardView extends Sink {
        SlimTasks.Item item;
        Bitmap image;
        Sink mIcon = new Sink(), mName = new Sink(), mOptions = new Sink();
        int mContentColor;
        boolean options = true;
        GradientDrawable shape = new GradientDrawable();
        SlimCardView(Object c, SlimTasks.Item it, SlimTheme theme, boolean own, int r, int mode, boolean pin, LockProbe host) {
            item = it;
            shape.color = mOptions.color = own ? item.color : theme.card;
            """ + initial + """
        }
        Object getParent() { return this; }
        Object getContext() { return this; }
        Object getBackground() { return shape; }
        void hideOptions(boolean force) { options = false; }
        void updateButton() {}
        boolean hasThumbnail() { return image != null; }
        void setThumbnail(Bitmap bitmap) { image = bitmap; }
        """ + binding + """
        void check(boolean hidden) {
            assert description.equals(mName.text) && mIcon.description.contains(mName.text);
            assert hidden == !description.contains("SECRET");
            assert hidden == !mIcon.description.contains("SECRET");
            assert hidden == (mIcon.icon == null);
            assert hidden == (shape.color == 5 && mOptions.color == 5);
            assert hidden == !item.media && hidden == (item.color == 0);
            assert item.pkg.equals("app") && item.owner == 0 && item.favorite && item.dockable;
            if (hidden) assert image == null;
        }
    }
    static class SlimThumbs {
        static boolean saved = true;
        static Bitmap cached(int id) { return saved ? new Bitmap() : null; }
        static void retain(int[] ids) { saved = ids.length != 0; }
        static void remove(int id) {}
    }
    static class SlimLogic {
        static int MODE_DISABLED = -1, STATE_EXPANDED = 1, STATE_COLLAPSED = 2;
        static int cardColor(int card, int color, boolean own) { return own ? color : card; }
        static int contentColor(int bg, int title) { return title; }
    }
    static class SlimText { static String get(Object c, String text) { return text; } }
    static class LinearLayout {
        static class LayoutParams {
            static int MATCH_PARENT, WRAP_CONTENT;
            LayoutParams(int x, int y) {}
            void setMargins(int a, int b, int c, int d) {}
        }
    }
    static class Log { static void w(String tag, String message, Throwable t) {} }
    String TAG;
    int mGeneration, mMode, mRadiusDp, loads, invalidated;
    boolean[] mOwnColors;
    boolean mRestricted, mPinning, mShowing = true;
    SlimTheme mTheme = new SlimTheme();
    Map<String,Integer> mStates = new HashMap<>();
    List<SlimTasks.Item> mItems = new ArrayList<>();
    List<SlimCardView> shown = new ArrayList<>();
    List<SlimCardView> cards() { return shown; }
    Map<SlimCardView,Bitmap> mPending = new HashMap<>();
    LockProbe mList = this, mApp = this, mCtx = this;
    void addView(SlimCardView card, int index, Object params) { shown.add(card); }
    int dp(int n) { return n; }
    void invalidateTaskSettings() { invalidated++; }
    void forgetLabels(String pkg) {}
    void load() { loads++; }
    void loadThumbnail(SlimCardView c, int g) {}
    java.lang.reflect.Method mDeviceLocked;
    android.app.KeyguardManager manager = new android.app.KeyguardManager();
    android.os.UserManager users = new android.os.UserManager();
    <T> T getSystemService(Class<T> type) { return type.cast(type.isInstance(manager) ? manager : users); }
    """ + methods + """
    SlimCardView bind(int id, boolean top) {
        SlimTasks.Item i = new SlimTasks.Item();
        i.userId = id; i.owner = 0; i.pkg = "app"; i.persistentId = mItems.size()+1;
        i.label = "SECRET"; i.icon = new Drawable(); i.media = i.favorite = true; i.color = 123; i.top = top;
        mItems.add(i);
        return addCard(mItems.size()-1);
    }
    void run(String test) throws Exception {
        SlimThumbs.saved = true;
        mDeviceLocked = manager.getClass().getMethod("isDeviceLocked", int.class);
        SlimCardView owner = bind(0,false);
        owner.check(false);
        assert owner.hasThumbnail();
        SlimCardView work = bind(150,false);
        work.check(false);
        mPending.put(work, new Bitmap());
        manager.locked = 150;
        switch (test) {
            case "locked": bind(150,false).check(true); break;
            case "top": bind(150,true).check(true); break;
            case "disabled": mMode = -1; bind(150,false).check(true); break;
            case "unresolved": bind(-1,false).check(true); break;
            case "listener": mDeviceLocked = null; bind(0,false).check(true); break;
            case "error": manager.fail = true; bind(0,false).check(true); break;
            case "directboot": users.locked = 10; bind(10,false).check(true); break;
            case "frame": applyPending(); work.check(true); break;
            case "live":
                profileLocked(150);
                assert !SlimThumbs.saved && mPending.isEmpty();
                assert !work.hasThumbnail() && owner.hasThumbnail();
                work.check(true);
                assert !work.options && invalidated > 0;
                bind(150,true).check(true);
                break;
            case "unlock":
                profileLocked(150);
                manager.locked = -1;
                mPending.put(work, new Bitmap());
                applyPending();
                work.check(true);
                getClass().getDeclaredMethod("profileUnlocked").invoke(this);
                assert loads == 1;
                bind(150,false).check(false);
                break;
            case "late":
                SlimTasks.Item item = work.item;
                shown.remove(work);
                profileLocked(150);
                manager.locked = -1;
                addCard(mItems.indexOf(item)).check(true);
                break;
            case "overflow": bind(100000,false).check(true); break;
            case "normal": manager.locked = -1; applyPending(); work.check(false); assert work.hasThumbnail(); break;
        }
        owner.check(false);
    }
    public static void main(String[] args) throws Exception {
        int failed = 0;
        for (String test : args) {
            try { new LockProbe().run(test); }
            catch (AssertionError e) { System.err.println("FAILED " + test + " " + e.getStackTrace()[0]); failed++; }
        }
        if (failed > 0) throw new AssertionError(failed);
        System.out.println(args.length + " profile privacy scenarios passed");
    }
}
"""
with tempfile.TemporaryDirectory() as tmp:
    Path(tmp, "LockProbe.java").write_text(probe)
    Path(tmp, "KeyguardManager.java").write_text("""package android.app;
public class KeyguardManager {
    public int locked = -1;
    public boolean fail;
    public boolean isDeviceLocked(int user) { if (fail) throw new RuntimeException(); return user == locked; }
}""")
    Path(tmp, "UserManager.java").write_text("""package android.os;
public class UserManager {
    public int locked = -1;
    public boolean isUserUnlocked(int id) { return id != locked; }
}""")
    Path(tmp, "UserHandle.java").write_text("""package android.os;
public class UserHandle { public static int getUserHandleForUid(int uid) { return uid / 100000; } }""")
    subprocess.run(["javac", "-d", ".", *[f.name for f in Path(tmp).glob("*.java")]], cwd=tmp, check=True)
    subprocess.run(["java", "-ea", "LockProbe", *"locked top disabled unresolved listener error directboot frame live unlock late overflow normal".split()], cwd=tmp, check=True)
