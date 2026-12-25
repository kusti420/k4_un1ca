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
    private static final Pattern EVENTS = Pattern.compile("[0-9]{10,11}:(unknown|user|update|battery|thermal|rescueparty|bootchecker|kernel_panic|watchdog|hardware_reset)");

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
                    case "kernel_panic": return "kernel_panic";
                    case "wdog": case "watchdog": case "watchdog_bite": case "watchdog_reset":
                    case "kernel_watchdog": case "hw_watchdog": case "wdog_bite": return "watchdog";
                    case "thermal": case "thermal_shutdown": return "thermal";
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

    private static final String COUNT = "([0-9]{1,10}|missing|unreadable)";
    private static final String CAUSE_NAMES = "aop_arc_timeout|reset_keys|tz_rpm_err|tz_noc_error|tz_non_secure_wdt"
            + "|tz_bimc_error|tz_xpu_violation|tz_unlisted|cpu_watchdog|secure_watchdog|kernel_panic|unlisted";
    private static final String VERDICT = "reset_proven (" + CAUSE_NAMES + ")|power_key_held keys"
            + "|orderly_restart_proven no_new_entry_and_shutdown_record|unknown (counter_missing|counter_unreadable"
            + "|boot_id_missing|first_reading|counter_went_back|no_new_entry_no_shutdown_record|entry_missing"
            + "|entry_is_not_the_newest|new_entry_and_shutdown_record|entry_incomplete|uptime_missing"
            + "|uptime_does_not_match|cause_and_flags_disagree)";
    private static final String ENTRY = "missing|n=[0-9]{1,10} c=(" + CAUSE_NAMES + ")( up=([0-9]{1,10}|-))?"
            + "( f=(0x[0-9a-fA-F]{1,8}|-))?( q=([0-9]{1,9}[.][0-9]|-))?( s=([0-9]{1,10}:[0-9]{1,10}|-))?"
            + "( cpu=([Rp]{1,8}|-))?( more=cut)?";
    private static final String REGISTERS_RAW = "n=[0-9]{1,10} arc=(-|0x[0-9a-f]{1,8}(:0x[0-9a-f]{1,8}){3})"
            + " ddr=(-|0x[0-9a-f]{1,8}(:0x[0-9a-f]{1,8}){3})";
    private static final String ROUND = "r[0-9]{1,3}-[0-9a-f]{8,12}|unknown";
    private static final String BOOT = "boot=[0-9a-f]{8} start=([0-9]{1,10}|unknown) round=(" + ROUND
            + ") rr=([0-9]{1,10}|na) before=([0-9]{1,10}|first) now=" + COUNT;
    private static final String PAST = "boot=[0-9a-f]{8} verdict=(reset_proven|power_key_held|orderly_restart_proven"
            + "|unknown) why=[a-z_]{1,40}( up=[0-9]{1,10})?";

    /** Missing is "unknown", never "no reset"; anything else than the script's own forms is "unreadable". */
    private static String fixed(String value, String allowed) {
        if (value == null || value.isEmpty()) return "unknown";
        return value.matches(allowed) ? value.replace(' ', ',') : "unreadable";
    }

    /** The k4_reset_reason facts, always in the report: get reads a property, release is uname -r. */
    static String resetFacts(java.util.function.Function<String, String> get, String release) {
        StringBuilder out = new StringBuilder();
        line(out, "reset_verdict", fixed(get.apply("sys.k4.reset_verdict"), VERDICT));
        line(out, "reset_unexpected", fixed(get.apply("sys.k4.reset_unexpected"), "1|0|unknown"));
        line(out, "reset_uptime", fixed(get.apply("sys.k4.reset_uptime"), "[0-9]{1,10}"));
        line(out, "reset_counter", fixed(get.apply("sys.k4.reset_counter"),
                "now=" + COUNT + " before=([0-9]{1,10}|first) new=(1|0|unknown)( rose=[0-9]{1,10})?"));
        String raw = raw(get.apply("sys.k4.reset_raw"));
        line(out, "reset_raw", "unavailable".equals(raw) ? "unknown" : raw);
        line(out, "reset_cause", fixed(get.apply("sys.k4.reset_cause"), REGISTERS_RAW));
        line(out, "reset_round", fixed(get.apply("sys.k4.reset_round"), ROUND));
        line(out, "uname_release", release != null && release.matches("[A-Za-z0-9._+-]{1,80}") ? release : "unknown");
        String id = get.apply("sys.k4.reset_boot_id");
        line(out, "reset_boot_id", id != null && id.matches("[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}")
                ? id.substring(0, 8) : "unknown");
        line(out, "reset_start", fixed(get.apply("sys.k4.reset_start"), "[0-9]{1,10}|unknown"));
        for (int n = 0; n < 10; n++) {
            String entry = get.apply("sys.k4.reset_entry_" + n);
            if (entry != null && !entry.isEmpty()) line(out, "reset_entry_" + n, fixed(entry, ENTRY));
        }
        for (int n = 0; n < 6; n++) {
            String boot = get.apply("persist.sys.bootreset_boot_" + n);
            if (boot == null || boot.isEmpty()) continue;
            line(out, "reset_past_" + n, fixed(boot, BOOT));
            line(out, "reset_past_" + n + "_verdict", fixed(get.apply("persist.sys.bootreset_verdict_" + n), PAST));
        }
        return out.toString();
    }

    private static void line(StringBuilder out, String key, String value) {
        out.append(key).append('=').append(value).append('\n');
    }

    /** The label for history and the notice. A proven reset comes from the verdict, never from rr. */
    static String why(String verdict, String android) {
        if (verdict == null || !verdict.matches("reset_proven (" + CAUSE_NAMES + ")")) return android;
        String cause = verdict.substring("reset_proven ".length());
        if ("kernel_panic".equals(cause)) return "kernel_panic";
        return "aop_arc_timeout".equals(cause) || cause.endsWith("_watchdog") || cause.endsWith("_wdt")
                ? "watchdog" : "hardware_reset";
    }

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
    // Lines of these drivers say what the kernel did before a reset that leaves no crash text. Only words of the list
    // below, small numbers after "code", "error" and the like, and the function a driver names first are kept; any other word is "-".
    // So a name, account, address, network name or longer number cannot pass, whoever put it into the log.
    private static final Pattern DRIVER = Pattern.compile("^(?:\\[[^\\]]{0,40}\\] ?){0,4}"
            + "(PM|wlan|icnss2?|cnss2?|ipa-wan|ipa_pm|ipa|rmnet_[a-z]{2,8}|qcom_rpmh|rpmh|rpmh-regulator|gdsc|kgsl"
            + "|adreno|gmu|arm-smmu|smp2p|smp2p_sleepstate|qcom_smp2p|remoteproc|qcom_q6v5(?:_pas)?|qmp_aoss|aoss_qmp"
            + "|sde_[a-z_]{2,20}|dsi[a-z_-]{0,16}|dwc3|msm-dwc3|sdhci_msm|ufshcd-qcom|alarmtimer|psci|cpuidle"
            + "|smcinvoke|gh-watchdog|qcom_wdt|watchdog|workqueue|rcu|Freezing|Restarting|OOM|CPU[0-7])\\b[ :]*(.*)$");
    private static final Pattern MODULE_TAG = Pattern.compile("^\\[[0-9]{1,7}:[A-Z]{1,2}:([A-Z_]{2,12})\\] ?");
    private static final Pattern FUNCTION = Pattern.compile("^((?:pmo|hdd|wlan_hdd|wma|wmi|hif|htc|cds|qdf|sme|lim|pld"
            + "|csr|mlme|target_if|ucfg|icnss2?|cnss|ipa[23]?|rmnet|kgsl|gmu|a6xx|reg|process_accept|rpmh|smp2p|dsi|sde|dwc3|qcom|pm|dpm)"
            + "_[a-z0-9_]{3,60})(?=[:( ])");
    private static final Pattern WORD = Pattern.compile("-?[A-Za-z0-9_]+");
    private static final java.util.Set<String> WORDS = new java.util.HashSet<>(java.util.Arrays.asList((
            "pm suspend resume suspended resumed suspending resuming sleep wake wakeup wakelock entry exit enter abort"
            + " aborted aborting early late noirq prepare freeze freezing frozen thaw thawing tasks task processes user"
            + " space kernel remaining refusing some devices device failed fail failure error errors detected event last"
            + " active source sources pending returns returned return after before seconds msecs ms us usecs times"
            + " timeout timedout timed out waiting wait waits for more than not no ready to is in on off up down done"
            + " complete completed start started stop stopped starting stopping reset recovery recovering reason code"
            + " fw firmware target wow wowl wmi htc hif ce bus power collapse state status enabled disabled enable"
            + " disable client woke the system modem query sent received receive data mode clock clocks clk rail vote"
            + " votes slot tcs busy idle cluster cpu cpus cx mx gx gmu gpu smmu fault irq interrupt interrupts wdt"
            + " watchdog bark bite pet stall stalls stalled lockup blocked thermal vdev peer credit credits command cmd"
            + " response request ack nack drain draining queue full empty retry unable cannot could missing invalid"
            + " register read write by of at from with and or a an was were be been had has it this controller driver"
            + " link port usb sdhci ufshc remoteproc mss wpss adsp cdsp modem wlan ipa icnss s2idle deep disallowed"
            + " allowed crash crashed fatal subsystem restart restarting shutdown online offline probe process syncing"
            + " filesystems filesystem took marked nonboot screen display panel vsync tx rx dma ring infinite so abort"
            + " vdev_stop vdev_start wow_wl pmo_wow qcom_rx_wakelock hal_bluetooth_lock alarmtimer eventpoll netlink"
            + " powermanagerservice sensor_ind ipa_ws ipc rtc callbacks callback"
            // "PM phase:" lines of our 6.12 kernel, the last step of a suspend that never came back
            + " phase end suspend_enter sync_filesystems freeze_processes thaw_processes dpm_prepare dpm_suspend"
            + " dpm_suspend_late dpm_suspend_noirq dpm_resume_noirq dpm_resume_early dpm_resume dpm_complete cpu_off"
            + " cpu_on syscore_suspend syscore_resume machine_suspend timekeeping_freeze resume_console").split(" ")));

    private static final java.util.Set<String> NUMBERED = new java.util.HashSet<>(
            java.util.Arrays.asList("code", "error", "cpu", "slot", "tcs", "vdev", "fault", "irq"));

    static String driver(String message) {
        java.util.regex.Matcher line = DRIVER.matcher(message);
        if (!line.find()) return null;
        StringBuilder out = new StringBuilder(line.group(1)).append(':');
        String rest = line.group(2);
        java.util.regex.Matcher m = MODULE_TAG.matcher(rest);
        if (m.find()) rest = rest.substring(m.end());
        int words = 0;
        m = FUNCTION.matcher(rest);
        if (m.find()) {
            out.append(' ').append(m.group(1));
            rest = rest.substring(m.end());
            words++;
        }
        boolean number = false, gap = false;
        for (m = WORD.matcher(rest); m.find();) {
            String token = m.group();
            boolean listed = WORDS.contains(token.toLowerCase(Locale.ROOT));
            // a number only right after a word that announces a small one, never two in a row
            if (listed || token.matches("IPA_CLIENT_[A-Z0-9_]{3,40}")
                    || number && token.matches("[0-9]{1,2}|-[0-9]{1,3}")) {
                out.append(' ').append(token);
                gap = false;
                if (listed) words++;
            } else if (!gap) {
                out.append(" -");
                gap = true;
            }
            number = NUMBERED.contains(token.toLowerCase(Locale.ROOT));
        }
        return words == 0 ? null : out.toString();
    }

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
        int[] pass = new int[lines.length];   // 0 crash headline, 1 crash detail, 2 driver line
        java.util.HashMap<String, Integer> repeats = new java.util.HashMap<>();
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
            String message = line.substring(prefix.end()).trim();
            String out = allowed(message, headline);
            // The newest three of a driver line that repeats: one noisy driver must not use up the room.
            boolean driver = out == null && (out = driver(message)) != null;
            if (driver && repeats.merge(out, 1, Integer::sum) > 3) continue;
            if (out == null || (time == null && !seen.add(out))) continue;
            if (time != null) out = time + " " + out;
            out = out.replace(' ', '_').replace('/', ':').replace('+', '@').replaceAll("[^a-zA-Z0-9._,:@=-]", "-");
            kept[n] = out.length() > 220 ? out.substring(0, 220) : out;
            pass[n] = driver ? 2 : headline[0] ? 0 : 1;
        }
        boolean[] take = new boolean[lines.length];
        int used = 0, count = 0;
        for (int turn = 0; turn < 3; turn++) {
            for (int n = lines.length - 1; n >= 0 && count < 160; n--) {
                if (kept[n] == null || pass[n] != turn) continue;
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
