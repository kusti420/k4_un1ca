package com.samsung.android.settings.extended.ui;

import com.android.systemui.k4.K4Words;
import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.content.ContentProviderClient;
import android.os.RemoteException;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.PowerManager;
import android.os.SemSystemProperties;
import android.os.SystemClock;
import android.provider.Settings;
import android.view.View;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.nio.file.StandardOpenOption;
import java.nio.file.attribute.PosixFilePermissions;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import java.util.regex.Pattern;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/** Run on a worker. Produces a private file only. The caller owns consent and sharing. */
public final class K4Report {
    static final String RESTART_NOTICE =
        "After an unexpected restart, please also save a full Android bug report. It may contain private information. Review it before sharing.";

    private K4Report() {}

    private static final String PROVIDER = "content://com.android.systemui.k4diagnostics";
    private static final String UNKNOWN = "unavailable";
    private static final long DAY_MS = 86400000L;
    private static final Pattern MANAGED = Pattern.compile(
            "k4-[a-f0-9]{8}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{4}-[a-f0-9]{12}[.](zip|part)");
    private static final Pattern FIELD = Pattern.compile(
            "(active|lost|events|gaps|sampledOut|rows|startElapsed|nowElapsed|seq|ms|id|res|container|width|"
            + "measured|icons|budget|wanted|shown|inBounds|blocked|ignored|dots|hiddenParent|clipped|partial|"
            + "zero|batteryWidth|batteryMeasured|batteryVisible|clockPair|rtl|height|parent|spec|field|vis)=-?[0-9]{1,16}"
            + "|(alpha|value|x)=-?[0-9]{1,12}([.][0-9]{1,12})?(E-?[0-9]{1,3})?"
            + "|kind=(row|measure|write)"
            + "|check=(bad_counts|no_eligible|ancestor_hidden|zero_budget|none_visible|hidden_or_clipped|overflow_or_dot|ok)"
            + "|(children|screen|boxes)=(none|[-0-9,;]{1,8192})"
            + "|callers=(unknown|((android|com[.]android[.]systemui)[.][A-Za-z0-9_.$<>-]+@-?[0-9]{1,10},?){1,4})");
    private static final Pattern EVENT_KEY = Pattern.compile("(off_)?(" + K4Words.KEY + ")");
    private static final Pattern EVENT_VALUE = Pattern.compile(K4Words.VALUE);
    private static final String[] KEYS = {
        "rom_release", "rom_commit", "sdk", "boot_count", "elapsed_seconds", "font_scale",
        "density_dpi", "language", "rtl", "power_saver", "thermal_status", "memory",
        "settings_exit_reasons", "systemui_exit_reasons",
        "settings_helper_exit_reasons", "systemui_helper_exit_reasons"
    };

    private static String checked(String value, String pattern) {
        return value != null && value.matches(pattern) ? value : UNKNOWN;
    }

    private static String read(Context c, String key) {
        try {
            switch (key) {
                case "rom_release":
                    return checked(SemSystemProperties.get("ro.build.version.rom_release"),
                            "[0-9]{1,4}[.][0-9]{1,4}[.][0-9]{1,6}(-degoogled)?");
                case "rom_commit":
                    return checked(SemSystemProperties.get("ro.build.version.rom_commit"),
                            "[a-f0-9]{7,40}(-dirty)?");
                case "sdk":
                    return Integer.toString(Build.VERSION.SDK_INT);
                case "boot_count":
                    int boots = Settings.Global.getInt(c.getContentResolver(), Settings.Global.BOOT_COUNT, -1);
                    return boots < 0 ? UNKNOWN : Integer.toString(boots);
                case "elapsed_seconds":
                    return Long.toString(SystemClock.elapsedRealtime() / 1000);
                case "power_saver":
                    return Boolean.toString(c.getSystemService(PowerManager.class).isPowerSaveMode());
                case "thermal_status":
                    return Integer.toString(c.getSystemService(PowerManager.class).getCurrentThermalStatus());
                case "memory":
                    ActivityManager.MemoryInfo m = new ActivityManager.MemoryInfo();
                    c.getSystemService(ActivityManager.class).getMemoryInfo(m);
                    if (m.totalMem <= 0 || m.availMem < 0) return UNKNOWN;
                    return "available_mib=" + (m.availMem >> 20) + " total_mib=" + (m.totalMem >> 20)
                            + " low=" + m.lowMemory;
                case "settings_exit_reasons":
                case "systemui_exit_reasons":
                case "settings_helper_exit_reasons":
                case "systemui_helper_exit_reasons":
                    boolean helpers = key.contains("_helper_");
                    String host = key.startsWith("settings_") ? c.getPackageName() : "com.android.systemui";
                    // All retained records: a fetch limit would let helper exits hide the main process.
                    List<ApplicationExitInfo> exits = c.getSystemService(ActivityManager.class)
                            .getHistoricalProcessExitReasons(host, 0, 0);
                    StringBuilder codes = new StringBuilder();
                    int listed = 0;
                    for (int i = 0; i < exits.size() && listed < 8; i++) {
                        ApplicationExitInfo exit = exits.get(i);
                        String helper = K4Exits.helper(exit, host);
                        if ((helper != null) != helpers) continue;
                        if (listed++ > 0) codes.append(',');
                        if (helpers) codes.append(helper).append(':');
                        long stamp = exit.getTimestamp();
                        long age = System.currentTimeMillis() - stamp;
                        codes.append(exit.getReason()).append('@').append(stamp <= 0 || age < 0 ? "unknown"
                                : age < 60000 ? "minute" : age < 3600000 ? "hour" : age < DAY_MS ? "day" : "older");
                    }
                    return codes.length() == 0 ? "none_returned" : codes.toString();
                default:
                    Configuration config = c.getResources().getConfiguration();
                    switch (key) {
                        case "font_scale":
                            return Float.isFinite(config.fontScale) && config.fontScale > 0
                                    ? Float.toString(config.fontScale) : UNKNOWN;
                        case "density_dpi":
                            return config.densityDpi > 0 ? Integer.toString(config.densityDpi) : UNKNOWN;
                        case "language":
                            // Exclude locale regions, variants, and custom extensions.
                            return checked(config.getLocales().get(0).getLanguage(), "[a-z]{2,3}");
                        case "rtl":
                            return Boolean.toString(config.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL);
                        default:
                            return UNKNOWN;
                    }
            }
        } catch (RuntimeException | LinkageError unavailable) {
            // OEM APIs or individual sources may be missing. Never serialize exception text.
            return UNKNOWN;
        }
    }

    // Only the protected SystemUI provider constructs the internal field values. Validate
    // its version and framing again here. Never accept trace strings from intents or files.
    private static String validate(String trace) {
        if (trace == null) return "missing";
        if (trace.length() > 120 * 1024) return "oversized";
        if (!trace.startsWith("K4TRACE v1\n") || !trace.endsWith("\n")) return "invalid";
        String[] lines = trace.split("\n", -1);
        int records = lines.length - 3;
        if (records < 1 || !lines[records + 1].equals("END count=" + records)) return "invalid";
        int events = -1;
        for (int i = 1; i <= records; i++) {
            for (String field : lines[i].split(" ", -1)) {
                if (!FIELD.matcher(field).matches()) return "invalid";
                if (i == 1 && field.startsWith("events=")) {
                    String value = field.substring(7);
                    if (events != -1 || !value.matches("[0-9]{1,9}")) return "invalid";
                    events = Integer.parseInt(value);
                }
            }
        }
        if (events < 0) return "invalid";
        return events == 0 ? "incomplete_no_events" : "snapshot_received";
    }

    private static void writeEntry(ZipOutputStream zip, String name, String content) throws IOException {
        ZipEntry entry = new ZipEntry(name);
        entry.setTime(0L);
        zip.putNextEntry(entry);
        zip.write(content.getBytes(StandardCharsets.US_ASCII));
        zip.closeEntry();
    }

    // A recorder restart must not take Settings down with it.
    static Bundle request(Context c, String action) throws RemoteException {
        try (ContentProviderClient client=c.getContentResolver()
                .acquireUnstableContentProviderClient(Uri.parse(PROVIDER))) {
            return client == null ? null : client.call(action, null, null);
        }
    }

    // The local collectors already restrict each source to fixed labels and numeric fields.
    // Keep unavailable evidence independent so a denied service cannot erase another section.
    private static String local(Context c, boolean boot, int[] dropped) {
        try {
            String text = boot ? K4Boot.summary(c) : K4State.summary(c);
            if (!boot && text != null) {
                // Their own lines, added only where they cannot push the rest over the limit.
                String media = K4Media.summary(c);
                if (text.length() + media.length() <= 12288) text += media;
                String wake = K4Wake.summary(c);
                if (text.length() + wake.length() <= 12288) text += wake;
                String failures = K4Failures.summary(c);
                // Left out in words: a report without these lines must not read as "no failures".
                if (text.length() + failures.length() <= 12288) text += failures;
                else if (text.length() + 20 <= 12288) text += "fail_box=omitted\n";
                String art = K4Art.summary(c);
                if (text.length() + art.length() <= 12288) text += art;
            }
            if (text == null || text.isEmpty() || text.length() > (boot ? 32768 : 12288)) return null;
            StringBuilder kept = new StringBuilder();
            String[] lines = text.split("\n", -1);
            for (int i = 0; i < lines.length - 1; i++) {
                if (plain(lines[i], boot)) kept.append(lines[i]).append('\n');
                else dropped[0]++;
            }
            if (!lines[lines.length - 1].isEmpty()) dropped[0]++;   // cut off
            return kept.length() > 0 ? kept.toString() : null;
        } catch (RuntimeException | LinkageError failure) {
            return null;
        }
    }

    private static boolean plain(String line, boolean boot) {
        if (boot && (line.startsWith("boot_device_") || line.startsWith("previous_boot_device_")))
            return line.matches("[a-z0-9_]+=[a-zA-Z0-9._,: /-]+");
        return line.matches("[a-z0-9_]+=[a-zA-Z0-9._,:@+=-]+");
    }

    private static final Pattern RADIO = Pattern.compile("[a-z0-9_]+=[a-z0-9_,]+|"
            + "[0-9]{1,13}\\t[a-z0-9_]+( (dir|slot|error|cause|reason|state|step|errno)=[A-Za-z0-9_-]+){0,4}");

    private static String radio(Context c, int[] dropped) {
        try {
            String text = K4Radio.summary(c);
            if (text == null || text.isEmpty() || text.length() > 65536) return null;
            StringBuilder kept = new StringBuilder();
            String[] lines = text.split("\n", -1);
            for (int i = 0; i < lines.length - 1; i++) {
                if (RADIO.matcher(lines[i]).matches()) kept.append(lines[i]).append('\n');
                else dropped[0]++;
            }
            if (!lines[lines.length - 1].isEmpty()) dropped[0]++;
            return kept.length() > 0 ? kept.toString() : null;
        } catch (RuntimeException | LinkageError failure) { return null; }
    }

    private static String anr(Context c) {
        try { return K4Anr.report(c); }
        catch (RuntimeException | LinkageError failure) { return "K4ANR v1\nstatus=unavailable\n"; }
    }

    // One line the report does not know costs that line. Only the number of them leaves the phone.
    private static String timeline(String text, boolean rules, StringBuilder kept, int[] dropped) {
        if (text == null) return UNKNOWN;
        if (text.isEmpty()) return "empty";
        if (text.length() > 65536) return "invalid";
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length - 1; i++) {
            if (known(lines[i], rules)) kept.append(lines[i]).append('\n');
            else dropped[0]++;
        }
        if (!lines[lines.length - 1].isEmpty()) dropped[0]++;   // cut off
        return kept.length() > 0 ? "received" : "invalid";
    }

    private static boolean known(String line, boolean rules) {
        String[] f = line.split("\t", -1);
        if (f.length != 4 || !f[0].matches("[0-9]{1,16}") ||
                !f[3].matches("unknown|user|settings|samsung|patch|system")) return false;
        if (!rules && f[1].matches(K4Words.SCOPE_KEYS)
                && !"unknown".equals(f[3])) return false;
        if (rules) {
            if (!K4RuleIds.valid(f[1]) || !f[2].matches("info|warn|error|critical")) return false;
        } else if (f[1].matches(K4Words.FREEZE_KEYS)) {
            if (!f[2].matches(K4Words.FREEZE_VALUE) || !"unknown".equals(f[3])) return false;
        } else if ("call_phase".equals(f[1])) {
            if (!f[2].matches(K4Words.CALL_PHASE)) return false;
        } else if ("audio_mode".equals(f[1])) {
            if (!f[2].matches(K4Words.AUDIO_MODE)) return false;
        } else if ("mic_mute".equals(f[1])) {
            if (!f[2].matches(K4Words.MIC_MUTE)) return false;
        } else if ("comm_route".equals(f[1])) {
            if (!f[2].matches(K4Words.COMM_ROUTE)) return false;
        } else if ("audio_gap".equals(f[1])) {
            if (!f[2].matches(K4Words.AUDIO_GAP)) return false;
        } else if ("owner_foreground".equals(f[1]) || "call_window".equals(f[1])) {
            if (!f[2].matches(K4Words.FLAG)) return false;
        } else if ("camera_other".equals(f[1]) || "camera".equals(f[1])) {
            if (!f[2].matches(K4Words.CAMERA + "|idle") ||
                    ("observed_end".equals(f[2]) && !"unknown".equals(f[3]))) return false;
        } else if ("user_switch".equals(f[1])) {
            if (!f[2].matches(K4Words.USER_SWITCH)) return false;
        } else if (f[1].matches(K4Words.COUNT_KEYS)) {
            return f[2].matches("[0-9]{1,10}");
        } else if (!EVENT_KEY.matcher(f[1]).matches() || !(f[1].startsWith("off_")
                ? f[2].matches("[0-9]{1,10}") : EVENT_VALUE.matcher(f[2]).matches())) return false;
        return true;
    }

    private static void write(Context c, Path pending, StringBuilder notice) throws IOException {
        String trace = null, incident = null, events = null, rules = null, previous = null, previousStart = null;
        int eventsLost = -1, rulesLost = -1, unsaved = 0;
        boolean noRules = false;
        String helpers = "";
        String status;
        try {
            Bundle response = request(c, "snapshot");
            if (response != null) {
                trace = response.getString("trace");
                incident = response.getString("incident");
                events = response.getString("events");
                for (String key : new String[]{"export_wifi_fw","export_wifi_dp"}) {
                    String value = response.getString(key);
                    if (value != null && value.matches("[a-z]{1,20}")) helpers += key+"="+value+"\n";
                }
                rules = response.getString("rules");
                eventsLost = response.getInt("events_lost",-1);
                rulesLost = response.getInt("rules_lost",-1);
                unsaved = response.getInt("events_unsaved",0);
                // The rule check runs in lab builds only; there the recorder always sends its list with the events.
                noRules = events != null && rules == null;
            }
            status = validate(trace);
        } catch (RemoteException | RuntimeException | LinkageError error) {
            status = "read_failed";
        }
        try {
            Bundle older = request(c, "previous");
            if (older != null) {
                previous = older.getString("events_previous");
                previousStart = older.getString("events_previous_start");
            }
        } catch (RemoteException | RuntimeException | LinkageError error) {
            previous = "";   // reported as events_previous=empty; the main snapshot is unaffected
        }
        String[] paths;
        try { paths = K4Paths.export(c); }
        catch (RuntimeException | LinkageError failure) {   // both files say it
            paths = new String[]{"What happened is not known: the action paths could not be read.\n","K4PATHS v1\nstatus=unavailable\nEND\n"};
        }
        // The timeline in memory is whole, but only what reached the disk is there after a restart.
        if (unsaved != 0) paths[0] += "\nTimeline: disk work failed, "+(unsaved < 0 ? "none of it" : "not all of it")+" is kept for the time after a restart.\n";
        StringBuilder text = new StringBuilder("K4REPORT v1\n");
        text.append("systemui=").append(status).append('\n');
        String saved = incident == null ? "none" : validate(incident);
        if (!"snapshot_received".equals(status) || trace.contains(" rows=0 ")) {
            notice.append("No usable status bar samples. The ZIP still contains system details.");
        } else if (!trace.contains(" lost=0 ") || !trace.contains(" gaps=0 ") ||
                !trace.contains(" sampledOut=0 ") || !("none".equals(saved) || "snapshot_received".equals(saved))) {
            notice.append("Some events were skipped or overwritten. The report is partial.");
        }
        text.append("incident=").append(saved).append('\n');
        // boot, state, radio, events, rules, events_previous: lines the filters refused.
        String[] sections = {"boot","state","radio","events","rules","events_previous"};
        int[][] dropped = new int[sections.length][1];
        String boot = local(c,true,dropped[0]), state = local(c,false,dropped[1]),
                radio = radio(c,dropped[2]), anr = anr(c);
        StringBuilder keptEvents = new StringBuilder(), keptRules = new StringBuilder(), keptPrevious = new StringBuilder();
        String eventStatus = timeline(events,false,keptEvents,dropped[3]), ruleStatus = timeline(rules,true,keptRules,dropped[4]);
        // The last recorded boot's persisted timeline: its own file, because elapsed time restarts at boot.
        String previousStatus = previous == null ? "none" : timeline(previous,false,keptPrevious,dropped[5]);
        long start = -1;
        try { if (previousStart != null && previousStart.matches("[0-9]{1,12}")) start = Long.parseLong(previousStart); }
        catch (NumberFormatException ignored) { start = -1; }
        text.append("boot=").append(boot == null ? UNKNOWN : "received").append('\n')
            .append("state=").append(state == null ? UNKNOWN : "received").append('\n')
            .append("radio=").append(radio == null ? UNKNOWN : "received").append('\n')
            .append("events=").append(eventStatus).append('\n')
            .append("events_lost=").append(eventsLost<0 ? UNKNOWN : Integer.toString(eventsLost)).append('\n')
            .append("rules_lost=").append(noRules ? "lab_only" : rulesLost<0 ? UNKNOWN : Integer.toString(rulesLost)).append('\n')
            .append("rules=").append(noRules ? "lab_only" : ruleStatus).append('\n');
        // Only when SystemUI kept a previous boot, so the v1 summary layout is unchanged otherwise.
        if (previous != null) text.append("events_previous=").append(previousStatus).append('\n')
            .append("events_previous_boot_utc_minute=").append(start < 0 ? UNKNOWN : Long.toString(start - start % 60)).append('\n')
            .append("events_previous_scope=last_recorded_boot\n");
        boolean refused = false;
        for (int i = 0; i < sections.length; i++) {
            if (dropped[i][0] == 0) continue;
            text.append(sections[i]).append("_dropped=").append(dropped[i][0]).append('\n');
            refused = true;
        }
        if (refused || eventsLost != 0 || (rules != null && rulesLost != 0) ||
                boot == null || state == null || !"received".equals(eventStatus) || "invalid".equals(ruleStatus)) {
            notice.append(" Some diagnostic sections are incomplete. See summary.txt.");
        }
        // Only the current captured reason qualifies. History can describe an older reset.
        if (boot != null) {
            for (String line : boot.split("\n")) {
                if (line.startsWith("boot_reason=") && K4BootEvidence.unexpected(line.substring("boot_reason=".length()))) {
                    if (notice.length() > 0) notice.append(' ');
                    notice.append(RESTART_NOTICE);
                    break;
                }
            }
        }
        text.append(helpers);
        for (String key : KEYS) text.append(key).append('=').append(read(c, key)).append('\n');
        text.append(K4DeviceFacts.summary(c));
        text.append("Values describe export time. SystemUI history is bounded and may have gaps or losses.\n")
            .append("Missing or empty history cannot rule out failures. This report does not determine cause.\n")
            .append("Up to eight exits per host, reason@age at export. History can predate capture. boot.txt includes crash lines from the previous boot (fixed kernel crash and reset patterns only).\n")
            .append("The private cache keeps up to four reports and prunes files older than one day on export.\n");
        try (ZipOutputStream zip = new ZipOutputStream(Files.newOutputStream(pending, StandardOpenOption.WRITE))) {
            // First, because it answers the first question: what failed, at which step.
            writeEntry(zip, "what_happened.txt", paths[0]);
            writeEntry(zip, "summary.txt", text.toString());
            if ("snapshot_received".equals(status) || "incomplete_no_events".equals(status)) {
                writeEntry(zip, "systemui.txt", trace);
            }
            if ("snapshot_received".equals(saved)) writeEntry(zip, "incident.txt", incident);
            if (boot != null) writeEntry(zip,"boot.txt",boot);
            if (state != null) writeEntry(zip,"state.txt",state);
            if (radio != null) writeEntry(zip,"radio.txt",radio);
            writeEntry(zip,"anr.txt",anr);
            writeEntry(zip,"paths.txt",paths[1]);
            if ("received".equals(eventStatus)) writeEntry(zip,"events.txt",keptEvents.toString());
            if ("received".equals(ruleStatus)) writeEntry(zip,"rules.txt",keptRules.toString());
            if ("received".equals(previousStatus)) writeEntry(zip,"events_previous.txt",keptPrevious.toString());
        }
    }

    public static synchronized void clearCache(Context c) throws IOException {
        File cache = c.getCacheDir();
        if (cache == null) throw new IOException("Private cache unavailable");
        Path dir = cache.toPath().resolve("k4reports");
        if (Files.notExists(dir, LinkOption.NOFOLLOW_LINKS)) return;
        if (!Files.isDirectory(dir, LinkOption.NOFOLLOW_LINKS)) throw new IOException("Invalid report cache");
        prune(dir.toFile(), null);
    }

    // A null current file means explicit Clear. Otherwise keep the newly
    // published ZIP and up to three prior reports for pending recipients.
    private static void prune(File directory, File current) throws IOException {
        File[] files = directory.listFiles();
        if (files == null) throw new IOException("Report cache cannot be listed");
        long cutoff = System.currentTimeMillis() - DAY_MS;
        ArrayList<File> kept = new ArrayList<>();
        for (File f : files) {
            if (f.equals(current) || !MANAGED.matcher(f.getName()).matches()) continue;
            if (current == null) {
                if (Files.isDirectory(f.toPath(), LinkOption.NOFOLLOW_LINKS))
                    throw new IOException("Unexpected report directory");
                Files.deleteIfExists(f.toPath());
                continue;
            }
            if (!Files.isRegularFile(f.toPath(), LinkOption.NOFOLLOW_LINKS)) continue;
            if (f.getName().endsWith(".part") || f.lastModified() < cutoff) {
                Files.deleteIfExists(f.toPath());
            } else {
                int i = 0;
                while (i < kept.size() && kept.get(i).lastModified() >= f.lastModified()) i++;
                kept.add(i, f);
                if (kept.size() > 3) Files.deleteIfExists(kept.remove(3).toPath());
            }
        }
    }

    public static File create(Context c) throws IOException {
        return create(c, new StringBuilder());
    }

    static synchronized File create(Context c, StringBuilder notice) throws IOException {
        File cache = c.getCacheDir();
        if (cache == null) throw new IOException("Private cache unavailable");
        Path dir = cache.toPath().resolve("k4reports");
        if (!Files.exists(dir, LinkOption.NOFOLLOW_LINKS)) {
            Files.createDirectory(dir, PosixFilePermissions.asFileAttribute(
                    PosixFilePermissions.fromString("rwx------")));
        }
        if (!Files.isDirectory(dir, LinkOption.NOFOLLOW_LINKS)) throw new IOException("Invalid report cache");
        String name = "k4-" + UUID.randomUUID();
        Path pending = Files.createFile(dir.resolve(name + ".part"), PosixFilePermissions.asFileAttribute(
                PosixFilePermissions.fromString("rw-------")));
        Path result = dir.resolve(name + ".zip");
        try {
            write(c, pending, notice);
            long bytes = Files.size(pending);
            if (bytes <= 0 || bytes >= 20_000_000L) throw new IOException("Invalid report size");
            File published = Files.move(pending, result, StandardCopyOption.ATOMIC_MOVE).toFile();
            try {
                prune(dir.toFile(), published);
                return published;
            } catch (IOException | RuntimeException failure) {
                Files.deleteIfExists(result);
                throw failure;
            }
        } finally {
            Files.deleteIfExists(pending);
        }
    }
}
