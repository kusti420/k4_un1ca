package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.os.SystemClock;
import android.provider.Settings;
import android.telephony.SubscriptionManager;
import android.telephony.TelephonyManager;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Export worker only. Radio log buffer and telephony state as fixed labels and small numbers.
 * The buffer holds numbers, IMSI, ICCID, operators and cells, so no text of a line is ever copied:
 * a line either matches a known message, and gives its label, or it is only counted. */
final class K4Radio {
    private K4Radio() {}
    static final int MAX_EVENTS = 300;
    private static final long MAX_CHARS = 16L << 20;
    private static final String UNKNOWN = "unknown";

    // logcat -v epoch: seconds.millis [uid] pid tid level tag: message
    private static final Pattern LINE = Pattern.compile(
            "\\s*([0-9]{9,11})[.]([0-9]{3})[0-9]*\\s+(?:\\S+\\s+)?[0-9]+\\s+[0-9]+\\s+[VDIWEF]\\s+[^:]{0,60}?\\s*: (.*)");
    private static final Pattern RIL = Pattern.compile("\\[(?:[0-9]{1,6}|UNSL)\\]([<>]) ([A-Z][A-Z0-9_]{2,60})\\b(.*)");
    private static final Set<String> REQUESTS = new HashSet<>(Arrays.asList(
            "SETUP_DATA_CALL","DEACTIVATE_DATA_CALL","RADIO_POWER","ALLOW_DATA","SET_ALLOWED_NETWORK_TYPES_BITMAP",
            "SET_PREFERRED_NETWORK_TYPE","ENABLE_NR_DUAL_CONNECTIVITY","SCREEN_STATE","SEND_DEVICE_STATE",
            "SET_PREFERRED_DATA_MODEM","SET_DATA_THROTTLING","NV_RESET_CONFIG","START_HANDOVER",
            "UNSOL_RESPONSE_RADIO_STATE_CHANGED","UNSOL_RIL_CONNECTED","UNSOL_DATA_CALL_LIST_CHANGED",
            "UNSOL_MODEM_RESTART","UNSOL_RESTRICTED_STATE_CHANGED","UNSOL_RESPONSE_IMS_NETWORK_STATE_CHANGED",
            "UNSOL_SRVCC_STATE_NOTIFY"));
    private static final Pattern SLOT = Pattern.compile("\\[(?:PHONE|SUB)([01])\\]");
    private static final Pattern ERROR = Pattern.compile("\\berror:? \\S*CommandException: ([A-Z][A-Z_]{2,40})\\b");
    private static final Pattern CAUSE = Pattern.compile("\\bcause=(-?[0-9]{1,6})\\b");
    private static final Pattern DOWN = Pattern.compile("\\b(?:onTearDown: reason|tearDownReason)=([A-Z][A-Z_]{2,60})\\b");

    // libsec-ril. {text in the message, label}. The first match wins.
    private static final String[][] MODEM = {
        {"ioctl(RESET) error(","cp_reset_refused"}, {"Could not connect to qmi driver","cp_reset_refused"},
        {"MSM IPC not supported","cp_reset_refused"}, {"ioctl(MDM-CRASH) error(","cp_crash_refused"},
        {"CP Force Reset(","cp_reset_sent"},
        {"by Disconnect timeout","cp_reset_by_timeout"}, {"by CP Request","cp_reset_by_modem"},
        {"RESET by MNR","cp_reset_by_network"}, {"CRASH by MNR","cp_reset_by_network"},
        {"by request full","cp_reset_by_queue"}, {"by big IPC","cp_reset_by_ipc"}, {"by Big IPC","cp_reset_by_ipc"},
        {"by SVN UPDATE","cp_reset_by_update"}, {"Force CP RESET","cp_reset_by_user"}, {"Force CP Crash","cp_reset_by_user"},
        {"MODEM_SILENT_RESET","modem_silent_reset"}, {"MODEM_STATE_CRASH_","modem_crash"},
        {"Error in Modem SSR state","modem_restart_error"},
    };
    private static final Pattern ERRNO = Pattern.compile("\\berrno,? ?=? ?([0-9a-f]{1,8})\\b");
    // DataStallRecoveryManager. Anything after doRecovery() that is not listed stays "other".
    private static final String[][] RECOVERY = {
        {"modem reset","modem_reset"}, {"restarting radio","radio_restart"},
        {"cleanup all","data_cleanup"},
        {"get data call list","call_list"},
    };

    static String summary(Context c) {
        StringBuilder out = new StringBuilder();
        snapshot(c,out);
        try { log(out); }
        catch (IOException | RuntimeException unavailable) { out.append("radio_log=unavailable\n"); }
        return out.toString();
    }

    private static void log(StringBuilder out) throws IOException {
        long boot = System.currentTimeMillis()-SystemClock.elapsedRealtime();
        Process process = new ProcessBuilder("/system/bin/logcat","-b","radio","-d","-v","epoch").redirectErrorStream(true).start();
        try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream(),StandardCharsets.UTF_8))) {
            out.append(parse(reader,boot));
        } finally { process.destroy(); }
    }

    /** Times are elapsed milliseconds, as in events.txt. A clock change during the boot shifts them. */
    static String parse(BufferedReader reader, long boot) throws IOException {
        ArrayDeque<String> kept = new ArrayDeque<>();
        TreeMap<String,Integer> counts = new TreeMap<>();
        long first = -1, last = -1, chars = 0;
        int lines = 0, omitted = 0;
        for (String line; (line = reader.readLine()) != null && (chars += line.length()) <= MAX_CHARS;) {
            Matcher m = LINE.matcher(line);
            if (!m.matches()) continue;
            long at = Math.max(0,Long.parseLong(m.group(1))*1000+Integer.parseInt(m.group(2))-boot);
            lines++;
            if (first < 0) first = at;
            last = at;
            String event = event(m.group(3));
            if (event == null) continue;
            counts.merge(event.split(" ",2)[0],1,Integer::sum);
            if (kept.size() == MAX_EVENTS) { kept.removeFirst(); omitted++; }
            kept.addLast(at+"\t"+event+"\n");
        }
        if (lines == 0) return "radio_log=unavailable\n";
        StringBuilder out = new StringBuilder("radio_log=received\nradio_lines="+lines+"\nradio_first_ms="+first
                +"\nradio_last_ms="+last+"\nradio_events_omitted="+omitted+"\n");
        counts.forEach((label,count) -> out.append("count_").append(label).append('=').append(count).append('\n'));
        for (String event : kept) out.append(event);
        return out.toString();
    }

    static String event(String message) {
        Matcher ril = RIL.matcher(message);
        if (ril.lookingAt()) {
            if (!REQUESTS.contains(ril.group(2))) return null;
            String rest = ril.group(3);
            StringBuilder out = new StringBuilder("ril_").append(ril.group(2).toLowerCase(java.util.Locale.ROOT))
                    .append(" dir=").append(">".equals(ril.group(1)) ? "sent" : "got");
            add(out," slot=",SLOT.matcher(rest));
            add(out," error=",ERROR.matcher(rest));
            if (ril.group(2).equals("SETUP_DATA_CALL")) add(out," cause=",CAUSE.matcher(rest));
            return out.toString();
        }
        Matcher down = DOWN.matcher(message);
        if (down.find()) return "data_teardown reason="+down.group(1);
        int recovery = message.indexOf("doRecovery()");
        if (recovery >= 0) return "data_recovery step="+pick(RECOVERY,message.substring(recovery),"other");
        String modem = pick(MODEM,message,null);
        if (modem == null) return null;
        StringBuilder out = new StringBuilder(modem);
        if (modem.endsWith("_refused")) add(out," errno=",ERRNO.matcher(message));
        return out.toString();
    }

    private static void add(StringBuilder out, String key, Matcher m) { if (m.find()) out.append(key).append(m.group(1)); }

    private static String pick(String[][] table, String text, String otherwise) {
        for (String[] row : table) if (text.contains(row[0])) return row[1];
        return otherwise;
    }

    private interface Read { String get(); }
    private static void put(StringBuilder out, String key, Read read) {
        String value;
        try { value = read.get(); }
        catch (RuntimeException | LinkageError unavailable) { value = UNKNOWN; }
        out.append(key).append('=').append(value).append('\n');
    }

    /** What telephony allows and has now, per SIM slot. No subscription, operator, cell or number. */
    private static void snapshot(Context c, StringBuilder out) {
        put(out,"data_always_on",() -> onOff(Settings.Global.getInt(c.getContentResolver(),"mobile_data_always_on",1) != 0));
        put(out,"data_slot",() -> {
            int slot = SubscriptionManager.getSlotIndex(SubscriptionManager.getDefaultDataSubscriptionId());
            return slot == 0 || slot == 1 ? Integer.toString(slot) : "none";
        });
        for (int i = 0; i < 2; i++) {
            int slot = i;
            String p = "slot"+slot+"_";
            TelephonyManager tm;
            try {
                TelephonyManager all = c.getSystemService(TelephonyManager.class);
                int sub = slot < all.getActiveModemCount() ? SubscriptionManager.getSubscriptionId(slot) : -1;
                if (sub < 0 || sub == Integer.MAX_VALUE) { out.append(p).append("sim=absent\n"); continue; }
                tm = all.createForSubscriptionId(sub);
            } catch (RuntimeException | LinkageError unavailable) { out.append(p).append("sim=unknown\n"); continue; }
            out.append(p).append("sim=active\n");
            String[] who = {"user","policy","carrier","thermal"};
            for (int r = 0; r < who.length; r++) {
                int reason = r;
                put(out,p+"data_"+who[r],() -> onOff(tm.isDataEnabledForReason(reason)));
            }
            String[] limits = {"user","power","carrier","2g_switch"};
            for (int r = 0; r < limits.length; r++) {
                int reason = r;
                put(out,p+"allowed_"+limits[r],() -> generations(tm.getAllowedNetworkTypesForReason(reason)));
            }
            put(out,p+"data_radio",() -> generation(tm.getDataNetworkType()));
            put(out,p+"voice_radio",() -> generation(tm.getVoiceNetworkType()));
            put(out,p+"data_state",() -> {
                int state = tm.getDataState();
                return state == 0 ? "disconnected" : state == 1 ? "connecting" : state == 2 ? "connected"
                        : state == 3 ? "suspended" : "other";
            });
            put(out,p+"ims",() -> {
                // Missing from the public SDK. A failure is "unknown".
                try { return onOff((Boolean) TelephonyManager.class.getMethod("isImsRegistered").invoke(tm)); }
                catch (ReflectiveOperationException unavailable) { return UNKNOWN; }
            });
        }
    }

    private static String onOff(boolean value) { return value ? "on" : "off"; }

    static String generation(int type) {
        switch (type) {
            case 0: return "none";
            case 1: case 2: case 4: case 7: case 11: case 16: return "2g";
            case 3: case 5: case 6: case 8: case 9: case 10: case 12: case 14: case 15: case 17: return "3g";
            case 13: case 19: return "4g";
            case 18: return "wifi";
            case 20: return "5g";
            default: return UNKNOWN;
        }
    }

    static String generations(long mask) {
        StringBuilder out = new StringBuilder();
        for (String g : new String[]{"2g","3g","4g","5g"})
            for (int type = 1; type <= 20; type++)
                if ((mask & (1L << (type-1))) != 0 && g.equals(generation(type))) { out.append(out.length() == 0 ? "" : ",").append(g); break; }
        return out.length() == 0 ? "none" : out.toString();
    }
}
