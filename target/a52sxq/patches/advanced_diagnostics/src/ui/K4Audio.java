package com.android.systemui.k4;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.util.Log;
import java.util.ArrayList;
import java.util.HashMap;

/** Main-thread passive framework observations. No claim about HAL paths or audibility. */
final class K4Audio {
    private static final String UNKNOWN = "unknown";
    private final Context context;
    private final K4Network.Sink sink;
    private Session current;

    K4Audio(Context context, K4Network.Sink sink) {
        this.context = context;
        this.sink = sink;
    }

    void open() {
        if (current != null) return;
        current = new Session();
        current.register();
    }

    void close() {
        Session previous = current;
        current = null;
        if (previous != null) previous.unregister();
    }

    void phase(String value) {
        if (current != null) current.phase(value);
    }

    private static String mode(int value) {
        switch (value) {
            case AudioManager.MODE_NORMAL: return "normal";
            case AudioManager.MODE_RINGTONE: return "ringtone";
            case AudioManager.MODE_IN_CALL: return "call";
            case AudioManager.MODE_IN_COMMUNICATION: return "communication";
            default: return value < 0 ? UNKNOWN : "other";
        }
    }

    private static String route(AudioDeviceInfo device) {
        if (device == null) return "none";
        switch (device.getType()) {
            case AudioDeviceInfo.TYPE_BUILTIN_EARPIECE: return "earpiece";
            case AudioDeviceInfo.TYPE_BUILTIN_SPEAKER:
            case AudioDeviceInfo.TYPE_BUILTIN_SPEAKER_SAFE: return "speaker";
            case AudioDeviceInfo.TYPE_WIRED_HEADSET:
            case AudioDeviceInfo.TYPE_WIRED_HEADPHONES: return "wired";
            case AudioDeviceInfo.TYPE_BLUETOOTH_SCO:
            case AudioDeviceInfo.TYPE_BLUETOOTH_A2DP:
            case AudioDeviceInfo.TYPE_BLE_HEADSET:
            case AudioDeviceInfo.TYPE_BLE_SPEAKER:
            case AudioDeviceInfo.TYPE_HEARING_AID: return "bluetooth";
            case AudioDeviceInfo.TYPE_USB_DEVICE:
            case AudioDeviceInfo.TYPE_USB_HEADSET:
            case AudioDeviceInfo.TYPE_USB_ACCESSORY: return "usb";
            case AudioDeviceInfo.TYPE_UNKNOWN: return UNKNOWN;
            default: return "other";
        }
    }

    private interface Sample { String read(); }

    private final class Session {
        final ArrayList<Runnable> cleanup = new ArrayList<>();
        final HashMap<String,String> latest = new HashMap<>();
        AudioManager audio;
        boolean incomplete;
        String active;

        boolean live() { return current == this && active != null; }

        void emit(String key, String value) {
            if (!live() || value.equals(latest.get(key))) return;
            try {
                sink.event(key, value);
                latest.put(key, value);
            } catch (RuntimeException | LinkageError failure) {
                latest.remove(key);
                if (!"audio_gap".equals(key)) emit("audio_gap", "dropped");
                else Log.w("K4Audio", "Event delivery failed");
            }
        }

        void sample(String key, Sample observation) {
            if (!live()) return;
            String value;
            try { value = observation.read(); }
            catch (RuntimeException | LinkageError unavailable) { value = UNKNOWN; }
            emit(key, value);
            if (UNKNOWN.equals(value)) emit("audio_gap", UNKNOWN);
        }

        void mute() {
            sample("mic_mute", () -> audio.isMicrophoneMute() ? "on" : "off");
        }

        void phase(String value) {
            if (!"ringing".equals(value) && !"offhook".equals(value)) {
                if (!"idle".equals(value)) emit("audio_gap", UNKNOWN);
                active = null;
                latest.clear();
                return;
            }
            if (value.equals(active)) return;
            active = value;
            if (incomplete) emit("audio_gap", UNKNOWN);
            sample("audio_mode", () -> mode(audio.getMode()));
            sample("comm_route", () -> route(audio.getCommunicationDevice()));
            mute();
        }

        void register() {
            try { audio = context.getSystemService(AudioManager.class); }
            catch (RuntimeException | LinkageError unavailable) { incomplete = true; }
            if (audio == null) {
                incomplete = true;
                return;
            }
            try {
                AudioManager.OnModeChangedListener listener =
                        value -> sample("audio_mode", () -> mode(value));
                audio.addOnModeChangedListener(context.getMainExecutor(), listener);
                cleanup.add(() -> audio.removeOnModeChangedListener(listener));
            } catch (RuntimeException | LinkageError unavailable) { incomplete = true; }
            try {
                AudioManager.OnCommunicationDeviceChangedListener listener =
                        device -> sample("comm_route", () -> route(device));
                audio.addOnCommunicationDeviceChangedListener(context.getMainExecutor(), listener);
                cleanup.add(() -> audio.removeOnCommunicationDeviceChangedListener(listener));
            } catch (RuntimeException | LinkageError unavailable) { incomplete = true; }
            try {
                BroadcastReceiver receiver = new BroadcastReceiver() {
                    @Override public void onReceive(Context unused, Intent intent) {
                        if (intent != null && AudioManager.ACTION_MICROPHONE_MUTE_CHANGED
                                .equals(intent.getAction())) mute();
                    }
                };
                context.registerReceiver(receiver,
                        new IntentFilter(AudioManager.ACTION_MICROPHONE_MUTE_CHANGED),
                        Context.RECEIVER_NOT_EXPORTED);
                cleanup.add(() -> context.unregisterReceiver(receiver));
            } catch (RuntimeException | LinkageError unavailable) { incomplete = true; }
        }

        void unregister() {
            for (Runnable action : cleanup) {
                try { action.run(); }
                catch (RuntimeException | LinkageError failure) {
                    Log.w("K4Audio", "Listener cleanup failed");
                }
            }
            cleanup.clear();
            latest.clear();
        }
    }
}
