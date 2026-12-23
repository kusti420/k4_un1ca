package com.android.systemui.k4;

import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Times the loss and the return of a SIM, its service and mobile data, with the last
 * reported signal level and generation at a loss. A key writes at most EPISODES losses
 * per elapsed hour; further ones are counted and written as mo_more_* at the next screen
 * change or hour, so a flapping network cannot push the rest out of the timeline.
 *
 * Notices that a SIM or its service was lost and has the radio log read once
 * (K4RadioProvider in Settings; SystemUI itself may not read it). All state is
 * owned by the main thread; only Reader.read runs on the worker. Records are
 * fixed keys and numbers, written also while the screen is off.
 *
 * A read starts on a transition from good to bad, once per transition until the
 * next screen wake, one read at a time and at most READS per elapsed hour. A
 * transition during a read asks for one more read after it. It asks only for
 * lines newer than the last one read. No timer and no polling. */
final class K4Moments {
    interface Reader { String read(long since); }
    interface Host {
        boolean airplane();
        /** The user's mobile data switch for the default data subscription. */
        boolean dataOn();
        /** Default data subscription, -1 if unknown. Compared only, never recorded. */
        int dataSub();
        long now();
        void record(String key, String value);
        void worker(Runnable task);
        void main(Runnable task);
    }

    private static final Pattern ENTRY = Pattern.compile(
            "([0-9]{1,13})\t([a-z0-9_]{2,40})(?: dir=(?:sent|got))?(?: slot=([01]))?"
            + "(?: (cause|reason|state|errno)=([A-Za-z0-9_-]{1,62}))?");
    private final Reader reader;
    private final Host host;
    private final HashMap<String,String> state = new HashMap<>();
    private final HashSet<String> faulty = new HashSet<>(), explained = new HashSet<>();
    // A slot that held a SIM at some time in this session. An empty slot never gets one.
    private final boolean[] had = new boolean[2];
    private boolean busy, again, closed;
    private long since;
    private int rild;

    private static final int EPISODES = 4, CHANGES = 2, READS = 6;
    // Signal and generation per slot, kept in memory until a loss is written.
    private final String[] level = new String[2], rat = new String[2], vrat = new String[2];
    private final long[] levelAt = new long[2];
    // The slot and subscription that carried the connected data network.
    private String netSlot, lossSlot = "", cause;
    private int netSub = -1;
    private boolean causeWritten, callNoted, afterNoted;
    private long hour;
    private final HashMap<String,Integer> used = new HashMap<>(), extra = new HashMap<>();
    // Losses over the budget: how many, and when the newest began.
    private final LinkedHashMap<String,Integer> skipped = new LinkedHashMap<>();
    private final HashMap<String,Long> skippedAt = new HashMap<>();
    private final HashMap<String,String> openKey = new HashMap<>();
    // Fault keys whose current loss was counted instead of written.
    private final HashSet<String> hidden = new HashSet<>();

    K4Moments(Reader reader, Host host) {
        this.reader = reader;
        this.host = host;
    }

    /** Screen on. The next transition of a kind already read may be read again. */
    void woke() { flush(); explained.clear(); }

    /** Screen off: counts belong to the period that ends here. */
    void dark() { flush(); }

    void close() { closed = true; }

    /** Every changed value of K4Network, on main. */
    void change(String key, String value) {
        if (closed || key.length() < 4) return;
        switch (key) {
            case "data": data(value); return;
            case "call": call(value); return;
            case "data_cause": cause(value); return;
            case "data_network": network(); return;
            case "data_slot":
                state.put(key,value);
                if (netSlot == null && "connected".equals(state.get("data"))) netSlot = slot(value);
                return;
            case "wifi_network": state.put(key,value); return;
            case "default_net":
                state.put(key,value);
                if ("wifi".equals(value)) dataEnd("wifi");
                return;
            default:
        }
        String kind = key.substring(0,key.length()-1);
        char last = key.charAt(key.length()-1);
        if (last != '0' && last != '1') return;
        int slot = last-'0';
        switch (kind) {
            case "sig":
                if (value.matches("[0-4]")) { level[slot] = value; levelAt[slot] = host.now(); }
                return;
            case "rat": if (value.matches("[2-5]g")) rat[slot] = value; return;
            case "vrat": if (value.matches("[2-5]g")) vrat[slot] = value; return;
            default:
        }
        // No card or no subscription: what was remembered belongs to the old one.
        if (("sim".equals(kind) && "absent".equals(value))
                || ("svc".equals(kind) && ("absent".equals(value) || "unknown".equals(value))))
            level[slot] = rat[slot] = vrat[slot] = null;
        // No subscription: the SIM was removed or switched off. Not a loss, and what
        // follows is a new registration, not a change from "in" or "on".
        if (("svc".equals(kind) || "radio".equals(kind)) && "absent".equals(value)) {
            state.put(key,value);
            return;
        }
        switch (kind) {
            case "sim": if (!"present".equals(value) && !"absent".equals(value)) return; break;
            case "svc": if (!value.matches("in|out|emergency|off")) return; break;
            case "radio": if (!value.matches("on|off|unavailable")) return; break;
            case "rej": if (!value.matches("none|denied|cause_[0-9]{1,6}")) return; break;
            default: return;
        }
        String old = state.put(key,value);
        if (value.equals(old)) return;
        if ("sim".equals(kind) && "present".equals(value)) had[slot] = true;
        boolean good = "present".equals(value) || "in".equals(value) || "on".equals(value) || "none".equals(value);
        if (good) {
            if (faulty.remove(key) && !hidden.remove(key)) host.record("mo_"+key,value);
            return;
        }
        boolean fault;
        if ("sim".equals(kind)) fault = "present".equals(old);
        // Airplane mode by hand is not a fault. A real card loss above still is.
        else if (host.airplane()) return;
        else if ("rej".equals(kind)) fault = true;
        else {
            boolean lost = "svc".equals(kind) ? "in".equals(old) : "on".equals(old);
            fault = lost || faulty.contains(key);
        }
        if (!fault) return;
        if (faulty.add(key)) {
            extra.remove(key);
            if (take(key,EPISODES)) {
                if ("svc".equals(kind)) signal(slot);
                host.record("mo_"+key,value);
            } else skip(key,key);
        } else if (!hidden.contains(key)) {
            int n = extra.getOrDefault(key,0);
            if (n < CHANGES) { extra.put(key,n+1); host.record("mo_"+key,value); }
        }
        if (explained.add(key+"="+value)) ask();
    }

    /** One unit of this hour's budget for this name; false when it is used up. */
    private boolean take(String budget, int limit) {
        long current = host.now()/3_600_000;
        if (current != hour) { flush(); hour = current; used.clear(); }
        int n = used.getOrDefault(budget,0);
        if (n >= limit) return false;
        used.put(budget,n+1);
        return true;
    }

    private void skip(String name, String fault) {
        hidden.add(fault);
        skipped.merge(name,1,Integer::sum);
        skippedAt.put(name,host.now());
        openKey.put(name,fault);
    }

    // A counted loss that is still open is written as such, so its return is written too.
    private void flush() {
        if (closed) return;
        for (Map.Entry<String,Integer> entry : skipped.entrySet()) {
            String name = entry.getKey(), fault = openKey.get(name), value = "count_"+Math.min(999999,entry.getValue());
            if ((!name.startsWith("data") || name.equals("data"+lossSlot)) && hidden.remove(fault))
                value += "_ago_"+Math.max(0,(host.now()-skippedAt.get(name))/1000);
            host.record("mo_more_"+name,value);
        }
        skipped.clear();
    }

    /** Charged when the loss happens, also for the read that waits behind a running one. */
    private void ask() {
        if (busy && again) return;
        if (!take("log_read",READS)) {
            if (take("skipped",1)) host.record("log_read","skipped");
        } else if (busy) again = true;
        else read();
    }

    private static String slot(String value) {
        return "0".equals(value) || "1".equals(value) ? value : null;
    }

    /** A cellular network became available: it belongs to the slot carrying data now. */
    private void network() {
        netSlot = slot(state.get("data_slot"));
        netSub = host.dataSub();
    }

    private void data(String value) {
        if (!"connected".equals(value) && !"disconnected".equals(value)) return;
        String old = state.put("data",value);
        if (value.equals(old)) return;
        if ("connected".equals(value)) {
            network();
            cause = null;
            dataEnd("connected");
        } else if ("connected".equals(old) && lossCounts()) {
            faulty.add("data");
            lossSlot = netSlot == null ? "" : netSlot;
            causeWritten = afterNoted = false;
            callNoted = "active".equals(state.get("call"));
            if (!take("data",EPISODES)) { skip("data"+lossSlot,"data"); return; }
            if (netSlot != null) signal(netSlot.charAt(0)-'0');
            host.record("mo_data"+lossSlot,callNoted ? "call" : "disconnected");
            writeCause();
        }
    }

    // A call can take mobile data away (fallback to 2G/3G, or a call on the other SIM).
    // Such a loss is written as "call", not as a fault. One written before the call state
    // arrived gets the same word after it, so its time shows how close the two were. Data
    // still away when the call ends is "after_call". Each at most once per loss.
    private void call(String value) {
        state.put("call",value);
        if (!faulty.contains("data") || hidden.contains("data")) return;
        if ("active".equals(value) && !callNoted) {
            callNoted = true;
            host.record("mo_data"+lossSlot,"call");
        } else if ("idle".equals(value) && callNoted && !afterNoted) {
            afterNoted = true;
            host.record("mo_data"+lossSlot,"after_call");
        }
    }

    // Data also drops by design: airplane mode, the user's switch, Wi-Fi taking over,
    // the other SIM taking the data connection, no card.
    private boolean lossCounts() {
        if (host.airplane() || !host.dataOn()) return false;
        String net = state.get("default_net");
        if ("wifi".equals(net) || "other".equals(net)
                || ("vpn".equals(net) && "connected".equals(state.get("wifi_network")))) return false;
        if (netSub >= 0 && host.dataSub() != netSub) return false;
        String now = slot(state.get("data_slot"));
        if (netSlot != null && now != null && !now.equals(netSlot)) return false;
        if (netSlot != null && "absent".equals(state.get("sim"+netSlot))) return false;
        return !("absent".equals(state.get("sim0")) && "absent".equals(state.get("sim1")));
    }

    private void dataEnd(String value) {
        if (!faulty.remove("data")) return;
        if (!hidden.remove("data")) host.record("mo_data"+lossSlot,value);
    }

    // Android's fail cause, the first one of each loss.
    private void cause(String value) {
        if ("ok".equals(value)) cause = null;
        else if (value.matches("cause_[0-9]{1,6}")) {
            cause = value;
            if (faulty.contains("data") && !hidden.contains("data")) writeCause();
        }
    }

    private void writeCause() {
        if (cause == null || causeWritten) return;
        causeWritten = true;
        host.record("mo_cause"+lossSlot,cause);
    }

    private void signal(int slot) {
        String generation = rat[slot] != null ? rat[slot] : vrat[slot] != null ? vrat[slot] : "unknown";
        String last = level[slot] == null ? "unknown"
                : level[slot]+"_ago_"+Math.max(0,(host.now()-levelAt[slot])/1000);
        host.record("mo_sig"+slot,"level_"+last+"_rat_"+generation);
    }

    private void read() {
        busy = true;
        final long from = since;
        host.worker(() -> {
            String answer;
            try { answer = reader.read(from); }
            catch (RuntimeException | LinkageError unavailable) { answer = null; }
            final String result = answer;
            host.main(() -> done(result));
        });
    }

    private void done(String result) {
        busy = false;
        if (closed) return;
        apply(result);
        if (again) { again = false; read(); }
    }

    private void apply(String result) {
        // "cut": the time limit ran out. What was read counts; the rest is after "last".
        String status = result == null ? "" : result.startsWith("status=ok\n") ? "ok"
                : result.startsWith("status=cut\n") ? "cut" : "";
        if (status.isEmpty()) {
            host.record("log_read","unavailable");
            return;
        }
        host.record("log_read",status);
        long now = host.now();
        for (String line : result.split("\n")) {
            if (line.matches("last=[0-9]{1,13}")) since = Math.max(since,Long.parseLong(line.substring(5)));
            else if (line.matches("rild=[1-9][0-9]{0,6},[1-9][0-9]{0,2}")) {
                String[] part = line.substring(5).split(",");
                int pid = Integer.parseInt(part[0]);
                host.record("log_rild",!"1".equals(part[1]) || rild != 0 && pid != rild ? "changed" : "same");
                rild = pid;
            } else {
                Matcher m = ENTRY.matcher(line);
                if (m.matches()) entry(m,Math.max(0,now-Long.parseLong(m.group(1)))/1000);
            }
        }
    }

    private void entry(Matcher m, long ago) {
        String label = m.group(2), slot = m.group(3), name = m.group(4), detail = m.group(5);
        String age = "_ago_"+Math.min(ago,9999999L);
        boolean card = slot != null && had[slot.charAt(0)-'0'];
        switch (label) {
            case "sim_card_error":
                if (card && "cause".equals(name) && detail.matches("[0-9]{1,6}"))
                    host.record("log_sim_error"+slot,"cause_"+detail+age);
                break;
            case "sim_card_state":
                if (card && "state".equals(name) && detail.matches("present|absent|error"))
                    host.record("log_card"+slot,detail+age);
                break;
            case "radio_power_off":
                if ("reason".equals(name) && detail.matches("[0-9]{1,6}"))
                    host.record("log_radio_off"+(slot == null ? "" : slot),"reason_"+detail+age);
                break;
            case "ril_unsol_response_radio_state_changed":
                if (slot != null && "state".equals(name) && detail.matches("on|off|unavailable"))
                    host.record("log_radio"+slot,detail+age);
                break;
            case "radio_held":
                if (slot != null && "reason".equals(name) && detail.matches("[0-9]{1,6}"))
                    host.record("log_held"+slot,"reason_"+detail+age);
                break;
            case "sim_slot_count":
                if ("state".equals(name) && detail.matches("[0-9]")) host.record("log_sim_slots","count_"+detail+age);
                break;
            case "ril_unsol_modem_restart":
                host.record("log_modem","modem_restart"+age);
                break;
            default:
                if (label.startsWith("cp_") || "card_swap".equals(label) || "sim_count_unreadable".equals(label) || label.startsWith("modem_"))
                    host.record("log_modem",label+age);
        }
    }
}
