package com.samsung.android.settings.extended.ui;

import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.regex.Pattern;

/** The log parsers give only fixed labels. console() emits only what its crash and reset patterns define, bounded. */
final class K4BootEvidence {
    private static final String VERSION = "[0-9]{1,4}\\.[0-9]{1,4}\\.[0-9]{1,6}(-degoogled)?";
    private static final Pattern RELEASE = Pattern.compile(VERSION);
    private static final Pattern BUILDS = Pattern.compile("[0-9]{10,11}:(unknown|" + VERSION + ")");
    private static final Pattern EVENTS = Pattern.compile("[0-9]{10,11}:(unknown|user|update|battery|thermal|rescueparty|bootchecker|kernel_panic|watchdog)");

    static String history(String rows, boolean versions) {
        Pattern allowed = versions ? BUILDS : EVENTS;
        StringBuilder out = new StringBuilder();
        int count = 0;
        for (String row : rows.split(",", 25)) {
            if (!allowed.matcher(row).matches()) continue;
            if (count++ > 0) out.append(',');
            out.append(row);
            if (count == 12) break;
        }
        return count == 0 ? "none" : out.toString();
    }

    static String release(String value) {
        return RELEASE.matcher(value).matches() ? value : "unknown";
    }

    // Match reason fields, not free-text substrings such as "rotation" or
    // "watchdog_disabled". Only classify a current boot from its properties.
    static String reason(String... values) {
        for (String v : values) {
            if (v == null || v.length() > 256) continue;
            String s = v.toLowerCase(Locale.ROOT).replace(' ', '_').replace('-', '_');
            String fallback = "unknown";
            for (String field : s.split(",", 12)) {
                field = field.endsWith("pon_uncleared") ? field.substring(0, field.length() - 10) : field;
                if (field.matches("((rescueparty|rescuehardy)_by_)?(bootchecker|coldchecker)(_r[0-9]{1,2})?"))
                    return "bootchecker";
                switch (field) {
                    case "rescueparty": case "rescueparty_warm_reboot": case "rescueparty_hard_reboot":
                        return "rescueparty";
                    case "kernel_panic": case "kpon": return "kernel_panic";
                    case "wdog": case "watchdog": case "watchdog_bite": case "watchdog_reset":
                    case "kernel_watchdog": case "hw_watchdog": case "wdog_bite": case "dpon": return "watchdog";
                    // Samsung bootloader codes (sys.k4.reset_reason, reset_reason patch): PMIC warm reset, sudden
                    // power loss, power-key reset, power reset and modem crash all end the boot without Android
                    case "wpon": case "spon": case "mpon": case "ppon": case "cpon": return "hardware_reset";
                    case "thermal": case "thermal_shutdown": case "tpon": return "thermal";
                    case "battery": case "low_battery": fallback = "battery"; break;
                    case "ota": case "update": case "ota_update": case "system_update": fallback = "update"; break;
                    case "userrequested": case "user": fallback = "user"; break;
                }
            }
            if (!"unknown".equals(fallback)) return fallback;
        }
        return "unknown";
    }

    /** sys.k4.reset_raw as written by k4_reset_reason; anything else is not trusted. */
    static String raw(String v) {
        if (v == null || v.isEmpty()) return "unavailable";
        return v.matches("src=(proc|ap_health|none) rr=([0-9]{1,10}|na) pon=([0-9a-f]{16}|na) fault=([0-9a-f]{16}|na)")
                ? v.replace(' ', ',') : "invalid";
    }

    /** persist.sys.bootreset_history: "seconds:REASON" per boot, newest first. */
    static String resetHistory(String v) {
        if (v == null || v.isEmpty()) return "unknown";
        return v.length() <= 91 && v.matches("[0-9]{1,10}:[A-Za-z_-]+(,[0-9]{1,10}:[A-Za-z_-]+){0,9}") ? v : "unreadable";
    }

    /** sys.k4.reset_cause, the bootloader's summary of the last abnormal reset. */
    static String cause(String v) {
        // "unreadable" is a cause that was there and failed the filter: not the same as none.
        if (v == null || v.isEmpty() || "unavailable".equals(v)) return "unknown";
        if (!v.matches("rwc=[0-9]{1,10} new=[01] [A-Za-z0-9_=|:.() /-]{1,91}")) return "unreadable";
        // The text is the bootloader's: withhold anything shaped like a number someone owns or an address.
        int summary = v.indexOf(' ', v.indexOf(" new=") + 1) + 1;
        if (PERSONAL.matcher(v.substring(summary)).find())
            return v.substring(0, summary).replace(' ', '_') + "withheld";
        return v.replace(' ', '_').replace('|', ',').replace('/', ':');
    }

    /** Seven or more digits (phone, IMSI, ICCID, cell id, IPv4), a MAC or an IPv6 address. */
    private static final Pattern PERSONAL = Pattern.compile("([0-9][ .:-]?){7}"
            + "|([0-9A-Fa-f]{2}[:.-]){5}[0-9A-Fa-f]{2}|[0-9A-Fa-f]{0,4}(:[0-9A-Fa-f]{0,4}){2}");

    // Testers post reports publicly, so nothing is copied from the console unless a crash or reset pattern below
    // defines it. A rule emits its own words and captured fields; the rest of the line never leaves. Captures are
    // limited to numbers, kernel symbols, module names and fixed word lists: no free text, comm or path.
    private static final class Rule {
        final Pattern pattern;
        final String out;
        final boolean headline;

        Rule(boolean headline, String regex, String out) {
            this.headline = headline;
            this.pattern = Pattern.compile(regex);
            this.out = out;
        }
    }

    private static Rule head(String regex, String out) {
        return new Rule(true, regex, out);
    }

    private static Rule rule(String regex, String out) {
        return new Rule(false, regex, out);
    }

    private static final String SYM = "([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})";
    private static final String MOD = "(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?";
    private static final String SUB = "(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws)";
    private static final String FILE = "(?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6})";
    private static final String PANIC = "(Oops(?:: Fatal exception(?: in interrupt)?| - BUG: Fatal exception)?"
            + "|Fatal exception(?: in interrupt)?|hung_task: blocked tasks|softlockup: hung tasks|Hard LOCKUP"
            + "|RCU Stall|Attempted to kill init|Attempted to kill the idle task|sysrq triggered crash"
            + "|Asynchronous SError Interrupt|panic_on_warn set|Out of memory)";
    private static final String DFC = "(rmnet_dfc: (?:added|removed|dropped|stopped|resumed) mux=[0-9]{1,3}"
            + " bearer=[0-9]{1,3} t=[0-9]{1,12} stopped=-?[0-9]{1,12} grant=[0-9]{1,10} tx_off=[0-9]"
            + " rat=-?[0-9]{1,3} off=[0-9]{1,10} on=[0-9]{1,10} held=[0-9]{1,10} held_all=[0-9]{1,10}"
            + " wd=[0-9]{1,10})$";

    private static final Rule[] RULES = {
        head("^Kernel panic - not syncing: " + PANIC, "Kernel panic - not syncing: $1"),
        head("^Kernel panic - not syncing: subsys-restart: Resetting the SoC - " + SUB + " crashed",
                "Kernel panic - not syncing: subsys-restart $1 crashed"),
        head("^Kernel panic - not syncing", "Kernel panic - not syncing: -"),
        head("^Unable to handle kernel (NULL pointer dereference|paging request|read from unreadable memory"
                + "|write to read-only memory|execute from non-executable memory|access to user memory outside uaccess routines)"
                + " at virtual address ([0-9a-f]{16})", "Unable to handle kernel $1 at virtual address $2"),
        head("^Internal error: (Oops(?: - [A-Za-z]{1,20})?|synchronous external abort|SP/PC alignment exception)"
                + ": ([0-9a-f]{1,16}) \\[#([0-9]{1,3})\\]", "Internal error: $1: $2 [#$3]"),
        head("^kernel BUG at " + FILE, "kernel BUG at $1"),
        head("^BUG: (KASAN|KFENCE): ([a-z]+(?:[ -][a-z]+){0,4}) in " + SYM, "BUG: $1: $2 in $3"),
        head("^BUG: (scheduling while atomic|spinlock lockup suspected|spinlock recursion|sleeping function called"
                + " from invalid context|workqueue lockup|Bad page state|Bad page map|list corruption)", "BUG: $1"),
        head("^(?:watchdog: )?BUG: (soft|hard) lockup - CPU#([0-9]{1,2}) stuck for ([0-9]{1,5})s",
                "BUG: $1 lockup - CPU#$2 stuck for $3s"),
        head("^WARNING: CPU: ([0-9]{1,2}) PID: [0-9]{1,7} at " + FILE + " " + SYM + MOD,
                "WARNING: CPU: $1 at $2 $3 [$4]"),
        head("^(Watchdog (?:bark|bite))", "$1"),
        head("^INFO: task .*:[0-9]{1,7} blocked for more than ([0-9]{1,6}) seconds",
                "INFO: task - blocked for more than $1 seconds"),
        head("^rcu: INFO: (rcu_[a-z]+) (self-detected stall|detected stalls|detected expedited stalls)", "rcu: $1 $2"),
        head("^SError Interrupt on CPU([0-9]{1,2}), code 0x([0-9a-f]{1,16})", "SError Interrupt on CPU$1, code 0x$2"),
        head("^UBSAN: (array-index-out-of-bounds|shift-out-of-bounds|signed-integer-overflow|misaligned-access"
                + "|null-ptr-deref|object-size-mismatch|load of invalid value|Undefined behaviour)(?: in " + FILE + ")?",
                "UBSAN: $1 $2"),
        head("^UBSAN: ", "UBSAN: -"),
        head("^CFI failure at " + SYM + " \\(target: " + SYM, "CFI failure at $1 target $2"),
        head("^remoteproc remoteproc[0-9]{1,2}: (crash detected|handling crash #[0-9]{1,3}) in [a-z0-9:]{0,12}"
                + "(?:remoteproc-)?" + SUB + "(?:@[0-9a-f]{1,8})?(?:: type (fatal error|watchdog|mmufault))?",
                "remoteproc: $1 in $2 $3"),
        head("^(?:qcom_q6v5_pas|qcom_q6v5|subsys-pil-tz) [a-z0-9:,._-]{0,30}?(?:remoteproc-)?" + SUB
                + "(?:@[0-9a-f]{1,8})?: (fatal error received|watchdog received|rproc crash)"
                + "(?:: " + FILE + ")?", "remoteproc: $1 $2 $3"),
        rule("^subsys-restart: (?:subsystem_restart_dev\\(\\): )?.{0,20}?" + SUB + " crash", "subsys-restart: $1 crash"),
        rule("^(Mem abort info:|Data abort info:|Call trace:|---\\[ end trace)", "$1"),
        rule("^ESR = 0x([0-9a-f]{1,16})$", "ESR = 0x$1"),
        rule("^EC = 0x([0-9a-f]{1,2}): (DABT|IABT) \\((current|lower) EL\\)", "EC = 0x$1: $2 $3 EL"),
        rule("^FSC = 0x([0-9a-f]{1,2}): (level [0-3] (?:translation|permission|access flag) fault)", "FSC = 0x$1: $2"),
        head("^(pc|lr) : " + SYM + MOD, "$1 : $2 [$3]"),
        rule("^" + SYM + MOD + "$", "$1 [$2]"),
        rule("^CPU: ([0-9]{1,2}) (?:UID: [0-9]{1,7} )?PID: ([0-9]{1,7}) Comm: .*?"
                + "(?: ([0-9]\\.[0-9]{1,3}\\.[0-9]{1,3}-[0-9a-z]{1,8}(?:-g[0-9a-f]{7,16})?)(?: #[0-9]+.*)?)?$",
                "CPU: $1 PID: $2 Comm: - $3"),
        rule("^Workqueue: .* ([a-z_][a-z0-9_]{2,60})(?: \\[([a-z0-9_]{1,40})\\])?$", "Workqueue: - $1 [$2]"),
        head("(?:^|: )(Watchdog (?:bark|bite))", "$1"),
        head("^(POFF|OFF|ON|PON|FAULT[0-9]?|WARM RESET|S3 RESET) ?: ?([A-Z][A-Z0-9_]{1,30})(?:\\[[A-Z]\\])?", "$1 : $2"),
        rule("^PM: PON by ([A-Z0-9_]{2,20})$", "PM: PON by $1"),
        rule("^\\(sec_debug_update_restart_reason\\) .{0,20}?pon reason = 0x([0-9a-f]{1,4})", "pon reason = 0x$1"),
        rule("^\\(sec_debug_update_restart_reason\\) reboot cmd : (shell|recovery|bootloader|download|userrequested)\\b",
                "reboot cmd : $1"),
        rule("^reboot: (Restarting system|Power down|System halted)", "reboot: $1"),
        head("(?i)^thermal thermal_zone([0-9]{1,3}): .{0,30}?critical temperature reached ?\\(?([0-9]{1,7})",
                "thermal zone $1 critical temperature $2"),
        head("(?i)^(?:[a-z_-]{1,20}: )?thermal shutdown", "thermal shutdown"),
        head("^(UVLO) on (PM[0-9A-Z]{3,8})$", "$1 on $2"),
        head("(?i)^(?:[a-z0-9_-]{1,30}: )?(under-?voltage)", "$1"),
        rule("^ufshcd-qcom [0-9a-f]{1,8}\\.ufsh?c: (saved_err=0x[0-9a-f]{1,8}, saved_uic_err=0x[0-9a-f]{1,8})", "ufs $1"),
        rule("^ufshcd-qcom [0-9a-f]{1,8}\\.ufsh?c: (ufshcd_[a-z_]{3,50}): .{0,60}?(?:err|failed)[a-z =]{0,12}(-[0-9]{1,5})",
                "ufs $1 error $2"),
        rule("^(mmc[0-9]): (?:error (-[0-9]{1,5})|(Timeout waiting for hardware (?:cmd )?interrupt))", "$1: error $2$3"),
        rule("I/O error, dev (sd[a-z][0-9]{0,3}|mmcblk[0-9]{1,2}(?:p[0-9]{1,3})?), sector ([0-9]{1,12})",
                "I/O error, dev $1, sector $2"),
        head("^" + DFC, "$1"),
        head("^rmnet_dfc: (flow add failed mux=[0-9]{1,3} bearer=[0-9]{1,3} rc=-?[0-9]{1,5})$", "rmnet_dfc: $1"),
    };

    private static final Pattern PREFIX = Pattern.compile("^(?:<[0-9]{1,3}>)?\\s*(?:\\[\\s*([0-9]{1,8}\\.[0-9]{6})\\])?"
            + "\\s*(?:\\[[^\\]]{0,60}\\]\\s*)?(?:\\{[0-9]{1,12}\\}\\s*|[A-Z] -\\s+[0-9]{1,10} - )?");
    private static final Pattern REGISTERS = Pattern.compile(
            "^(?:(?:x[0-9]{1,2} ?|sp ): [0-9a-f]{16} ?){1,4}$");
    private static final Pattern REGISTER = Pattern.compile("(x[0-9]{1,2}|sp) ?: ([0-9a-f]{16})");
    private static final Pattern MODULES = Pattern.compile("^(?:Modules linked in:)?(?: ?[a-z0-9_]{1,40}\\([A-Z]{1,6}\\))+");
    private static final Pattern MODULE = Pattern.compile("[a-z0-9_]{1,40}\\([A-Z]{1,6}\\)");

    // A register can hold eight bytes of any text or address. Only kernel pointers and small numbers are shown.
    private static String register(String value) {
        return value.startsWith("ffffff") || value.startsWith("000000000000") ? value : "-";
    }

    /** The message the rules allow from one console line, or null. */
    private static String allowed(String message, boolean[] headline) {
        if (REGISTERS.matcher(message).matches()) {
            StringBuilder out = new StringBuilder();
            java.util.regex.Matcher m = REGISTER.matcher(message);
            while (m.find()) out.append(out.length() > 0 ? " " : "").append(m.group(1)).append(": ").append(register(m.group(2)));
            return out.toString();
        }
        if (message.startsWith("Modules linked in:") || MODULES.matcher(message).matches()) {
            StringBuilder out = new StringBuilder("modules:");
            java.util.regex.Matcher m = MODULE.matcher(message);
            while (m.find() && out.length() < 140) out.append(' ').append(m.group());
            return out.toString();
        }
        for (Rule rule : RULES) {
            java.util.regex.Matcher m = rule.pattern.matcher(message);
            if (!m.find()) continue;
            headline[0] = rule.headline;
            StringBuilder out = new StringBuilder();
            for (int n = 0; n < rule.out.length(); n++) {
                char c = rule.out.charAt(n);
                if (c == '$' && n + 1 < rule.out.length() && Character.isDigit(rule.out.charAt(n + 1))) {
                    String group = m.group(rule.out.charAt(++n) - '0');
                    if (group != null) out.append(group);
                } else {
                    out.append(c);
                }
            }
            return out.toString().replace(" []", "").trim();
        }
        return null;
    }

    /**
     * The first line is the number of console lines left out; then the allowed ones, oldest first, in the
     * characters K4Report accepts. At most budget characters; crash headlines are chosen before the rest.
     */
    static String console(String text, int budget) {
        int footer = text.lastIndexOf("\nBoot info:\nLast boot reason:");
        String[] lines = (footer < 0 ? text : text.substring(0, footer)).split("\n");
        String[] kept = new String[lines.length];
        boolean[] important = new boolean[lines.length];
        java.util.HashSet<String> seen = new java.util.HashSet<>();
        int total = 0;
        for (int n = lines.length - 1; n >= 0; n--) {
            String line = lines[n].trim();
            if (line.isEmpty()) continue;
            total++;
            if (line.length() > 2000) line = line.substring(0, 2000);
            java.util.regex.Matcher prefix = PREFIX.matcher(line);
            String time = prefix.find() ? prefix.group(1) : null;
            boolean[] headline = {false};
            String out = allowed(line.substring(prefix.end()).trim(), headline);
            if (out == null || (time == null && !seen.add(out))) continue;
            if (time != null) out = time + " " + out;
            out = out.replace(' ', '_').replace('/', ':').replace('+', '@').replaceAll("[^a-zA-Z0-9._,:@=-]", "-");
            kept[n] = out.length() > 220 ? out.substring(0, 220) : out;
            important[n] = headline[0];
        }
        boolean[] take = new boolean[lines.length];
        int used = 0, count = 0;
        for (int pass = 0; pass < 2; pass++) {
            for (int n = lines.length - 1; n >= 0 && count < 160; n--) {
                if (kept[n] == null || important[n] != (pass == 0)) continue;
                // 22 characters of key and newline per line
                if (used + kept[n].length() + 22 > budget) continue;
                used += kept[n].length() + 22;
                take[n] = true;
                count++;
            }
        }
        StringBuilder out = new StringBuilder().append(total - count);
        for (int n = 0; n < lines.length; n++) if (take[n]) out.append('\n').append(kept[n]);
        return out.toString();
    }

    static boolean unexpected(String reason) {
        return "bootchecker".equals(reason) || "rescueparty".equals(reason)
                || "watchdog".equals(reason) || "kernel_panic".equals(reason)
                || "thermal".equals(reason) || "battery".equals(reason)
                || "hardware_reset".equals(reason);
    }

    static String read(InputStream input) throws IOException {
        byte[] bytes = new byte[256 * 1024 + 1];
        int n = 0;
        while (n < bytes.length) {
            int k = input.read(bytes, n, bytes.length - n);
            if (k < 0) break;
            if (k == 0) throw new IOException("zero-byte read");
            n += k;
        }
        if (n == 0) return "empty";
        String result = scan(new String(bytes, 0, Math.min(n, bytes.length - 1), StandardCharsets.UTF_8), n < bytes.length);
        if (n < bytes.length) return result;
        return "no_signature".equals(result) ? "truncated" : result + ",truncated";
    }

    // Both text logcat and pmsg use the system tag, but pmsg separates
    // tag and payload with NUL. These are contextual cues, never boot causes.
    private static final Pattern SCREEN_ON = Pattern.compile(
            "powermanagerservice(: |\\x00)screen on took ([0-9]{1,9}) ms(?=[\\r\\n\\x00]|$)");
    private static final Pattern INPUT_TIMEOUT = Pattern.compile(
            "activitymanager(: |\\x00)(reason: )?input dispatching timed out[ .(]");
    private static final Pattern END_SUSPEND = Pattern.compile(
            "android\\.system\\.suspend-service(: |\\x00)!@systemsuspend: write mem\\+[\\r\\n\\x00]*\\z");

    static String scan(String log) {
        return scan(log, true);
    }

    // Wi-Fi firmware and subsystem restart signatures from the previous boot's kernel console.
    // Fixed labels with counts only: no lines, addresses or names. Each needle is a string seen
    // in this device's saved kernel logs (kernel-loop warn triage, a52sxq-mainline logs) or the
    // upstream remoteproc/q6v5 crash report. One wlan_fw_ready per boot is normal; more means
    // the firmware came up again.
    private static final String[][] WLAN = {
        {"wlan_forced_stop", "wlan driver forced stop"},
        {"wow_refused", "fw not ready to wow"},
        {"wmi_tlv_error", "wmitlv_check_tlv_params"},
        {"rxdma_ring_error", "whal_wmac_rxdma2reo_ring_empty_check"},
        {"wlan_recovering", "is_driver_recovering 1"},
        {"icnss_shutdown", "received shutdown indication"},
        {"wlan_fw_ready", "wlan fw is ready"},
        {"wpss_crash", "crash detected in 8a00000.remoteproc-wpss"},
        {"remoteproc_crash", "crash detected in"},
        {"remoteproc_fatal", "fatal error received"},
        {"remoteproc_watchdog", "watchdog received"},
    };

    // The newest part of the console matters most: read up to 2 MiB, the whole ramoops region.
    static String wlan(InputStream input) throws IOException {
        byte[] bytes = new byte[2 * 1024 * 1024 + 1];
        int n = 0;
        while (n < bytes.length) {
            int k = input.read(bytes, n, bytes.length - n);
            if (k < 0) break;
            if (k == 0) throw new IOException("zero-byte read");
            n += k;
        }
        if (n == 0) return "empty";
        String result = wlan(new String(bytes, 0, Math.min(n, bytes.length - 1), StandardCharsets.UTF_8));
        return n < bytes.length ? result : result + ",truncated";
    }

    static String wlan(String log) {
        String s = log.toLowerCase(Locale.ROOT);
        java.util.LinkedHashMap<String, Integer> counts = new java.util.LinkedHashMap<>();
        for (String[] sig : WLAN) {
            int at = 0, found = 0;
            while ((at = s.indexOf(sig[1], at)) >= 0 && found < 9999) { found++; at += sig[1].length(); }
            if (found > 0) counts.merge(sig[0], found, (x, y) -> Math.min(9999, x + y));
        }
        if (counts.isEmpty()) return "no_signature";
        StringBuilder out = new StringBuilder();
        for (java.util.Map.Entry<String, Integer> e : counts.entrySet())
            out.append(out.length() == 0 ? "" : ",").append(e.getKey()).append(':').append(e.getValue());
        return out.toString();
    }

    private static String scan(String log, boolean complete) {
        String s = log.toLowerCase(Locale.ROOT);
        StringBuilder out = new StringBuilder();
        if (s.contains("boot_status: !@ infinite reset happened")
                || s.contains("restarting system with command 'rescueparty_by_bootchecker")
                || s.contains("restarting system with command 'rescuehardy_by_coldchecker")
                || s.contains("restarting system with command 'rescueparty_by_coldchecker")) out.append(",bootchecker");
        if (s.contains("restarting system with command 'rescueparty warm_reboot")
                || s.contains("rescueparty: !@ attempting rescue level warm_reboot")
                || s.contains("restarting system with command 'rescueparty_warm_reboot")
                || s.contains("rescueparty: attempting rescue level warm_reboot")) out.append(",rescueparty");
        if (s.contains("kernel panic - not syncing")) out.append(",kernel_panic");
        if (s.contains("watchdog: *** watchdog killing") || s.contains("watchdog bite")
                || s.contains("watchdog: bug: soft lockup")) out.append(",watchdog");
        if (s.contains("fatal exception:") || s.contains("fatal signal ")) out.append(",crash");
        if (s.contains("activitymanager: anr in ") || s.contains("am_anr:")) out.append(",anr");
        if (s.contains("shutdown,thermal")) out.append(",thermal");
        if (s.contains("shutdown,battery")) out.append(",battery");
        // A terminal suspend entry only means the return is absent from
        // this capture. Do not infer this from a prefix limited by read().
        if (complete && END_SUSPEND.matcher(s).find()) out.append(",suspend_unpaired");
        java.util.regex.Matcher timing = SCREEN_ON.matcher(s);
        while (timing.find()) {
            if (Integer.parseInt(timing.group(2)) > 2000) {
                out.append(",display_timeout");
                break;
            }
        }
        if (INPUT_TIMEOUT.matcher(s).find()) out.append(",input_timeout");
        return out.length() == 0 ? "no_signature" : out.substring(1);
    }
}
