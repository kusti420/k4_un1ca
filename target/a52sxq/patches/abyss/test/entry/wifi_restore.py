"""Run production GoDark entry and restore with deterministic boot and radio services."""
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET

app = Path(__file__).resolve().parents[2] / "app"
# The entry and restore lock is process-local.
manifest = ET.parse(app / "AndroidManifest.xml").find("application")
android = "{http://schemas.android.com/apk/res/android}"
components = {node.get(android + "name"): node.get(android + "process", manifest.get(android + "process"))
              for node in manifest}
assert len({components[name] for name in (".BootReceiver", ".EntryActivity", ".EnterCountdownActivity")}) == 1
package = Path("org/ichthys/abyss")
source = (app / "src" / package / "GoDark.java").read_text()
production = source[source.index("final class GoDark {"):]
enter = (app / "src" / package / "Enter.java").read_text()
request = enter[enter.index("    static int request(Context c) {"):]
checks = enter[enter.index("    static boolean owner(Context c) {"):enter.index("    private static void flushBatteryStats()")]
receiver = (app / "src" / package / "BootReceiver.java").read_text()
receiver = receiver[receiver.index("public final class BootReceiver"):]
fixture = r"""
import java.io.File;
class Restore {
    static int writes, failures, checks, attempts;
    static SharedPreferences saved;
    static long now;
    static String scenario;
    static int shutdowns, requests;
    static final java.util.Map<String,Integer> gestures = new java.util.HashMap<>();
    static String target;
    static int drops, denials;
    static boolean btRestored;
    static class Intent {
        static final String ACTION_LOCKED_BOOT_COMPLETED="locked", ACTION_BOOT_COMPLETED="boot";
        String action;
        Intent(String action) {this.action=action;}
        String getAction() {return action;}
    }
    abstract static class BroadcastReceiver {
        static class PendingResult {
            void finish() { finished++; }
        }
        PendingResult goAsync() { started++; return scenario.equals("noResult") ? null : new PendingResult(); }
        public abstract void onReceive(Context c, Intent i);
    }
    static int started, finished, delayedWrites;
    static Runnable work;
    static class Thread {
        Runnable action;
        Thread(Runnable action, String name) {this.action=action;}
        void start() {
            if (scenario.equals("workerFail")) throw new IllegalStateException();
            work = action;
        }
    }
    static long revision, workerStart, bootStart;
    static boolean unlocked;
    static String writer;
    static class SystemProperties {
        static void set(String key, String value) { if ("enter".equals(value)) requests++; }
        static String get(String key, String fallback) { return fallback; }
    }
    static class Enter {
        static final int FAILED=1, STARTED=2, NOT_OWNER=3, BUSY=4, IN_CALL=5, TIMEOUT_MS=1;
        static final String TAG="Enter", PROP_REQUEST="sys.abyss.request";
        static java.util.concurrent.atomic.AtomicBoolean sInFlight = new java.util.concurrent.atomic.AtomicBoolean();
        static boolean inFlight() { return sInFlight.get(); }
""" + checks + r"""
        static boolean ready() { return requests == 0; }

        static String state() { return initState; }
        static void flushBatteryStats() { interrupt("flush"); if (lateBoot != null) lateBoot.run(); }
""" + request + r"""
    static class SystemClock {
        static long elapsedRealtime() { return now; }
        static long uptimeMillis() { return now; }
        static void sleep(long duration) { now += duration; if (oversleep) now++; if (now >= 1000) interrupt("fallback"); }
    }
    static class Log {
        static void e(String k, String s, RuntimeException e) {}
        static void i(String k, String s) {}
        static void w(String k, String s) {}
        static void w(String k, String s, RuntimeException e) {}
    }
    static boolean track;
    static int snapshots;
    static void snapshot(String path) {
        if (!track) return;
        try {
            java.nio.file.Files.writeString(new File(path).toPath(), Integer.toString(++snapshots));
        } catch (java.io.IOException e) { throw new AssertionError(e); }
    }
    static void retryClock() {
        track = true;
        for (String mode : new String[]{"normal","forward","backward","expired","reboot","missing","cancel","unknown"}) {
            Context c = fresh("keepInAirplane");
            bootCount = 71;
            snapshots = 0;
            if (!GoDark.apply(c) || snapshots != 3 || c.bt.adapter.on) throw new AssertionError("initial");
            saved.restart();
            now = mode.equals("expired") ? 600000 : 30000;
            if (mode.equals("reboot")) bootCount++;
            if (mode.equals("unknown")) bootCount = -1;
            if (mode.equals("cancel")) GoDark.restore(c);
            long age = mode.equals("forward") ? 630000 : mode.equals("backward") ? -30000 : 30000;
            for (String path : new String[]{"Bt.json","Wifi.json","Mobile.json"}) {
                File file = new File(path);
                if (!file.setLastModified(System.currentTimeMillis() - age)) throw new AssertionError(path);
                if (mode.equals("missing") && path.equals("Wifi.json") && !file.delete()) throw new AssertionError(path);
            }
            int expected = switch (mode) {
                case "normal","forward","backward","unknown" -> 3;
                case "missing" -> 4;
                default -> 6;
            };
            if (!GoDark.apply(c) || snapshots != expected) throw new AssertionError(mode+" snapshots="+snapshots);
            if (mode.equals("normal")) {
                saved.restart();
                now = 599999;
                if (!GoDark.apply(c) || snapshots != 3) throw new AssertionError("early expiry");
                saved.restart();
                now = 600000;
                if (!GoDark.apply(c) || snapshots != 6) throw new AssertionError("extended expiry");
            }
        }
        track = false;
        bootCount = 71;
    }
    static class Handoff {
        static void clear() { clears++; if (duringClear != null) duringClear.run(); }
        static final String FILE = "";
        static void write(Context c) {}
        static void write(Context c, boolean b) {}
    }
    static class BtHandoff extends Handoff {
        static final String FILE = "Bt.json";
        static void write(Context c) {
            snapshot(FILE); interrupt("bt");
            if (scenario.equals("changedDuringHandoff")) c.bt.adapter.on = false;
        }
    }
    static class MobileHandoff extends Handoff {
        static final String FILE = "Mobile.json";
        static void write(Context c, boolean airplane) { mobileAirplane = airplane; snapshot(FILE); interrupt("air"); }
    }
    static class GoDarkHandoff extends Handoff {}
    static class WifiHandoff extends Handoff {
        static final String FILE = "Wifi.json";
        static void write(Context c) {
            snapshot(FILE); interrupt("wifi");
            if (scenario.equals("changedDuringHandoff")) c.wm.state = WifiManager.WIFI_STATE_DISABLED;
        }
    }
    static class SharedPreferences {
        java.util.Map<String, Object> values = new java.util.HashMap<>();
        boolean contains(String k) { return values.containsKey(k); }
        boolean getBoolean(String k, boolean fallback) {
            return (boolean)values.getOrDefault(k, fallback);
        }
        long getLong(String k, long d) { return (long)values.getOrDefault(k, d); }
        SharedPreferences putLong(String k, long v) { values.put(k,v); return this; }
        SharedPreferences remove(String k) { values.remove(k); return this; }
        int getInt(String k, int d) { return (int)values.getOrDefault(k, d); }
        SharedPreferences putInt(String k, int v) { values.put(k,v); return this; }
        SharedPreferences putBoolean(String k, boolean v) { values.put(k,v); return this; }
        SharedPreferences edit() { return this; }
        SharedPreferences clear() { values.clear(); return this; }
        // Even a failed commit publishes the edits in this process.
        java.util.Map<String, Object> disk = new java.util.HashMap<>();
        int commits, reject;
        boolean commit() {
            if (++commits == reject || reject < 0) {
                if (scenario.equals("throwSave")) throw new IllegalStateException();
                return false;
            }
            disk = new java.util.HashMap<>(values);
            if (commits == 2) interrupt("saveBt");
            if (commits == 3) interrupt("fallbackSave".equals(point) ? "fallbackSave" : "saveWifi");
            return true;
        }
        void restart() { values = new java.util.HashMap<>(disk); }
    }
    static class Context {
        static final int MODE_PRIVATE = 0;
        SharedPreferences p = new SharedPreferences();
        WifiManager wm = new WifiManager();
        ConnectivityManager cm = new ConnectivityManager(wm);
        UserManager user = new UserManager();
        BluetoothManager bt = new BluetoothManager();
        Context createDeviceProtectedStorageContext() { return this; }
        SharedPreferences getSharedPreferences(String k, int mode) { return p; }
        String getOpPackageName() {return "org.ichthys.abyss";}
        Resolver getContentResolver() { return new Resolver(); }
        <T> T getSystemService(Class<T> k) {
            if (k == WifiManager.class) return k.cast(wm);
            if (k == UserManager.class) return k.cast(user);
            if (k == TelecomManager.class) return k.cast(new TelecomManager());
            if (k == TelephonyManager.class) return k.cast(new TelephonyManager());
            if (k == BluetoothManager.class) return k.cast(bt);
            return k.cast(cm);
        }
    }
    static class TelecomManager {
        boolean isInCall() {
            if ("broken".equals(event)) throw new IllegalStateException();
            return "call".equals(event);
        }
        boolean isInEmergencyCall() { return "emergency".equals(event); }
    }
    static class TelephonyManager {
        static final int CALL_STATE_IDLE = 0;
        int getCallState() { return "ring".equals(event) ? 1 : CALL_STATE_IDLE; }
    }
    static class ActivityManager {
        static int getCurrentUser() {
            if ("ipc".equals(event)) throw new IllegalStateException();
            return "pending".equals(event) ? 10 : 0;
        }
    }
    static class UserManager {
        boolean isSystemUser() { return !"secondary".equals(event); }
        boolean isUserForeground() {
            if ("unknown".equals(event)) throw new SecurityException();
            return !"switched".equals(event);
        }
        boolean isUserUnlocked() {
            return unlocked || (btRestored && scenario.equals("userAwake")) || scenario.equals("wakeUnlocked")
                    || scenario.equals("unlocked") || (now > 0 && scenario.equals("unlock"));
        }
    }
    static class WifiManager {
        static final int WIFI_STATE_DISABLING=0, WIFI_STATE_DISABLED=1, WIFI_STATE_ENABLING=2,
                         WIFI_STATE_ENABLED=3, WIFI_STATE_UNKNOWN=4;
        int calls, state = WIFI_STATE_DISABLED;
        boolean on, entered;
        int getWifiState() { return now > 0 && scenario.equals("changing") ? 2 : state; }
        boolean setWifiEnabled(boolean enabled) {
            if (!enabled) {
                shutdowns++;
                state = WIFI_STATE_DISABLED;
                if (scenario.equals("dieWifi")) throw new ProcessDeath();
                return true;
            }
            calls++;
            now += scenario.equals("slow") ? 1000 : 1;
            if (scenario.equals("throw")) throw new IllegalStateException();
            if (!entered && !scenario.equals("success") && !scenario.equals("userAirSuccess")
                    && (calls == 1 || scenario.equals("deny"))) return false;
            on = enabled;
            return true;
        }
    }
    static class ConnectivityManager {
        final WifiManager wm;
        ConnectivityManager(WifiManager wifi) { wm = wifi; }
        int calls;
        void setAirplaneMode(boolean b) {
            if (b) {
                shutdowns++;
                if (scenario.equals("dieAirplane")) throw new ProcessDeath();
                if (scenario.equals("slowShutdown")) wm.state = WifiManager.WIFI_STATE_DISABLING;
                if (scenario.equals("becameUnknown")) wm.state = WifiManager.WIFI_STATE_UNKNOWN;
                if (scenario.equals("lateEnable")) wm.state = WifiManager.WIFI_STATE_ENABLING;
            } else {
                calls++;
                if (scenario.startsWith("airThrow")) throw new IllegalStateException();
            }
        }
    }
    static class BluetoothManager {
        BluetoothAdapter adapter = new BluetoothAdapter();
        BluetoothAdapter getAdapter() { return adapter; }
    }
    static class BluetoothAdapter {
        static final int STATE_OFF=10;
        int enables;
        boolean on;
        boolean pending;
        int getState() {
            if (pending && now >= 100) { pending = false; on = false; }
            return on ? 12 : STATE_OFF;
        }
        boolean isEnabled() { return on; }
        boolean enable() {
            enables++;
            on=true;
            btRestored=true;
            if (scenario.equals("otherValue")) gestures.put(target,2);
            if (scenario.equals("slowBt")) now += 600;
            return true;
        }
        boolean disable() {
            shutdowns++;
            if (scenario.equals("queuedBt")) { pending = true; return true; }
            on=false;
            if (scenario.equals("dieBt")) throw new ProcessDeath();
            return true;
        }
        boolean disable(boolean persist) { return disable(); }
    }
    static int queries, closed, missingReads;
    static class Cursor implements AutoCloseable {
        String key;
        Cursor(String key) { this.key = key; }
        int getCount() { return scenario.equals("absent") ? 0 : 1; }
        boolean moveToFirst() { return getCount() == 1 && !scenario.equals("cursorFailure"); }
        String getString(int n) {
            if (n == 1) return Long.toString(revision);
            if (n == 2) return writer;
            if (scenario.equals("malformed")) return "bad";
            if (scenario.equals("negative")) return "-1";
            if (scenario.equals("nullValue")) return null;
            return String.valueOf(gestures.get(key));
        }
        public void close() { closed++; }
    }
    static class Resolver {
        Cursor query(String uri, String[] columns, String where, String[] args, String order) {
            queries++;
            String table = "double_tap_to_wake".equals(target) ? "secure/" : "system/";
            if (java.util.Arrays.equals(columns, new String[]{"value","_id","package"})) {
                if (scenario.equals("workerBoth")) return new Cursor(uri.substring(uri.indexOf('/')+1));
                if (!uri.equals(table + target)) throw new AssertionError("query wrong gesture " + uri);
                if (scenario.equals("queryThrow") && started > 0) throw new IllegalStateException();
                return new Cursor(target);
            }
            if (!uri.equals(table + target) || !java.util.Arrays.equals(columns, new String[]{"value"}))
                throw new AssertionError("wrong wake query " + uri);
            if (scenario.equals("noProvider")) return null;
            if (scenario.equals("queryDenied")) throw new SecurityException();
            return new Cursor(target);
        }
    }
    static class Settings {
        static class Global {
            static final String BOOT_COUNT = "boot_count";
            static final String AIRPLANE_MODE_ON="airplane_mode_on", WIFI_ON="wifi_on",
                                AIRPLANE_MODE_RADIOS="radios", RADIO_WIFI="wifi";
            static String getString(Object r, String key) { return "wifi"; }
            static int getInt(Object r, String key, int fallback) {
                if (key.equals(BOOT_COUNT)) return bootCount;
                if (key.equals(AIRPLANE_MODE_ON) && scenario.equals("airSnapshot"))
                    return airReads++ > 0 ? 1 : airRaw == -1 ? fallback : airRaw;
                if (scenario.equals("unknown")) return fallback;
                if (scenario.equals("readError")) throw new IllegalStateException();
                if (scenario.equals("initialChange") && now == 0) return 1;
                if (scenario.equals("airThrowOn") || scenario.equals("airThrowBtOff")) return 1;
                if (scenario.equals("airThrowUnknown")) throw new IllegalStateException();
                return now > 0 && scenario.equals(key) ? 1 : 0;
            }
        }
        static class Secure {
            static String getUriFor(String k) { return "secure/" + k; }
            static int getInt(Object r, String k, int v) {
                if (k.equals(target) && missingReads > 0) {
                    missingReads--;
                    if (scenario.equals("readDenied")) throw new SecurityException();
                    return v;
                }
                if (k.startsWith("double_ta") && gestures.containsKey(k)) return gestures.get(k);
                if (scenario.equals("gesture") && k.equals("wifi_apm_state")) return 1;
                if (scenario.equals("wakeReadError")) throw new IllegalStateException();
                if (scenario.equals("wakeAlreadyOn")) return 1;
                if (scenario.startsWith("wake")) return 0;
                return k.equals("wifi_apm_state") && !scenario.equals("keepInAirplane")
                        && !scenario.equals("queuedBt") && !scenario.equals("changedDuringHandoff") ? 0 : 1;
            }
            static boolean putInt(Object r, String k, int v) {
                if (v == 1 && (k.equals(target) || scenario.equals("workerBoth")) && writer != null) {
                    if (finalDelivery) {
                        finalWrites++;
                        if (scenario.equals("denyFinal") && finalWrites == 1) return false;
                        gestures.put(k,v);
                        return true;
                    }
                    if (started == 0) {
                        if (scenario.equals("workerSecurity")) throw new SecurityException();
                        return false;
                    }
                    delayedWrites++;
                    if (scenario.startsWith("workerSlow")) {
                        if (now - bootStart >= 5000 || now < workerStart)
                            throw new AssertionError("retry beyond locked boot deadline");
                        if (scenario.equals("workerSlowSecond") && delayedWrites == 1) return false;
                    } else if (now - workerStart != 1000 && now - workerStart != 3000)
                        throw new AssertionError("unexpected retry time " + now);
                    if (scenario.equals("workerMidUnlock")) {
                        unlocked = true;
                        return false;
                    }
                    if (scenario.equals("workerBoth") && delayedWrites == 1) return false;
                    if (scenario.equals("workerThrow")) throw new IllegalStateException();
                    if (scenario.equals("workerPermanent") || delayedWrites == 1 && scenario.equals("workerLate"))
                        return false;
                    gestures.put(k,v);
                    writes++;
                    return true;
                }
                if (v == 1 && k.equals(target) && scenario.startsWith("during")) {
                    if (!btRestored) {
                        denials++;
                        if (scenario.equals("duringThrow")) throw new IllegalStateException();
                        return scenario.equals("duringLost");
                    }
                }
                if (v == 1 && k.equals(target) && denials < 2 && (scenario.equals("slowBt")
                        || scenario.equals("userAwake") || scenario.equals("otherValue"))) {
                    denials++;
                    return false;
                }
                if (k.equals(target) && drops > 0) {
                    drops--;
                    if (scenario.equals("deny")) return false;
                    return true; // Accepted, but provider did not persist.
                }
                if (v != 1) { shutdowns++; gestures.put(k,v); return true; }
                // A second entry after an edit or reboot saves the current zero on purpose.
                boolean off = scenario.equals("absent") || scenario.equals("zero") || resaved;
                if (!saved.getBoolean("saved",false)
                        || saved.getInt("dt2w",-1) != (off && "double_tap_to_wake".equals(target) ? 0 : 1)
                        || saved.getInt("dt2w_sem",-1) != (off && "double_tab_to_wake_up".equals(target) ? 0 : 1))
                    throw new AssertionError("early clear");
                if (k.equals("double_tap_to_wake") && attempts++ == 0) {
                    if (scenario.equals("wakeTransient")) throw new IllegalStateException();
                    if (scenario.startsWith("wake")) return false;
                }
                if (scenario.equals("wakePermanent") && k.equals("double_tap_to_wake")) return false;
                if (scenario.equals(k) || scenario.equals("bothWakeFailures"))
                    throw new SecurityException(k);
                gestures.put(k,v);
                writes++;
                return true;
            }
        }
        static class System extends Secure {
            static String getUriFor(String k) { return "system/" + k; }
        }
    }
    static void check(String name, int expected, boolean on) {
        check(name, expected, on, -1);
    }
    static void entry(String name, int state, boolean on) {
        check(name, on ? 1 : 0, on, state);
    }
    static void check(String name, int expected, boolean on, int state) {
        checks++;
        gestures.clear();
        scenario = name;
        Context c = new Context();
        saved = c.p;
        attempts = 0;
        writes = 0;
        now = 0;
        boolean bt = !name.equals("btOff") && !name.equals("airThrowBtOff");
        boolean airplane = name.startsWith("userAir");
        if (state >= 0) {
            c.wm.entered = true;
            c.wm.state = state;
            c.bt.adapter.on = true;
            GoDark.apply(c);
            if (name.equals("repeatEntry")) GoDark.apply(c);
            if (c.wm.state != WifiManager.WIFI_STATE_DISABLED || c.bt.adapter.on)
                throw new AssertionError(name + " failed radio shutdown");
        } else {
            c.p.putBoolean("saved",true).putBoolean("airplane",airplane)
               .putBoolean("wifi_forced_off", !name.equals("off") && !name.equals("userAirOff"))
               .putBoolean("bt_forced_off",bt).putInt("dt2w",1).putInt("dt2w_sem",1);
        }
        GoDark.restore(c);
        GoDark.restore(c); // unlocked boot callback must never replay a stale request
        boolean retry = name.equals("wakeTransient") || name.equals("wakeRejected") || name.equals("wakePermanent");
        boolean failedWrite = name.startsWith("double_ta") || name.equals("wakePermanent")
                || name.equals("wakeUnlocked") || name.equals("wakeAlreadyOn") || name.equals("wakeReadError");
        int expectedWrites = name.equals("bothWakeFailures") ? 0 : failedWrite ? 1 : 2;
        if (attempts != (name.equals("wakePermanent") ? 3 : retry ? 2 : 1) || !c.p.values.isEmpty() || writes != expectedWrites || c.wm.calls != expected || c.wm.on != on
                || c.cm.calls != (airplane ? 0 : 1) || c.bt.adapter.enables != (bt ? 1 : 0)) {
            failures++;
            System.err.println(name + " calls=" + c.wm.calls + " wifi=" + c.wm.on
                    + " wakeWrites=" + writes + " BT=" + c.bt.adapter.enables
                    + " airplane=" + c.cm.calls + " saved=" + !c.p.values.isEmpty());
        }
    }
    static class ProcessDeath extends Error {}
    static Context fresh(String name) {
        gestures.clear();
        scenario = name;
        Context c = new Context();
        saved = c.p;
        requests = shutdowns = attempts = writes = 0;
        now = 0;
        c.wm.state = WifiManager.WIFI_STATE_ENABLED;
        c.wm.entered = true;
        c.bt.adapter.on = true;
        return c;
    }
    static void gesturesRoundTrip() {
        for (String key : new String[]{"double_tap_to_wake", "double_tab_to_wake_up"}) {
            for (String failure : new String[]{"deny", "gesture", "restoreLost", "normal"}) {
                Context c = fresh(failure);
                target = key;
                boolean reject = failure.equals("deny") || failure.equals("gesture");
                drops = reject ? 1 : 0;
                int result = Enter.request(c);
                if (reject) {
                    if (result != Enter.FAILED || requests != 0)
                        throw new AssertionError(key + " accepted shutdown " + failure);
                } else {
                    if (result != Enter.STARTED || requests != 1 || gestures.get(key) != 0)
                        throw new AssertionError(key + " ordinary entry failed");
                    saved.restart();
                    if (failure.equals("restoreLost")) drops = 1;
                    GoDark.restore(c);
                }
                GoDark.restore(c);
                if (!c.bt.adapter.on || c.cm.calls != 1 || !saved.disk.isEmpty()
                        || !Integer.valueOf(1).equals(gestures.get(key))
                        || (failure.equals("gesture") && !c.wm.on))
                    throw new AssertionError(key + " incomplete rollback or restore " + failure);
                target = null;
            }
        }
        System.err.println("GoDark gesture readback controls passed");
    }
    static void persistence() {
        for (String name : new String[]{"rejectSave", "throwSave", "diskFull"}) {
            Context c = fresh(name);
            saved.reject = name.equals("diskFull") ? -1 : 1;
            if (Enter.request(c) != Enter.FAILED || shutdowns != 0 || requests != 0
                    || saved.getBoolean("saved",false) || !saved.disk.isEmpty() || writes != 0 || c.cm.calls != 0)
                throw new AssertionError(name + " changed settings or entered after failed save");
            // New user choices must survive a retry in the same process.
            saved.reject = 0;
            c.bt.adapter.on = false;
            c.wm.state = WifiManager.WIFI_STATE_DISABLED;
            if (Enter.request(c) != Enter.STARTED || requests != 1)
                throw new AssertionError(name + " retry blocked");
            saved.restart();
            GoDark.restore(c);
            if (c.bt.adapter.on || c.wm.on || writes != 2 || c.cm.calls != 1)
                throw new AssertionError(name + " stale cached snapshot");
        }
        for (String name : new String[]{"dieBt", "dieAirplane", "dieWifi"}) {
            Context c = fresh(name);
            try {
                Enter.request(c);
                throw new AssertionError(name + " missing death");
            } catch (ProcessDeath expected) {}
            saved.restart();
            GoDark.restore(c);
            if (!c.bt.adapter.on || (name.equals("dieWifi") && !c.wm.on)
                    || c.cm.calls != 1 || writes != 2 || !saved.disk.isEmpty())
                throw new AssertionError(name + " lost recovery state");
        }
        Context c = fresh("changedDuringHandoff");
        if (Enter.request(c) != Enter.STARTED) throw new AssertionError("entry blocked");
        saved.restart();
        GoDark.restore(c);
        if (c.wm.on || c.bt.adapter.on) throw new AssertionError("overrode a manual off during handoff");
        for (int rejected : new int[]{2, 3}) {
            c = fresh("keepInAirplane");
            saved.reject = rejected;
            if (Enter.request(c) != Enter.FAILED || requests != 0 || !c.bt.adapter.on
                    || c.wm.calls != 0 || c.wm.state != WifiManager.WIFI_STATE_ENABLED
                    || shutdowns != rejected - 2 || writes != 0 || c.cm.calls != 0 || !saved.disk.isEmpty())
                throw new AssertionError("radio flag failure at " + rejected);
        }
        c = fresh("queuedBt");
        saved.reject = 3;  // Wi-Fi snapshot fails while the BT service still reports ON.
        if (Enter.request(c) != Enter.FAILED || requests != 0) throw new AssertionError("entry");
        SystemClock.sleep(200);
        if (c.bt.adapter.getState() == BluetoothAdapter.STATE_OFF)
            throw new AssertionError("queued Bluetooth disable outlived rollback");
        c = fresh("rejectLate");
        saved.reject = 3;  // Fallback disable after airplane and wake changes.
        if (Enter.request(c) != Enter.FAILED || requests != 0 || !c.bt.adapter.on
                || c.cm.calls != 1 || writes != 2 || c.wm.state != WifiManager.WIFI_STATE_ENABLED)
            throw new AssertionError("partial shutdown not rolled back");
        c = fresh("keepInAirplane");
        GoDark.apply(c);
        saved.reject = saved.commits + 1;
        if (Enter.request(c) != Enter.FAILED || requests != 0 || !c.bt.adapter.on
                || c.cm.calls != 1 || writes != 2 || !c.wm.on || !saved.disk.isEmpty())
            throw new AssertionError("retry lost the original snapshot");
        c = fresh("transientClear");
        if (Enter.request(c) != Enter.STARTED) throw new AssertionError("entry blocked");
        saved.reject = saved.commits + 1;
        GoDark.restore(c);
        saved.restart();
        GoDark.restore(c);
        if (c.cm.calls != 1 || writes != 2 || saved.getBoolean("saved",false))
            throw new AssertionError("failed clear left stale boot restore");
        System.err.println("GoDark persistence controls passed");
    }
    static String point, reason, event;
    static int clears;
    static void interrupt(String where) {
        if (where.equals(point)) event = reason;
    }
    static void checkInterruptions() {
        for (String why : new String[]{"switched", "unknown", "pending", "ipc", "call", "emergency", "ring", "secondary"}) {
            for (String when : new String[]{"start", "bt", "saveBt", "wifi", "saveWifi",
                    "air", "fallback", "fallbackSave", "flush"}) {
                point = when;
                reason = why;
                event = null;
                clears = 0;
                Context c = fresh(when.startsWith("fallback") ? "fallback" : "keepInAirplane");
                interrupt("start");
                int result = Enter.request(c);
                int expectedShutdowns = switch (when) {
                    case "start", "bt", "saveBt" -> 0;
                    case "wifi", "saveWifi" -> 1;
                    case "air" -> 2;
                    case "fallback", "fallbackSave" -> 4; // BT, airplane, both gestures
                    default -> 5;
                };
                boolean air = expectedShutdowns >= 4;
                boolean wifi = expectedShutdowns == 2 || expectedShutdowns == 5;
                if (event == null || result == Enter.STARTED || requests != 0
                        || shutdowns != expectedShutdowns || !c.bt.adapter.on
                        || c.wm.on != wifi || c.cm.calls != (air ? 1 : 0)
                        || gestures.containsValue(0) || !saved.disk.isEmpty()
                        || !saved.values.isEmpty() || Enter.sInFlight.get()
                        || clears != ("start".equals(when) ? 0 : 4)) {
                    failures++;
                    System.err.println(why + " at " + when + " shutdowns=" + shutdowns
                            + " requests=" + requests + " clears=" + clears + " result=" + result);
                }
            }
        }
        point = null;
        event = "broken"; // A failing Telecom stack alone must not lock out entry.
        Context c = fresh("keepInAirplane");
        if (Enter.request(c) != Enter.STARTED || requests != 1) throw new AssertionError("broken Telecom");
        GoDark.restore(c);
        event = null;
    }
    static void recoverWake() {
        for (String key : new String[]{"double_tap_to_wake", "double_tab_to_wake_up"}) {
            for (String why : new String[]{"duringBoot", "duringThrow", "duringLost",
                    "slowBt", "userAwake", "otherValue"}) {
                Context c = fresh(why);
                target = key;
                btRestored = false;
                denials = 0;
                if (Enter.request(c) != Enter.STARTED) throw new AssertionError("entry " + why);
                saved.restart();
                GoDark.restore(c);
                String sibling = key.equals("double_tap_to_wake") ? "double_tab_to_wake_up" : "double_tap_to_wake";
                int expected = why.startsWith("during") ? 1 : why.equals("otherValue") ? 2 : 0;
                if (denials != 2 || !btRestored || !saved.disk.isEmpty() || gestures.get(key) != expected
                        || gestures.get(sibling) != 1 || writes != (expected == 1 ? 2 : 1)) {
                    failures++;
                    System.err.println("wake recovery " + key + " " + why + " got " + gestures);
                }
                scenario = "unlocked";
                gestures.put(key,0);
                saved.restart();
                GoDark.restore(c);
                if (gestures.get(key) != 0 || c.bt.adapter.enables != 1)
                    throw new AssertionError("replayed after unlock " + why);
            }
        }
        target = null;
    }
    static void missingWakeReads() {
        for (String key : new String[]{"double_tap_to_wake", "double_tab_to_wake_up"}) {
            for (String why : new String[]{"present", "zero", "absent", "malformed",
                    "nullValue", "noProvider", "queryDenied", "readDenied", "negative", "cursorFailure"}) {
                Context c = fresh(why);
                target = key;
                queries = closed = 0;
                missingReads = 1;
                if (!why.equals("absent")) gestures.put(key, why.equals("zero") ? 0 : 1);
                int result = Enter.request(c);
                boolean healthy = why.equals("present") || why.equals("absent") || why.equals("zero");
                int expectedQueries = why.equals("readDenied") ? 0 : 1;
                int expectedClosed = why.equals("noProvider") || why.equals("queryDenied") ? 0 : expectedQueries;
                String backup = key.equals("double_tap_to_wake") ? "dt2w" : "dt2w_sem";
                if (missingReads != 0 || queries != expectedQueries || closed != expectedClosed
                        || (healthy ? result != Enter.STARTED || requests != 1
                            || saved.getInt(backup, -1) != (why.equals("present") ? 1 : 0)
                            || gestures.getOrDefault(key, 0) != 0
                            || why.equals("absent") && gestures.containsKey(key)
                            : result != Enter.FAILED || requests != 0 || shutdowns != 0 || !saved.disk.isEmpty())) {
                    failures++;
                    System.err.println("wake read " + key + " " + why + " result=" + result + " queries=" + queries);
                    continue;
                }
                if (healthy) {
                    GoDark.restore(c);
                    if (gestures.getOrDefault(key,0) != (why.equals("present") ? 1 : 0)
                            || why.equals("absent") && gestures.containsKey(key)) {
                        failures++;
                        System.err.println("wake restore after " + key + " " + why);
                    }
                }
            }
        }
        target = null;
    }
    static void delayedRecovery() {
        for (String key : new String[]{"double_tap_to_wake", "double_tab_to_wake_up"}) {
            for (String why : new String[]{"workerEarly","workerLate","workerPermanent","workerThrow",
                    "workerSecurity","workerFail","queryThrow","workerUnlock","workerChanged","workerOwner",
                    "workerSlowFirst","workerSlowSecond","workerSlowEdit","workerSlowExpired","workerBoth","workerNewEntry","workerMidUnlock","workerWriter","workerTimeout","workerAlreadyOn","unlockedBoot","noFailure"}) {
                Context c = fresh(why);
                BootReceiver receiver = new BootReceiver();
                work = null;
                started = finished = delayedWrites = 0;
                revision = 4000000000L;
                target = key;
                if (Enter.request(c) != Enter.STARTED) throw new AssertionError("entry " + why);
                saved.restart();
                writer = why.equals("noFailure") ? null : c.getOpPackageName();
                unlocked = why.equals("unlockedBoot");
                bootStart = now;
                receiver.onReceive(c, new Intent(unlocked ? "boot" : "locked"));
                if (why.startsWith("workerSlow")) {
                    now = bootStart + (why.equals("workerSlowSecond") ? 2000 : 4000);
                    if (why.equals("workerSlowEdit")) revision += 2;
                    if (why.equals("workerSlowExpired")) now = bootStart + 5000;
                }
                workerStart = now;
                if (why.equals("workerNewEntry")) {
                    saved.reject = saved.commits + 1;
                    if (GoDark.apply(c)) throw new AssertionError("expected failed new session");
                }
                boolean expectedWorker = !unlocked && writer != null;
                if (why.equals("workerUnlock")) unlocked = true;
                if (why.equals("workerChanged")) revision += 2; // Someone toggled on and off.
                if (why.equals("workerWriter")) writer = "com.android.settings";
                if (why.equals("workerTimeout")) now += 10000;
                if (why.equals("workerOwner")) event = "pending";
                if (why.equals("workerAlreadyOn")) gestures.put(key,1);
                if (work != null) work.run();
                boolean recovered = why.equals("workerSlowFirst") || why.equals("workerSlowSecond") || why.equals("workerBoth") || why.equals("workerEarly") || why.equals("workerLate") || why.equals("workerSecurity");
                int expected = recovered || why.equals("noFailure") || why.equals("workerAlreadyOn") ? 1 : 0;
                int tries = why.equals("workerSlowSecond") || why.equals("workerPermanent") || why.equals("workerLate") || why.equals("workerThrow")
                        ? 2 : why.equals("workerBoth") ? 3 : recovered || why.equals("workerMidUnlock") ? 1 : 0;
                String other = key.equals("double_tap_to_wake") ? "double_tab_to_wake_up" : "double_tap_to_wake";
                boolean pending = why.equals("workerFail") || why.equals("workerPermanent")
                        || why.equals("workerThrow") || why.equals("queryThrow") || why.equals("workerSlowExpired")
                        || why.equals("workerTimeout") || why.equals("workerMidUnlock") || why.equals("workerUnlock");
                boolean stateOk = pending ? saved.disk.containsKey("pending_boot") && !saved.disk.containsKey("saved")
                        : saved.disk.isEmpty();
                if (gestures.get(key) != expected || gestures.get(other) != 1 || delayedWrites != tries
                        || started != (expectedWorker ? 1 : 0) || finished != started || c.bt.adapter.enables != 1
                        || c.cm.calls != 1 || !stateOk || writes != (recovered || writer == null ? 2 : 1)) {
                    failures++;
                    System.err.println("delayed " + key + " " + why + " started=" + started
                            + " finished=" + finished + " tries=" + delayedWrites + " got=" + gestures);
                }
                writer = event = null;
                gestures.put(key,0);
                unlocked = true;
                saved.restart();
                receiver.onReceive(c, new Intent("boot"));
                if (gestures.get(key) != 0 || c.bt.adapter.enables != 1 || finished != started)
                    throw new AssertionError("late replay " + why);
                unlocked = false;
            }
        }
        target = null;
    }
""" + Path(__file__).with_name("wake_pending.java.inc").read_text() + Path(__file__).with_name("boot_entry.java.inc").read_text() + r"""
    static int airRaw, airReads;
    static Boolean mobileAirplane;
    static void airplaneSnapshot() {
        for (int original : new int[]{0, 1}) {
            for (int retry : new int[]{0, 1, -1, 2}) {
                Context c = fresh("airSnapshot");
                airRaw = original;
                airReads = 0;
                if (!GoDark.apply(c)) throw new AssertionError("initial airplane");
                airRaw = retry;
                airReads = 0;
                boolean entered = GoDark.apply(c);
                GoDark.restore(c);
                if (entered != (retry == 0 || retry == 1) || c.cm.calls != 1 - original
                        || !Boolean.valueOf(original == 1).equals(mobileAirplane))
                    throw new AssertionError("airplane retry " + original + "/" + retry);
            }
        }
        for (boolean retry : new boolean[]{false, true}) {
            Context c = fresh("airSnapshot");
            airRaw = 1;
            airReads = 0;
            if (!GoDark.apply(c)) throw new AssertionError("initial airplane on");
            saved.remove("airplane");
            if (retry && GoDark.apply(c)) throw new AssertionError("missing airplane retry");
            GoDark.restore(c);
            if (c.cm.calls != 0 || !c.bt.adapter.on) throw new AssertionError("missing airplane rollback");
        }
        for (int raw : new int[]{1, 0, -1, 2, -2}) {
            Context c = fresh("airSnapshot");
            airRaw = raw;
            airReads = 0;
            mobileAirplane = null;
            boolean entered = GoDark.apply(c);
            Object recorded = saved.values.get("airplane");
            GoDark.restore(c);
            if (raw == 0 || raw == 1) {
                if (!entered || !Boolean.valueOf(raw == 1).equals(recorded)
                        || !recorded.equals(mobileAirplane) || c.cm.calls != 1 - raw)
                    throw new AssertionError("known airplane " + raw);
            } else if (entered || recorded != null || mobileAirplane != null || shutdowns != 0
                    || c.cm.calls != 0 || !c.bt.adapter.on || requests != 0) {
                throw new AssertionError("unknown airplane " + raw + " saved=" + recorded
                        + " mobile=" + mobileAirplane + " off=" + c.cm.calls);
            }
        }
    }
    public static void main(String[] args) throws InterruptedException {
        airplaneSnapshot();
        retryClock();
        bootDuringEntry();
        entryDuringBoot();
        pendingRecovery();
        delayedRecovery();
        missingWakeReads();
        recoverWake();
        checkInterruptions();
        gesturesRoundTrip();
        persistence();
        check("success", 1, true);
        check("double_tap_to_wake", 2, true);
        check("double_tab_to_wake_up", 2, true);
        check("bothWakeFailures", 2, true);
        check("wakeTransient", 2, true);
        check("wakeRejected", 2, true);
        check("wakePermanent", 2, true);
        check("wakeReadError", 2, true);
        check("wakeAlreadyOn", 2, true);
        check("wakeUnlocked", 1, false);
        check("off", 0, false);
        check("transient", 2, true);
        check("deny", 2, false);
        check("btOff", 2, true);
        for (String reason : new String[]{"throw", "unknown", "readError", "unlock", "unlocked",
                "changing", "slow", "userAir", "wifi_on", "airplane_mode_on", "initialChange"}) {
            check(reason, 1, false);
        }
        check("userAirSuccess", 1, true);
        check("userAirOff", 0, false);
        check("airThrowBtOff", 0, false);
        check("airThrowOn", 0, false);
        check("airThrowUnknown", 0, false);
        check("airThrowOff", 2, true);
        entry("disabling", WifiManager.WIFI_STATE_DISABLING, false);
        entry("disabled", WifiManager.WIFI_STATE_DISABLED, false);
        entry("enabling", WifiManager.WIFI_STATE_ENABLING, true);
        entry("enabled", WifiManager.WIFI_STATE_ENABLED, true);
        entry("unknownAtEntry", WifiManager.WIFI_STATE_UNKNOWN, false);
        entry("repeatEntry", WifiManager.WIFI_STATE_ENABLED, true);
        entry("slowShutdown", WifiManager.WIFI_STATE_ENABLED, true);
        entry("becameUnknown", WifiManager.WIFI_STATE_ENABLED, true);
        entry("lateEnable", WifiManager.WIFI_STATE_DISABLED, true);
        entry("keepInAirplane", WifiManager.WIFI_STATE_ENABLED, true);
        if (failures != 0) throw new AssertionError(failures + " restore scenarios failed");
        System.out.println("GoDark entry and restore controls passed " + checks + " cases");
    }
"""
with tempfile.TemporaryDirectory() as folder:
    src = Path(folder) / "Restore.java"
    src.write_text(fixture + "static " + production + "static " + receiver + "}")
    subprocess.run(["javac", "-d", folder, src], check=True)
    subprocess.run(["java", "-cp", folder, "Restore"], cwd=folder, check=True)
