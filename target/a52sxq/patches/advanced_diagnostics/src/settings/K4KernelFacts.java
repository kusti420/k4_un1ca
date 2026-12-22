package com.samsung.android.settings.extended.ui;

import android.content.Context;
import android.os.SemSystemProperties;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.IOException;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Observations only. Board revision and bootloader bit do not prove a firmware bind succeeded. */
final class K4KernelFacts {
    private static final String UNKNOWN = "unknown";
    private static final String VARIANT = "6[.]12(-susfs)?|5[.]4(-rootfree)?";
    private static final Pattern SOURCE = Pattern.compile(
            "/(?:vendor/)?firmware/(wlan|modem|tee|fingerprint)/(a528[bn]/rev(?:[1-9]|1[01]))/([^/]+)");
    private K4KernelFacts() {}

    static void collect(Context c, Map<String,String> m) {
        String running = UNKNOWN;
        try {
            Matcher release = Pattern.compile("^([0-9]{1,2}[.][0-9]{1,3}[.][0-9]{1,4})(?:[-+.]|$)")
                    .matcher(android.system.Os.uname().release);
            if (release.find()) running = release.group(1);
        } catch (RuntimeException | LinkageError ignored) {}
        m.put("kernel_running", running);
        m.put("kernel_variant", variant());
        String state = read("/data/ota_package/kernel-switch.state");
        m.put("kernel_selected", field(state, "selected", VARIANT));
        m.put("kernel_pending", field(state, "pending", VARIANT));
        // Recovery's mode receipt normally disappears on reboot. Never infer it from 5.4.
        m.put("early_board_gate", field(read("/tmp/k4-kernel-mode.prop"), "mode",
                "board54|legacy|own|rootfree"));
        String[] keys = {"wlan_fw", "modem_fw", "tee_fw", "fingerprint_fw"};
        for (String key : keys) m.put(key, UNKNOWN);
        try (BufferedReader in = new BufferedReader(new FileReader("/proc/self/mountinfo"))) {
            mounts(in, m);
        } catch (IOException | RuntimeException ignored) {
            for (String key : keys) m.put(key, UNKNOWN);
        }
    }

    private static String variant() {
        try {
            boolean susfs = marker("susfs"), k612 = marker("k612vb");
            boolean rootfree = marker("rootfree"), k54 = marker("k54");
            if ((susfs || k612) == (rootfree || k54)) return UNKNOWN;
            if (susfs || k612) return susfs ? "6.12-susfs" : "6.12";
            return rootfree ? "5.4-rootfree" : "5.4";
        } catch (RuntimeException | LinkageError ignored) { return UNKNOWN; }
    }

    private static boolean marker(String name) {
        String value = SemSystemProperties.get("ro.boot.a52sxq." + name);
        if (value == null || value.isEmpty() || "0".equals(value)) return false;
        if ("1".equals(value)) return true;
        throw new IllegalArgumentException();
    }

    private static String read(String path) {
        try (FileReader in = new FileReader(path)) {
            char[] chars = new char[4097];
            int total = 0;
            while (total < chars.length) {
                int n = in.read(chars, total, chars.length - total);
                if (n < 0) return new String(chars, 0, total);
                if (n == 0) break;
                total += n;
            }
        } catch (IOException | RuntimeException ignored) {}
        return "";
    }

    static String field(String data, String name, String allowed) {
        String found = UNKNOWN;
        for (String line : data.split("\n")) {
            if (!line.startsWith(name + "=")) continue;
            String value = line.substring(name.length() + 1);
            if (!UNKNOWN.equals(found) || !value.matches(allowed)) return UNKNOWN;
            found = value;
        }
        return found;
    }

    private static boolean isModem(String source) {
        if (source.matches("/dev/block/(bootdevice/)?by-name/modem")) return true;
        if (!source.matches("/dev/block/(sd[a-z]|mmcblk[0-9]p)[0-9]{1,3}")) return false;
        try {
            return source.equals(new File("/dev/block/bootdevice/by-name/modem").getCanonicalPath());
        } catch (IOException | RuntimeException ignored) { return false; }
    }

    static void mounts(BufferedReader in, Map<String,String> m) throws IOException {
        // Only the metadata file identifies the WLAN choice. Several revisions share .b00 etc.
        java.util.Set<String> seen = new java.util.HashSet<>();
        for (int i = 0; i < 8192; i++) {
            String line = in.readLine();
            if (line == null) return;
            if (!line.contains("/firmware")) continue;
            String[] fields = line.split(" ", 6);
            if (fields.length < 6) continue;
            // Samsung fstab.qcom uses a separate modem partition. firmware_mnt
            // may instead be APNHLOS, which does not prove which TA was loaded.
            if (fields[4].equals("/vendor/firmware-modem") || fields[4].equals("/vendor/firmware_mnt")) {
                int sep = fields[5].indexOf(" - vfat ");
                if (sep >= 0 && fields[3].equals("/")) {
                    String source = fields[5].substring(sep + 8).split(" ", 2)[0];
                    if (isModem(source)) m.put("modem_fw", "modem");
                }
                continue;
            }
            String key;
            switch (fields[4]) {
                case "/vendor/firmware/wpss.mdt": key = "wlan_fw"; break;
                case "/vendor/firmware/tee.mdt": key = "tee_fw"; break;
                case "/vendor/firmware/fingerprint.mdt": key = "fingerprint_fw"; break;
                default: continue;
            }
            Matcher source = SOURCE.matcher(fields[3]);
            boolean valid = seen.add(key) && source.matches() && key.equals(source.group(1) + "_fw")
                    && fields[4].equals("/vendor/firmware/" + source.group(3));
            m.put(key, valid ? source.group(2) : UNKNOWN);
        }
        throw new IOException();
    }
}
