package com.samsung.android.settings.extended.ui;

import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.regex.Pattern;

/** Only fixed labels leave the log parser. No raw lines, tags, or exception messages. */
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
