package com.android.systemui.k4;

import java.util.HashMap;
import java.util.Map;

/**
 * Turns framework callbacks into step lines "action, run_step". It judges nothing: Settings owns the
 * state of an action (K4PathRun). A run is found by its subscription, device or session, never by
 * time. Those keys stay in memory; only the run number is written. No Android classes.
 * How a run ends: c_ = its reason is known and is nobody's fault, u_ = it ended and nothing says why.
 */
final class K4StepMap {
    interface Sink { void line(long at, String action, String value); }

    private final Sink sink;
    private final Map<Object,String> open = new HashMap<>();
    private final Map<Object,int[]> calls = new HashMap<>();   // foreground, ringing, background
    private long last;
    private boolean inCall;   // the call held the sound path

    K4StepMap(Sink sink) { this.sink = sink; }

    private static Object key(String action, Object id) { return new java.util.AbstractMap.SimpleEntry<>(action,id); }
    private boolean running(String action, Object id) { return open.containsKey(key(action,id)); }

    private void begin(String action, Object id, String step, long at) {
        last = Math.max(at,last+1);   // unique also when two runs begin in the same millisecond
        open.put(key(action,id),Long.toString(last,36));
        step(action,id,step,at);
    }
    private void step(String action, Object id, String step, long at) {
        String run = open.get(key(action,id));
        if (run != null) sink.line(at,action,run+"_"+step);
    }
    private void end(String action, Object id, String step, long at) {
        step(action,id,step,at);
        open.remove(key(action,id));
    }

    // PreciseCallState: 0 idle, 1 active, 2 holding, 3 dialing, 4 alerting, 5 incoming, 6 waiting, 7 disconnected, 8 disconnecting
    private static boolean busy(int state) { return state > 0 && state != 7; }

    /** A line can hold three calls at once: each place is followed by itself. */
    void call(Object line, int foreground, int ringing, int background, long at) {
        int[] now = {Math.max(foreground,0),Math.max(ringing,0),Math.max(background,0)}, was = calls.put(line,now);
        if (was == null) was = new int[3];
        if (now[1] != was[1]) {
            if (busy(now[1]) && now[1] != 8) { if (!busy(was[1])) begin("call_answer",line,"ringing",at); }
            // Taken only when a call became active with it: a waiting call may ring off beside another one.
            else end("call_answer",line,now[0] == 1 && (was[0] != 1 || now[2] == 2 && was[2] != 2) ? "answered" : "c_hung_up",at);
        }
        if (now[0] != was[0]) switch (now[0]) {
            case 3: if (!running("call_start",line)) begin("call_start",line,"dialing",at); break;
            case 4: step("call_start",line,"alerting",at); break;
            case 1: end("call_start",line,"answered",at); break;
            case 2: break;
            default: end("call_start",line,"c_hung_up",at); break;
        }
        hangUp(line+"/f",was[0],now[0],at);
        hangUp(line+"/b",was[2],now[2],at);
        boolean any = false;
        for (int[] c : calls.values()) any |= busy(c[0]) || busy(c[1]) || busy(c[2]);
        // While any call is left, on this line or another, the sound path stays with it.
        if (any) end("audio_release",0,"c_new_call",at);
        // An unanswered call never took the sound path, so nothing has to give it back.
        else if (inCall && (busy(was[0]) || busy(was[1]) || busy(was[2]))) begin("audio_release",0,"ended",at);
    }
    private void hangUp(String place, int was, int now, long at) {
        if (was == now) return;
        if (now == 8) begin("call_end",place,"ending",at);
        // The other side hung up: there was no "ending" to see, so no end is timed.
        else if (now == 7) step("call_end",place,"ended",at);
        else end("call_end",place,"idle",at);
    }
    /** The line was switched off or taken out: nothing more is heard of its calls. */
    void gone(Object line, long at) {
        calls.remove(line);
        for (String action : new String[]{"call_start","call_answer"}) end(action,line,"u_sim_gone",at);
        end("call_end",line+"/f","u_sim_gone",at);
        end("call_end",line+"/b","u_sim_gone",at);
    }

    /** Any mode but MODE_IN_CALL (2) means the call no longer holds the sound path; 3 is an internet call. */
    void audio(int mode, long at) {
        inCall = mode == 2;
        if (!inCall) end("audio_release",0,"audio_normal",at);
    }

    /**
     * BluetoothProfile: 0 disconnected, 1 connecting, 2 connected, 3 disconnecting. The broadcast carries no
     * reason, and a device that is off or away ends exactly like a refused one.
     */
    void bluetooth(String action, Object device, int state, long at) {
        if (state == 1 && !running(action,device)) begin(action,device,"connecting",at);
        else if (state == 2) end(action,device,"connected",at);
        else if (state == 3) end(action,device,"c_disconnected",at);
        else if (state == 0) end(action,device,"u_no_connection",at);
    }
    /** BluetoothAdapter: 10 off, 13 turning off. */
    void bluetoothSwitch(int state, long at) {
        if (state != 10 && state != 13) return;
        for (Object key : open.keySet().toArray()) {
            Map.Entry<?,?> k = (Map.Entry<?,?>)key;
            if (k.getKey().toString().startsWith("bt_")) end(k.getKey().toString(),k.getValue(),"c_switched_off",at);
        }
    }

    void wifi(String state, long at) {
        switch (state) {
            case "CONNECTING": case "AUTHENTICATING":
                if (!running("wifi",0)) begin("wifi",0,"connecting",at);
                break;
            case "OBTAINING_IPADDR": step("wifi",0,"address",at); break;
            case "CONNECTED": end("wifi",0,"connected",at); break;
            // Another network, out of reach or refused: the broadcast does not tell.
            case "DISCONNECTED": case "FAILED": case "BLOCKED": end("wifi",0,"u_no_connection",at); break;
            default: break;
        }
    }
    /** WifiManager: 0 turning off, 1 off. */
    void wifiSwitch(int state, long at) { if (state == 0 || state == 1) end("wifi",0,"c_switched_off",at); }

    /** NfcAdapter: 1 off, 2 turning on, 3 on, 4 turning off. */
    void nfc(int state, long at) {
        if (state == 2) { end("nfc_off",0,"c_replaced",at); if (!running("nfc_on",0)) begin("nfc_on",0,"turning_on",at); }
        if (state == 4) { end("nfc_on",0,"c_replaced",at); if (!running("nfc_off",0)) begin("nfc_off",0,"turning_off",at); }
        if (state == 3) end("nfc_on",0,"on",at);
        // Switched off again or not able to start: the broadcast does not tell.
        if (state == 1) { end("nfc_off",0,"off",at); end("nfc_on",0,"u_turned_off",at); }
    }

    void installing(int session, long at) { if (!running("install",session)) begin("install",session,"created",at); }
    // Android reports a refusal by the user and an error with the same "false".
    void installed(int session, boolean ok, long at) { end("install",session,ok ? "installed" : "c_not_installed",at); }

    void unlocked(long at) { begin("unlock",0,"unlocked",at); open.remove(key("unlock",0)); }
}
