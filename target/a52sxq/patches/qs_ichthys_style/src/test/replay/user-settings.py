"""The panel's readers must follow the foreground user (second user, guest): their values and their observers.

The real reader methods of the panel, dock, theme, editor and brightness controller, with the real ShoalUser, run
against a small fake Android that keeps one settings store per user.
"""
from pathlib import Path
import re
import subprocess
import sys
import tempfile

src = Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
read = lambda name: (src / name).read_text()
panel, dock = read("ShoalPanelView.java"), read("ShoalMediaDock.java")
theme, editor = read("ShoalTheme.java"), read("ShoalEditor.java")
bright = read("ShoalBrightnessController.java")


def span(text, start, end):
    i = text.index(start)
    return text[i:text.index(end, i)]


def line(text, pattern):
    return re.search(pattern, text, re.M).group().strip()


slider_end = panel.rindex("    /**", 0, panel.index("QuickSettingsContent.kt:65-75"))
slider = panel[panel.index("    static final String SLIDER_SHOW"):slider_end]
place = span(panel, "    private void placeSlider() {", "        boolean visible =") + \
    "        this.show = show; this.pos = pos;\n    }\n"

rebuild = span(panel, "    private void rebuildTiles() {", "     * Puts the tile views on pages")
layout = panel[panel.index("    private int layoutPages("):]
layout = layout[:layout.index("\n    }\n")]
assert "layoutPages(next, arrangement)" in rebuild
assert "editorAvailable = ShoalEditor.available(getContext());" in layout and "syncPageControls();" in layout

FAKE = {
"android/World.java": """package android;
import java.util.*;
public class World {
    public static int current = 0, failAfter = -1, contexts;
    public static final Set<Integer> removed = new HashSet<>();
    public static final Map<String, String> values = new HashMap<>();
    public static final List<Object[]> observers = new ArrayList<>();
    public static final List<Object[]> receivers = new ArrayList<>();
    public static void put(int user, String uri, String value) {
        values.put(user + ":" + uri, value);
        for (Object[] o : new ArrayList<>(observers))
            if ((Integer) o[0] == user && o[1].equals(uri)) ((android.database.ContentObserver) o[2]).onChange(false);
    }
    public static int observing(int user) {
        int n = 0;
        for (Object[] o : observers) if ((Integer) o[0] == user) n++;
        return n;
    }
    public static void switchTo(int user) {
        current = user;
        for (Object[] r : new ArrayList<>(receivers))
            ((android.content.BroadcastReceiver) r[0]).onReceive(null, new android.content.Intent());
    }
}
""",
"android/content/Context.java": """package android.content;
public class Context {
    public static final int RECEIVER_NOT_EXPORTED = 4;
    private final int user;
    public Context(int user) { this.user = user; }
    public Context createContextAsUser(android.os.UserHandle h, int flags) {
        if (android.World.removed.contains(h.id)) throw new IllegalStateException("no user " + h.id);
        android.World.contexts++;
        return new Context(h.id);
    }
    public ContentResolver getContentResolver() { return new ContentResolver(user); }
    public void registerReceiver(BroadcastReceiver r, IntentFilter f, int flags) {
        android.World.receivers.add(new Object[]{r});
    }
    public void unregisterReceiver(BroadcastReceiver r) { android.World.receivers.removeIf(x -> x[0] == r); }
    public <T> T getSystemService(Class<T> c) {
        try {
            java.lang.reflect.Constructor<T> k = c.getDeclaredConstructor();
            k.setAccessible(true);
            return k.newInstance();
        } catch (Exception e) { throw new AssertionError(e); }
    }
}
""",
"android/content/ContentResolver.java": """package android.content;
public class ContentResolver {
    public final int user;
    public ContentResolver(int user) { this.user = user; }
    public void registerContentObserver(android.net.Uri uri, boolean d, android.database.ContentObserver o) {
        if (android.World.removed.contains(user)) throw new SecurityException("removed user");
        if (android.World.failAfter == 0) throw new SecurityException("provider");
        if (android.World.failAfter > 0) android.World.failAfter--;
        android.World.observers.add(new Object[]{user, uri.toString(), o});
    }
    public void unregisterContentObserver(android.database.ContentObserver o) {
        android.World.observers.removeIf(x -> x[2] == o);
    }
}
""",
"android/content/BroadcastReceiver.java": """package android.content;
public abstract class BroadcastReceiver { public abstract void onReceive(Context c, Intent i); }
""",
"android/content/Intent.java": "package android.content; public class Intent {}",
"android/content/IntentFilter.java": "package android.content; public class IntentFilter { public IntentFilter(String a) {} }",
"android/database/ContentObserver.java": """package android.database;
public class ContentObserver {
    public ContentObserver(android.os.Handler h) {}
    public void onChange(boolean self) {}
}
""",
"android/net/Uri.java": """package android.net;
public class Uri {
    private final String s;
    public Uri(String s) { this.s = s; }
    public String toString() { return s; }
}
""",
"android/os/Handler.java": """package android.os;
public class Handler {
    public boolean post(Runnable r) { r.run(); return true; }
    public boolean postDelayed(Runnable r, long d) { return true; }
    public boolean hasCallbacks(Runnable r) { return false; }
    public void removeCallbacks(Runnable r) {}
}
""",
"android/os/UserHandle.java": """package android.os;
public class UserHandle {
    public final int id;
    private UserHandle(int id) { this.id = id; }
    public static UserHandle of(int id) { return new UserHandle(id); }
    @Override public boolean equals(Object o) { return o instanceof UserHandle && ((UserHandle) o).id == id; }
    @Override public int hashCode() { return id; }
}
""",
"android/os/Process.java": """package android.os;
public class Process { public static UserHandle myUserHandle() { return UserHandle.of(0); } }
""",
"android/app/ActivityManager.java": """package android.app;
public class ActivityManager { public static int getCurrentUser() { return android.World.current; } }
""",
"android/util/Log.java": """package android.util;
public class Log {
    public static int w(String a, String b) { return 0; }
    public static int w(String a, String b, Throwable t) { return 0; }
}
""",
"android/provider/Settings.java": """package android.provider;
import android.content.ContentResolver;
import android.net.Uri;
public class Settings {
    static String get(ContentResolver cr, String uri) { return android.World.values.get(cr.user + ":" + uri); }
    public static class Secure {
        public static Uri getUriFor(String k) { return new Uri("secure/" + k); }
        public static String getString(ContentResolver cr, String k) { return get(cr, "secure/" + k); }
        public static int getInt(ContentResolver cr, String k, int def) {
            String v = getString(cr, k);
            return v == null ? def : Integer.parseInt(v);
        }
    }
    public static class System {
        public static Uri getUriFor(String k) { return new Uri("system/" + k); }
        public static String getString(ContentResolver cr, String k) { return get(cr, "system/" + k); }
        public static int getInt(ContentResolver cr, String k, int def) {
            String v = getString(cr, k);
            return v == null ? def : Integer.parseInt(v);
        }
    }
}
""",
}

PKG = """package com.android.systemui.samsung.quicksetting.shoal;
import android.content.*;
import android.database.ContentObserver;
import android.os.Handler;
import android.provider.Settings;
import android.util.Log;
import android.World;
"""

dock_field = "private ShoalUser.Watch settings;" if "private ShoalUser.Watch settings;" in dock else \
    "private ContentObserver settingsObserver;"
bright_field = "ShoalUser.Watch settings;" if "ShoalUser.Watch settings;" in bright else ""
bright_init = "{ %s }" % line(bright, r"settings = new ShoalUser.Watch\(.*;") if bright_field else ""

replay = PKG + """
class ShoalQs { static final String TAG = "t"; static ShoalPanelView livePanel; }
class ShoalNotesPage { static final String PREF_PAGE = "qs_notes_page"; void setListening(boolean b) {} }
class ShoalTheme {
    static final String ACCENT_KEY = %s
    static final String THEME_OVERLAYS = "theme_customization_overlay_packages";
    boolean useAccent, reduced;
    String seed;
    void load(Context c) {
        %s
        reduced = %s;
        %s
        seed = json;
    }
}
class ShoalEditor {
    %s
    %s
}
class ShoalCollapsedRow { void onTilesChanged() {} }
class ShoalCollapsed { static ShoalCollapsedRow rowForMotion() { return null; } }
class NotesHost { float fraction() { return 0; } void showNotes(boolean a, boolean b) {} }

class ShoalPanelView {
    final Context context = new Context(0);
    final Handler main = new Handler();
    final ShoalTheme theme = new ShoalTheme();
    final NotesHost notesHost = new NotesHost();
    final ShoalNotesPage notesPage = new ShoalNotesPage();
    boolean started, listening, watchingTileUser, editorAvailable;
    int retryDelay = 250, retries, show = -1, pos = -1;
    final TileBoundary tileRetry = new TileBoundary();
    Context getContext() { return context; }
    static void guarded(Runnable r) { r.run(); }
    void onMain(Runnable r) { r.run(); }
    void retryTiles() { retries++; }
    void syncPageControls() {}
    void syncNotesIndicator() {}
    void restyleAll() { theme.load(getContext()); }
    void rebuildTiles() { editorAvailable = ShoalEditor.available(getContext()); }
    void onTilesChanged() { rebuildTiles(); }
    void start() {
        started = listening = watchingTileUser = true;
        context.registerReceiver(tileRetry, new IntentFilter("switch"), Context.RECEIVER_NOT_EXPORTED);
        watchSliderPlace(true);
        restyleAll();
        watchNotesPref(true);
        onTilesChanged();
    }
    void stop() {
        context.unregisterReceiver(tileRetry);
        watchSliderPlace(false);
        watchNotesPref(false);
    }
""" % (line(theme, r'ACCENT_KEY = .*;').split("= ", 1)[1],
       line(theme, r"useAccent = [^;]*;"),
       re.search(r'if \((.*"accessibility_reduce_transparency".*)\) \{', theme).group(1),
       line(theme, r"String json = [^;]*;"),
       line(editor, r'static final String SHOW_EDIT = .*;'),
       span(editor, "static boolean available(Context c) {", "    /** QSFragmentCompose")) + \
    span(panel, "    private boolean appliedOpen;", "    private void syncNotesIndicator()") + \
    slider + place + span(panel, "    private final class TileBoundary", "    private int hostUser()") + """
}

class MediaSessionManager {}
class ShoalMediaDock {
    final Context context = new Context(0);
    final Handler main = new Handler();
    boolean listening, reserve, customButton;
    static class Panel { void onMain(Runnable r) { r.run(); } void syncFit() {} }
    final Panel panel = new Panel();
    %s
    BroadcastReceiver userSwitch;
    MediaSessionManager msm;
    %s
    %s
    Context getContext() { return context; }
    static void guarded(Runnable r) { r.run(); }
    void restyle() {} void pick() {} void refresh() {} void cancelRetry() {} void stopSessions() {} void clearMedia() {}
""" % (dock_field, line(dock, r"(static )?(final )?String SETTING_RESERVE = .*;"),
       line(dock, r"(static )?(final )?String SETTING_CUSTOM = .*;")) + \
    span(dock, "    private void readSettings()", "    // --- sessions") + \
    span(dock, "    void setListening(boolean on)", "    // No onDetachedFromWindow:") + """
}

class DisplayManager {
    interface DisplayListener { void onDisplayAdded(int i); void onDisplayRemoved(int i); void onDisplayChanged(int i); }
    void registerDisplayListener(java.util.concurrent.Executor e, long f, DisplayListener l) {}
    void unregisterDisplayListener(DisplayListener l) {}
}
class Brightness {
    static final long EVENT_TYPE_DISPLAY_BRIGHTNESS = 32;
    %s
    final Context context = new Context(0);
    final ContentResolver resolver = context.getContentResolver();
    ContentObserver observer;
    %s
    final Handler bg = new Handler();
    final DisplayManager dm = new DisplayManager();
    DisplayManager.DisplayListener displayListener;
    boolean listening;
    int displayId;
    %s
    void refreshWhileListening() {}
    void cancelReads() {}
    void refresh() {}
""" % (line(bright, r"private static final String\[\] SETTINGS = .*;"), bright_field, bright_init) + \
    span(bright, "    void refreshForUser() {", "    private synchronized void cancelReads()") + \
    span(bright, "    private void register() {", "            if (displayListener == null) {").rsplit("try {", 1)[0] + \
    "    }\n" + \
    re.search(r"^    private void unregister\(\) \{.*?^        observer = null;\n|^    private void unregister\(\) \{.*?^        settings\.close\(\);\n",
              bright, re.M | re.S).group() + """    }
}

public class UserReplay {
    static final int GUEST = 10, PROFILE = 11, OTHER = 12;
    static final String[] KEYS = {"secure/k4_shoal_accent", "secure/qs_show_brightness_slider",
            "secure/qs_brightness_slider_position", "system/qs_footer_show_edit", "system/qs_notes_page",
            "secure/ichthys_qs_media_dock_reserve", "secure/ichthys_qs_media_dock_custom_action"};
    // accent, slider, below, edit, notes, reserve, fourth button
    static final String DEFAULTS = "1101100", CHANGED = "0010011";
    static final int OBSERVERS = 10;
    static int failures;
    static ShoalPanelView p;
    static ShoalMediaDock d;
    static Brightness b;

    static void check(boolean ok, String what) {
        if (!ok) { System.out.println("FAIL " + what); failures++; }
    }
    static void set(int user, String values) {
        for (int i = 0; i < KEYS.length; i++) World.put(user, KEYS[i], values.substring(i, i + 1));
    }
    static String shown() {
        return "" + bit(p.theme.useAccent) + p.show + p.pos + bit(p.editorAvailable) + bit(p.notesOn()) + bit(d.reserve)
                + bit(d.customButton);
    }
    static int bit(boolean v) { return v ? 1 : 0; }
    static void expect(String want, String what) {
        check(shown().equals(want), what + ": want " + want + " shown " + shown());
    }
    static void only(int user, String what) {
        check(World.observing(user) == OBSERVERS && World.observers.size() == OBSERVERS, what + ": observers of user "
                + user + " " + World.observing(user) + ", all " + World.observers.size());
    }
    static void switchTo(int user) {
        World.switchTo(user);
        b.refreshForUser();             // ShoalBrightnessSlider.rebindUser
    }
    static void open() {
        p = new ShoalPanelView(); d = new ShoalMediaDock(); b = new Brightness();
        p.start();
        d.setListening(true);
        b.listening = true;
        b.register();
    }
    static void close() {
        p.stop();
        d.release();
        b.listening = false;
        b.unregister();
        check(World.observers.isEmpty() && World.receivers.isEmpty(), "close leaves " + World.observers.size()
                + " observers, " + World.receivers.size() + " receivers");
    }

    public static void main(String[] args) {
        // first boot before unlock: the system user, its own context
        set(0, CHANGED);
        World.put(0, "secure/theme_customization_overlay_packages", "owner");
        World.put(0, "system/accessibility_reduce_transparency", "1");
        open();
        expect(CHANGED, "owner");
        only(0, "owner");
        check(World.contexts == 0, "owner needs no user context");

        // every option takes effect at once: one key at a time, so no other key's observer can cover for it
        String[] names = {"accent colour", "brightness slider", "slider below the tiles", "edit button",
                "notes page", "media player place", "fourth media button"};
        for (int i = 0; i < KEYS.length; i++) {
            for (String value : new String[]{DEFAULTS.substring(i, i + 1), CHANGED.substring(i, i + 1)}) {
                World.put(0, KEYS[i], value);
                expect(CHANGED.substring(0, i) + value + CHANGED.substring(i + 1), "flip at once: " + names[i]);
                p.onTilesChanged();     // so that a key without an observer fails only its own line
            }
        }

        // work profile / Secure Folder: not the foreground user, so the owner's settings stay
        set(PROFILE, DEFAULTS);
        expect(CHANGED, "profile write");
        only(0, "profile write");

        switchTo(GUEST);
        expect(DEFAULTS, "switch while open, user who never set an option");
        check(p.theme.seed == null && !p.theme.reduced, "theme reads the owner's seed or transparency");
        only(GUEST, "after switch");
        set(GUEST, CHANGED);
        expect(CHANGED, "second user's switches apply live");
        set(GUEST, DEFAULTS);
        expect(DEFAULTS, "second user's switches back");
        set(0, CHANGED);
        expect(DEFAULTS, "owner's change must not reach the second user");

        for (int i = 0; i < 10; i++) switchTo(i % 2 == 0 ? 0 : GUEST);
        only(GUEST, "ten switches");
        check(World.receivers.size() == 2, "receivers after ten switches " + World.receivers.size());

        // removed while observed (a guest is left first, then removed)
        World.removed.add(GUEST);
        switchTo(0);
        expect(CHANGED, "back to owner after removal");
        only(0, "after removal");

        // a user whose provider refuses: no half registration, no owner values, retried
        set(OTHER, CHANGED);
        int retries = p.retries;
        World.failAfter = 0;
        switchTo(OTHER);
        check(World.observing(0) == 0 && World.observing(OTHER) == 0, "refused registration leaves observers");
        check(p.retries > retries, "refused registration not retried");
        World.failAfter = -1;
        switchTo(OTHER);
        expect(CHANGED, "retry");
        only(OTHER, "retry");

        switchTo(-1);
        expect(DEFAULTS, "unknown user gets defaults");
        check(World.observers.isEmpty(), "unknown user observed");
        switchTo(0);
        only(0, "known again");

        // closed and opened again: the dock and notes-switch registrations stay, none is made twice
        java.util.List<?> held = new java.util.ArrayList<>(World.observers);
        java.util.List<?> heldReceivers = new java.util.ArrayList<>(World.receivers);
        for (int i = 0; i < 10; i++) {
            d.setListening(false);
            p.listening = false;
            p.listening = true;
            p.watchNotesPref(true);
            d.setListening(true);
        }
        check(held.equals(World.observers) && heldReceivers.equals(World.receivers), "reopening registered again");

        // switched while Quick Settings was closed
        d.setListening(false);
        p.listening = false;
        set(OTHER, DEFAULTS);
        switchTo(OTHER);
        p.listening = true;
        p.watchNotesPref(true);
        d.setListening(true);
        expect(DEFAULTS, "reopened after a switch");
        only(OTHER, "reopened");
        close();

        if (failures != 0) throw new AssertionError(failures + " user-settings failures");
        System.out.println("Foreground user settings replay passed");
    }
}
"""

with tempfile.TemporaryDirectory() as tmp:
    out = Path(tmp)
    for name, text in FAKE.items():
        (out / "src" / name).parent.mkdir(parents=True, exist_ok=True)
        (out / "src" / name).write_text(text)
    java = out / "src/UserReplay.java"
    java.write_text(re.sub(r"^(    )private ", r"\1", replay, flags=re.M))   # one class drives the others
    sources = list((out / "src").rglob("*.java"))
    if (src / "ShoalUser.java").exists():
        sources.append(src / "ShoalUser.java")
    subprocess.run(["javac", "-nowarn", "-d", out / "cls", *sources], check=True)
    sys.exit(subprocess.run(["java", "-cp", out / "cls",
                             "com.android.systemui.samsung.quicksetting.shoal.UserReplay"]).returncode)
