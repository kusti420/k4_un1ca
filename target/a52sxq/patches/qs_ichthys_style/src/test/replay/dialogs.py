"""Run the actual Internet dialog, three-state taps and Eye comfort schedule path against a fake SystemUI."""
import pathlib
import subprocess
import tempfile
import sys

src = pathlib.Path(__file__).resolve().parents[2] / "com/android/systemui/samsung/quicksetting/shoal"
if len(sys.argv) > 1:
    src = pathlib.Path(sys.argv[1])
dialogs = (src / "ShoalDialogs.java").read_text()
colors = (src / "ShoalColorDialogs.java").read_text()
steps = (src / "ShoalSteps.java").read_text()
slider = (src / "ShoalBrightnessSlider.java").read_text()
assert "ShoalColorDialogs.eyeComfortSetMode(night, nightTile," in slider
assert "eyeComfortSetMode(from, tile, index" in colors
assert "if (!ShoalDialogs.cycleTap(this, tile)) ShoalTileActions.click(this, tile)" in (src / "ShoalTileView.java").read_text()

def span(source, first, last):
    start = source.index(first)
    return source[start:source.index(last, start)]

probe = r"""
import java.lang.reflect.*;
import java.util.HashMap;
class Probe {
    static boolean locked, lockFunctions, denied, noService, failCheck, noStarter, rejectWrite;
    static int opened, selection, scheduleType;
    interface Select { void select(int index); }
    static class Modes {
        Select onSelect;
        void setSelected(int index) { selection = index; }
    }
    static int user, writes, scheduled, adaptive, on, toggles, asks, failed, checks;
    static Runnable pending;
    static String modePolicy = "";
    static Runnable tileClick, tileReply;
    static int appliedCount;
    static class Log {
        static void i(String tag, String msg) {}
        static void w(String tag, String msg, Throwable t) {}
        static void w(String tag, String msg) { logs++; }
        static void e(String tag, String msg, Throwable t) { logs++; }
    }
    static class ShoalQs { static final String TAG = "test"; }
    static class UiModeManager {
        int now = 1, changes;
        int getNightMode() { if (switchDuringRead) user++; return now; }
        void setNightMode(int value) { changes++; now = value; }
    }
    static class ActivityManager {
        public static int getCurrentUser() { return user; }
    }
    static boolean lockedForSecondaryOnly, rejectServiceAsUser;
    static int launchedFor = -1, activeCalls;
    static String previewPolicy = "", servicePolicy = "";
    static boolean rejectActive, ignoreActive, unreadableActive, switchOnRead;
    static int keepValue, keepCalls;
    static String keepPolicy;
    static String strengthPolicy = "";
    static int strengthReads, readsBeforeFinish, editReads;
    static boolean denyStrength() {
        if (strengthPolicy.equals("throw")) throw new SecurityException();
        return strengthPolicy.equals("ignore") || strengthPolicy.equals("reject");
    }
    interface Change { void changed(Button button, boolean value); }
    static class Looper { static Looper getMainLooper() { return null; } }
    static class Handler {
        Handler(Looper looper) {}
        boolean post(Runnable r) { r.run(); return true; }
        void removeCallbacks(Runnable r) { if (timeout == r) timeout = null; }
        boolean postDelayed(Runnable r, long delay) { timeout = r; return true; }
    }
    static Runnable timeout;
    static String shortcutPolicy = "ok";
    static boolean savedShortcut;
    static int logs, markerCalls;
    static class Button {
        boolean attached = true;
        boolean isAttachedToWindow() { return attached; }
        boolean checked;
        Change listener;
        void setChecked(boolean value) {
            if (value == checked) return;
            checked = value;
            if (listener != null) listener.changed(this, value);
        }
    }
    static class KeyguardManager {
        int owner;
        KeyguardManager(int owner) { this.owner = owner; }
        boolean isKeyguardLocked() { return locked; }
        boolean isDeviceLocked() { return locked && (!lockedForSecondaryOnly || owner == 10); }
    }
    static class Knox {
        public boolean isBlockedEdmSettingsChange$1() { return denied; }
    }
    static int target = -1, marker = -1, strength = -1;
    static boolean switchDuringRead, rejectContext;
    static class UserHandle {
        public static UserHandle CURRENT = of(-2);
        int id;
        public static UserHandle of(int id) { UserHandle u = new UserHandle(); u.id = id; return u; }
        public static int myUserId() { return 0; }
    }
    static class Intent {
        Intent setComponent(ComponentName c) { return this; }
        Intent putExtra(String key, int value) { return this; }
    }
    static class ComponentName {
        ComponentName(String... values) {}
        String flattened;
        static ComponentName unflattenFromString(String s) {
            ComponentName name = new ComponentName();
            name.flattened = s;
            return name;
        }
        String flattenToString() { return flattened; }
        String flattenToShortString() { return flattened; }
    }
    static class Bundle {
        int owner = -1;
        boolean present;
        String value;
        void putInt(String key, int id) { if ("_user".equals(key)) owner = id; }
        boolean containsKey(String key) { return present && "value".equals(key); }
        Object get(String key) { return containsKey(key) ? value : null; }
    }
    static class ContentResolver {
        int owner;
        Bundle call(String uri, String method, String key, Bundle args) {
            if (!"system".equals(uri) || !"GET_system".equals(method) || args.owner != owner)
                throw new AssertionError("incorrect provider scope");
            if (strengthPolicy.equals("null-reply")) return null;
            Bundle result = new Bundle();
            result.present = !strengthPolicy.equals("missing-value");
            if ("active".equals(key) && unreadableActive) return null;
            int stored = "active".equals(key) ? on : "schedule".equals(key) ? scheduled
                    : "adaptive".equals(key) ? adaptive : strength;
            result.value = stored < 0 ? null : Integer.toString(stored);
            return result;
        }
    }
    static class Settings {
        static class Secure {
            static String getString(ContentResolver cr, String key) {
                if (!"accessibility_shortcut_target_service".equals(key) || cr.owner != user) throw new AssertionError();
                if (shortcutPolicy.equals("throwRead")) throw new SecurityException();
                return "pkg/Other" + (savedShortcut ? ":com.android.server.accessibility/ReduceBrightColors" : "");
            }
            static boolean putInt(ContentResolver cr, String key, int value) {
                if ("keep".equals(key)) {
                    keepCalls++;
                    if (keepPolicy.equals("throw")) throw new SecurityException();
                    if (keepPolicy.equals("reject")) return false;
                    if (keepPolicy.equals("ignore")) return true;
                    keepValue = value;
                    lastWriter = cr.owner;
                    return true;
                }
                if ("dim intensity".equals(key) && denyStrength()) return strengthPolicy.equals("ignore");
                if ("dim intensity".equals(key)) { lastWriter = cr.owner; strength = value; }
                if ("accessibility_shortcut_dialog_shown".equals(key) && value == 1) {
                    markerCalls++;
                    if (shortcutPolicy.equals("throwFlag")) throw new SecurityException();
                    if (shortcutPolicy.equals("denyFlag")) return false;
                    if (!shortcutPolicy.equals("ignoreFlag")) marker = cr.owner;
                }
                return true;
            }
        }
        static class System {
            static final String CONTENT_URI = "system";
            static int getInt(ContentResolver cr, String key, int fallback) {
                if ("opacity".equals(key) && strengthPolicy.equals("throw-snapshot")) throw new SecurityException();
                if (strengthPolicy.equals("null-reply") || strengthPolicy.equals("missing-value")) return fallback;
                if (strengthPolicy.startsWith("lost-") && strengthPolicy.endsWith("-" + key)
                        && strengthPolicy.contains(writes == 0 ? "before" : "after")) return fallback;
                return ShoalColorDialogs.sys(cr, key, fallback);
            }
            static boolean putInt(ContentResolver cr, String key, int value) {
                if ("opacity".equals(key)) {
                    if (strengthPolicy.equals("unset-reject") || strengthPolicy.startsWith("no-")
                            || strengthPolicy.startsWith("lost-")) return false;
                    if (strengthPolicy.equals("other-edit")) { strength = 6; return false; }
                    if (strengthPolicy.equals("write-then-throw")) { strength = value; throw new SecurityException(); }
                    if (strengthPolicy.equals("reuse")) { generation++; return false; }
                    if (strengthPolicy.equals("switch-user")) { user++; return false; }
                    if (strengthPolicy.equals("deny-restore")) return false;
                    if (denyStrength()) return strengthPolicy.equals("ignore");
                }
                if ("adaptive".equals(key) && value == 1 && strengthPolicy.equals("deny-restore")) return true;
                if ("adaptive".equals(key) && strengthPolicy.startsWith("adaptive"))
                    return strengthPolicy.equals("adaptive-ignore");
                if ("active".equals(key)) {
                    activeCalls++;
                    if (previewPolicy.equals("throw")) throw new SecurityException();
                    if (previewPolicy.equals("reject")) return false;
                    if (previewPolicy.equals("ignore")) return true;
                    if (activeCalls == 1) {
                        if (previewPolicy.equals("put-switch") || previewPolicy.equals("put-return")) {
                            on = value;
                            lastWriter = cr.owner;
                            user++;
                            return true;
                        }
                        if (previewPolicy.equals("put-reuse")) { on = value; generation++; return true; }
                        if (previewPolicy.equals("put-edit")) { on = 0; return false; }
                        if (previewPolicy.equals("throw-once")) throw new SecurityException();
                        if (previewPolicy.equals("ignore-once")) return true;
                        if (previewPolicy.equals("reject-once")) return false;
                        if (previewPolicy.equals("stored")) { on = value; return false; }
                        if (previewPolicy.equals("stored-throw")) { on = value; throw new SecurityException(); }
                        if (previewPolicy.equals("lost-read")) { unreadableActive = true; return false; }
                        if (previewPolicy.equals("off")) { on = 0; return true; }
                        if (previewPolicy.equals("reuse")) { generation++; return false; }
                        if (previewPolicy.equals("foreground")) { user = cr.owner; on = 1; return false; }
                    }
                }
                if (ignoreActive && "active".equals(key)) return true;
                if (rejectWrite || (rejectActive && "active".equals(key))) return false;
                lastWriter = cr.owner;
                if ("opacity".equals(key)) { strength = value; return true; }
                if ("active".equals(key)) { on = value; return true; }
                writes++;
                if ("schedule".equals(key)) {
                    if (modePolicy.equals("ignore-schedule")) return true;
                    scheduled = value;
                    if (modePolicy.equals("switch-schedule")) user++;
                }
                else if ("adaptive".equals(key)) {
                    adaptive = value;
                    if (value == 0 && strengthPolicy.equals("persist-reject")) return false;
                    if (value == 0 && (strengthPolicy.equals("throw-adaptive") || strengthPolicy.equals("same-throw")))
                        throw new SecurityException();
                    if (value == 0 && strengthPolicy.equals("racing-edit")) {
                        strength = 6;
                        throw new SecurityException();
                    }
                }
                else throw new AssertionError(key);
                return true;
            }
        }
    }
    static class Context {
        UiModeManager ui = new UiModeManager();
        static final String ACCESSIBILITY_SERVICE = "a11y";
        int owner;
        public Context createContextAsUser(UserHandle u, int flags) {
            if (rejectContext) throw new SecurityException();
            Context c = new Context(); c.owner = u.id; return c;
        }
        ContentResolver getContentResolver() { ContentResolver r = new ContentResolver(); r.owner = owner; return r; }
        Object getSystemService(String key) { return this; }
        public Object startServiceAsUser(Intent i, UserHandle h) {
            if (rejectServiceAsUser) throw new SecurityException();
            return dispatch(h.id == -2 ? user : h.id);
        }
        Object startService(Intent i) { return dispatch(owner); }
        Object dispatch(int id) {
            if (servicePolicy.equals("null")) return null;
            if (servicePolicy.equals("throw")) throw new SecurityException();
            if (servicePolicy.equals("switch")) { user++; return null; }
            if (servicePolicy.equals("reuse")) { generation++; return null; }
            if (servicePolicy.equals("edit")) { on = 1 - on; return null; }
            if (servicePolicy.equals("launched-switch")) user++;
            if (modePolicy.equals("external-schedule")) scheduled = 1;
            if (modePolicy.equals("external-active")) on = 1;
            launchedFor = id;
            return this;
        }
        public void enableShortcutsForTargets(boolean on, int hardware, java.util.Set<?> targets, int id) {
            // .227 ShortcutUtils.convertToKey maps 1 to the software button and 2 to volume keys.
            shortcutCalls++;
            if (hardware == Integer.getInteger("expectedHardware", 2) && on == expectedEnable
                    && targets.equals(java.util.Set.of("com.android.server.accessibility/ReduceBrightColors"))) target = id;
            if (shortcutPolicy.equals("throwTarget")) throw new SecurityException();
            if (!shortcutPolicy.startsWith("late") && !shortcutPolicy.equals("denyTarget")) savedShortcut = on;
            if (replaceDuringShortcut) generation++;
        }
        <T> T getSystemService(Class<T> type) {
            if (type == UserManager.class) return type.cast(new UserManager());
            if (type == UiModeManager.class) return type.cast(ui);
            return noService ? null : type.cast(new KeyguardManager(owner));
        }
    }
    static class View {
        Context context = new Context();
        Context getContext() { return context; }
    }
    static class QSTile {
        interface Callback { void onStateChanged(State state); }
        int cached = 1;
        void refreshState() { cached = on; }
        void addCallback(Callback c) {
            if (tileClick != null) tileReply = () -> c.onStateChanged(state);
            else c.onStateChanged(state);
        }
        void removeCallback(Callback c) {}
        static class State { int state = 1; boolean disabledByPolicy; }
        State state = new State();
        String spec = "UiModeNight";
        boolean power, canChange = true;
        public boolean mIsNeedToBlockOnClick;
        String getTileSpec() { return spec; }
        State getState() { return state; }
        public boolean isPowerSavingAndTurnOnDarkModeEnabled() { return power; }
        public boolean canChangeNightMode() { return canChange; }
    }
    static class ActivityStarter {
        void postQSRunnableDismissingKeyguard(Runnable next) { asks++; pending = next; }
    }
    static class ShoalTileActions {
        static void click(View from, QSTile tile) {
            toggles++;
            if (modePolicy.equals("stale")) tileClick = () -> on = 1 - tile.cached;
            else if (modePolicy.equals("delayed")) tileClick = () -> on = 1 - on;
            else if (!modePolicy.equals("refused")) on = 1 - on;
        }
        static Expandable expandable(View v) { return new Expandable(); }
        static ActivityStarter starter(QSTile tile) { return noStarter ? null : new ActivityStarter(); }
    }
    static class ShoalDialogKit {
        static class PillSlider {
            interface Listener { void started(); void changed(int value); default void finished(int value) {} }
            int displayed = 4;
            boolean dragging, attached = true;
            Runnable queued;
            int value() { return displayed; }
            void setValue(int v) { if (!dragging) displayed = v; }
            boolean isAttachedToWindow() { return attached; }
            void post(Runnable r) { queued = r; }
            Listener listener;
        }
    }
    static class ShoalSteps {
        STEPS
    }
    // The SystemUI process user can stay unrestricted while the foreground user changes.
    static int generation, lastWriter = -1;
    static boolean missingSerial, replaceDuringShortcut, expectedEnable;
    static int shortcutCalls;
    static class UserManager {
        long getSerialNumberForUser(UserHandle u) { return missingSerial ? -1 : u.id == 0 ? 0 : generation * 100L + u.id; }
        static final String DISALLOW_CONFIG_MOBILE_NETWORKS = "mobile", DISALLOW_CONFIG_WIFI = "wifi";
        boolean hasUserRestriction(String key) { return false; }
    }
    static class Expandable {}
    static class InternetDialogManager {
        boolean mobile, wifi, rejectAnimation;
        int calls;
        public void create(boolean m, boolean w, Expandable anchor) {
            calls++;
            if (rejectAnimation && anchor != null) throw new IllegalStateException();
            mobile = m;
            wifi = w;
        }
    }
    static class AccessPointController {
        boolean admin = true, wifiManager = true, blockWifi, blockMobile, failMobile, failWifi;
        public boolean canConfigMobileData() {
            if (failMobile) throw new IllegalStateException();
            return admin && !blockMobile;
        }
        public boolean canConfigWifi() {
            if (failWifi) throw new IllegalStateException();
            return wifiManager && !blockWifi;
        }
    }
    static AccessPointController access = new AccessPointController();
    static InternetDialogManager manager = new InternetDialogManager();
    static Object provided(String field) {
        if (field.equals("internetDialogManagerProvider")) return manager;
        if (field.equals("provideAccessPointControllerImplProvider")) return access;
        throw new AssertionError(field);
    }
    static void expectInternet(String name, boolean mobile, boolean wifi) {
        manager.calls = 0;
        check(ShoalDialogs.internet(new View()) && manager.calls == (manager.rejectAnimation ? 2 : 1)
                && manager.mobile == mobile && manager.wifi == wifi, name);
    }
    static class UserTest {
        static void shortcut(int opening, int current, boolean enable, int expected, String label) throws Exception {
            savedShortcut = !enable;
            target = marker = -1;
            shortcutCalls = 0;
            expectedEnable = enable;
            user = opening;
            Context c = new Context();
            OPEN_CONTEXT
            user = current;
            if (label.equals("reused shortcut")) generation++;
            CALL_SHORTCUT
            check(shortcutCalls == (expected == -1 ? 0 : 1), label + " calls");
            check(target == expected && marker == (enable && !replaceDuringShortcut ? expected : -1), label);
        }
        public static void main(String[] args) throws Exception {
            reset();
            QSTile tile = new QSTile();
            View view = new View();
            UiModeManager ui = view.context.ui;
            ui.now = 3;
            check(ShoalDialogs.cycleTap(view, tile) && ui.now == 1, "owner custom to off");
            user = 10;
            ui.now = 2;
            check(ShoalDialogs.cycleTap(view, tile) && ui.now == 0, "secondary defaults to auto");
            ui.now = 0;
            check(ShoalDialogs.cycleTap(view, tile) && ui.now == 1, "secondary auto to off");
            user = 0;
            ui.now = 2;
            check(ShoalDialogs.cycleTap(view, tile) && ui.now == 3, "owner retains custom");
            switchDuringRead = true;
            ui.now = 2;
            check(ShoalDialogs.cycleTap(view, tile) && ui.now == 2, "switch during tap");
            switchDuringRead = false;
            user = -1;
            ShoalDialogs.cycleTap(view, tile);
            check(ui.now == 2, "unknown user");
            shortcut(0, 0, true, 0, "owner enable");
            shortcut(10, 10, true, 10, "secondary enable");
            shortcut(10, 10, false, 10, "secondary disable");
            shortcut(10, 0, true, -1, "stale dialog");
            user = 10;
            ui.now = 3;
            check(ShoalDialogs.cycleTap(view, tile) && ui.now == 1, "secondary custom to off");
            ui.now = 2;
            check(ShoalDialogs.cycleTap(view, tile) && ui.now == 3, "secondary custom restored");
            generation++;
            ui.now = 2;
            check(ShoalDialogs.cycleTap(view, tile) && ui.now == 0, "ID recycled schedule");
            missingSerial = true;
            ui.now = 2;
            ShoalDialogs.cycleTap(view, tile);
            check(ui.now == 2, "unknown serial");
            missingSerial = false;
            shortcut(10, 10, true, -1, "reused shortcut");
            replaceDuringShortcut = true;
            shortcut(10, 10, true, 10, "replaced during service call");
            replaceDuringShortcut = false;
            for (String action : new String[]{"normal", "switch", "replace", "relock", "unknown"}) {
                reset();
                user = 10;
                locked = true;
                boolean accepted = ShoalDialogs.gated(view, () -> { opened++; return true; });
                check(accepted && asks == 1 && opened == 0, "network unlock queued " + action);
                locked = action.equals("relock");
                if (action.equals("switch")) user++;
                if (action.equals("replace")) generation++;
                if (action.equals("unknown")) missingSerial = true;
                resume();
                missingSerial = false;
                check(opened == (action.equals("normal") ? 1 : 0), "network after unlock " + action);
            }
            reset();
            locked = true;
            lockFunctions = false;
            check(ShoalDialogs.gated(view, () -> true) && asks == 0, "lock functions disabled opens directly");
            reset();
            user = 10;
            locked = true;
            ShoalColorDialogs.eyeComfortSetMode(view, tile, 2);
            generation++;
            locked = false;
            resume();
            check(writes == 0, "eye unlock stale identity");
            reset();
            user = 10;
            ShoalColorDialogs.eyeComfortSetMode(view, tile, 2);
            check(opened == 1 && writes == 0 && lastWriter == 10, "eye writes scoped to secondary");
            reset();
            user = 10;
            ShoalColorDialogs.staleSelection = true;
            ShoalColorDialogs.select(view, tile, 2);
            ShoalColorDialogs.staleSelection = false;
            check(writes == 0, "late eye selection");
            for (String action : new String[]{"normal", "switch", "replace"}) {
                reset();
                lastWriter = -1;
                user = 10;
                ShoalColorDialogs.stopPreview(view, tile, action);
                if (action.equals("normal")) check(toggles == 1 && on == 0, "stop preview normally");
                if (action.equals("switch")) check(toggles == 0 && lastWriter == 10, "stop preview only on original account");
                if (action.equals("replace")) check(toggles == 0 && lastWriter == -1, "skip preview cleanup for reused ID");
            }
            for (String action : new String[]{"normal", "switch", "replace"}) {
                for (boolean extra : new boolean[]{false, true}) {
                    reset();
                    lastWriter = strength = -1;
                    user = 10;
                    on = 0;
                    ShoalColorDialogs.drag(view, tile, extra, action);
                    if (action.equals("normal")) {
                        check(toggles == 1 && lastWriter == 10 && strength == (extra ? 93 : 7), "secondary drag extra=" + extra);
                    } else {
                        check(toggles == 0 && lastWriter == -1 && strength == -1, "late drag " + action + " extra=" + extra);
                    }
                }
            }
            for (boolean extra : new boolean[]{false, true}) {
                for (String action : new String[]{"normal", "cancel", "late-switch", "late-replace", "detach"}) {
                    for (String policy : new String[]{"ok", "reject", "ignore", "throw", "adaptive-ignore", "adaptive-reject"}) {
                        if (extra && policy.startsWith("adaptive")) continue;
                        reset();
                        user = 10;
                        strength = extra ? 96 : 4;
                        strengthReads = 0;
                        strengthPolicy = policy;
                        int result = ShoalColorDialogs.drag(view, tile, extra, action);
                        boolean active = action.equals("normal") || action.equals("cancel");
                        int stored = policy.equals("ok") ? 7 : 4;
                        int expected = extra ? 100 - stored : stored;
                        check(strength == expected && result == (active ? stored : 7)
                                && (active || strengthReads == readsBeforeFinish),
                                "strength extra=" + extra + " " + action + " " + policy);
                        strengthPolicy = "";
                    }
                }
            }
            for (int initialMode : new int[]{0, 1}) {
                for (String action : new String[]{"normal", "cancel"}) {
                    for (String policy : new String[]{"ok", "reject", "throw", "ignore", "adaptive-ignore", "adaptive-reject"}) {
                        reset();
                        user = 10;
                        adaptive = initialMode;
                        strength = 4;
                        strengthPolicy = policy;
                        int result = ShoalColorDialogs.drag(view, tile, false, action);
                        boolean applied = policy.equals("ok") || (initialMode == 0 && policy.equals("adaptive-ignore"));
                        check(strength == (applied ? 7 : 4) && result == strength && adaptive == (applied ? 0 : initialMode)
                                && (initialMode == 0 || scheduled == (applied ? 1 : 0)),
                                "adaptive=" + initialMode + " " + action + " " + policy);
                        strengthPolicy = "";
                    }
                }
            }
            for (String policy : new String[]{"throw-adaptive", "lost-readback", "unset-reject", "unset-ok",
                    "racing-edit", "throw-snapshot", "same-ok", "same-throw", "persist-reject",
                    "no-mode", "no-strength", "no-reread", "lost-before-adaptive", "lost-after-adaptive",
                    "lost-before-opacity", "lost-after-opacity", "null-reply", "missing-value"}) {
                editReads = 0;
                reset();
                user = 10;
                int original = policy.startsWith("unset") ? -1 : policy.startsWith("same") ? 7 : 4;
                strength = original;
                strengthPolicy = policy;
                int result = ShoalColorDialogs.drag(view, tile, false, "normal");
                boolean manual = policy.endsWith("-ok") || policy.equals("racing-edit");
                int expected = policy.equals("racing-edit") ? 6 : manual ? 7 : original;
                boolean unreadable = policy.equals("throw-snapshot") || policy.equals("null-reply") || policy.equals("missing-value");
                check(strength == expected && result == (expected < 0 ? 4 : expected)
                        && adaptive == (manual ? 0 : 1) && (!unreadable || writes == 0),
                        "strength transaction " + policy);
                strengthPolicy = "";
            }
            for (String policy : new String[]{"other-edit", "write-then-throw", "reuse", "switch-user", "deny-restore"}) {
                reset();
                user = 10;
                strength = 4;
                strengthPolicy = policy;
                int before = logs;
                int result = ShoalColorDialogs.drag(view, tile, false, "normal");
                if (policy.equals("switch-user")) {
                    check(lastWriter == 10 && adaptive == 1 && strength == 4 && result == 7, "cleanup bound to original user");
                } else if (policy.equals("reuse")) {
                    check(writes == 2 && scheduled == 1 && adaptive == 0 && result == 7, "no restore to recycled account");
                } else if (policy.equals("deny-restore")) {
                    check(adaptive == 0 && result == 4 && logs >= before + 2, "visible double failure in logs");
                } else {
                    check(adaptive == 0 && result == strength && strength == (policy.equals("other-edit") ? 6 : 7),
                            "preserve new strength " + policy);
                }
                strengthPolicy = "";
            }
            for (String policy : new String[]{"normal", "concurrent", "put-switch", "put-return", "put-reuse", "put-edit",
                    "stored", "stored-throw", "service-edit", "switch", "launched-switch", "null", "throw"}) {
                for (boolean fallback : new boolean[]{false, true}) {
                    reset();
                    user = 10;
                    on = activeCalls = 0;
                    launchedFor = lastWriter = -1;
                    rejectServiceAsUser = fallback;
                    previewPolicy = policy.equals("throw") ? "" : policy;
                    servicePolicy = policy.equals("service-edit") ? "edit" : policy;
                    ShoalColorDialogs.previewStart(view, null, policy);
                    previewPolicy = servicePolicy = "";
                }
            }
            for (String policy : new String[]{"stored", "stored-throw", "put-switch"}) {
                reset();
                user = 10;
                on = activeCalls = 0;
                launchedFor = -1;
                previewPolicy = policy;
                ShoalColorDialogs.eyeComfortSetMode(view, null, 1);
                check(on == 1 && activeCalls == 1 && launchedFor == -1, "preserve explicit ON " + policy);
                previewPolicy = "";
            }
            for (String policy : new String[]{"reject-once", "ignore-once", "throw-once", "stored", "off",
                    "foreground", "reuse", "reject", "ignore", "throw", "unreadable", "already-off",
                    "stored-throw", "lost-read", "return-on-read"}) {
                reset();
                user = 10;
                previewPolicy = policy;
                unreadableActive = policy.equals("unreadable");
                if (policy.equals("already-off")) on = 0;
                lastWriter = -1;
                activeCalls = logs = 0;
                try {
                    ShoalColorDialogs.stopPreview(view, tile, "switch");
                    String label = "preview cleanup " + policy;
                    check(toggles == 0 && (lastWriter == -1 || lastWriter == 10), label + " identity");
                    if (policy.endsWith("-once"))
                        check(on == 0 && lastWriter == 10 && activeCalls == 2, label);
                    else if (policy.equals("reuse") || policy.equals("foreground"))
                        check(on == 1 && activeCalls == 1, label);
                    else if (policy.equals("return-on-read")) check(activeCalls == 0 && user == 10 && on == 1, label);
                    else if (policy.equals("lost-read")) check(activeCalls == 1 && logs > 0 && on == 1, label);
                    else if (policy.startsWith("stored") || policy.equals("off"))
                        check(on == 0 && activeCalls == 1, label);
                    else if (policy.equals("unreadable") || policy.equals("already-off"))
                        check(activeCalls == 0 && (!unreadableActive || logs > 0), label);
                    else check(on == 1 && logs > 0 && activeCalls == 2, label);
                } catch (SecurityException escaped) {
                    check(false, "preview cleanup escaped " + policy);
                }
                previewPolicy = "";
                unreadableActive = false;
            }
            for (boolean fallback : new boolean[]{false, true}) {
                reset();
                user = 10;
                activeCalls = logs = 0;
                rejectServiceAsUser = fallback;
                servicePolicy = "null";
                ShoalColorDialogs.stopPreview(view, null, "normal");
                check(on == 0 && activeCalls == 1 && logs > 0, "dismiss never restores preview on failed start");
                for (String policy : new String[]{"null", "throw", "reuse", "switch", "edit"}) {
                    for (int targetMode : new int[]{0, 1}) {
                        reset();
                        user = 10;
                        activeCalls = logs = 0;
                        launchedFor = -1;
                        rejectServiceAsUser = fallback;
                        servicePolicy = policy;
                        selection = 2;
                        on = 1 - targetMode;
                        ShoalColorDialogs.select(view, null, targetMode);
                        String label = "service " + policy + " target=" + targetMode + " fallback=" + fallback;
                        check(selection == 2 && launchedFor == -1 && logs > 0, label);
                        if (policy.equals("null") || policy.equals("throw"))
                            check(on == 1 - targetMode && activeCalls == 2, label + " rollback");
                        else check(activeCalls == 1, label + " do not overwrite");
                        servicePolicy = "";
                    }
                }
            }
            for (boolean fallback : new boolean[]{false, true}) {
                reset();
                user = 10;
                launchedFor = lastWriter = -1;
                rejectServiceAsUser = fallback;
                ShoalColorDialogs.eyeComfortSetMode(view, null, 0);
                check(launchedFor == 10 && lastWriter == 10 && on == 0, "secondary service fallback=" + fallback);
            }
            reset();
            user = 10;
            lockedForSecondaryOnly = locked = true;
            check(ShoalDialogs.gated(view, () -> { opened++; return true; }) && asks == 1 && opened == 0,
                    "check network lock on secondary");
            ShoalColorDialogs.eyeComfortSetMode(view, tile, 2);
            check(asks == 2 && writes == 0, "check eye lock on secondary");
            reset();
            user = 10;
            rejectActive = true;
            launchedFor = -1;
            ShoalColorDialogs.eyeComfortSetMode(view, null, 0);
            check(on == 1 && launchedFor == -1, "rejected on/off write starts no service");
            selection = 2;
            ShoalColorDialogs.select(view, null, 0);
            check(selection == 2, "rejected on/off write skips applied callback");
            rejectActive = false;
            // NameValueCache may return true even if SettingsProvider discarded the value.
            for (String policy : new String[]{"normal", "ignore", "unreadable", "switch"}) {
                for (int targetMode : new int[]{0, 1}) {
                    reset();
                    user = 10;
                    launchedFor = -1;
                    selection = 2;
                    on = 1 - targetMode;
                    ignoreActive = policy.equals("ignore");
                    unreadableActive = policy.equals("unreadable");
                    switchOnRead = policy.equals("switch");
                    ShoalColorDialogs.select(view, null, targetMode);
                    String label = "eye write " + policy + " target=" + targetMode;
                    if (policy.equals("normal"))
                        check(launchedFor == 10 && on == targetMode && selection == targetMode, label);
                    else check(launchedFor == -1 && selection == 2, label);
                    ignoreActive = unreadableActive = switchOnRead = false;
                }
            }
            for (String path : new String[]{"reject", "ignore", "throw", "null-service", "service-switch",
                    "switch-schedule", "external-schedule", "external-active", "ignore-schedule", "ok", "already-off"}) {
                reset();
                user = 10;
                appliedCount = 0;
                scheduled = path.equals("external-schedule") ? 0 : 1;
                on = path.equals("already-off") ? 0 : 1;
                modePolicy = path;
                previewPolicy = path;
                servicePolicy = path.equals("null-service") ? "null" : path.equals("service-switch") ? "switch" : "";
                ShoalColorDialogs.eyeComfortSetMode(view, null, 0,
                        ShoalDialogs.DialogUser.capture(view.getContext()), () -> appliedCount++);
                boolean ok = path.equals("ok") || path.equals("already-off") || path.endsWith("-schedule") && !path.equals("external-schedule");
                check(appliedCount == (ok ? 1 : 0), "ack Off " + path);
                if (ok) check(scheduled == 1 && on == 0, "Off completed " + path);
                else check(scheduled == 1 || (path.equals("switch-schedule") && on == 0),
                        "failed Off leaves schedule " + path);
                if (path.equals("external-active")) check(on == 1, "preserve later filter edit");
                modePolicy = previewPolicy = servicePolicy = "";
            }
            for (String path : new String[]{"new-active", "edited", "missing", "unknown"}) {
                reset();
                user = 10;
                appliedCount = 0;
                scheduled = path.equals("missing") ? -1 : 1;
                on = path.equals("new-active") ? 0 : 1;
                unreadableActive = path.equals("unknown");
                locked = true;
                ShoalColorDialogs.eyeComfortSetMode(view, null, 0,
                        ShoalDialogs.DialogUser.capture(view.getContext()), () -> appliedCount++);
                locked = false;
                if (path.equals("edited")) scheduled = 0;
                on = 1;
                resume();
                boolean ok = path.equals("missing");
                check(appliedCount == (ok ? 1 : 0) && on == (ok ? 0 : 1)
                        && scheduled == (ok ? -1 : path.equals("edited") ? 0 : 1), "pending Off " + path);
                unreadableActive = false;
            }

            for (String path : new String[]{"early", "late", "reuse", "adopt", "location-early", "location-late", "location-adopt"}) {
                reset();
                user = 10;
                on = scheduled = activeCalls = 0;
                launchedFor = -1;
                modePolicy = "delayed";
                ShoalColorDialogs.queuedPreview(view, tile, path);
                modePolicy = "";
            }
            for (String path : new String[]{"double", "refused", "off", "scheduled", "location", "stale"}) {
                reset();
                user = 10;
                on = scheduled = appliedCount = 0;
                modePolicy = path.equals("stale") ? "stale" : "delayed";
                tile.cached = 1;
                ShoalDialogs.DialogUser origin = ShoalDialogs.DialogUser.capture(view.getContext());
                Runnable ack = () -> appliedCount++;
                ShoalColorDialogs.eyeComfortSetMode(view, tile, 1, origin, ack);
                Runnable first = tileClick, reply = tileReply;
                tileClick = tileReply = null;
                int next = path.equals("off") ? 0 : path.equals("scheduled") ? 2 : 1;
                ShoalColorDialogs.eyeComfortSetMode(view, tile, next, origin, ack);
                check(toggles == 1 && appliedCount == 0, "single On queued " + path);
                boolean declined = path.equals("refused") || path.equals("location");
                if (!declined) first.run();
                if (reply != null) { reply.run(); reply.run(); }
                if (tileClick != null) tileClick.run();
                if (tileReply != null) tileReply.run();
                tileClick = tileReply = null;
                check(on == (declined || next == 0 ? 0 : 1) && scheduled == 0 && opened == (next == 2 ? 1 : 0)
                        && appliedCount == (declined || next == 2 ? 0 : 1), "On completion " + path);
                if (path.equals("refused")) {
                    ShoalColorDialogs.eyeComfortSetMode(view, tile, 1, origin, ack);
                    if (tileClick != null) tileClick.run();
                    if (tileReply != null) tileReply.run();
                    check(on == 1 && appliedCount == 1 && toggles == 2, "retry On after refusal");
                    tileClick = tileReply = null;
                }
                modePolicy = "";
            }
            for (String path : new String[]{"double", "retry", "new-on", "new-scheduled", "off-on-off", "new-on-direct", "new-on-edit", "new-on-stale", "stale-off"}) {
                reset();
                user = 10;
                scheduled = on = 1;
                appliedCount = 0;
                modePolicy = path.contains("stale") ? "stale" : "delayed";
                tile.cached = path.equals("stale-off") ? 0 : 1;
                Runnable ack = () -> appliedCount++;
                ShoalColorDialogs.eyeComfortSetMode(view, tile, 0,
                        ShoalDialogs.DialogUser.capture(view.getContext()), ack);
                Runnable firstClick = tileClick, firstReply = tileReply;
                tileClick = tileReply = null;
                if (path.equals("off-on-off")) ShoalColorDialogs.eyeComfortSetMode(view, tile, 1);
                int latest = path.startsWith("new-on") ? 1 : path.equals("new-scheduled") ? 2 : 0;
                if (path.equals("new-on-edit")) scheduled = 0;
                ShoalColorDialogs.eyeComfortSetMode(view, path.equals("new-on-direct") ? null : tile, latest,
                        ShoalDialogs.DialogUser.capture(view.getContext()), ack);
                check(toggles == 1, "single queued click " + path);
                if (!path.equals("retry")) firstClick.run();
                if (path.equals("new-on-edit")) scheduled = 1;
                if (firstReply != null) { firstReply.run(); firstReply.run(); }
                if (path.equals("retry")) {
                    check(scheduled == 1 && on == 1 && appliedCount == 0, "queued refusal");
                    ShoalColorDialogs.eyeComfortSetMode(view, tile, 0,
                            ShoalDialogs.DialogUser.capture(view.getContext()), ack);
                    check(toggles == 2, "retry after queue drained");
                }
                if (tileClick != null) tileClick.run();
                if (tileReply != null) tileReply.run();
                if (path.equals("new-on-edit"))
                    check(on == 0 && scheduled == 1 && appliedCount == 0, "queued On preserves independent edit");
                else check(on == (latest == 1 ? 1 : 0) && scheduled == 1 && opened == (latest == 2 ? 1 : 0)
                        && appliedCount == (latest == 2 ? 0 : 1), path + " filter=" + on + " scheduled=" + scheduled + " applied=" + appliedCount);
                tileClick = tileReply = null;
                modePolicy = "";
            }
            for (String path : new String[]{"refused", "delayed", "switch", "reuse", "policy", "new-schedule"}) {
                reset();
                scheduled = 1;
                user = 10;
                appliedCount = 0;
                modePolicy = path.equals("refused") ? "refused" : "delayed";
                ShoalColorDialogs.eyeComfortSetMode(view, tile, 0,
                        ShoalDialogs.DialogUser.capture(view.getContext()), () -> appliedCount++);
                check(scheduled == 1 && appliedCount == 0, "no early tile commit " + path);
                if (tileClick != null) {
                    tileClick.run();
                    tileClick = null;
                    if (path.equals("switch")) user++;
                    if (path.equals("reuse")) generation++;
                    if (path.equals("policy")) denied = true;
                    if (path.equals("new-schedule")) ShoalColorDialogs.eyeComfortSetMode(view, tile, 2);
                    if (tileReply != null) { tileReply.run(); tileReply.run(); }
                    tileReply = null;
                    boolean ok = path.equals("delayed");
                    check(scheduled == 1 && appliedCount == (ok ? 1 : 0), "tile completion " + path);
                }
                modePolicy = "";
            }
            for (String action : new String[]{"normal", "reject", "throw", "ignore", "switch", "replace"}) {
                for (boolean enable : new boolean[]{true, false}) {
                    reset();
                    user = 10;
                    keepValue = enable ? 0 : 1;
                    keepCalls = 0;
                    lastWriter = -1;
                    keepPolicy = action;
                    boolean shown = ShoalColorDialogs.keep(view, enable);
                    String label = "keep " + action + " enable=" + enable;
                    if (action.equals("normal")) check(shown == enable && keepCalls == 1 && lastWriter == 10, label);
                    else if (action.equals("reject") || action.equals("throw") || action.equals("ignore"))
                        check(shown != enable && keepCalls == 1, label);
                    else check(keepCalls == 0, label);
                }
            }
            for (String action : new String[]{"ok","throwTarget","denyTarget","throwFlag","denyFlag","ignoreFlag",
                    "throwRead","lateEvent","lateTimeout","lateSwitch","lateReuse","lateExpired","lateDismiss"}) {
                for (boolean enable : new boolean[]{true,false}) {
                    reset();
                    user = 10;
                    shortcutPolicy = action;
                    shortcutCalls = markerCalls = logs = 0;
                    target = marker = -1;
                    expectedEnable = enable;
                    savedShortcut = !enable;
                    timeout = null;
                    ShoalColorDialogs.testShortcut(view, enable, action);
                }
            }
            shortcutPolicy = "ok";
            rejectContext = true;
            try {
                shortcut(10, 10, true, -1, "missing context");
            } catch (ReflectiveOperationException e) {
                check(target == -1 && marker == -1, "context denied");
            }
            System.err.println("Dialog users " + checks + " checks, " + failed + " failures");
            if (failed > 0) System.exit(1);
        }
    }
    static class InternetTest {
        public static void main(String[] args) {
            expectInternet("owner", true, true);
            access.admin = false;
            expectInternet("non-admin", false, true);
            access.blockWifi = true;
            expectInternet("secondary with Wi-Fi restriction", false, false);
            access.admin = true;
            expectInternet("admin with Wi-Fi restriction", true, false);
            access.blockWifi = false;
            access.blockMobile = true;
            manager.rejectAnimation = true;
            expectInternet("mobile restriction after animation failure", false, true);
            manager.rejectAnimation = false;
            access.blockMobile = false;
            access.wifiManager = false;
            expectInternet("Wi-Fi service absent", true, false);
            access.wifiManager = true;
            access.failMobile = true;
            expectInternet("mobile check failed", false, true);
            access.failMobile = false;
            access.failWifi = true;
            expectInternet("Wi-Fi check failed", true, false);
            access.failWifi = false;
            expectInternet("back to owner", true, true);
            access = null;
            expectInternet("controller absent", false, false);
            manager = null;
            check(!ShoalDialogs.internet(new View()), "dialog manager absent");
            System.err.println("Internet dialog " + checks + " checks, " + failed + " failures");
            if (failed > 0) System.exit(1);
        }
    }
    static class ShoalDialogs {
        static final String EYE_COMFORT = "BlueLightFilter";
        static Object dependency(String key) { return failCheck ? null : new Knox(); }
        static boolean lockFunctions() { return lockFunctions; }
        DIALOGS
    }
    static class ShoalColorDialogs {
        static final String EC_SCHEDULED = "schedule", EC_ADAPTIVE = "adaptive";
        static final String EC_TYPE = "type";
        static void start(QSTile tile, Intent intent) { opened++; lastWriter = user; }
        ACTUAL_EYE_MODE
        static int concurrentReads;
        static boolean eyeComfortOn(ContentResolver cr) {
            if (previewPolicy.equals("concurrent") && ++concurrentReads == 2) on = 1;
            return on != 0;
        }
        static final String EC_PACKAGE = "ec", EC_SERVICE = "service";
        COLORS
        static boolean showNightLight(View v, QSTile tile) { opened++; return true; }
        static boolean staleSelection;
        static final String EC_ON = "active";
        static final String EC_OPACITY = "opacity", RBC_ON = "dim on", RBC_LEVEL = "dim intensity";
        static final String RBC_PERSIST = "keep";
        static int sys(ContentResolver cr, String key, int fallback) {
            if (EC_TYPE.equals(key)) return scheduleType;
            if (EC_SCHEDULED.equals(key)) return scheduled;
            if ("adaptive".equals(key) && strengthPolicy.equals("no-mode") && editReads++ == 0) return fallback;
            if ("opacity".equals(key) && strengthPolicy.equals("no-strength") && editReads++ == 0) return fallback;
            if ("opacity".equals(key) && strengthPolicy.equals("no-reread") && editReads++ == 1) return fallback;
            if (EC_ADAPTIVE.equals(key)) {
                if (adaptive == 0 && strengthPolicy.equals("lost-readback")) {
                    strengthPolicy = "";
                    return fallback;
                }
                return adaptive;
            }
            if (EC_OPACITY.equals(key)) { strengthReads++; return strength < 0 ? fallback : strength; }
            if (!EC_ON.equals(key)) throw new AssertionError(key);
            if (switchOnRead) Probe.user++;
            if (previewPolicy.equals("return-on-read") || (previewPolicy.equals("put-return") && activeCalls == 1))
                Probe.user = cr.owner;
            return unreadableActive ? fallback : on;
        }
        static int sec(ContentResolver cr, String key, int fallback) {
            if ("accessibility_shortcut_dialog_shown".equals(key)) return marker == cr.owner ? 1 : 0;
            if (RBC_LEVEL.equals(key)) { strengthReads++; return strength; }
            return RBC_PERSIST.equals(key) ? keepValue : on;
        }
        static void testShortcut(View from, boolean enable, String action) throws Exception {
            OPEN_EXTRA
            ContentResolver cr = scoped.getContentResolver();
            boolean[] syncing = {false};
            Button button = new Button();
            button.checked = !enable;
            SHORTCUT_SETUP
            button.setChecked(enable);
            String label = action + " enable=" + enable;
            boolean denied = action.equals("throwTarget") || action.equals("denyTarget") || action.equals("throwRead");
            boolean late = action.startsWith("late");
            check(button.checked == (denied || late ? !enable : enable), "immediate " + label);
            if (late || denied) check(markerCalls == 0, "no premature marker " + label);
            if (action.equals("lateDismiss")) button.attached = false;
            if (action.equals("lateSwitch")) Probe.user = 0;
            if (action.equals("lateReuse")) generation++;
            if (late && !action.equals("lateExpired")) savedShortcut = enable;
            if (action.equals("lateEvent")) {
                SHORTCUT_SYNC
                check(button.checked == enable && markerCalls == (enable ? 1 : 0), "observer " + label);
            }
            if (timeout != null) timeout.run();
            if (action.equals("lateExpired")) {
                savedShortcut = enable;
                SHORTCUT_SYNC
            }
            boolean stale = action.equals("lateSwitch") || action.equals("lateReuse");
            boolean confirm = enable && !denied && !stale && !action.equals("lateExpired");
            boolean flagFailure = action.endsWith("Flag");
            check(shortcutCalls == 1 && target == 10, "one request " + label);
            check(markerCalls == (confirm ? 1 : 0) && marker == (confirm && !flagFailure ? 10 : -1), "marker " + label);
            check(button.checked == (denied || stale || !button.attached ? !enable : enable), "final " + label);
            if ((flagFailure && enable) || denied) check(logs > 0, "diagnostic " + label);
            if (action.equals("ok")) check(logs == 0, "clean " + label);
            check(timeout == null, "cleanup " + label);
        }
        static boolean keep(View from, boolean enable) throws Exception {
            OPEN_EXTRA
            ContentResolver cr = scoped.getContentResolver();
            boolean[] syncing = {false};
            Button button = new Button();
            button.checked = !enable;
            button.listener = KEEP_CALLBACK;
            if (keepPolicy.equals("switch")) Probe.user++;
            if (keepPolicy.equals("replace")) generation++;
            button.setChecked(enable);
            return button.checked;
        }
        static int drag(View from, QSTile tile, boolean extra, String action) throws Exception {
            ShoalDialogKit.PillSlider slider = new ShoalDialogKit.PillSlider();
            if (extra) {
                OPEN_EXTRA
                ContentResolver cr = scoped.getContentResolver();
                EXTRA_DRAG
            } else {
                OPEN_EYE
                ContentResolver cr = scoped.getContentResolver();
                boolean[] preview = {false};
            concurrentReads = 0;
                EYE_DRAG
            }
            if (action.equals("switch")) Probe.user++;
            if (action.equals("replace")) generation++;
            slider.listener.started();
            // The track renders the requested value before calling changed(). CANCEL
            // calls finished() while dragging is still true. Accessibility does not drag.
            slider.dragging = action.equals("cancel");
            slider.displayed = 7;
            slider.listener.changed(7);
            readsBeforeFinish = strengthReads;
            slider.listener.finished(7);
            slider.dragging = false;
            if (action.equals("late-switch")) Probe.user++;
            if (action.equals("late-replace")) generation++;
            if (action.equals("detach")) slider.attached = false;
            if (slider.queued != null) slider.queued.run();
            return slider.displayed;
        }
        static void queuedPreview(View from, QSTile tile, String path) {
            OPEN_EYE
            ContentResolver cr = scoped.getContentResolver();
            ShoalDialogKit.PillSlider slider = new ShoalDialogKit.PillSlider();
            boolean[] preview = {false};
            EYE_DRAG
            PREVIEW_STOP
            slider.listener.started();
            Runnable click = tileClick, reply = tileReply;
            tileClick = tileReply = null;
            boolean prompt = path.startsWith("location");
            if (path.equals("early") || path.equals("reuse") || path.equals("location-early")) stop.run();
            if (path.equals("adopt") || path.equals("location-adopt")) {
                eyeComfortSetMode(from, tile, 1, user, () -> preview[0] = false);
                if (!prompt) stop.run();
            }
            if (!prompt) click.run();
            if (path.equals("reuse")) generation++;
            if (reply != null) { reply.run(); reply.run(); }
            if (prompt) {
                check(on == 0 && activeCalls == 0, "no bypass before location approval " + path);
                on = 1; // explicit approval or a later independent On
            }
            stop.run();
            if (tileClick != null) tileClick.run();
            if (tileReply != null) tileReply.run();
            boolean off = path.equals("early") || path.equals("late");
            check(on == (off ? 0 : 1), "worker preview " + path + " on=" + on);
            if (path.equals("early")) check(launchedFor == 10 && activeCalls == 1, "early cleanup scope");
            if (prompt || path.equals("adopt") || path.equals("reuse"))
                check(activeCalls == 0 && toggles == 1, "preview never takes later edit " + path);
            tileClick = tileReply = null;
        }
        static void previewStart(View from, QSTile tile, String policy) throws Exception {
            OPEN_EYE
            ContentResolver cr = scoped.getContentResolver();
            ShoalDialogKit.PillSlider slider = new ShoalDialogKit.PillSlider();
            boolean[] preview = {false};
            concurrentReads = 0;
            EYE_DRAG
            PREVIEW_STOP
            slider.listener.started();
            String label = "preview start " + policy;
            boolean ok = policy.equals("normal");
            check(preview[0] == ok, label + " ownership");
            boolean concurrent = policy.equals("concurrent");
            boolean changedOwner = concurrent || policy.equals("put-reuse") || policy.equals("put-return");
            boolean changedValue = policy.equals("put-edit") || policy.equals("service-edit");
            check(on == (ok || changedOwner ? 1 : 0), label + " persisted");
            check(activeCalls == (concurrent ? 0 : ok || changedOwner || changedValue ? 1 : 2), label + " writes");
            check(launchedFor == (ok || policy.equals("launched-switch") ? 10 : -1), label + " service");
            if (!ok) {
                // A failed preview must never claim a later deliberate ON when the dialog dismisses.
                Probe.user = 10;
                on = 1;
            }
            int before = activeCalls;
            stop.run();
            check(on == (ok ? 0 : 1) && activeCalls == before + (ok ? 1 : 0), label + " dismissal");
            check(toggles == 0 && (lastWriter == -1 || lastWriter == 10), label + " original account");
        }
        static void stopPreview(View from, QSTile tile, String action) throws Exception {
            boolean[] preview = {true};
            OPEN_EYE
            ContentResolver cr = scoped.getContentResolver();
            PREVIEW_STOP
            if (action.equals("switch")) Probe.user++;
            if (action.equals("replace")) generation++;
            stop.run();
        }
        static void select(View from, QSTile tile, int target) {
            OPEN_EYE
            Modes modes = new Modes();
            boolean[] preview = {false};
            Runnable sync = () -> modes.setSelected(eyeComfortMode(from.getContext().getContentResolver()));
            SELECTION
            if (staleSelection) Probe.user++;
            modes.onSelect.select(target);
        }
    }
    static void check(boolean ok, String name) {
        checks++;
        if (!ok) { System.out.println("FAIL " + name); failed++; }
    }
    static void reset() {
        locked = denied = noService = failCheck = false;
        lockFunctions = true;
        user = asks = writes = scheduled = toggles = opened = scheduleType = 0;
        selection = 1;
        noStarter = rejectWrite = lockedForSecondaryOnly = rejectServiceAsUser = false;
        adaptive = on = 1;
        pending = null;
    }
    static void resume() { if (pending != null) pending.run(); }
    public static void main(String[] args) {
        // The BLF service may read the owner long after SystemUI gets the
        // provider reply. Quick 21/22 and Settings 24/25 require scheduled.
        for (int type = 0; type <= 2; type++) for (int master : new int[]{0,1}) {
            reset();
            scheduleType = type;
            on = master;
            adaptive = 0;
            scheduled = 1;
            check(ShoalColorDialogs.eyeComfortMode(new View().getContext().getContentResolver())
                    == (master == 0 ? 0 : type == 0 ? 1 : 2), "indicator type=" + type + " master=" + master);
            ShoalColorDialogs.eyeComfortSetMode(new View(), null, 1-master);
            check(on == 1-master && scheduled == 1 && adaptive == 0 && writes == 0,
                    "delayed service must retain custom owner type=" + type + " from=" + master);
        }
        reset();

        View v = new View();
        for (String gate : new String[]{"theme/minimal", "power", "updating", "Knox", "unavailable", "admin", "unknown"}) {
            reset();
            QSTile tile = new QSTile();
            tile.canChange = !gate.equals("theme/minimal");
            tile.power = gate.equals("power");
            tile.mIsNeedToBlockOnClick = gate.equals("updating");
            denied = gate.equals("Knox");
            if (gate.equals("unavailable")) tile.state.state = 0;
            tile.state.disabledByPolicy = gate.equals("admin");
            failCheck = gate.equals("unknown");
            v.context.ui = new UiModeManager();
            boolean handled = ShoalDialogs.cycleTap(v, tile);
            check(!handled && v.context.ui.changes == 0, "pass to stock " + gate);
        }
        reset();
        QSTile tile = new QSTile();
        v.context.ui.now = 3;
        for (int target : new int[]{1, 2, 3}) {
            check(ShoalDialogs.cycleTap(v, tile) && v.context.ui.now == target, "custom night cycle " + target);
        }
        tile.spec = "BlueLightFilter";
        for (int mode : new int[]{0, 1, 2}) {
            for (String route : new String[]{"tile", "pill no tile", "dialog"}) {
                reset();
                locked = true;
                if (route.equals("tile")) {
                    scheduled = mode == 0 ? 1 : 0;
                    on = mode == 1 ? 0 : 1;
                    ShoalDialogs.cycleTap(v, tile);
                } else if (route.equals("dialog")) ShoalColorDialogs.select(v, tile, mode);
                else ShoalColorDialogs.eyeComfortSetMode(v, null, mode);
                check(writes == 0 && toggles == 0 && asks == 1, route + " locked " + mode);
                locked = false;
                resume();
                boolean tap = route.equals("tile");
                check(scheduled == (tap && mode == 0 ? 1 : 0) && adaptive == 1 && writes == 0
                        && (mode == 2 ? (tap ? on == 0 : opened == 1) : on == mode), route + " unlocked " + mode);
            }
        }
        for (String status : new String[]{"cancel", "relocked", "switch", "policy", "unknown"}) {
            reset();
            locked = true;
            ShoalColorDialogs.eyeComfortSetMode(v, tile, 2);
            locked = status.equals("relocked");
            denied = status.equals("policy");
            failCheck = status.equals("unknown");
            if (status.equals("switch")) user++;
            if (!status.equals("cancel")) resume();
            check(writes == 0 && toggles == 0, status);
        }
        reset();
        locked = true;
        ShoalColorDialogs.nightLight(v, null);
        check(opened == 0 && asks == 1, "long press waits");
        locked = false;
        resume();
        check(opened == 1, "long press opens on unlock");
        reset();
        locked = true;
        ShoalColorDialogs.select(v, tile, 2);
        check(selection == 1 && writes == 0, "selection unchanged until unlock");
        locked = false;
        resume();
        check(selection == 1 && opened == 1, "schedule opens Settings without changing mode");
        reset();
        rejectWrite = true;
        ShoalColorDialogs.select(v, tile, 2);
        check(selection == 1 && writes == 0 && toggles == 0, "write denied");
        reset();
        noStarter = locked = true;
        ShoalColorDialogs.eyeComfortSetMode(v, null, 2);
        check(writes == 0 && pending == null, "missing starter");
        reset();
        noService = true;
        ShoalColorDialogs.eyeComfortSetMode(v, null, 2);
        check(writes == 0, "missing lock service");
        reset();
        denied = true;
        ShoalColorDialogs.eyeComfortSetMode(v, null, 2);
        check(writes == 0, "Knox with no tile");
        reset();
        locked = true;
        lockFunctions = false;
        ShoalColorDialogs.eyeComfortSetMode(v, tile, 2);
        check(writes == 0 && opened == 1 && asks == 0, "lock functions disabled");
        reset();
        ShoalColorDialogs.eyeComfortSetMode(v, tile, 2);
        check(writes == 0 && opened == 1 && asks == 0, "unlocked");
        System.out.println(checks + " checks, " + failed + " failures");
        if (failed > 0) System.exit(1);
    }
}
"""
step = span(steps, "static final int MODE_OFF", "static int nextNightMode")
step += span(steps, "static int nextNightMode", "\n    }") + "\n    }"
step += span(steps, "static int dimPercent", "static int dimLevel")
step += span(steps, "static int dimLevel", "\n    }") + "\n    }"
logic = span(dialogs, "private static final int NIGHT_AUTO", "/** One UI's lock rule")
logic = logic.replace("android.app.UiModeManager", "UiModeManager").replace("android.app.ActivityManager", "ActivityManager")
logic += span(dialogs, "private static boolean gated(", "/** SettingsHelper.isLockFunctionsEnabled")
internet = span(dialogs, "private static boolean internet(View v)", "/** The AOSP Modes dialog")
logic += internet.replace('Class.forName("com.android.systemui.qs.tiles.dialog.InternetDialogManager")',
                          'InternetDialogManager.class')
probe = probe.replace("ACTUAL_EYE_MODE",span(colors, "static int eyeComfortMode(", "\n    }") + "\n    }")
mode = span(colors, "static boolean eyeComfortSet(" if "static boolean eyeComfortSet(" in colors else "static void eyeComfortSet(", "private static SystemUIDialog newDialog")
mode = mode.replace("android.app.ActivityManager", "ActivityManager")
# Substitute just the dialog drawing code, retaining any production opening guard.
if "private static boolean showNightLight" in colors:
    mode += span(colors, "static boolean nightLight(", "private static boolean showNightLight(")
else:
    mode += "static boolean nightLight(View v, QSTile t) { return showNightLight(v,t); }"
selection = span(colors, "modes.onSelect = ", "slider.listener =")
mode += span(colors, "static final String RBC_COMPONENT", ";") + ";\n"
mode += span(colors, "static final String SHORTCUT_TARGETS", ";") + ";\n"
mode += colors[colors.index("/** Whether the hardware"):colors.rindex("}")].replace("CompoundButton", "Button")
extra = colors[colors.index("static boolean extraDim("):]
probe = probe.replace("EXTRA_DRAG", span(extra, "slider.listener =", "Runnable sync ="))
probe = probe.replace("EYE_DRAG", span(colors, "slider.listener =", "// the preview ends"))
keep = span(extra, "Switch keep =", "String shortcutLabel")
probe = probe.replace("KEEP_CALLBACK", keep[keep.index("(b, on) ->"):keep.rindex(");")])
identity = "class DialogUser" in dialogs
if identity:
    assert "Context scoped = user.context;" in colors and "ContentResolver cr = scoped.getContentResolver();" in colors
    assert "follow(d, cr, sync, null," in colors
    probe = probe.replace("OPEN_CONTEXT", "ShoalDialogs.DialogUser bound = ShoalDialogs.DialogUser.capture(c);")
    if "class VolumeShortcut" in colors:
        assert "volume::change" in colors and "volume.sync(shortcut);" in colors
        probe = probe.replace("SHORTCUT_SETUP", "VolumeShortcut volume = new VolumeShortcut(user, syncing); button.listener = volume::change;")
        probe = probe.replace("SHORTCUT_SYNC", "volume.sync(button);")
        probe = probe.replace("CALL_SHORTCUT", "if (bound != null) new ShoalColorDialogs.VolumeShortcut(bound, new boolean[1]).change(new Button(), enable);")
    else:
        old = span(extra, "Switch shortcut =", "onOff.setContentDescription")
        probe = probe.replace("SHORTCUT_SETUP", "button.listener = " + old[old.index("(b, on) ->"):old.rindex(");")] + ";")
        probe = probe.replace("SHORTCUT_SYNC", "syncing[0] = true; button.setChecked(volumeShortcut(cr)); syncing[0] = false;")
        probe = probe.replace("CALL_SHORTCUT", "if (bound != null) ShoalColorDialogs.setVolumeShortcut(bound.context, enable, bound);")
    probe = probe.replace("showNightLight(View v, QSTile tile)", "showNightLight(View v, QSTile tile, ShoalDialogs.DialogUser bound)")
    probe = probe.replace("OPEN_EXTRA", "OPEN_EYE")
    probe = probe.replace("OPEN_EYE", "ShoalDialogs.DialogUser user = ShoalDialogs.DialogUser.capture(from.getContext()); Context scoped = user.context;")
elif "setVolumeShortcut(dc, on)" in colors:
    probe = probe.replace("OPEN_EXTRA", "Context scoped = from.getContext();")
    probe = probe.replace("OPEN_CONTEXT", "").replace("CALL_SHORTCUT", "ShoalColorDialogs.setVolumeShortcut(c, enable);")
else:
    assert "Context scoped = userContext(c, user);" in colors and "ContentResolver cr = scoped.getContentResolver();" in colors
    assert "setVolumeShortcut(scoped, on, user)" in colors and "follow(d, cr, sync, null," in colors
    probe = probe.replace("OPEN_EXTRA", "int user = Probe.user; Context scoped = userContext(from.getContext(), user);")
    probe = probe.replace("OPEN_CONTEXT", "c = ShoalColorDialogs.userContext(c, opening);")
    probe = probe.replace("CALL_SHORTCUT", "ShoalColorDialogs.setVolumeShortcut(c, enable, opening);")
preview = span(colors, "Runnable stop = () ->", "follow(d,")
probe = probe.replace("PREVIEW_STOP", preview).replace("OPEN_EYE", "Context scoped = from.getContext();")
probe = probe.replace("SELECTION", selection)
probe = probe.replace("STEPS", step).replace("DIALOGS", logic).replace("COLORS", mode)
with tempfile.TemporaryDirectory() as tmp:
    path = pathlib.Path(tmp) / "Probe.java"
    path.write_text(probe)
    subprocess.run(["javac", "-d", tmp, str(path)], check=True)
    subprocess.run(["java", "-cp", tmp, "Probe"], check=True)
    subprocess.run(["java", "-cp", tmp, "Probe$InternetTest"], check=True)
    subprocess.run(["java", "-cp", tmp, "Probe$UserTest"], check=True)
    # First run had no hidden framework class. A distinct sentinel proves reflection wins when available.
    constant = pathlib.Path(tmp) / "ShortcutConstants.java"
    constant.write_text("package com.android.internal.accessibility.common; public class ShortcutConstants {"
                        " public static class UserShortcutType { public static final int HARDWARE = 64; } }")
    subprocess.run(["javac", "-d", tmp, str(constant)], check=True)
    subprocess.run(["java", "-DexpectedHardware=64", "-cp", tmp, "Probe$UserTest"], check=True)
