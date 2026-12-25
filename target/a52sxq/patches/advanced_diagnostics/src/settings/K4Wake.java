package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.os.SELinux;
import android.os.SystemClock;
import android.provider.Settings;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** What kept the phone awake while the screen was off. The kernel's own counters are read once
 * when the screen goes off and once when it comes on (SystemUI says when); no timer, no polling.
 * Only names on the lists below are stored or exported, everything else is "other". */
final class K4Wake {
    private K4Wake() {}
    private static final String NA = "unavailable";
    private static final int KEEP = 5, TOP = 5, NEWEST = 2, LONG = 1800;
    // Numbers are reused and have gaps; a phone has a few hundred sources at most.
    private static final int IDS = 1024;

    private static Set<String> set(String names) {
        return new HashSet<>(Arrays.asList(names.split("~")));
    }

    // Wakeup source names: string literals in the 5.4 and 6.12 kernel sources of this phone,
    // device names of the vendor policy's wakeup paths, and fixed names seen on a 6.12 phone.
    private static final Set<String> SOURCES = set(
          "CNSS_FW_RECOVERY~IPA_WS~RMNET_SHS~SAPA~SEB_wake_lock~alarmtimer~ap_ecsa_wakelock~autosleep"
        + "~bss_color_change_wakelock~charger-aicl~charger-pogo-det~charger-vbatreg_autodown~ese_wake_lock"
        + "~et7xx_wake_lock~eventpoll~fuel_alerted~full-soc~fw_download_wakelock~grip_wake_lock~hall_ic_wlock"
        + "~lsm-client~madera-jack-detection~mgmt_txrx tx_cmp~monitor_mode_wakelock~muic_wake~nfc_clk_wake_lock"
        + "~nfc_wake_lock~pca9468-charger-monitor~peer_set_key~pkt_capture_mode~pmo_wow_wl~policy_engine_wake"
        + "~qcom-battery~qcom-chargepump~qcom-step-chg~qcom_rx_wakelock~qcom_sap_wakelock~qrtr_ws"
        + "~rtpm_tput_policy_lock~sap_dfs_wakelock~scan_wake_lock~sec-battery-cable~sec-battery-dev-init"
        + "~sec-battery-ept-timeout~sec-battery-ext_event~sec-battery-input~sec-battery-misc-event"
        + "~sec-battery-monitor~sec-battery-parse_mode_dt~sec-battery-siop_level~sec-battery-tx-event"
        + "~sec-battery-update-data~sec-battery-usb-thm-check~sec-battery-vbus~sec-battery-wc20-current"
        + "~sec-battery-wcp-tx~sec-battery-wpc_tx_en~secdp_ws~sm5714_mfd~sm5714_typec~smp2p~smp2p-sleepstate"
        + "~spcom_wakeup~spkr-prot~tsp~usf~vdev_delete~vdev_start~vdev_stop~wlan~wlan_ap_assoc_lost_wl"
        + "~wlan_assoc_req_wl~wlan_auth_req_wl~wlan_auto_shutdown_wl~wlan_cfr~wlan_deauth_rec_wl"
        + "~wlan_disassoc_rec_wl~wlan_extscan_wl~wlan_fw_rsp_wakelock~wlan_go_d3_wow_wake_lock~wlan_ipa"
        + "~wlan_pno_wl~wlan_probe_req_wps_wl~wlan_roam_ho_wl~wlan_roam_preauth_wl~wlan_sap_d3_wow_wake_lock"
        + "~wlan_tdls~wlan_wow_wl"
        // devices
        + "~0.etspi,et7xx~0.gw9558~3700000.remoteproc-adsp~4080000.remoteproc-mss~a300000.remoteproc-cdsp"
        + "~a600000.ssusb~ac~adsprpc-smd~adsprpc-smd-secure~battery"
        + "~c440000.qcom,spmi:qcom,pm8150@0:qcom,pm8150_rtc~c440000.qcom,spmi:qcom,pm8150@0:qcom,power-on@800"
        + "~c440000.qcom,spmi:qcom,pm8150l@4:qcom,power-on@800~c440000.qcom,spmi:qcom,pmk8350@0:pon@1300:pwrkey"
        + "~c440000.qcom,spmi:qcom,pmk8350@0:pon@1300:resin~c440000.qcom,spmi:qcom,pmk8350@0:pon_hlos@1300"
        + "~c440000.qcom,spmi:qcom,pmk8350@0:pon_pbs@800~c440000.qcom,spmi:qcom,pmk8350@0:rtc@6100"
        + "~c440000.qcom,spmi:qcom,pmxprairie@8:qcom,power-on@800~diag~gpio_keys~hl7132-charger"
        + "~max77705-charger~max77705-fuelgauge~mfc-charger~muic-manager~otg~pca9468-charger~pogo"
        + "~rx_swr_ctrl~s2mu106-charger~s2mu106-fuelgauge~s2mu106-otg~s2mu106_pmeter~s2mu106-powermeter"
        + "~s2mu106-usbpd~samsung_mobile_device:battery~samsung_mobile_device:etspi-spi@0"
        + "~samsung_mobile_device:hall_ic~samsung_mobile_device:sec-direct-charger~sec-direct-charger"
        + "~sm5440-charger~sm5451-charger~sm5714-charger~sm5714-fuelgauge~sm5714-otg~soc:battery"
        + "~soc:gpio_keys~soc:hall_keys~soc:remoteproc-wpss@8a00000~spi0.0~spi1.0~spi1.1~spi4.0~tx_swr_ctrl"
        + "~usb~usbpd-manager~wireless~99c000.qcom,qup_uart~17a10040.qcom,wcn6750"
        // seen on a phone: native services and drivers
        + "~ApmAudio~ApmOutput~IPA_CLIENT_APPS_LAN_CONS~IPA_CLIENT_APPS_WAN_COAL_CONS"
        + "~IPA_CLIENT_APPS_WAN_LOW_LAT_CONS~PowerManager.SuspendLockout~PowerManagerService.Broadcasts"
        + "~PowerManagerService.Display~PowerManagerService.WakeLocks~SensorService_wakelock~SensorsHAL_WAKEUP"
        + "~SuspendControl.FailedSuspendDelay~SuspendControl.NormalSuspendDelay"
        + "~SuspendControl.TotalSuspendDelay~adsprpc-secure~bluetooth_timer~hal_bluetooth_lock"
        + "~nfc_write_wakelock~radio-interface~rmnet_ctl~rmnet_ipa~rpmb_access_wakelock~sscrpcd"
        + "~userspace-abort~wakelock-emservice~[timerfd]");

    // Interrupt names of resume reasons.
    private static final Set<String> IRQS = set("glink-native-adsp~glink-native-cdsp~glink-native-modem"
        + "~hs_uart_wakeup~ipa~pm8xxx_rtc_alarm~pmic_pwrkey~pon_kpdpwr_status~smp2p~stm_ts~sx9360_irq"
        + "~sec-nfc~sec-nfc_clk~volume_up~flip");

    static String source(String raw) {
        String name = raw.replaceFirst("^(SensorsHAL_WAKEUP|radio-interface|wakelock-emservice)\\.[0-9]+$","$1")
                .replaceFirst("^sscrpcd:[0-9]+$","sscrpcd")
                .replaceFirst("^rmnet_ipa(-?[0-9]+|%d)$","rmnet_ipa");
        return SOURCES.contains(name) || name.matches("(event|input|rtc)[0-9]{1,2}|alarmtimer\\.[0-9]\\.auto")
                ? clean(name) : "other";
    }

    private static String irq(String name) {
        return IRQS.contains(name) || name.matches("WLAN_CE_[0-9]{1,2}") ? clean(name) : "other";
    }

    // ':' ',' and '+' separate the fields of a row.
    private static String clean(String name) { return name.replaceAll("[^A-Za-z0-9_.@-]","_"); }

    private static String text(File file, int cap) throws IOException {
        try (FileInputStream in = new FileInputStream(file)) {
            byte[] data = new byte[cap];
            int length = 0, n;
            while (length < cap && (n = in.read(data,length,cap-length)) > 0) length += n;
            return new String(data,0,length,StandardCharsets.UTF_8).trim();
        }
    }

    private static final class Snapshot {
        int boot, readable, closed;
        long at, elapsed, uptime;
        String ok = "u", fail = "u";
        // "number<TAB>label" -> {activations, active ms}
        final Map<String,long[]> sources = new LinkedHashMap<>();
    }

    private static Snapshot take(File root) {
        Snapshot s = new Snapshot();
        s.elapsed = SystemClock.elapsedRealtime();
        s.uptime = SystemClock.uptimeMillis();
        s.ok = counter(root,"success");
        s.fail = counter(root,"fail");
        File base = new File(root,"sys/class/wakeup");
        for (int id=0;id<IDS;id++) {
            File entry = new File(base,"wakeup"+id);
            if (!Files.exists(entry.toPath(),LinkOption.NOFOLLOW_LINKS)) continue;
            try {
                // A path the vendor policy does not label is not opened: it would only be denied.
                String label = SELinux.getFileContext(entry.getPath());
                if (label == null || !label.startsWith("u:object_r:sysfs_wakeup:")) { s.closed++; continue; }
                String name = text(new File(entry,"name"),128);
                long count = Long.parseLong(text(new File(entry,"active_count"),24));
                long ms = Long.parseLong(text(new File(entry,"total_time_ms"),24));
                s.sources.put(id+"\t"+source(name),new long[]{count,ms});
                s.readable++;
            } catch (IOException | RuntimeException | LinkageError unreadable) { s.closed++; }
        }
        return s;
    }

    private static String counter(File root, String node) {
        try {
            String value = text(new File(root,"sys/power/suspend_stats/"+node),32);
            return value.matches("0|[1-9][0-9]{0,8}") ? value : "u";
        } catch (IOException | RuntimeException unavailable) { return "u"; }
    }

    private static final Pattern IRQ_LINE = Pattern.compile("[0-9]{1,5} (.+)");
    private static final Pattern ABORT_DEVICE = Pattern.compile("Device (\\S+) failed to suspend: error (-?[0-9]{1,5})");
    private static final Pattern ABORT_CALLBACK = Pattern.compile("Callback failed on (\\S+) in .*");

    /** The kernel's last_resume_reason as fixed words and listed names. */
    static String reason(String raw) {
        if (raw.isEmpty()) return "none";
        if (raw.startsWith("-1 ")) return "abnormal";
        if (raw.startsWith("Abort: ")) {
            String rest = raw.substring(7).trim();
            for (String[] form : new String[][]{{"Pending Wakeup Sources: ","abort_pending:"},
                    {"Last active Wakeup Source: ","abort_last_active:"}}) {
                if (rest.startsWith(form[0])) return form[1]+names(rest.substring(form[0].length()));
            }
            Matcher m = ABORT_DEVICE.matcher(rest);
            if (m.matches()) return "abort_device:"+source(m.group(1))+":"+m.group(2);
            m = ABORT_CALLBACK.matcher(rest);
            if (m.matches()) return "abort_callback:"+source(m.group(1));
            return "abort_other";
        }
        Set<String> found = new java.util.LinkedHashSet<>();
        for (String line : raw.split("\n")) {
            Matcher m = IRQ_LINE.matcher(line.trim());
            if (m.matches() && found.size() < 4) found.add(irq(m.group(1)));
        }
        return found.isEmpty() ? "other" : "irq:"+String.join(",",found);
    }

    // Space separated, and one listed name has a space itself.
    private static String names(String list) {
        String[] words = list.trim().split(" +");
        Set<String> found = new java.util.LinkedHashSet<>();
        for (int i=0;i<words.length && found.size()<4;i++) {
            if (i+1 < words.length && SOURCES.contains(words[i]+" "+words[i+1])) {
                found.add(source(words[i]+" "+words[i+1]));
                i++;
            } else found.add(source(words[i]));
        }
        return String.join(",",found);
    }

    private static String resume(File root) {
        try { return reason(text(new File(root,"sys/kernel/wakeup_reasons/last_resume_reason"),1024)); }
        catch (IOException | RuntimeException unavailable) { return NA; }
    }

    private static File directory(Context c) {
        return new File(c.createDeviceProtectedStorageContext().getFilesDir(),"k4wake");
    }

    private static int boot(Context c) {
        return Settings.Global.getInt(c.getContentResolver(),Settings.Global.BOOT_COUNT,-1);
    }

    static synchronized void screen(Context c, boolean on, long at) {
        screen(new File("/"),directory(c),boot(c),on,at);
    }

    /** at: elapsed time of the screen change in SystemUI; a later snapshot reports the difference. */
    static synchronized void screen(File root, File dir, int boot, boolean on, long at) {
        File off = new File(dir,"off");
        try {
            Snapshot now = take(root);
            if (!on) {
                now.boot = boot;
                now.at = at;
                write(off,encode(now));
                return;
            }
            if (!off.isFile()) return;
            Snapshot then = decode(text(off,1<<17));
            Files.delete(off.toPath());
            if (then.boot != boot || then.elapsed > now.elapsed) return;
            List<String> rows = new ArrayList<>();
            rows.add(interval(root,boot,then,now));
            rows.addAll(intervals(dir));
            while (rows.size() > KEEP) rows.remove(oldest(rows));
            write(new File(dir,"intervals"),String.join("\n",rows)+"\n");
        } catch (IOException | RuntimeException failure) {
            // No half interval: the next screen off starts again.
            off.delete();
        }
    }

    // The night is what a report is for: looking at the phone a few times in the morning must not push it out.
    // So the oldest short interval goes first, the two newest stay, and with only long ones the oldest goes.
    private static int oldest(List<String> rows) {
        for (int i=rows.size()-1;i>=NEWEST;i--)
            if (Long.parseLong(rows.get(i).split("\t",-1)[2]) < LONG) return i;
        return rows.size()-1;
    }

    // boot, end, seconds, asleep, suspends, failures, lag, readable, closed, reason, by count, by time
    private static String interval(File root, int boot, Snapshot then, Snapshot now) {
        Map<String,long[]> totals = new HashMap<>();
        for (Map.Entry<String,long[]> e : now.sources.entrySet()) {
            long[] before = then.sources.get(e.getKey());
            long count = e.getValue()[0], ms = e.getValue()[1];
            // A smaller number is another source under a reused number.
            if (before != null && before[0] <= count && before[1] <= ms) { count -= before[0]; ms -= before[1]; }
            long[] sum = totals.computeIfAbsent(e.getKey().substring(e.getKey().indexOf('\t')+1),k->new long[2]);
            sum[0] += count;
            sum[1] += ms;
        }
        long slept = (now.elapsed-now.uptime)-(then.elapsed-then.uptime);
        boolean readable = then.readable > 0 && now.readable > 0;
        return String.join("\t",Integer.toString(boot),Long.toString(now.elapsed/1000),
                Long.toString((now.elapsed-then.elapsed)/1000),Long.toString(Math.max(0,slept)/1000),
                delta(then.ok,now.ok),delta(then.fail,now.fail),Long.toString(Math.max(0,then.elapsed-then.at)),
                Integer.toString(now.readable),Integer.toString(now.closed),resume(root),
                readable ? top(totals,0) : NA,readable ? top(totals,1) : NA);
    }

    private static String delta(String then, String now) {
        if ("u".equals(then) || "u".equals(now)) return "u";
        long d = Long.parseLong(now)-Long.parseLong(then);
        return d < 0 ? "u" : Long.toString(d);
    }

    // name:milliseconds:count, like the wakelock rows.
    private static String top(Map<String,long[]> totals, int by) {
        List<Map.Entry<String,long[]>> rows = new ArrayList<>(totals.entrySet());
        rows.removeIf(e -> e.getValue()[by] <= 0);
        rows.sort((a,b) -> {
            int order = Long.compare(b.getValue()[by],a.getValue()[by]);
            return order != 0 ? order : a.getKey().compareTo(b.getKey());
        });
        StringBuilder out = new StringBuilder();
        for (Map.Entry<String,long[]> e : rows.subList(0,Math.min(TOP,rows.size()))) {
            if (out.length() > 0) out.append('+');
            out.append(e.getKey()).append(':').append(e.getValue()[1]).append(':').append(e.getValue()[0]);
        }
        return out.length() == 0 ? "none" : out.toString();
    }

    private static String encode(Snapshot s) {
        StringBuilder out = new StringBuilder(String.join("\t",Integer.toString(s.boot),Long.toString(s.at),
                Long.toString(s.elapsed),Long.toString(s.uptime),s.ok,s.fail,Integer.toString(s.readable)));
        for (Map.Entry<String,long[]> e : s.sources.entrySet())
            out.append('\n').append(e.getKey()).append('\t').append(e.getValue()[0]).append('\t').append(e.getValue()[1]);
        return out.toString();
    }

    private static Snapshot decode(String text) {
        String[] lines = text.split("\n");
        String[] head = lines[0].split("\t");
        Snapshot s = new Snapshot();
        s.boot = Integer.parseInt(head[0]);
        s.at = Long.parseLong(head[1]);
        s.elapsed = Long.parseLong(head[2]);
        s.uptime = Long.parseLong(head[3]);
        s.ok = head[4];
        s.fail = head[5];
        s.readable = Integer.parseInt(head[6]);
        for (int i=1;i<lines.length;i++) {
            String[] row = lines[i].split("\t");
            s.sources.put(row[0]+"\t"+row[1],new long[]{Long.parseLong(row[2]),Long.parseLong(row[3])});
        }
        return s;
    }

    private static void write(File file, String text) throws IOException {
        File dir = file.getParentFile();
        if (!dir.isDirectory() && !dir.mkdirs()) throw new IOException("k4wake");
        File part = new File(dir,file.getName()+".part");
        try (FileOutputStream out = new FileOutputStream(part)) {
            out.write(text.getBytes(StandardCharsets.UTF_8));
        }
        Files.move(part.toPath(),file.toPath(),StandardCopyOption.REPLACE_EXISTING);
    }

    /** Throws when there is a file and it cannot be read: it is then neither replaced nor called empty. */
    private static List<String> intervals(File dir) throws IOException {
        List<String> rows = new ArrayList<>();
        File file = new File(dir,"intervals");
        if (!file.exists()) return rows;
        for (String row : text(file,1<<15).split("\n"))
            if (row.split("\t",-1).length == 12) rows.add(row);
        return rows;
    }

    static synchronized void clear(Context c) {
        File dir = directory(c);
        for (String name : new String[]{"off","intervals"}) new File(dir,name).delete();
    }

    static synchronized String summary(Context c) {
        try { return summary(new File("/"),directory(c),boot(c)); }
        catch (RuntimeException | LinkageError failure) { return "wake_sources="+NA+"\n"; }
    }

    /** state.txt lines, newest interval first. Nothing runs here but one look at the counters. */
    static String summary(File root, File dir, int boot) {
        Snapshot now = take(root);
        List<String> rows = null;
        try { rows = intervals(dir); }
        catch (IOException unreadable) { /* wake_sources=unavailable, not "available" without a row */ }
        StringBuilder out = new StringBuilder("wake_sources=").append(now.readable > 0 && rows != null ? "available" : NA).append('\n');
        if (rows == null) return out.toString();
        int n = 0;
        for (String row : rows) {
            if (++n > KEEP) break;
            String[] f = row.split("\t",-1);
            int age = boot-Integer.parseInt(f[0]);
            // boots ago : uptime at screen on : seconds : asleep : suspends : failures : snapshot lag ms
            out.append("wake_").append(n).append("_span=").append(String.join(":",Integer.toString(age),
                    f[1],f[2],f[3],f[4],f[5],f[6])).append('\n');
            out.append("wake_").append(n).append("_read=").append(f[7]).append(':').append(f[8]).append('\n');
            out.append("wake_").append(n).append("_reason=").append(f[9]).append('\n');
            out.append("wake_").append(n).append("_count=").append(f[10]).append('\n');
            out.append("wake_").append(n).append("_time=").append(f[11]).append('\n');
        }
        return out.toString();
    }
}
