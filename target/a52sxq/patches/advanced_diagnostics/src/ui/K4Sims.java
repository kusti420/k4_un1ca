package com.android.systemui.k4;

import android.content.Context;
import android.telephony.NetworkRegistrationInfo;
import android.telephony.ServiceState;
import android.telephony.SignalStrength;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyCallback;
import android.telephony.TelephonyManager;
import java.util.HashMap;

/** Service per SIM slot, main thread only. K4Network decides when to bind and
 * drops, counts or sends each change. Reports categories and the 3GPP reject
 * number, never a subscription, operator, cell or number. Values are the last
 * ones telephony delivered; nothing is polled.
 *
 * radioN tells a lost modem (unavailable) from a live one without service.
 * svcN   voice service: in, emergency (camped, emergency calls only), out, off
 * psN    data registration: in, out
 * rejN   last registration reject: none or cause_ with the 3GPP number
 * ratN   radio generation of the data registration, vratN of voice: 2g, 3g, 4g, 5g, wifi, none.
 *        Both falling to 2g or 3g in a call is circuit-switched fallback
 * pdnN   Internet data connection: connected, suspended, disconnected
 * data_slot  slot that carries data now, 0 or 1 */
final class K4Sims {
    interface Change { void change(String key, String value); }

    private static final String UNKNOWN = "unknown", ABSENT = "absent";
    private static final int SLOTS = 2;
    private final Context context;
    private final Change out;
    private final Slot[] slots = new Slot[SLOTS];
    private Active active;

    K4Sims(Context context, Change out) {
        this.context = context;
        this.out = out;
    }

    /** Idempotent. Called after every subscription change, never while dark. */
    void bind(TelephonyManager tm, int modems) {
        for (int i = 0; i < SLOTS; i++) {
            if (i < modems) bindSlot(tm,i);
            else if (slots[i] != null) {
                // The modem went away (dual SIM switched to single).
                Slot gone = slots[i];
                slots[i] = null;
                gone.remove();
                clear(i,ABSENT);
            }
        }
        if (active != null) return;
        Active next = new Active(tm);
        active = next;
        try { tm.registerTelephonyCallback(context.getMainExecutor(),next); }
        catch (RuntimeException unavailable) {
            active = null;
            out.change("data_slot",UNKNOWN);
        }
    }

    private void clear(int index, String value) {
        for (String key : new String[]{"radio","svc","ps","rej","pdn","rat","vrat"}) out.change(key+index,value);
    }

    private void bindSlot(TelephonyManager tm, int index) {
        int sub;
        try { sub = SubscriptionManager.getSubscriptionId(index); }
        catch (RuntimeException unavailable) { sub = -2; }
        boolean valid = sub >= 0 && sub != Integer.MAX_VALUE;
        Slot old = slots[index];
        if (old != null && valid && old.sub == sub) return;
        slots[index] = null;
        if (old != null) old.remove();
        if (!valid) {
            // No active subscription: SIM missing or switched off.
            clear(index,sub == -2 ? UNKNOWN : ABSENT);
            return;
        }
        try {
            Slot next = new Slot(tm.createForSubscriptionId(sub),index,sub);
            slots[index] = next;
            next.manager.registerTelephonyCallback(context.getMainExecutor(),next);
        } catch (RuntimeException unavailable) {
            slots[index] = null;
            for (String key : new String[]{"radio","svc","ps","rej","pdn","rat","vrat"}) out.change(key+index,UNKNOWN);
        }
    }

    void close() {
        for (int i = 0; i < SLOTS; i++) {
            Slot old = slots[i];
            slots[i] = null;
            if (old != null) old.remove();
        }
        Active old = active;
        active = null;
        if (old != null) unregister(old.manager,old);
    }

    private static void unregister(TelephonyManager manager, TelephonyCallback callback) {
        // The owner already forgot this callback, so a late delivery is ignored.
        try { manager.unregisterTelephonyCallback(callback); }
        catch (RuntimeException unavailable) { android.util.Log.w("K4Sims","Callback cleanup failed"); }
    }

    static String service(ServiceState state) {
        switch (state.getState()) {
            case ServiceState.STATE_IN_SERVICE: return "in";
            case ServiceState.STATE_POWER_OFF: return "off";
            case ServiceState.STATE_EMERGENCY_ONLY: return "emergency";
            case ServiceState.STATE_OUT_OF_SERVICE:
                // Samsung reports emergency-only as out of service. The
                // registration lists what the camped cell still offers.
                NetworkRegistrationInfo voice = cellular(state,NetworkRegistrationInfo.DOMAIN_CS);
                return voice != null && voice.getAvailableServices()
                        .contains(NetworkRegistrationInfo.SERVICE_TYPE_EMERGENCY) ? "emergency" : "out";
            default: return UNKNOWN;
        }
    }

    static String generation(NetworkRegistrationInfo info) {
        if (info == null) return UNKNOWN;
        switch (info.getAccessNetworkTechnology()) {
            case 0: return "none";
            case 1: case 2: case 4: case 7: case 11: case 16: return "2g";
            case 3: case 5: case 6: case 8: case 9: case 10: case 12: case 14: case 15: case 17: return "3g";
            case 13: case 19: return "4g";
            case 18: return "wifi";
            case 20: return "5g";
            default: return UNKNOWN;
        }
    }

    static NetworkRegistrationInfo cellular(ServiceState state, int domain) {
        for (NetworkRegistrationInfo info : state.getNetworkRegistrationInfoList())
            if (info.getTransportType() == 1 /* WWAN */ && (info.getDomain() & domain) != 0) return info;
        return null;
    }

    // Two system methods missing from the public SDK. A failure is "unknown".
    private static Object system(Object target, String method) {
        try { return target.getClass().getMethod(method).invoke(target); }
        catch (ReflectiveOperationException | RuntimeException unavailable) { return null; }
    }

    static String reject(ServiceState state) {
        int found = 0;
        boolean denied = false;
        for (int domain : new int[]{NetworkRegistrationInfo.DOMAIN_CS,NetworkRegistrationInfo.DOMAIN_PS}) {
            NetworkRegistrationInfo info = cellular(state,domain);
            Object cause = info == null ? null : system(info,"getRejectCause");
            if (!(cause instanceof Integer)) return UNKNOWN;
            if (found == 0) found = (Integer) cause;
            // 3 is REGISTRATION_STATE_DENIED; some refusals carry no cause number.
            Object registration = system(info,"getRegistrationState");
            denied |= registration instanceof Integer && (Integer) registration == 3;
        }
        return found == 0 ? denied ? "denied" : "none" : found > 0 && found <= 999 ? "cause_"+found : UNKNOWN;
    }

    static String radio(TelephonyManager manager) {
        Object power = system(manager,"getRadioPowerState");
        if (!(power instanceof Integer)) return UNKNOWN;
        switch ((Integer) power) {
            case 0: return "off";
            case 1: return "on";
            case 2: return "unavailable";
            default: return UNKNOWN;
        }
    }

    private final class Slot extends TelephonyCallback
            implements TelephonyCallback.ServiceStateListener, TelephonyCallback.DataConnectionStateListener,
            TelephonyCallback.SignalStrengthsListener {
        final TelephonyManager manager;
        final int index, sub;

        Slot(TelephonyManager manager, int index, int sub) {
            this.manager = manager;
            this.index = index;
            this.sub = sub;
        }

        void remove() { unregister(manager,this); }

        // The level only, never dBm or a cell. The modem stops these reports while the
        // screen is off and not charging, so the last one carries its age.
        @Override public void onSignalStrengthsChanged(SignalStrength strength) {
            if (slots[index] != this || strength == null) return;
            out.change("sig"+index,Integer.toString(strength.getLevel()));
        }

        @Override public void onServiceStateChanged(ServiceState state) {
            // Queued callbacks survive unregister, also when the same SIM returns.
            if (slots[index] != this || state == null) return;
            String radio, service, reject, data, rat, vrat;
            try {
                service = service(state);
                radio = "in".equals(service) ? "on" : K4Sims.radio(manager);
                reject = reject(state);
                NetworkRegistrationInfo ps = cellular(state,NetworkRegistrationInfo.DOMAIN_PS);
                data = ps == null ? UNKNOWN : ps.isRegistered() ? "in" : "out";
                rat = generation(ps);
                vrat = generation(cellular(state,NetworkRegistrationInfo.DOMAIN_CS));
            } catch (RuntimeException unavailable) { radio = service = reject = data = rat = vrat = UNKNOWN; }
            out.change("radio"+index,radio);
            out.change("svc"+index,service);
            out.change("ps"+index,data);
            out.change("rej"+index,reject);
            out.change("rat"+index,rat);
            out.change("vrat"+index,vrat);
        }

        @Override public void onDataConnectionStateChanged(int state, int networkType) {
            if (slots[index] != this) return;
            switch (state) {
                case TelephonyManager.DATA_CONNECTED: out.change("pdn"+index,"connected"); break;
                case TelephonyManager.DATA_SUSPENDED: out.change("pdn"+index,"suspended"); break;
                case TelephonyManager.DATA_DISCONNECTED: out.change("pdn"+index,"disconnected"); break;
                case TelephonyManager.DATA_CONNECTING: case TelephonyManager.DATA_DISCONNECTING:
                case TelephonyManager.DATA_HANDOVER_IN_PROGRESS: break; // The end state follows.
                default: out.change("pdn"+index,UNKNOWN);
            }
        }
    }

    private final class Active extends TelephonyCallback
            implements TelephonyCallback.ActiveDataSubscriptionIdListener {
        final TelephonyManager manager;
        Active(TelephonyManager manager) { this.manager = manager; }

        @Override public void onActiveDataSubscriptionIdChanged(int sub) {
            if (active != this) return;
            int slot;
            try { slot = sub < 0 ? -1 : SubscriptionManager.getSlotIndex(sub); }
            catch (RuntimeException unavailable) { slot = -1; }
            out.change("data_slot",slot == 0 || slot == 1 ? Integer.toString(slot) : UNKNOWN);
        }
    }
}
