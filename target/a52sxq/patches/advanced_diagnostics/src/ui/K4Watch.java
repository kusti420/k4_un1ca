package com.android.systemui.k4;

import android.app.AppOpsManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Configuration;
import android.database.ContentObserver;
import android.hardware.display.DisplayManager;
import android.media.AudioManager;
import android.media.AudioPlaybackConfiguration;
import android.net.wifi.WifiManager;
import android.os.Handler;
import android.os.SystemClock;
import android.view.Display;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SemSystemProperties;
import android.provider.Settings;
import android.telecom.TelecomManager;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;

/** Opt-in, passive. All callbacks and lifecycle operations run on main. Values
 * are relative to the first readable sample in this session. A change does
 * not identify the writer or imply a failure. Never emit source strings. */
public final class K4Watch {
    private static final String UNKNOWN = "unknown";
    private static final String SWITCH = "android.intent.action.USER_SWITCHED";
    private static final String HOTSPOT = "android.net.wifi.WIFI_AP_STATE_CHANGED";
    private static final String[] PACKAGES = {
        "com.sec.android.app.camera", "com.samsung.android.lool",
        "com.samsung.android.photoremasterservice"
    };
    private static final String[] APK = {
        "SamsungCamera", "SmartManager_v5", "PhotoRemasterService"
    };
    private static final String FONT = Settings.System.FONT_SCALE;
    private static final String ROTATE = Settings.System.ACCELEROMETER_ROTATION;
    private static final String PEAK = "peak_refresh_rate";
    // Samsung's Touch sensitivity switch, which puts the touch controller in glove mode.
    private static final String TOUCH = "auto_adjust_touch";

    private final Context context;
    private final K4Network.Sink sink;
    private Session current;

    public K4Watch(Context context, K4Network.Sink sink) {
        this.context = context;
        this.sink = sink;
    }

    public void start() {
        if (current != null) return;
        current = new Session();
        current.open();
    }

    public void stop() {
        Session previous = current;
        current = null;
        if (previous != null) previous.close();
    }

    static final class State {
        private final HashMap<String,String> baseline = new HashMap<>();
        private final HashMap<Integer,HashSet<String>> cameras = new HashMap<>();
        int off;
        void count() {
            if (off < Integer.MAX_VALUE) off++;
        }
        String relative(String key, String sample) {
            if (sample == null || sample.isEmpty()) return UNKNOWN;
            String first = baseline.putIfAbsent(key, sample);
            return first == null || first.equals(sample) ? "same" : "changed";
        }
        String camera(int uid, String pkg, boolean active) {
            // Different packages can share a UID. Keep only active pairs in RAM.
            if (uid < 0 || pkg == null || pkg.isEmpty()) {
                cameras.clear();
                return UNKNOWN;
            }
            if (active) cameras.computeIfAbsent(uid, k -> new HashSet<>()).add(pkg);
            else {
                HashSet<String> packages = cameras.get(uid);
                if (packages == null || !packages.remove(pkg))
                    return cameras.isEmpty() ? UNKNOWN : "active";
                if (packages.isEmpty()) cameras.remove(uid);
            }
            // Registration supplies edges only. A balanced pair does not prove
            // that a different camera was not already running.
            return cameras.isEmpty() ? "observed_end" : "active";
        }
        static String abyss(String raw) {
            if ("off".equals(raw)) return "idle";
            if ("entering".equals(raw) || "active".equals(raw) ||
                "leaving".equals(raw)) return "active";
            return UNKNOWN;
        }
        static String hotspot(int raw) {
            return raw == 13 ? "active" : raw == 11 ? "idle" : UNKNOWN;
        }
        static String pinned(int i, String source, long version) {
            if (source == null || source.isEmpty()) return UNKNOWN;
            String name = APK[i];
            if (!source.equals("/system/priv-app/" + name + "/" + name + ".apk"))
                return "bad";
            return i == 1 && version != 1999900000L ? "bad" : "good";
        }
    }

    private interface Read { String get() throws Exception; }

    private final class Session extends BroadcastReceiver {
        final State state = new State();
        final HashMap<String,String> last = new HashMap<>();
        final ArrayList<Runnable> cleanup = new ArrayList<>();
        boolean interactive;
        boolean failed;
        boolean switched;
        // The resolver remains the recording owner's. Never follow another account
        // or infer the caller of a device-wide callback from the foreground user.
        void foreground() {
            if (switched) {
                send("user_switch", "changed");
                switched = false;
            }
            String owner = UNKNOWN;
            try {
                owner = context.getSystemService(android.os.UserManager.class)
                        .isUserForeground() ? "on" : "off";
            } catch (RuntimeException | LinkageError unavailable) {
                // A failed observation is a gap, never evidence of another user.
            }
            send("owner_foreground", owner);
        }

        String otherCamera(int changedUid, boolean active) {
            try {
                android.os.UserHandle owner = android.os.Process.myUserHandle();
                for (int uid : state.cameras.keySet()) {
                    if (uid < 0) return UNKNOWN;
                    if (!owner.equals(android.os.UserHandle.getUserHandleForUid(uid))) return "active";
                }
                if (!active && "active".equals(last.get("camera_other"))
                        && !owner.equals(android.os.UserHandle.getUserHandleForUid(changedUid)))
                    return "observed_end";
                return UNKNOWN;
            } catch (RuntimeException | LinkageError unavailable) {
                return UNKNOWN;
            }
        }
        long offElapsed = -1, offUptime;
        final Handler main = new Handler(Looper.getMainLooper());
        final Runnable confirmDisplay = () -> {
            if (current != this || !interactive) return;
            try {
                if (context.getSystemService(PowerManager.class).isInteractive()) display(true);
            } catch (RuntimeException | LinkageError unavailable) { send("display",UNKNOWN); }
        };

        // Default display power state only. An ON panel does not prove a rendered frame.
        void display(boolean confirm) {
            try {
                Display panel = context.getSystemService(DisplayManager.class)
                        .getDisplay(Display.DEFAULT_DISPLAY);
                int power = panel == null ? Display.STATE_UNKNOWN : panel.getState();
                if (power == Display.STATE_ON) send("display","on");
                else if (power == Display.STATE_OFF) {
                    send("display",confirm ? "bad" : "off");
                    if (!confirm && !main.postDelayed(confirmDisplay,2000)) send("display",UNKNOWN);
                } else send("display",UNKNOWN);
            } catch (RuntimeException | LinkageError unavailable) { send("display",UNKNOWN); }
        }

        // Why little sleep would say nothing about a fault. This is the one owner of
        // the standby verdict: sampled at both edges, extended by events in between.
        private final String[] reasons = {"charging","hotspot","call","audio"};
        private int awake;
        private boolean blind, deaf;

        void reason(int i) { if (offElapsed >= 0) awake |= 1 << i; }

        int accessPoint() {
            try {
                return (Integer) WifiManager.class.getMethod("getWifiApState")
                        .invoke(context.getSystemService(WifiManager.class));
            } catch (Exception | LinkageError e) { return -1; }
        }

        // 11 is disabled; 10, 12 and 13 had the access point up.
        void accessPoint(int raw) {
            if (raw == 10 || raw == 12 || raw == 13) reason(1);
            else if (raw != 11) blind = true;
        }

        void look() {
            try {
                int plugged = context.registerReceiver(null,
                        new IntentFilter(Intent.ACTION_BATTERY_CHANGED)).getIntExtra("plugged",-1);
                if (plugged > 0) reason(0);
                else if (plugged < 0) blind = true;
            } catch (RuntimeException | LinkageError e) { blind = true; }
            accessPoint(accessPoint());
            try {
                AudioManager audio = context.getSystemService(AudioManager.class);
                int mode = audio.getMode();
                if (mode > 0) reason(2);
                else if (mode < 0) blind = true;
                if (audio.isMusicActive()) reason(3);
            } catch (RuntimeException | LinkageError e) { blind = true; }
        }

        // Callbacks only. They arrive when audio changes and schedule nothing.
        void listen() {
            try {
                AudioManager audio = context.getSystemService(AudioManager.class);
                AudioManager.OnModeChangedListener calls = mode -> {
                    if (current == this && mode > 0) reason(2);
                };
                audio.addOnModeChangedListener(context.getMainExecutor(),calls);
                cleanup.add(() -> audio.removeOnModeChangedListener(calls));
                AudioManager.AudioPlaybackCallback playback = new AudioManager.AudioPlaybackCallback() {
                    @Override public void onPlaybackConfigChanged(List<AudioPlaybackConfiguration> list) {
                        if (current == Session.this && audio.isMusicActive()) reason(3);
                    }
                };
                audio.registerAudioPlaybackCallback(playback,main);
                cleanup.add(() -> audio.unregisterAudioPlaybackCallback(playback));
            } catch (RuntimeException | LinkageError e) {
                // An unobserved interval can never be called bad.
                deaf = true;
                android.util.Log.w("K4Watch", "Audio observer unavailable");
            }
        }

        // Difference of monotonic clocks between the two callbacks. Not a wake
        // request timestamp or attribution to any particular suspend blocker.
        void interval(long nowElapsed, long nowUptime) {
            long elapsed = nowElapsed - offElapsed;
            long uptime = nowUptime - offUptime;
            boolean valid = offElapsed >= 0 && elapsed >= 0 && elapsed <= 9999999999L
                    && uptime >= 0 && uptime <= elapsed;
            if (valid) look();
            offElapsed = -1;
            if (!valid) {
                send("standby",UNKNOWN);
                send("watch",UNKNOWN);
                return;
            }
            send("off_elapsed_ms",Long.toString(elapsed));
            send("off_uptime_ms",Long.toString(uptime));
            send("off_suspend_ms",Long.toString(elapsed - uptime));
            // Asleep for under a tenth of at least a minute. Saved intervals split
            // into 0-6 percent and 18 percent or more, with nothing between.
            String verdict = "ok";
            if (elapsed >= 60000 && (elapsed - uptime) * 10 < elapsed) {
                String why = blind || deaf ? UNKNOWN : "none";
                for (int i = reasons.length - 1; i >= 0; i--)
                    if ((awake & 1 << i) != 0) why = reasons[i];
                send("standby_why",why);
                verdict = "none".equals(why) ? "bad" : UNKNOWN;
            }
            send("standby",verdict);
        }

        void send(String key, String value) {
            if (current != this || !interactive) return;
            try { sink.event(key, value); }
            catch (RuntimeException e) { android.util.Log.w("K4Watch", "Delivery failed"); }
        }

        void emit(String key, String value) {
            if (!value.equals(last.put(key, value))) send(key, value);
        }

        void attempt(Runnable operation) {
            try { operation.run(); }
            catch (RuntimeException | LinkageError e) {
                failed = true;
                if (interactive) emit("watch", UNKNOWN);
            }
        }

        boolean ready() {
            if (current != this) return false;
            if (interactive) return true;
            state.count();
            return false;
        }

        void read(String key, Read source) {
            String sample;
            try { sample = source.get(); }
            catch (Exception | LinkageError e) { sample = null; }
            emit(key, state.relative(key, sample));
        }

        void settings() {
            read("font_scale", () -> Settings.System.getString(context.getContentResolver(), FONT));
            read("rotation", () -> Settings.System.getString(context.getContentResolver(), ROTATE));
            read("tuning", () -> Settings.System.getString(context.getContentResolver(), PEAK));
            // The state itself, so a report shows it even when nobody changed it.
            try {
                String touch = Settings.System.getString(context.getContentResolver(), TOUCH);
                emit("touch_sensitivity", "1".equals(touch) ? "on"
                        : touch == null || "0".equals(touch) ? "off" : UNKNOWN);
            } catch (RuntimeException | LinkageError e) { emit("touch_sensitivity", UNKNOWN); }
        }

        void modes() {
            read("property", () -> SemSystemProperties.get("persist.abyss.enabled"));
            try { emit("abyss", State.abyss(SemSystemProperties.get("sys.abyss.state"))); }
            catch (RuntimeException | LinkageError e) { emit("abyss", UNKNOWN); }
            try {
                Configuration config = context.getResources().getConfiguration();
                int mode = Configuration.class.getField("semDesktopModeEnabled").getInt(config);
                int yes = Configuration.class.getField("SEM_DESKTOP_MODE_ENABLED").getInt(null);
                int no = Configuration.class.getField("SEM_DESKTOP_MODE_DISABLED").getInt(null);
                emit("dex", mode == yes ? "active" : mode == no ? "idle" : UNKNOWN);
            } catch (Exception | LinkageError e) { emit("dex", UNKNOWN); }
        }

        void apps() {
            read("default_home", () -> {
                Intent home = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_HOME);
                ResolveInfo info = context.getPackageManager().resolveActivity(home,
                        PackageManager.MATCH_DEFAULT_ONLY);
                if (info == null || info.activityInfo == null ||
                        "android".equals(info.activityInfo.packageName)) return null;
                return info.activityInfo.packageName;
            });
            read("default_dialer", () ->
                    context.getSystemService(TelecomManager.class).getDefaultDialerPackage());
            read("doze", () -> Boolean.toString(context.getSystemService(PowerManager.class)
                    .isIgnoringBatteryOptimizations(context.getPackageName())));
            read("permission", () -> Integer.toString(context.checkSelfPermission(
                    android.Manifest.permission.READ_PHONE_STATE)));
            String result = "good";
            for (int i = 0; i < PACKAGES.length; i++) {
                String verdict;
                try {
                    PackageInfo info = context.getPackageManager().getPackageInfo(PACKAGES[i], 0);
                    verdict = State.pinned(i, info.applicationInfo.sourceDir, info.getLongVersionCode());
                } catch (Exception | LinkageError e) { verdict = UNKNOWN; }
                if (!"good".equals(verdict)) result = verdict;
                if ("bad".equals(result)) break;
            }
            emit("package_version", result);
        }

        void sample() {
            if (failed) emit("watch", UNKNOWN);
            settings();
            modes();
            apps();
        }

        void watchCamera() {
            if (context.checkSelfPermission("android.permission.WATCH_APPOPS")
                    != PackageManager.PERMISSION_GRANTED) {
                failed = true;
                return;
            }
            AppOpsManager manager = context.getSystemService(AppOpsManager.class);
            AppOpsManager.OnOpActiveChangedListener listener = (op, uid, pkg, active) -> {
                if (!ready()) return;
                String aggregate = state.camera(uid, pkg, active);
                if (uid < 0 || pkg == null || pkg.isEmpty()) {
                    last.remove("camera_other");
                    last.remove("camera");
                }
                emit("camera_other", UNKNOWN.equals(aggregate) ? UNKNOWN : otherCamera(uid, active));
                emit("camera", aggregate);
            };
            manager.startWatchingActive(new String[] {AppOpsManager.OPSTR_CAMERA},
                    context.getMainExecutor(), listener);
            cleanup.add(() -> manager.stopWatchingActive(listener));
        }

        void open() {
            IntentFilter events = new IntentFilter();
            for (String action : new String[] {Intent.ACTION_SCREEN_ON, Intent.ACTION_SCREEN_OFF,
                    SWITCH, Intent.ACTION_CONFIGURATION_CHANGED, "android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED",
                    "android.os.action.POWER_SAVE_WHITELIST_CHANGED",
                    "android.telecom.action.DEFAULT_DIALER_CHANGED", Intent.ACTION_POWER_CONNECTED,
                    HOTSPOT})
                events.addAction(action);
            try {
                context.registerReceiver(this, events, Context.RECEIVER_NOT_EXPORTED);
                cleanup.add(() -> context.unregisterReceiver(this));
                interactive = context.getSystemService(PowerManager.class).isInteractive();
            } catch (RuntimeException | LinkageError e) {
                // Screen gating unavailable. Do not start any other observers.
                android.util.Log.w("K4Watch", "Screen observer unavailable");
                try { sink.event("watch", UNKNOWN); }
                catch (RuntimeException ignored) { android.util.Log.w("K4Watch", "Delivery failed"); }
                close();
                return;
            }
            IntentFilter packages = new IntentFilter(Intent.ACTION_PACKAGE_REMOVED);
            packages.addAction(Intent.ACTION_PACKAGE_ADDED);
            packages.addDataScheme("package");
            attempt(() -> {
                context.registerReceiver(this, packages, Context.RECEIVER_NOT_EXPORTED);
            });
            ContentObserver observer = new ContentObserver(main) {
                @Override public void onChange(boolean self) {
                    if (ready()) { settings(); modes(); }
                }
            };
            for (String setting : new String[] {FONT, ROTATE, PEAK, TOUCH}) {
                attempt(() -> context.getContentResolver().registerContentObserver(
                        Settings.System.getUriFor(setting), false, observer));
            }
            cleanup.add(() -> context.getContentResolver().unregisterContentObserver(observer));
            attempt(this::watchCamera);
            listen();
            if (interactive) {
                foreground();
                emit("camera_other", UNKNOWN);
                emit("hotspot", State.hotspot(accessPoint()));
                emit("camera", UNKNOWN);
                sample();
            }
        }

        @Override public void onReceive(Context unused, Intent intent) {
            if (current != this) return;
            String action = intent.getAction();
            if (SWITCH.equals(action)) {
                switched = true;
                if (interactive) foreground();
                return;
            }
            if (Intent.ACTION_SCREEN_OFF.equals(action)) {
                if (!interactive) return;
                offElapsed = SystemClock.elapsedRealtime();
                offUptime = SystemClock.uptimeMillis();
                awake = 0;
                blind = false;
                look();
                main.removeCallbacks(confirmDisplay);
                send("screen","off");
                state.cameras.clear();
                interactive = false;
                return;
            }
            if (Intent.ACTION_SCREEN_ON.equals(action)) {
                if (interactive) return;
                long elapsed = SystemClock.elapsedRealtime();
                long uptime = SystemClock.uptimeMillis();
                interactive = true;
                // Either broadcast receiver may run first. Open the sink before draining.
                send("screen","on");
                foreground();
                interval(elapsed,uptime);
                display(false);
                if (state.off != 0) {
                    send("off_watch", Integer.toString(state.off));
                    state.off = 0;
                }
                state.cameras.clear();
                last.remove("camera_other");
                last.remove("camera");
                emit("camera_other", UNKNOWN);
                emit("camera", UNKNOWN);
                emit("hotspot", State.hotspot(accessPoint()));
                sample();
                return;
            }
            if (Intent.ACTION_POWER_CONNECTED.equals(action)) {
                reason(0);
                return;
            }
            if (HOTSPOT.equals(action) && !interactive) {
                accessPoint(intent.getIntExtra("wifi_state", -1));
                return;
            }
            if (!ready()) return;
            if (HOTSPOT.equals(action)) {
                emit("hotspot", State.hotspot(intent.getIntExtra("wifi_state", -1)));
                modes();
                return;
            }
            if (Intent.ACTION_CONFIGURATION_CHANGED.equals(action)) {
                modes();
                settings();
                return;
            }
            boolean replacing = intent.getBooleanExtra(Intent.EXTRA_REPLACING, false);
            if (replacing && Intent.ACTION_PACKAGE_REMOVED.equals(action)) {
                send("update", "begin");
                return;
            }
            apps();
            modes();
            if (replacing && Intent.ACTION_PACKAGE_ADDED.equals(action)) send("update", "end");
        }

        void close() {
            state.cameras.clear();
            main.removeCallbacks(confirmDisplay);
            for (Runnable action : cleanup) {
                try { action.run(); }
                catch (RuntimeException | LinkageError e) {
                    android.util.Log.w("K4Watch", "Unregister failed");
                }
            }
            cleanup.clear();
        }
    }
}
