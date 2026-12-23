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
import java.util.ArrayList;
import java.util.List;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.Set;
import java.util.TreeMap;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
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
        {"CP reset was already called","cp_reset_blocked"}, {"<EVENT_CARD_SWAPED>","card_swap"},
        {"getSimCount(): can not open the file","sim_count_unreadable"},
    };
    private static final Pattern CALL_END = Pattern.compile("^Data call end reason\\(([0-9]{1,6})/([0-9]{1,6})\\)");
    private static final Pattern DATA_DOWN = Pattern.compile("^onDataNetworkDisconnected: .*, cause=([A-Z_]{2,40})"
            + "\\(0x[0-9a-fA-F]{1,8}\\)\\([0-9]{1,10}\\), tearDownReason=([A-Z_]{2,40})");
    // SIM and radio state. Only the number, the state word and the slot are kept.
    private static final Pattern CARD_ERROR = Pattern.compile("^SIM CARD ERROR cause : ([0-9]{1,6})\\b");
    private static final Pattern CARD_STATE = Pattern.compile(
            "^\\[[0-9]{1,6}\\]< GET_SIM_STATUS\\b.*?\\bCARDSTATE_(PRESENT|ABSENT|ERROR)\\b");
    private static final Pattern POWER_OFF = Pattern.compile(
            "setRadioPower(?:ForReason - power:| power) false\\b.*?\\breason:? ([0-9]{1,6})\\b");
    private static final Pattern POWER_SLOT = Pattern.compile("^\\[([01])\\] ");
    private static final Pattern STATE = Pattern.compile("radioStateChanged: (ON|OFF|UNAVAILABLE)\\b");
    // As LINE, with the process and the tag: rild's slot is in its tag.
    private static final Pattern TAGGED = Pattern.compile(
            "\\s*([0-9]{9,11})[.]([0-9]{3})[0-9]*\\s+(?:\\S+\\s+)??([0-9]{1,7})\\s+[0-9]+\\s+[VDIWEF]\\s+([^:]{0,60}?)\\s*: (.*)");
    private static final Pattern SLOT_COUNT = Pattern.compile("setSimConfig\\(\\) slot count : ([0-9])\\b");
    private static final int MAX_MOMENT = 40;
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
        for (String service : new String[]{"connectivity","telephony.registry","netpolicy"}) out.append(dump(service));
        return out.toString();
    }

    /** One service's dump, reduced to fixed words and short numbers; dumpsys ends a stuck one itself. */
    private static String dump(String service) {
        try {
            Process process = new ProcessBuilder("/system/bin/dumpsys","-t","5",service).redirectErrorStream(true).start();
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream(),StandardCharsets.UTF_8))) {
                return net(service,reader);
            } finally { process.destroy(); }
        } catch (IOException | RuntimeException unavailable) {
            return "net_"+service.replace('.','_')+"=unavailable\n";
        }
    }

    // The dumps hold numbers, subscriber and cell ids, addresses and network names. Nothing is
    // copied from them but what these match: the same allow list as for the radio log.
    private static final Pattern NETWORK = Pattern.compile("^NetworkAgentInfo\\{network\\{([0-9]{1,6})\\}");
    private static final Pattern NETWORK_STATE = Pattern.compile(
            " ni\\{[A-Z_]{2,16}(?:\\[[A-Za-z0-9_+ -]{0,20}\\])? ([A-Z_]{2,16})\\b");
    private static final Pattern NETWORK_KIND = Pattern.compile(
            "Transports: ([A-Z_|]{1,60}) Capabilities: ([A-Z0-9_&]{0,900})");
    private static final List<String> CAPABILITIES = Arrays.asList("INTERNET","IMS","NOT_METERED","NOT_RESTRICTED",
            "NOT_SUSPENDED","NOT_VPN","VALIDATED","CAPTIVE_PORTAL","PARTIAL_CONNECTIVITY");
    private static final String[][] PHONE = {
        {"voice_reg","mVoiceRegState=([0-9])"}, {"data_reg","mDataRegState=([0-9])"},
        {"manual_network","isManualNetworkSelection=(true|false)"},
        {"data_tech","getRilDataRadioTechnology=[0-9]{1,3}\\(([A-Za-z0-9_]{1,16})\\)"},
        {"nr_state","nrState=([A-Z_]{1,20})"}, {"reject_cause","rejectCause=([1-9][0-9]{0,2})\\b"},
        {"data_activation","^mDataActivationState= ?([0-9])"}, {"data_user","^mUserMobileDataState= ?(true|false)"},
        {"data_state","^mDataConnectionState=([0-9]{1,2})"},
        {"display","^mTelephonyDisplayInfo=.*?[{ ]network=([A-Za-z0-9_]{1,16})"},
        {"display_override","^mTelephonyDisplayInfo=.*?overrideNetwork=([A-Za-z0-9_]{1,24})"},
        {"roaming","^mTelephonyDisplayInfo=.*?isRoaming=(true|false)"},
        {"data_enabled","^mIsDataEnabled=(true|false)"},
    };
    private static final String[][] POLICY = {
        {"restrict_background","Restrict background"}, {"restrict_power","Restrict power"}, {"device_idle","Device idle"},
        {"restricted_networking","Restricted networking mode"}, {"low_power_standby","Low Power Standby mode"},
    };

    static String net(String service, BufferedReader reader) throws IOException {
        LinkedHashMap<String,String> found = new LinkedHashMap<>();
        Pattern[] phone = new Pattern[PHONE.length];
        for (int i = 0; i < phone.length; i++) phone[i] = Pattern.compile(PHONE[i][1]);
        String active = null, slot = null;
        int networks = 0;
        long chars = 0;
        for (String line; (line = reader.readLine()) != null && (chars += line.length()) <= MAX_CHARS;) {
            line = line.trim();
            if (service.equals("connectivity")) {
                if (line.startsWith("Active default network: ")) active = line.substring(24);
                Matcher id = NETWORK.matcher(line), kind = NETWORK_KIND.matcher(line);
                if (networks == 8 || !id.find() || !kind.find()) continue;
                StringBuilder value = new StringBuilder(id.group(1).equals(active) ? "default," : "");
                value.append(kind.group(1).toLowerCase(Locale.ROOT).replace('|',','));
                Matcher state = NETWORK_STATE.matcher(line);
                if (state.find()) value.append(',').append(state.group(1).toLowerCase(Locale.ROOT));
                List<String> has = Arrays.asList(kind.group(2).split("&"));
                for (String capability : CAPABILITIES)
                    if (has.contains(capability)) value.append(',').append(capability.toLowerCase(Locale.ROOT));
                // Whether a resolver is named, never which.
                value.append(line.matches(".*PrivateDnsServerName: (?!null\\b)[^ }].*") ? ",private_dns_named"
                        : line.contains("UsePrivateDns: true") ? ",private_dns_auto" : ",private_dns_off");
                found.put("net"+networks++,value.toString());
            }
            else if (service.equals("telephony.registry")) {
                // What follows is history with its own "Phone Id" lines.
                if (line.equals("local logs:")) break;
                if (line.startsWith("Phone Id=")) slot = line.equals("Phone Id=0") ? "phone0_" : line.equals("Phone Id=1") ? "phone1_" : null;
                if (slot == null) continue;
                for (int i = 0; i < phone.length; i++) {
                    Matcher m = phone[i].matcher(line);
                    if (m.find()) found.putIfAbsent(slot+PHONE[i][0],m.group(1).toLowerCase(Locale.ROOT));
                }
            }
            else for (String[] row : POLICY) {
                String value = line.startsWith(row[1]+": ") ? line.substring(row[1].length()+2) : "";
                if (value.equals("true") || value.equals("false")) found.putIfAbsent("policy_"+row[0],value);
            }
        }
        StringBuilder out = new StringBuilder("net_"+service.replace('.','_')+(found.isEmpty() ? "=unavailable\n" : "=received\n"));
        found.forEach((key,value) -> out.append(key).append('=').append(value).append('\n'));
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
            Matcher tagged = TAGGED.matcher(line);
            String event = event(tagged.matches() ? tagged.group(4) : "",m.group(3));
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

    // Package fields only so the host test can put a stuck command in logcat's place.
    static String[] momentCommand = {"/system/bin/logcat","-b","radio","-d","-v","epoch"};
    static long momentMillis = 10000;

    /** Only the lines since the last read: logcat takes seconds.millis of the wall clock
     * after -T (a bare number would be a line count). A second of margin; "since" filters. */
    static String moment(long since) {
        long now = SystemClock.elapsedRealtime(), boot = System.currentTimeMillis()-now;
        try {
            ArrayList<String> command = new ArrayList<>(Arrays.asList(momentCommand));
            if (since > 0) {
                long from = Math.max(0,boot+since-1000);
                command.add("-T");
                command.add(String.format(Locale.ROOT,"%d.%03d",from/1000,from%1000));
            }
            Process process = new ProcessBuilder(command).redirectErrorStream(true).start();
            // logcat -d ends by itself. A stuck one must not keep the provider busy and SystemUI's reader waiting.
            AtomicBoolean late = new AtomicBoolean();
            Thread watchdog = new Thread(() -> {
                try {
                    if (!process.waitFor(momentMillis,TimeUnit.MILLISECONDS)) { late.set(true); process.destroyForcibly(); }
                } catch (InterruptedException finished) { /* the read is over */ }
            },"k4radio-limit");
            watchdog.start();
            try (BufferedReader reader = new BufferedReader(new InputStreamReader(process.getInputStream(),StandardCharsets.UTF_8))) {
                String answer = moment(reader,boot,since,now,late);
                // Nothing new is only believed from a logcat that ended well.
                if (!late.get() && (!process.waitFor(momentMillis,TimeUnit.MILLISECONDS) || process.exitValue() != 0))
                    return "status=unavailable\n";
                return answer;
            } finally { watchdog.interrupt(); process.destroy(); }
        } catch (InterruptedException stopped) {
            Thread.currentThread().interrupt();
            return "status=unavailable\n";
        } catch (IOException | RuntimeException unavailable) { return "status=unavailable\n"; }
    }

    /** What K4Moments asks for: the state lines newer than since, the newest of each, and rild's process.
     * Every line is looked at and the newest are kept. When the time limit cuts the read, the answer
     * says so and "last" stays at what was parsed, so the next read gets the rest. */
    static String moment(BufferedReader reader, long boot, long since, long now, AtomicBoolean late)
            throws IOException {
        LinkedHashMap<String,Long> found = new LinkedHashMap<>();
        HashSet<String> rild = new HashSet<>();
        String pid = null;
        long last = since;
        int lines = 0;
        boolean other = false;
        // One line behind: the last one of a killed logcat may be half written.
        for (String line = null, next; ; line = next) {
            boolean closed = false;
            try { next = reader.readLine(); }
            catch (IOException killed) {
                if (!late.get()) throw killed;
                // "line" ended with a newline, or readLine would have returned it at the end.
                next = null;
                closed = true;
            }
            if (line != null && (next != null || closed || !late.get())) {
                Matcher m = TAGGED.matcher(line);
                if (!m.matches()) other |= !line.startsWith("---------");
                else {
                    lines++;
                    String tag = m.group(4);
                    if (tag.equals("RILD") || tag.equals("RILD2") || tag.equals("rild")) rild.add(pid = m.group(3));
                    long at = Math.max(0,Long.parseLong(m.group(1))*1000+Integer.parseInt(m.group(2))-boot);
                    // After "now": written during this read, so the next one has it, or before the clock was set back.
                    if (at > since && at <= now) {
                        last = Math.max(last,at);
                        String event = event(tag,m.group(5));
                        if (event != null && MOMENT.matcher(event).lookingAt()) {
                            found.remove(event);
                            found.put(event,at);
                            if (found.size() > MAX_MOMENT) found.remove(found.keySet().iterator().next());
                        }
                    }
                }
            }
            if (next == null) break;
        }
        // No line is an answer only after an earlier read, and only if logcat said nothing else.
        if (lines == 0 && (since == 0 || other || late.get())) return "status=unavailable\n";
        // Lines of the same millisecond as the newest one may be still unread.
        if (late.get() && last > since) last--;
        StringBuilder out = new StringBuilder(late.get() ? "status=cut\n" : "status=ok\n").append("last="+last+"\n");
        if (pid != null) out.append("rild=").append(pid).append(',').append(Math.min(rild.size(),999)).append('\n');
        found.forEach((event,at) -> out.append(at).append('\t').append(event).append('\n'));
        return out.toString();
    }

    private static final Pattern MOMENT = Pattern.compile(
            "(sim_card_error|sim_card_state|radio_power_off|ril_unsol_response_radio_state_changed|ril_unsol_modem_restart|cp_[a-z_]+|card_swap|sim_count_unreadable|sim_slot_count|modem_[a-z_]+)\\b");

    static String event(String message) { return event("",message); }

    /** Why the phone process holds the radio off, as TelephonyManager's reason digits; null if unreadable. */
    private static String offReasons(TelephonyManager tm) {
        try {
            // Missing from the public SDK. Needs READ_PRIVILEGED_PHONE_STATE, which Settings has.
            Set<?> reasons = (Set<?>) TelephonyManager.class.getMethod("getRadioPowerOffReasons").invoke(tm);
            StringBuilder out = new StringBuilder();
            for (int reason = 0; reason < 6; reason++) if (reasons.contains(reason)) out.append(reason);
            return out.toString();
        } catch (ReflectiveOperationException | RuntimeException unavailable) { return null; }
    }

    /** The held reasons now, as entries of a moment answer. */
    static String held(Context c) {
        StringBuilder out = new StringBuilder();
        for (int slot = 0; slot < 2; slot++) {
            try {
                TelephonyManager all = c.getSystemService(TelephonyManager.class);
                int sub = slot < all.getActiveModemCount() ? SubscriptionManager.getSubscriptionId(slot) : -1;
                if (sub < 0 || sub == Integer.MAX_VALUE) continue;
                String digits = offReasons(all.createForSubscriptionId(sub));
                if (digits != null && !digits.isEmpty()) out.append(SystemClock.elapsedRealtime())
                        .append("\tradio_held slot=").append(slot).append(" reason=").append(digits).append('\n');
            } catch (RuntimeException | LinkageError unavailable) { /* the export says unknown */ }
        }
        return out.toString();
    }

    static String event(String tag, String message) {
        // Why mobile data went down: the modem's own reason, then what Android made of it.
        Matcher end = CALL_END.matcher(message);
        if (end.find()) return "data_call_end"+(tag.equals("RILD") ? " slot=0" : tag.equals("RILD2") ? " slot=1" : "")
                +" cause="+end.group(1)+" reason="+end.group(2);
        Matcher lost = DATA_DOWN.matcher(message);
        if (lost.find()) return "data_down"+(tag.equals("DNC-0") ? " slot=0" : tag.equals("DNC-1") ? " slot=1" : "")
                +" cause="+lost.group(1)+" reason="+lost.group(2);
        Matcher error = CARD_ERROR.matcher(message);
        if (error.find()) return "sim_card_error"+(tag.equals("RILD") ? " slot=0" : tag.equals("RILD2") ? " slot=1" : "")
                +" cause="+error.group(1);
        Matcher card = CARD_STATE.matcher(message);
        if (card.find()) {
            Matcher slot = SLOT.matcher(message);
            return "sim_card_state"+(slot.find() ? " slot="+slot.group(1) : "")
                    +" state="+card.group(1).toLowerCase(java.util.Locale.ROOT);
        }
        Matcher power = POWER_OFF.matcher(message);
        if (power.find()) {
            Matcher slot = POWER_SLOT.matcher(message);
            String index = slot.find() ? slot.group(1) : tag.equals("SST-0") ? "0" : tag.equals("SST-1") ? "1" : null;
            return "radio_power_off"+(index == null ? "" : " slot="+index)+" reason="+power.group(1);
        }
        Matcher slots = SLOT_COUNT.matcher(message);
        if (slots.find()) return "sim_slot_count state="+slots.group(1);
        Matcher ril = RIL.matcher(message);
        if (ril.lookingAt()) {
            if (!REQUESTS.contains(ril.group(2))) return null;
            String rest = ril.group(3);
            StringBuilder out = new StringBuilder("ril_").append(ril.group(2).toLowerCase(java.util.Locale.ROOT))
                    .append(" dir=").append(">".equals(ril.group(1)) ? "sent" : "got");
            add(out," slot=",SLOT.matcher(rest));
            add(out," error=",ERROR.matcher(rest));
            if (ril.group(2).equals("SETUP_DATA_CALL")) add(out," cause=",CAUSE.matcher(rest));
            if (ril.group(2).equals("UNSOL_RESPONSE_RADIO_STATE_CHANGED")) {
                Matcher state = STATE.matcher(rest);
                if (state.find()) out.append(" state=").append(state.group(1).toLowerCase(java.util.Locale.ROOT));
            }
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
        put(out,"airplane",() -> onOff(Settings.Global.getInt(c.getContentResolver(),"airplane_mode_on",0) != 0));
        // What the phone process restores the radio to: 0 off, 1 on, 2 off only for airplane mode.
        put(out,"radio_wanted",() -> {
            int value = Settings.Global.getInt(c.getContentResolver(),"cell_on",-1);
            return value == 1 ? "on" : value == 0 ? "off" : value == 2 ? "airplane" : UNKNOWN;
        });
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
            put(out,p+"radio_off_reasons",() -> {
                String digits = offReasons(tm);
                if (digits == null) return UNKNOWN;
                if (digits.isEmpty()) return "none";
                String[] names = {"user","thermal","nearby","carrier"};
                StringBuilder held = new StringBuilder();
                for (char digit : digits.toCharArray())
                    held.append(held.length() == 0 ? "" : ",").append(digit-'0' < names.length ? names[digit-'0'] : "other");
                return held.toString();
            });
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
