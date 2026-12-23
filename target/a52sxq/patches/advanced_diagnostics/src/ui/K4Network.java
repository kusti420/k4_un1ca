package com.android.systemui.k4;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.NetworkRequest;
import android.net.wifi.WifiManager;
import android.os.BatteryManager;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.SemSystemProperties;
import android.provider.Settings;
import android.telephony.SubscriptionManager;
import android.telephony.PreciseDataConnectionState;
import android.telephony.TelephonyCallback;
import android.telephony.data.ApnSetting;
import android.telephony.TelephonyManager;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;

/** Owner opt-in only. Start and stop on main. Framework callbacks are also
 * serialized on main. No identifiers, payload strings, active network requests
 * or periodic tasks. A connected transport need not have working Internet. */
public final class K4Network {
    public interface Sink {
        void event(String key, String value);
        /** Every changed value at once, also while the screen is off. */
        default void moment(String key, String value) {}
    }

    // TelephonyManager.ACTION_SIM_CARD_STATE_CHANGED, missing from the public SDK.
    private static final String SIM_CARD_STATE = "android.telephony.action.SIM_CARD_STATE_CHANGED";
    private final Context context;
    private final Sink sink;
    private Session current;

    public K4Network(Context context, Sink sink) {
        this.context = context;
        this.sink = sink;
    }

    public void start() {
        if (current != null) return;
        current = new Session();
        current.open();
    }

    // The watch and network receivers run on main in either order. Drain
    // pending charging/call changes before evaluating this wake. screen()
    // deduplicates the later broadcast. Never revive a failed registration.
    boolean drainWake() {
        Session session = current;
        if (session == null || !session.screenKnown) return false;
        session.screen(true);
        return true;
    }

    static String fwState(String raw) {
        if (raw == null) return UNKNOWN;
        switch (raw) {
            case "idle": case "completed": case "recovered": return "ok";
            case "started": case "restarted": return "recovering";
            case "stuck": case "failed": return "stuck";
            default: return UNKNOWN;
        }
    }

    // sys.wifi_dp_watchdog, written by the watchdog. "unwedge:" is its Wi-Fi restart.
    static String dpState(String raw) {
        if (raw == null) return UNKNOWN;
        if (raw.startsWith("unwedge:")) return "restarting";
        if (raw.startsWith("recovered:")) return "recovered";
        switch (raw) {
            case "idle": case "ok": case "off": case "failed": return raw;
            default: return UNKNOWN;
        }
    }

    // The Wi-Fi helpers' state at export time. Read here: only SystemUI may read these properties.
    static void atExport(android.os.Bundle result) {
        String fw, dp;
        try { fw = fwState(SemSystemProperties.get("sys.wifi_fw_recovery")); }
        catch (RuntimeException | LinkageError e) { fw = UNKNOWN; }
        try { dp = dpState(SemSystemProperties.get("sys.wifi_dp_watchdog")); }
        catch (RuntimeException | LinkageError e) { dp = UNKNOWN; }
        result.putString("export_wifi_fw",fw);
        result.putString("export_wifi_dp",dp);
    }

    // Android's own verdict on a network. 24 is NET_CAPABILITY_PARTIAL_CONNECTIVITY (system API).
    static String validity(NetworkCapabilities c) {
        if (c.hasCapability(NetworkCapabilities.NET_CAPABILITY_CAPTIVE_PORTAL)) return "captive";
        if (c.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED)) return "yes";
        return c.hasCapability(24) ? "partial" : "no";
    }

    static String transport(NetworkCapabilities c) {
        // A VPN also lists the transports under it.
        if (c.hasTransport(NetworkCapabilities.TRANSPORT_VPN)) return "vpn";
        if (c.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)) return "wifi";
        if (c.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR)) return "cellular";
        return "other";
    }

    public void stop() {
        Session previous = current;
        current = null;
        if (previous != null) previous.close();
    }

    private static String flag(boolean value) { return value ? "on" : "off"; }
    private static final String UNKNOWN = "unknown";
    // Main-thread only. On teardown detach before Binder work. If it fails,
    // retry on the next opt-in without keeping a session or its events alive.
    private static DataPolicy pendingRemoval;

    private static final class DataPolicy extends TelephonyCallback implements TelephonyCallback.UserMobileDataStateListener {
        final TelephonyManager manager;
        final int sub;
        Session owner;
        DataPolicy(TelephonyManager manager, int sub, Session owner) {
            this.manager = manager;
            this.sub = sub;
            this.owner = owner;
        }
        @Override public void onUserMobileDataStateChanged(boolean enabled) {
            if (owner != null) owner.policyChanged(this,enabled);
        }
        DataCause cause;
        boolean remove() {
            owner = null;
            if (cause != null) {
                try { manager.unregisterTelephonyCallback(cause); }
                catch (RuntimeException unavailable) { android.util.Log.w("K4Network","Data cause cleanup failed"); }
                cause = null;
            }
            try {
                manager.unregisterTelephonyCallback(this);
                return true;
            } catch (RuntimeException unavailable) {
                android.util.Log.w("K4Network","Data policy cleanup failed");
                return false;
            }
        }
    }

    /**
     * Android's fail cause for the internet connection of the default data subscription. Only the state, the cause
     * number and the APN type bits are read: never the APN, its credentials or an address. The kernel log
     * (rmnet_dfc lines) is closed to SystemUI; a bug report taken by the tester carries it.
     */
    private static final class DataCause extends TelephonyCallback
            implements TelephonyCallback.PreciseDataConnectionStateListener {
        final DataPolicy bound;

        DataCause(DataPolicy bound) {
            this.bound = bound;
        }
        @Override public void onPreciseDataConnectionStateChanged(PreciseDataConnectionState state) {
            Session owner = bound.owner;
            // A queued callback may survive unregister.
            if (owner == null || owner.policy != bound) return;
            ApnSetting apn = state.getApnSetting();
            if (apn == null || (apn.getApnTypeBitmask() & ApnSetting.TYPE_DEFAULT) != ApnSetting.TYPE_DEFAULT) return;
            int code = state.getLastCauseCode();
            if (state.getState() == TelephonyManager.DATA_CONNECTED) owner.cause("ok");
            else if (state.getState() == TelephonyManager.DATA_DISCONNECTED && code > 0 && code <= 999999) {
                owner.cause("cause_" + code);
            }
        }
    }

    private final class Session {
        final ArrayList<Runnable> cleanup = new ArrayList<>();
        final HashMap<String,String> latest = new HashMap<>();
        final HashMap<String,Integer> counts = new HashMap<>();
        boolean interactive;
        boolean simDirty;
        boolean screenKnown;
        // A dark call can start and finish before the next screen broadcast.
        // Retain only the observed Wi-Fi switch at the boundary, never an ID.
        String darkWifi;
        boolean callGap;
        boolean observing;
        boolean wifiPending, wifiStopping, airplaneChanged;
        int dataPolicy; // 0 unavailable, -1 explicitly disabled, 1 enabled
        // Session-local subscription handles only. Never sent to the recorder.
        int policySub = -1, singleSub = -1;
        boolean dataMasked;

        // A radio-off broadcast can follow onLost. Hold the final disconnect
        // until recovery or wake so a subsequent disable can cancel it.
        void finishWifiLoss() {
            if (wifiPending) count("wifi_loss");
            wifiPending = false;
        }

        boolean live() { return current == this; }

        void send(String key, String value) {
            if (!live()) return;
            // The default subscription's policy cannot explain a second
            // SIM. Keep raw transport state and counters in latest/counts.
            // Re-evaluate only a known disconnect when eligibility changes.
            if ("data".equals(key)) {
                boolean refresh = value == null;
                if (refresh) value = latest.get(key);
                if (!interactive || value == null) return;
                boolean mask = singleSub >= 0 && singleSub == policySub && dataPolicy < 0 && "disconnected".equals(value);
                if (refresh && mask == dataMasked) return;
                dataMasked = mask;
                if (mask) value = UNKNOWN;
            }
            try { sink.event(key, value); }
            catch (RuntimeException failed) {
                // A failed consumer must not crash the SystemUI main thread.
                android.util.Log.w("K4Network","Event delivery failed");
            }
        }

        void change(String key, String value) {
            // Signal is only remembered by the moments: every report renews its age.
            if (key.startsWith("sig")) { if (live()) moment(key,value); return; }
            if (!live() || value.equals(latest.put(key, value))) return;
            moment(key, value);
            if (interactive) {
                send(key, value);
            }
            else {
                if ("airplane".equals(key)) {
                    airplaneChanged = true;
                    wifiPending = false;
                }
                if ("call".equals(key)) {
                    if ("active".equals(value)) {
                        if (counts.containsKey("call")) callGap = true;
                        darkWifi = latest.getOrDefault("wifi", UNKNOWN);
                    } else if (UNKNOWN.equals(value)) callGap = true;
                }
                // A later toggle cannot be attributed to an already ended call.
                if ("wifi".equals(key) && counts.containsKey("call")
                        && "idle".equals(latest.get("call"))) callGap = true;
                count(key);
            }
        }

        void moment(String key, String value) {
            try { sink.moment(key, value); }
            catch (RuntimeException failed) { android.util.Log.w("K4Network","Moment delivery failed"); }
        }

        // A dark SIM change is only counted, but the broadcast itself says whether
        // the card is there: nothing is read. TelephonyManager's ABSENT, PRESENT,
        // CARD_IO_ERROR and CARD_RESTRICTED are 1, 11, 8 and 9.
        void card(Intent intent) {
            int slot = intent.getIntExtra("android.telephony.extra.SLOT_INDEX",-1);
            int value = intent.getIntExtra("android.telephony.extra.SIM_STATE",-1);
            if ((slot == 0 || slot == 1) && (value == 1 || value == 8 || value == 9 || value == 11))
                moment("sim"+slot,value == 1 ? "absent" : "present");
        }

        void count(String key) {
            int old = counts.getOrDefault(key, 0);
            if (old < Integer.MAX_VALUE) counts.put(key, old + 1);
        }

        void screen(boolean active) {
            if (!live() || (screenKnown && interactive == active)) return;
            boolean woke = screenKnown && active;
            screenKnown = true;
            interactive = active;
            flow.screen(active);
            if (!live()) return;
            // The interval ends before the recorder stops listening. Its record leaves at the next wake.
            if (!active) discharge.sleep();
            send("screen",flag(active));
            if (!active || !live()) return;
            discharge.wake();
            if (woke) send("wake","interactive");
            boolean callChanged = counts.containsKey("call");
            if (callChanged) {
                if (airplaneChanged || (simDirty && singleSub < 0) || callGap) send("call_window",UNKNOWN);
                else if (darkWifi != null) send("call_window",darkWifi);
            }
            if (darkCause != null) send("data_cause",darkCause);
            darkCause = null;
            darkWifi = null;
            callGap = false;
            boolean standbyLoss = wifiPending;
            finishWifiLoss();
            for (Map.Entry<String,Integer> entry : counts.entrySet()) {
                String key = entry.getKey();
                send("off_"+key,Integer.toString(entry.getValue()));
                if (!"call".equals(key) && latest.containsKey(key)) send(key, latest.get(key));
            }
            counts.clear();
            if (simDirty || (dataPolicy < 0 && "disconnected".equals(latest.get("data")))) sim();
            else send("data",null);
            // Compare only after the radio sample and current policy are visible.
            if (callChanged) send("call",latest.get("call"));
            if (woke) firmware();
            if (woke && observing) {
                boolean enabled = "on".equals(latest.get("wifi")) && !wifiStopping
                        && "off".equals(latest.get("airplane"));
                send("standby_wifi",!enabled ? UNKNOWN :
                        "connected".equals(latest.get("wifi_network")) ? "ok" :
                        standbyLoss && "disconnected".equals(latest.get("wifi_network")) ? "bad" : UNKNOWN);
            }
            airplaneChanged = false;
            if (!observing && live()) {
                observing = true;
                try { observe(); }
                finally { if (!live()) close(); }
            }
        }

        // sys.wifi_fw_recovery is written by the wifi_watchdog root service. Read it only on
        // wake and on Wi-Fi state changes: no polling, no wakeups of our own.
        void firmware() {
            String raw;
            try { raw = SemSystemProperties.get("sys.wifi_fw_recovery"); }
            catch (RuntimeException | LinkageError e) { raw = null; }
            change("wifi_fw", fwState(raw));
            try { raw = SemSystemProperties.get("sys.wifi_dp_watchdog"); }
            catch (RuntimeException | LinkageError e) { raw = null; }
            String dp = dpState(raw);
            if (!UNKNOWN.equals(dp) || latest.containsKey("wifi_dp")) change("wifi_dp", dp);
        }

        void wifi(int state) {
            firmware();
            wifiStopping = state != WifiManager.WIFI_STATE_ENABLED;
            if (wifiStopping) wifiPending = false;
            if (state == WifiManager.WIFI_STATE_ENABLED) { change("wifi","on"); change("wifi_off","ok"); }
            else if (state == WifiManager.WIFI_STATE_DISABLED) { change("wifi","off"); change("wifi_off",wifiOff()); }
            else if (state == WifiManager.WIFI_STATE_UNKNOWN) change("wifi",UNKNOWN);
        }

        // Who asked for Wi-Fi off? Android keeps the user's (and the watchdog's "svc wifi") choice in
        // wifi_on: 1 means on was wanted. Airplane mode writes its own values.
        String wifiOff() {
            int wanted;
            try { wanted = Settings.Global.getInt(context.getContentResolver(),"wifi_on",-1); }
            catch (RuntimeException unavailable) { return UNKNOWN; }
            if (wanted < 0) return UNKNOWN;
            if (wanted != 1) return "ok";
            String airplane = latest.get("airplane");
            if ("on".equals(airplane)) return "ok";
            if (!"off".equals(airplane) || "recovering".equals(latest.get("wifi_fw"))
                    || "restarting".equals(latest.get("wifi_dp"))) return UNKNOWN;
            return "bad";
        }

        final BroadcastReceiver receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context ignored, Intent intent) {
                if (!live() || intent == null) return;
                String action = intent.getAction();
                if (Intent.ACTION_SCREEN_OFF.equals(action)) screen(false);
                else if (Intent.ACTION_SCREEN_ON.equals(action)) screen(true);
                else if (Intent.ACTION_AIRPLANE_MODE_CHANGED.equals(action))
                    change("airplane",intent.hasExtra("state") ? flag(intent.getBooleanExtra("state",false)) : UNKNOWN);
                else if (WifiManager.WIFI_STATE_CHANGED_ACTION.equals(action))
                    wifi(intent.getIntExtra(WifiManager.EXTRA_WIFI_STATE,WifiManager.WIFI_STATE_UNKNOWN));
                else if (Intent.ACTION_BATTERY_CHANGED.equals(action)) {
                    int plugged = intent.getIntExtra(BatteryManager.EXTRA_PLUGGED,-1);
                    change("charging",plugged < 0 ? UNKNOWN : flag(plugged != 0));
                    discharge.battery(plugged,intent.getIntExtra(BatteryManager.EXTRA_TEMPERATURE,-1));
                    change("battery",!intent.hasExtra(BatteryManager.EXTRA_BATTERY_LOW) ? UNKNOWN :
                            intent.getBooleanExtra(BatteryManager.EXTRA_BATTERY_LOW,false) ? "low" : "normal");
                }
            }
        };

        // A passive callback for each transport. Keep only handles in memory to
        // distinguish handovers. Losing one of two networks is not a disconnect.
        final class Transport extends ConnectivityManager.NetworkCallback {
            final String key;
            final int type;
            final HashSet<Network> seen = new HashSet<>();

            Transport(String key, int type) {
                this.key = key;
                this.type = type;
            }

            @Override public void onAvailable(Network n) {
                if (live() && seen.add(n)) {
                    if (!interactive && type == NetworkCapabilities.TRANSPORT_WIFI) finishWifiLoss();
                    change(key,"connected");
                    // Also a second network: the moments learn which SIM carries data.
                    if ("data".equals(key)) moment("data_network","available");
                }
            }
            @Override public void onCapabilitiesChanged(Network n, NetworkCapabilities c) {
                if (type != NetworkCapabilities.TRANSPORT_WIFI || !live() || !seen.contains(n)) return;
                String before = latest.get("wifi_valid"), now = validity(c);
                change("wifi_valid",now);
                // Signal changes arrive here too: read the watchdog only when the verdict moved.
                if (!now.equals(before)) firmware();
            }
            @Override public void onLost(Network n) {
                if (!live() || !seen.remove(n) || !seen.isEmpty()) return;
                if (!interactive && type == NetworkCapabilities.TRANSPORT_WIFI && "off".equals(latest.get("airplane")))
                    wifiPending = !wifiStopping && "on".equals(latest.get("wifi"));
                // Loss can precede the subscription notification. Recheck only
                // before suppressing a real loss, and defer dark reads to wake.
                if (interactive && "data".equals(key) && dataPolicy < 0) sim();
                change(key,"disconnected");
                if (type == NetworkCapabilities.TRANSPORT_WIFI && latest.containsKey("wifi_valid")) {
                    change("wifi_valid",UNKNOWN);
                    firmware();
                }
            }
        }

        void watch(ArrayList<Transport> active, String key, int transport) {
            try {
                ConnectivityManager cm = context.getSystemService(ConnectivityManager.class);
                NetworkRequest request = new NetworkRequest.Builder().addTransportType(transport)
                        .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET).build();
                Transport callback = new Transport(key,transport);
                cm.registerNetworkCallback(request, callback, new Handler(Looper.getMainLooper()));
                cleanup.add(() -> cm.unregisterNetworkCallback(callback));
                active.add(callback);
            } catch (RuntimeException unavailable) { change(key,UNKNOWN); }
        }

        // Which network apps use when they name none.
        void defaultNetwork() {
            try {
                ConnectivityManager cm = context.getSystemService(ConnectivityManager.class);
                ConnectivityManager.NetworkCallback callback = new ConnectivityManager.NetworkCallback() {
                    @Override public void onCapabilitiesChanged(Network n, NetworkCapabilities c) {
                        if (!live()) return;
                        change("default_net",transport(c));
                        flow.mobile(c.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR));
                        flow.wifi("wifi".equals(transport(c)));
                    }
                    @Override public void onLost(Network n) {
                        if (!live()) return;
                        change("default_net","none");
                        flow.mobile(false);
                    }
                };
                cm.registerDefaultNetworkCallback(callback, new Handler(Looper.getMainLooper()));
                cleanup.add(() -> cm.unregisterNetworkCallback(callback));
            } catch (RuntimeException unavailable) { change("default_net",UNKNOWN); }
        }

        // Android restarting the Wi-Fi stack. It gives apps no reason for it.
        void wifiRestarts() {
            try {
                WifiManager wifi = context.getSystemService(WifiManager.class);
                WifiManager.SubsystemRestartTrackingCallback callback = new WifiManager.SubsystemRestartTrackingCallback() {
                    @Override public void onSubsystemRestarting() { if (live()) change("wifi_restart","begin"); }
                    @Override public void onSubsystemRestarted() { if (live()) change("wifi_restart","end"); }
                };
                wifi.registerSubsystemRestartTrackingCallback(context.getMainExecutor(),callback);
                cleanup.add(() -> wifi.unregisterSubsystemRestartTrackingCallback(callback));
            } catch (RuntimeException | LinkageError unavailable) {
                android.util.Log.w("K4Network","Wi-Fi restart tracking unavailable");
            }
        }

        void networks() {
            ArrayList<Transport> active = new ArrayList<>();
            watch(active,"wifi_network",NetworkCapabilities.TRANSPORT_WIFI);
            watch(active,"data",NetworkCapabilities.TRANSPORT_CELLULAR);
            if (active.isEmpty()) return;
            // No initial callback when disconnected. Take one shared snapshot
            // after both callbacks are registered and the screen is on.
            try {
                ConnectivityManager cm = context.getSystemService(ConnectivityManager.class);
                for (Network n : cm.getAllNetworks()) {
                    NetworkCapabilities c = cm.getNetworkCapabilities(n);
                    if (c != null && c.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                            && c.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN)
                            && c.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_RESTRICTED)
                            && c.hasCapability(NetworkCapabilities.NET_CAPABILITY_TRUSTED)) {
                        for (Transport t : active) if (c.hasTransport(t.type)) t.seen.add(n);
                    }
                }
                for (Transport t : active)
                    change(t.key,t.seen.isEmpty() ? "disconnected" : "connected");
            } catch (RuntimeException unavailable) {
                for (Transport t : active) {
                    t.seen.clear();
                    change(t.key,UNKNOWN);
                }
            }
        }

        String presence(int state) {
            switch (state) {
                case TelephonyManager.SIM_STATE_ABSENT: return "absent";
                case TelephonyManager.SIM_STATE_READY:
                case TelephonyManager.SIM_STATE_PIN_REQUIRED:
                case TelephonyManager.SIM_STATE_PUK_REQUIRED:
                case TelephonyManager.SIM_STATE_NETWORK_LOCKED:
                case TelephonyManager.SIM_STATE_PERM_DISABLED:
                case TelephonyManager.SIM_STATE_CARD_IO_ERROR:
                case TelephonyManager.SIM_STATE_CARD_RESTRICTED:
                    return "present";
                default: return UNKNOWN;
            }
        }

        String slot(TelephonyManager tm, int i) {
            try { return presence(tm.getSimState(i)); }
            catch (RuntimeException unavailable) { return UNKNOWN; }
        }

        void simState(String key, String value, boolean waking) {
            // Count only an observed net loss; subscription notifications alone
            // cannot prove how many SIM changes took place during standby.
            if (waking && "present".equals(latest.get(key)) && "absent".equals(value))
                send("off_"+key+"_loss","1");
            change(key,value);
        }

        void sim() {
            if (!live()) return;
            if (!interactive) {
                simDirty = true;
                count("subscriptions");
                return;
            }
            boolean waking = simDirty && !airplaneChanged && "off".equals(latest.get("airplane"));
            simDirty = false;
            try {
                TelephonyManager tm = context.getSystemService(TelephonyManager.class);
                int slots = tm.getActiveModemCount();
                String a = slots > 0 ? slot(tm,0) : UNKNOWN;
                String b = slots > 1 ? slot(tm,1) : UNKNOWN;
                String boot = simBoot.sample(slots,new String[]{a,b},!"off".equals(latest.get("airplane")));
                if (boot != null) change("sim_boot",boot);
                // Unknown presence suspends masking. A later complete sample can
                // reuse the callback only for the same sole data subscription.
                boolean complete = (slots == 1 || slots == 2) && !UNKNOWN.equals(a)
                        && (slots == 1 || !UNKNOWN.equals(b));
                int sole = !complete ? -1 : "present".equals(a)
                        ? (slots == 1 || "absent".equals(b) ? 0 : -1)
                        : "present".equals(b) ? 1 : -1;
                int previousSub = singleSub;
                singleSub = -1;
                if (sole >= 0) {
                    try { singleSub = SubscriptionManager.getSubscriptionId(sole); }
                    catch (RuntimeException unavailable) { /* Presence is still observable. */ }
                }
                int currentDefault = defaultData();
                if (previousSub >= 0 && (previousSub != singleSub || currentDefault != singleSub))
                    send("subscriptions",UNKNOWN);
                if ((complete && sole < 0) || (singleSub >= 0 && singleSub != policySub)
                        || (currentDefault >= 0 && currentDefault != policySub)) {
                    dataPolicy = 0;
                    policySub = -1;
                }
                // An unavailable default suspends attribution without erasing
                // the observed intent. A confirmed replacement above retires it.
                if (currentDefault < 0) singleSub = -1;
                simState("sim0",a,waking);
                simState("sim1",b,waking);
                simState("sim","present".equals(a) || "present".equals(b) ? "present" :
                        "absent".equals(a) && (slots == 1 || "absent".equals(b)) ? "absent" : UNKNOWN,waking);
                bindPolicy(tm,currentDefault);
                sims.bind(tm,slots);
                send("data",null);
            } catch (RuntimeException unavailable) { missingSim(); }
        }

        final K4Sims sims = new K4Sims(context, this::change);

        void missingSim() {
            if (singleSub >= 0) send("subscriptions",UNKNOWN);
            singleSub = -1;
            send("data",null);
            change("sim0",UNKNOWN);
            change("sim1",UNKNOWN);
            change("sim",UNKNOWN);
        }

        int defaultData() {
            try { return SubscriptionManager.getDefaultDataSubscriptionId(); }
            catch (RuntimeException unavailable) { return -1; }
        }

        DataPolicy policy;
        boolean policyCleanupFailed;

        String lastCause, darkCause;

        // "ok" only ends an earlier failure. While dark, the latest failure waits for the next wake.
        void cause(String value) {
            if (!live() || value.equals(lastCause) || (lastCause == null && "ok".equals(value))) return;
            lastCause = value;
            moment("data_cause",value);
            if (interactive) send("data_cause",value);
            else if (!"ok".equals(value)) darkCause = value;
        }

        void retirePolicy() {
            DataPolicy old = policy;
            policy = null;
            dataPolicy = 0;
            policySub = -1;
            if (old != null && !old.remove()) {
                pendingRemoval = old;
                policyCleanupFailed = true;
            }
        }

        void bindPolicy(TelephonyManager tm, int sub) {
            if (sub < 0 || sub == Integer.MAX_VALUE || policyCleanupFailed
                    || (policy != null && policy.sub == sub)) return;
            retirePolicy();
            // Another subscription's failure: keep "ok" able to end it, but do not treat the same cause as a repeat.
            if (lastCause != null && !"ok".equals(lastCause)) lastCause = "";
            if (policyCleanupFailed) return;
            try {
                TelephonyManager bound = tm.createForSubscriptionId(sub);
                if (bound == null) return;
                DataPolicy next = new DataPolicy(bound,sub,this);
                policy = next;
                bound.registerTelephonyCallback(context.getMainExecutor(),next);
                // Separate callback: a build that refuses precise state keeps the data policy.
                try {
                    DataCause cause = new DataCause(next);
                    bound.registerTelephonyCallback(context.getMainExecutor(),cause);
                    next.cause = cause;
                } catch (RuntimeException unavailable) {
                    android.util.Log.w("K4Network","Data cause unavailable");
                }
            } catch (RuntimeException unavailable) {
                retirePolicy();
                android.util.Log.w("K4Network","Data policy unavailable");
            }
        }

        void policyChanged(DataPolicy source, boolean enabled) {
            // Queued callbacks may survive unregister, including A-B-A.
            if (!live() || policy != source) return;
            policySub = source.sub;
            dataPolicy = enabled ? 1 : -1;
            // The user's switch. Without it a loss on a dual SIM phone can be a manual toggle.
            change("data_on",flag(enabled));
            if (interactive && !enabled && "disconnected".equals(latest.get("data"))) sim();
            else if (interactive) send("data",null);
        }

        final K4Flow flow = new K4Flow(context, (key, value) -> {
            if (live()) sink.event(key, value);
        });
        final K4SimBoot simBoot = new K4SimBoot(context);
        final K4Discharge discharge = new K4Discharge(context,this::send);
        final K4Audio audio = new K4Audio(context, (key, value) -> {
            if (live()) sink.event(key, value);
        });
        String phase;
        void phase(String next) {
            if (!live() || next.equals(phase)) return;
            phase = next;
            send("call_phase", next);
            try { audio.phase(next); }
            catch (RuntimeException | LinkageError unavailable) { send("audio_gap", "dropped"); }
        }

        final class Calls extends TelephonyCallback implements TelephonyCallback.CallStateListener {
            @Override public void onCallStateChanged(int state) {
                phase(state == TelephonyManager.CALL_STATE_IDLE ? "idle" :
                        state == TelephonyManager.CALL_STATE_RINGING ? "ringing" :
                        state == TelephonyManager.CALL_STATE_OFFHOOK ? "offhook" : UNKNOWN);
                change("call",state == TelephonyManager.CALL_STATE_IDLE ? "idle" :
                        state == TelephonyManager.CALL_STATE_OFFHOOK ||
                        state == TelephonyManager.CALL_STATE_RINGING ? "active" : UNKNOWN);
            }
        }

        // The phone process (uid radio) sends this one, and a receiver that is not
        // exported gets nothing from it. The action is protected: only the system sends it.
        final BroadcastReceiver cards = new BroadcastReceiver() {
            @Override public void onReceive(Context ignored, Intent intent) {
                if (live() && intent != null && SIM_CARD_STATE.equals(intent.getAction())) card(intent);
            }
        };

        void open() {
            try {
                IntentFilter filter = new IntentFilter(Intent.ACTION_SCREEN_OFF);
                filter.addAction(Intent.ACTION_SCREEN_ON);
                filter.addAction(Intent.ACTION_AIRPLANE_MODE_CHANGED);
                filter.addAction(Intent.ACTION_BATTERY_CHANGED);
                filter.addAction(WifiManager.WIFI_STATE_CHANGED_ACTION);
                context.registerReceiver(receiver,filter,Context.RECEIVER_NOT_EXPORTED);
                cleanup.add(() -> context.unregisterReceiver(receiver));
                context.registerReceiver(cards,new IntentFilter(SIM_CARD_STATE),Context.RECEIVER_EXPORTED);
                cleanup.add(() -> context.unregisterReceiver(cards));
                screen(context.getSystemService(PowerManager.class).isInteractive());
            } catch (RuntimeException unavailable) {
                send("screen",UNKNOWN);
                close();
            }
        }

        void observe() {
            if (pendingRemoval != null) {
                if (pendingRemoval.remove()) pendingRemoval = null;
                else policyCleanupFailed = true;
            }
            try {
                int value = Settings.Global.getInt(context.getContentResolver(),Settings.Global.AIRPLANE_MODE_ON,-1);
                change("airplane",value == 1 ? "on" : value == 0 ? "off" : UNKNOWN);
            } catch (RuntimeException unavailable) { change("airplane",UNKNOWN); }
            try {
                wifi(context.getSystemService(WifiManager.class).getWifiState());
            } catch (RuntimeException unavailable) { change("wifi",UNKNOWN); }
            networks();
            defaultNetwork();
            wifiRestarts();
            try {
                SubscriptionManager sm = context.getSystemService(SubscriptionManager.class);
                SubscriptionManager.OnSubscriptionsChangedListener listener =
                        new SubscriptionManager.OnSubscriptionsChangedListener() {
                            @Override public void onSubscriptionsChanged() { sim(); }
                        };
                sm.addOnSubscriptionsChangedListener(context.getMainExecutor(),listener);
                cleanup.add(() -> sm.removeOnSubscriptionsChangedListener(listener));
                sim();
            } catch (RuntimeException unavailable) { missingSim(); }
            try {
                TelephonyManager tm = context.getSystemService(TelephonyManager.class);
                cleanup.add(audio::close);
                try { audio.open(); }
                catch (RuntimeException | LinkageError unavailable) { send("audio_gap", UNKNOWN); }
                Calls calls = new Calls();
                tm.registerTelephonyCallback(context.getMainExecutor(), calls);
                cleanup.add(() -> tm.unregisterTelephonyCallback(calls));
            } catch (RuntimeException unavailable) { phase(UNKNOWN); change("call",UNKNOWN); }
            try {
                PowerManager pm = context.getSystemService(PowerManager.class);
                PowerManager.OnThermalStatusChangedListener thermal = value ->
                        change("thermal",value >= 0 && value <= 6 ? Integer.toString(value) : UNKNOWN);
                pm.addThermalStatusListener(context.getMainExecutor(),thermal);
                cleanup.add(() -> pm.removeThermalStatusListener(thermal));
            } catch (RuntimeException unavailable) { change("thermal",UNKNOWN); }
        }

        void close() {
            retirePolicy();
            flow.stop();
            sims.close();
            for (Runnable action : cleanup) {
                try { action.run(); }
                catch (RuntimeException | LinkageError unavailable) {
                    android.util.Log.w("K4Network","Listener cleanup failed");
                }
            }
            cleanup.clear();
            latest.clear();
            counts.clear();
        }
    }
}
