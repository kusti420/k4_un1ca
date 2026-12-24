package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Export worker only: which compiler status apps run with. Source is "dumpsys package dexopt":
 * PackageManagerService accepts uid 1000 (DUMP and usage stats), while "pm art dump" is root or
 * shell only. Fixed words and counts leave; package names stay here. A source that is missing,
 * refused, incomplete or late makes every line "unknown".
 *
 * One file counts per package: the primary-ABI line of its first code path (the base APK, or for an
 * updated system app the copy in use). Splits and secondary dex files are not counted.
 */
public final class K4Art {
    private K4Art() {}
    static long boxMillis = 10000;   // whole source; dumpsys itself stops after 8 s
    static final int CAP = 8 * 1024 * 1024;   // characters; a phone with 350 packages writes 116 K
    private static final String[][] NAMED = {
        {"systemui","com.android.systemui"}, {"launcher","com.sec.android.app.launcher"},
        {"settings","com.android.settings"}
    };
    private static final String[] WORDS = {"verify","speed-profile","speed","run-from-apk","other","unknown"};
    private static final Pattern PACKAGE = Pattern.compile("\\[([A-Za-z][A-Za-z0-9_.]*)\\]");
    private static final Pattern STATUS = Pattern.compile("\\[status=([A-Za-z0-9_-]+)\\]");
    private static final Pattern SYSTEM = Pattern.compile("/(system|system_ext|product|vendor|odm|apex)/.*");

    private static final class Entry {
        String path, word;
        boolean done;   // past the base file
    }

    public static String summary(Context c) {
        return summary(c,new File("/"));
    }

    static String summary(Context c, File root) {
        final String[] found = {null};
        final Process[] dump = {null};
        Thread worker = new Thread(() -> {
            try {
                // Settings runs as the system uid and sees every installed package.
                Map<String,Boolean> installed = new HashMap<>();
                String last = "";
                for (PackageInfo info : c.getPackageManager().getInstalledPackages(0)) {
                    installed.put(info.packageName,
                            (info.applicationInfo.flags & ApplicationInfo.FLAG_SYSTEM) != 0);
                    if (info.packageName.compareTo(last) > 0) last = info.packageName;
                }
                if (installed.isEmpty()) return;
                Process started = new ProcessBuilder(new File(root,"system/bin/dumpsys").getAbsolutePath(),
                        "-t","8","package","dexopt").redirectErrorStream(true).start();
                synchronized (dump) { dump[0] = started; }
                Map<String,Entry> packages = read(started,last);
                if (packages != null) found[0] = lines(packages,installed);
            } catch (IOException | RuntimeException | LinkageError | InterruptedException ignored) {}
        },"k4-art");
        worker.setDaemon(true);
        boolean ended = false;
        try {
            worker.start();
            worker.join(boxMillis);
            // join() publishes what the worker wrote only once it has ended.
            ended = !worker.isAlive();
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        } finally {
            synchronized (dump) { if (dump[0] != null) dump[0].destroyForcibly(); }
        }
        if (ended && found[0] != null) return found[0];
        StringBuilder out = new StringBuilder();
        for (String[] row : NAMED) out.append("art_").append(row[0]).append("=unknown\n");
        return out.append("art_system_apps=unknown\nart_user_apps=unknown\n").toString();
    }

    /**
     * Null unless the whole dump was read. It has no end line on every ART release, so besides a
     * clean exit it must reach the last installed package: the dump is sorted by name.
     */
    private static Map<String,Entry> read(Process dump, String last)
            throws IOException, InterruptedException {
        StringBuilder text = new StringBuilder();
        try (BufferedReader in = new BufferedReader(
                new InputStreamReader(dump.getInputStream(),StandardCharsets.UTF_8))) {
            char[] buffer = new char[8192];
            for (int n; (n = in.read(buffer)) >= 0;) {
                if (text.length() + n > CAP) return null;
                text.append(buffer,0,n);
            }
        }
        if (dump.waitFor() != 0 || text.length() == 0 || text.charAt(text.length()-1) != '\n') return null;
        Map<String,Entry> packages = new LinkedHashMap<>();
        Entry entry = null;
        String reached = "";
        boolean state = false;
        for (String raw : text.toString().split("\n")) {
            String line = raw.trim();
            if (line.contains("DUMP TIMEOUT") || line.startsWith("Error dumping")
                    || line.startsWith("Security exception")) return null;
            if (!state) { state = line.equals("Dexopt state:"); continue; }
            // What follows the packages: ART's score table or Samsung's own section.
            if (line.equals("Package Usage Scores:") || line.equals("SPEG state:")) break;
            Matcher m = PACKAGE.matcher(line);
            if (raw.indexOf('[') <= 2 && m.matches()) {
                entry = new Entry();
                packages.put(m.group(1),entry);
                if (m.group(1).compareTo(reached) > 0) reached = m.group(1);
            } else if (entry == null || entry.done) {
                continue;
            } else if (line.equals("known secondary dex files:")) {
                entry.done = true;
            } else if (line.startsWith("path: ")) {
                if (entry.path == null) entry.path = line.substring(6);
                else entry.done = true;
            } else if (entry.path != null && line.endsWith("[primary-abi]")) {
                Matcher status = STATUS.matcher(line);
                if (status.find()) { entry.word = word(status.group(1)); entry.done = true; }
            }
        }
        return reached.compareTo(last) >= 0 ? packages : null;
    }

    private static String word(String status) {
        if (status.startsWith("run-from-apk") || status.startsWith("io-error")
                || status.equals("extract") || status.equals("error")) return "run-from-apk";
        if (status.equals("assume-verified")) return "verify";
        for (String word : WORDS) if (word.equals(status)) return word;
        return "other";
    }

    private static String lines(Map<String,Entry> packages, Map<String,Boolean> installed) {
        int[][] count = new int[2][WORDS.length];
        int files = 0;
        for (Map.Entry<String,Entry> item : packages.entrySet()) {
            Entry entry = item.getValue();
            if (entry.word == null) continue;   // no code file
            Boolean system = installed.get(item.getKey());
            // Not installed for this user: the folder says where it came from.
            if (system == null) system = SYSTEM.matcher(entry.path).matches();
            for (int i = 0; i < WORDS.length; i++)
                if (WORDS[i].equals(entry.word)) count[system ? 0 : 1][i]++;
            files++;
        }
        if (files == 0) return null;
        StringBuilder out = new StringBuilder();
        for (String[] row : NAMED) {
            Entry entry = packages.get(row[1]);
            out.append("art_").append(row[0]).append('=')
                    .append(entry == null || entry.word == null ? "unknown" : entry.word).append('\n');
        }
        String[] groups = {"system","user"};
        for (int g = 0; g < 2; g++) {
            out.append("art_").append(groups[g]).append("_apps=");
            for (int i = 0; i < WORDS.length; i++)
                out.append(i == 0 ? "" : ",").append(WORDS[i]).append(':').append(count[g][i]);
            out.append('\n');
        }
        return out.toString();
    }
}
