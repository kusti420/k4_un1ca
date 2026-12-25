package com.android.systemui.k4;

import android.app.AppOpsManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageInstaller;
import android.media.AudioManager;
import android.net.NetworkInfo;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.telephony.PreciseCallState;
import android.telephony.SubscriptionManager;
import android.telephony.SubscriptionInfo;
import android.telephony.TelephonyCallback;
import android.telephony.TelephonyCallback$PreciseCallStateListener;
import android.telephony.TelephonyManager;
import java.io.File;
import java.util.ArrayList;
import java.util.HashMap;

/**
 * Listens for the steps of the actions in K4PathTable while the recorder is on and writes them to
 * their own ring. Callbacks only: no polling, no wake lock. Main thread, except the ring's disk work.
 */
final class K4Steps {
    private static final String CAMERA = "com.sec.android.app.camera";
    private static final int PUSH_AFTER = 400;   // lines, well before the ring loses one
    private static K4Persist ring;
    private final Context context;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final ArrayList<Runnable> cleanup = new ArrayList<>();
    private final HashMap<Integer,Runnable> lines = new HashMap<>();
    private final K4StepMap map = new K4StepMap(this::line);
    private boolean live;
    private int unsent;
    private long asleep;

    K4Steps(Context context) {
        this.context = context;
        send = () -> K4RadioCall.path(context,journal(context));
    }

    private static synchronized K4Persist ring(Context c) {
        if (ring == null) ring = new K4Persist(new File(c.getFilesDir(),"k4paths"),64*1024);
        return ring;
    }

    private void line(long at, String action, String value) {
        if (!live) return;
        long slept = SystemClock.elapsedRealtime()-SystemClock.uptimeMillis();
        // A wait counts awake time only: nothing answers while the phone sleeps.
        if (slept-asleep >= 1000) { asleep = slept; put(at,"mark","sleep_"+Long.toString(slept,36)); }
        // Again after every hand-over, so that a full ring still has one.
        if (unsent == 0) clock(at);
        put(at,action,value);
        if (++unsent >= PUSH_AFTER) push(1000);
        else save();
    }
    /** What the phone's clock says about the moment it started: another value after the clock was changed. */
    private void clock(long at) { put(at,"mark","clock_"+Long.toString(Math.max(0,System.currentTimeMillis()-SystemClock.elapsedRealtime()),36)); }
    private void put(long at, String action, String value) {
        ring(context).append(at+"\t"+action+"\t"+value+"\tunknown\n");
    }
    private boolean saving;
    private void save() {
        if (saving) return;
        saving = true;
        // Handler time stands still while the phone sleeps: this never wakes it.
        main.postDelayed(() -> { saving = false; K4RadioCall.run(() -> ring(context).flush(SystemClock.elapsedRealtime(),true)); },2000);
    }

    /** Settings keeps the results; a push after camera use also makes it read the camera's steps. */
    private final Runnable send;
    private void push(long delay) {
        unsent = 0;
        main.removeCallbacks(send);
        main.postDelayed(send,delay);
    }

    /** Runs on the caller's worker or binder thread: reads two small files. */
    static java.util.function.Supplier<Bundle> journal(Context c) {
        return () -> {
            Bundle out = new Bundle();
            K4Persist disk = ring(c);
            disk.flush(SystemClock.elapsedRealtime(),true);
            if (disk.ready()) {
                out.putString("paths",disk.current());
                out.putString("paths_previous",disk.previous());
                out.putLong("paths_previous_start",disk.previousStart());
            }
            out.putInt("paths_lost",disk.lost());
            return out;
        };
    }
    /** Done when it returns: Settings reads the ring again right after. */
    static void clear(Context c) { ring(c).clear(); }

    private interface Task { void run(); }
    // One source that a build refuses must not cost the others.
    private void part(Task task) {
        try { task.run(); }
        catch (RuntimeException | LinkageError unavailable) { android.util.Log.w("K4Steps","A step source is unavailable"); }
    }

    void start() {
        live = true;
        int boot = Settings.Global.getInt(context.getContentResolver(),Settings.Global.BOOT_COUNT,0);
        long now = SystemClock.elapsedRealtime();
        K4RadioCall.run(() -> ring(context).open(K4Persist.bootId(),(System.currentTimeMillis()-SystemClock.elapsedRealtime())/1000));
        line(now,"mark","begin_"+Math.max(boot,0));
        part(() -> {
            IntentFilter filter = new IntentFilter(Intent.ACTION_USER_PRESENT);
            filter.addAction("android.intent.action.USER_SWITCHED");
            filter.addAction(Intent.ACTION_TIME_CHANGED);
            filter.addAction("android.net.wifi.STATE_CHANGE");
            filter.addAction("android.net.wifi.WIFI_STATE_CHANGED");
            filter.addAction("android.bluetooth.adapter.action.STATE_CHANGED");
            filter.addAction("android.nfc.action.ADAPTER_STATE_CHANGED");
            filter.addAction("android.bluetooth.a2dp.profile.action.CONNECTION_STATE_CHANGED");
            filter.addAction("android.bluetooth.headset.profile.action.CONNECTION_STATE_CHANGED");
            // All protected broadcasts; Bluetooth and NFC send them from their own uid.
            context.registerReceiver(receiver,filter,Context.RECEIVER_EXPORTED);
            cleanup.add(() -> context.unregisterReceiver(receiver));
        });
        part(() -> {
            AudioManager audio = context.getSystemService(AudioManager.class);
            AudioManager.OnModeChangedListener listener = mode -> { if (live) map.audio(mode,SystemClock.elapsedRealtime()); };
            audio.addOnModeChangedListener(context.getMainExecutor(),listener);
            cleanup.add(() -> audio.removeOnModeChangedListener(listener));
        });
        part(() -> {
            PackageInstaller installer = context.getPackageManager().getPackageInstaller();
            installer.registerSessionCallback(sessions,main);
            cleanup.add(() -> installer.unregisterSessionCallback(sessions));
        });
        part(() -> {
            AppOpsManager ops = context.getSystemService(AppOpsManager.class);
            AppOpsManager.OnOpActiveChangedListener listener = (op,uid,pkg,active) -> {
                if (live && CAMERA.equals(pkg) && !active) push(1500);
            };
            ops.startWatchingActive(new String[]{AppOpsManager.OPSTR_CAMERA},context.getMainExecutor(),listener);
            cleanup.add(() -> ops.stopWatchingActive(listener));
        });
        part(() -> {
            SubscriptionManager subs = context.getSystemService(SubscriptionManager.class);
            SubscriptionManager.OnSubscriptionsChangedListener listener = new SubscriptionManager.OnSubscriptionsChangedListener() {
                @Override public void onSubscriptionsChanged() { if (live) part(K4Steps.this::sims); }
            };
            subs.addOnSubscriptionsChangedListener(context.getMainExecutor(),listener);
            cleanup.add(() -> subs.removeOnSubscriptionsChangedListener(listener));
        });
        push(30000);   // once: what the last boot left, and this start's own steps
    }

    void stop() {
        line(SystemClock.elapsedRealtime(),"mark","stop");
        live = false;
        main.removeCallbacks(send);
        for (Runnable task : cleanup) part(task::run);
        for (Runnable task : lines.values()) part(task::run);
        cleanup.clear();
        lines.clear();
        K4RadioCall.run(() -> ring(context).flush(SystemClock.elapsedRealtime(),true));
    }

    private static final class Calls extends TelephonyCallback implements TelephonyCallback$PreciseCallStateListener {
        final java.util.function.Consumer<PreciseCallState> to;
        Calls(java.util.function.Consumer<PreciseCallState> to) { this.to = to; }
        @Override public void onPreciseCallStateChanged(PreciseCallState state) { to.accept(state); }
    }

    private void sims() {
        java.util.List<SubscriptionInfo> now = context.getSystemService(SubscriptionManager.class).getActiveSubscriptionInfoList();
        java.util.HashSet<Integer> wanted = new java.util.HashSet<>();
        if (now != null) for (SubscriptionInfo info : now) wanted.add(info.getSubscriptionId());
        for (Integer old : new ArrayList<>(lines.keySet())) if (!wanted.contains(old)) {
            part(lines.remove(old)::run);
            map.gone(old,SystemClock.elapsedRealtime());
        }
        for (int sub : wanted) {
            if (lines.containsKey(sub)) continue;
            TelephonyManager phone = context.getSystemService(TelephonyManager.class).createForSubscriptionId(sub);
            Calls calls = new Calls(s -> {
                if (live) map.call(sub,s.getForegroundCallState(),s.getRingingCallState(),s.getBackgroundCallState(),SystemClock.elapsedRealtime());
            });
            phone.registerTelephonyCallback(context.getMainExecutor(),calls);
            lines.put(sub,() -> phone.unregisterTelephonyCallback(calls));
        }
    }

    private final PackageInstaller.SessionCallback sessions = new PackageInstaller.SessionCallback() {
        @Override public void onCreated(int id) { if (live) map.installing(id,SystemClock.elapsedRealtime()); }
        @Override public void onBadgingChanged(int id) {}
        @Override public void onActiveChanged(int id, boolean active) {}
        @Override public void onProgressChanged(int id, float progress) {}
        @Override public void onFinished(int id, boolean ok) { if (live) map.installed(id,ok,SystemClock.elapsedRealtime()); }
    };

    private final BroadcastReceiver receiver = new BroadcastReceiver() {
        @Override public void onReceive(Context c, Intent intent) {
            // A sticky one tells the state at registration, not a step.
            if (!live || isInitialStickyBroadcast() || intent.getAction() == null) return;
            long now = SystemClock.elapsedRealtime();
            try {
                switch (intent.getAction()) {
                    case Intent.ACTION_USER_PRESENT: map.unlocked(now); break;
                    case "android.intent.action.USER_SWITCHED": line(now,"mark","user"); break;
                    case Intent.ACTION_TIME_CHANGED: clock(now); save(); break;
                    case "android.net.wifi.WIFI_STATE_CHANGED": map.wifiSwitch(intent.getIntExtra("wifi_state",-1),now); break;
                    case "android.bluetooth.adapter.action.STATE_CHANGED": map.bluetoothSwitch(intent.getIntExtra("android.bluetooth.adapter.extra.STATE",-1),now); break;
                    case "android.net.wifi.STATE_CHANGE":
                        NetworkInfo info = intent.getParcelableExtra("networkInfo",NetworkInfo.class);
                        if (info != null) map.wifi(info.getDetailedState().name(),now);
                        break;
                    case "android.nfc.action.ADAPTER_STATE_CHANGED":
                        map.nfc(intent.getIntExtra("android.nfc.extra.ADAPTER_STATE",0),now); break;
                    default:
                        Object device = intent.getParcelableExtra("android.bluetooth.device.extra.DEVICE",android.bluetooth.BluetoothDevice.class);
                        if (device != null) map.bluetooth(intent.getAction().contains("a2dp") ? "bt_audio" : "bt_call",device,
                                intent.getIntExtra("android.bluetooth.profile.extra.STATE",-1),now);
                }
            } catch (RuntimeException | LinkageError unreadable) { /* this step is missing, not invented */ }
        }
    };
}
