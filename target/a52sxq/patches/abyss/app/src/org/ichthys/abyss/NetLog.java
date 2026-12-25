/*
 * Copyright (C) 2026 IchthysOS
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package org.ichthys.abyss;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/**
 * Network debug log (K4_UN1CA): what a tester needs to send so a mobile-data or Wi-Fi problem can be traced without
 * root, adb or a full bug report. Off by default. While on, {@link NetLogService} keeps on the phone:
 * <ul>
 * <li>radio.log* / main.log*: logcat rings (radio; main + system + crash),</li>
 * <li>net1hz.log: packet and byte counters of every network interface once a second,</li>
 * <li>stalls.log: moments when packets went out for 3 s and nothing came back, and the user's marks,</li>
 * <li>probe.log: every 3 s with the screen on, a connection attempt over each network (mobile, Wi-Fi, VPN),</li>
 * <li>marks/: the network state at each stall and each tap on the "Mark problem" tile.</li>
 * </ul>
 * Nothing leaves the phone by itself. {@link #export} writes one zip with identifiers masked ({@link #scrub}), and
 * the user sends it. Everything is in the app's own files directory and is deleted by {@link #clear}.
 */
final class NetLog {
    static final String TAG = "K4NetLog";
    private static final String PREFS = "netlog";
    private static final String KEY_ON = "on";
    /** Size caps: logcat rotates each ring by itself (-r kB, -n files), the text logs are cut by {@link #cap}. */
    static final int RADIO_KB = 8192, RADIO_FILES = 4, MAIN_KB = 8192, MAIN_FILES = 6;
    static final long TEXT_CAP = 6L * 1024 * 1024;

    private NetLog() {
    }

    static File dir(Context c) {
        File d = new File(c.getFilesDir(), "netlog");
        d.mkdirs();
        return d;
    }

    static boolean isOn(Context c) {
        return prefs(c).getBoolean(KEY_ON, false);
    }

    static void setOn(Context c, boolean on) {
        prefs(c).edit().putBoolean(KEY_ON, on).apply();
        Intent i = new Intent(c, NetLogService.class);
        if (on) {
            c.startForegroundService(i);
        } else {
            synchronized (NetLog.class) {
                finish(recording);
            }
            c.stopService(i);
        }
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    static String now() {
        return new SimpleDateFormat("MM-dd HH:mm:ss", Locale.US).format(new Date());
    }

    static String stamp() {
        return new SimpleDateFormat("MMdd-HHmmss", Locale.US).format(new Date());
    }

    // Each start gets a distinct File object even when the path is reused. Under this class's
    // lock, only the owning instance can update the directory or close the current recording.
    private static File recording;

    static synchronized File begin(Context c) {
        recording = dir(c);
        // Short sessions share files but may never reach the 600-sample check.
        cap(recording, new File(recording, "net1hz.log"));
        cap(recording, new File(recording, "stalls.log"));
        cap(recording, new File(recording, "probe.log"));
        return recording;
    }

    static synchronized void finish(File owner) {
        if (owner == null || owner != recording) return;
        append(owner, new File(owner, "stalls.log"), "=== STOP " + now());
        recording = null;
    }

    /** Appends one line; never throws (a full disk must not take the logger down). */
    static synchronized boolean append(File owner, File f, String line) {
        if (owner == null || owner != recording) return false;
        try (FileOutputStream o = new FileOutputStream(f, true)) {
            o.write((line + "\n").getBytes(StandardCharsets.UTF_8));
        } catch (IOException | SecurityException ignored) {
            return false;
        }
        return true;
    }

    /** Keeps {@code f} under {@link #TEXT_CAP}: the full file becomes f.1 (replacing the previous f.1). */
    static synchronized void cap(File owner, File f) {
        if (owner == null || owner != recording) return;
        try {
            // Android rename replaces the previous backup only on success.
            if (f.length() > TEXT_CAP) f.renameTo(new File(f.getPath() + ".1"));
        } catch (SecurityException ignored) {
            // Storage access can fail at startup as well as during sampling.
        }
    }

    static synchronized File snapshotFile(File owner, String kind) {
        if (owner == null || owner != recording) return null;
        try {
            File marks = new File(owner, "marks");
            marks.mkdirs();
            File[] old = marks.listFiles();
            if (old == null || old.length > 200) return null;
            return new File(marks, stamp() + "-" + kind + ".txt");
        } catch (SecurityException ignored) {
            return null;
        }
    }

    static long size(File d) {
        long n = 0;
        File[] l = d.listFiles();
        if (l == null) return 0;
        for (File f : l) n += f.isDirectory() ? size(f) : f.length();
        return n;
    }

    static int lines(File f, String prefix) {
        int n = 0;
        try (BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f), StandardCharsets.UTF_8))) {
            for (String l; (l = r.readLine()) != null; ) if (l.startsWith(prefix)) n++;
        } catch (IOException ignored) {
        }
        return n;
    }

    static synchronized void clear(Context c) {
        recording = null;
        delete(dir(c));
        delete(new File(c.getCacheDir(), "netlog-export"));
    }

    private static void delete(File f) {
        File[] l = f.listFiles();
        if (l != null) for (File x : l) delete(x);
        f.delete();
    }

    // ---- export ----

    private static final Pattern MAC = Pattern.compile("\\b([0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}):[0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}:[0-9A-Fa-f]{2}\\b");
    private static final Pattern LONG_NUMBER = Pattern.compile("(?<![0-9.]|xb=|xp=)(\\+?[0-9]{5})[0-9]{6,}(?![0-9.])");
    private static final Pattern SSID = Pattern.compile("(?i)(ssid[\"']?\\s*[=:]\\s*)(\"[^\"]*\"|[^\\s,;\"]+)");
    private static final Pattern IPV4 = Pattern.compile("\\b([0-9]{1,3})\\.([0-9]{1,3})\\.([0-9]{1,3})\\.([0-9]{1,3})\\b");
    // Validate whole colon-containing tokens so log timestamps and six-octet MACs keep their own formatting.
    private static final Pattern IPV6 = Pattern.compile("(?i)(?<![0-9a-z])(?:[0-9a-f]{1,4}:|::)(?:[0-9a-f:.]*[0-9a-f:])?(?![0-9a-z:])");
    private static final Pattern PLACE = Pattern.compile("(?i)\\b(latitude|longitude|lat|lng|lon)(\"?\\s*[=:]\\s*)-?[0-9]{1,3}\\.[0-9]+");
    private static final Pattern EMAIL = Pattern.compile("[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}");

    /**
     * Masks what identifies the phone, the SIM or the place in one log line: MAC addresses keep the maker part, runs
     * of 11 or more digits (IMEI, IMSI, ICCID, phone numbers; not this log's own rxb=/txb= counters) keep their first five, network names are dropped, public
     * IPv4 addresses keep their first two octets, IPv6 literals are masked, e-mail addresses and coordinates are dropped. Private and special IPv4 ranges stay readable.
     */
    static String scrub(String s) {
        return scrub(s, null);
    }

    /** {@link #scrub(String)} after replacing every value of {@code known} (see {@link #known}) with "&lt;hidden&gt;". */
    static String scrub(String s, Pattern known) {
        if (known != null) s = known.matcher(s).replaceAll("<hidden>");
        s = EMAIL.matcher(s).replaceAll("<email>");
        s = PLACE.matcher(s).replaceAll("$1$2<hidden>");
        s = SSID.matcher(s).replaceAll("$1<ssid>");
        s = scrubIpv6(s);
        s = MAC.matcher(s).replaceAll("$1:xx:xx:xx");
        Matcher m = IPV4.matcher(s);
        StringBuilder b = null;
        while (m.find()) {
            int a = num(m.group(1)), c = num(m.group(2));
            boolean valid = a <= 255 && c <= 255 && num(m.group(3)) <= 255 && num(m.group(4)) <= 255;
            boolean keep = !valid || a == 10 || a == 127 || a == 0 || a >= 224 || (a == 192 && c == 168) || (a == 172 && c >= 16 && c <= 31)
                    || (a == 169 && c == 254) || (a == 100 && c >= 64 && c <= 127);
            if (b == null) b = new StringBuilder();
            m.appendReplacement(b, keep ? Matcher.quoteReplacement(m.group()) : "$1.$2.x.x");
        }
        if (b != null) {
            m.appendTail(b);
            s = b.toString();
        }
        return LONG_NUMBER.matcher(s).replaceAll("$1<digits>");
    }

    private static String scrubIpv6(String line) {
        Matcher matches = IPV6.matcher(line);
        StringBuilder out = null;
        while (matches.find()) {
            String address = matches.group();
            // The unspecified address is harmless and "::" is also common in log messages.
            if (address.equals("::") || address.equals("::1")) continue;
            if (!address.contains("::") && address.split(":", -1).length < 7) continue;
            String replacement = "<ipv6>";
            if (!android.net.InetAddresses.isNumericAddress(address)) {
                // Logs sometimes put a punctuation colon directly after a complete address.
                if (!address.endsWith(":") || !android.net.InetAddresses.isNumericAddress(
                        address.substring(0, address.length() - 1))) continue;
                replacement += ":";
            }
            if (out == null) out = new StringBuilder();
            matches.appendReplacement(out, replacement);
        }
        if (out == null) return line;
        matches.appendTail(out);
        return out.toString();
    }

    private static int num(String s) {
        try {
            return Integer.parseInt(s);
        } catch (NumberFormatException e) {
            return 999;
        }
    }

    /**
     * The values of this phone that must not leave it, as one pattern: names of the saved and current Wi-Fi networks
     * and of the hotspot, the device and Bluetooth name, IMEI, IMSI, ICCID and phone number of each SIM, the serial
     * number and the account names. Logs print these in many forms the generic rules of {@link #scrub} cannot know
     * (a network name in quotes, inside a config key, URL-encoded, as "Name=..."), so they are replaced literally.
     * Values shorter than 3 characters are left alone (they would match everywhere). Null when there are none.
     * @throws Unmaskable when one of them cannot be asked: its values would stay readable, so there must be no export.
     */
    static Pattern known(Context c) throws Unmaskable {
        java.util.TreeSet<String> v = new java.util.TreeSet<>((a, b) -> a.length() != b.length() ? b.length() - a.length() : a.compareTo(b));
        try {
            android.net.wifi.WifiManager wm = c.getSystemService(android.net.wifi.WifiManager.class);
            for (android.net.wifi.WifiConfiguration w : wm.getConfiguredNetworks()) add(v, unquote(w.SSID));
            android.net.wifi.WifiInfo wi = wm.getConnectionInfo();
            if (wi != null && !"<unknown ssid>".equals(wi.getSSID())) add(v, unquote(wi.getSSID()));
        } catch (RuntimeException e) {
            throw new Unmaskable("wifi_names", e);
        }
        try {
            // WifiManager.getSoftApConfiguration() is a system API: by reflection, so the app builds against the SDK
            Object wm = c.getSystemService(android.net.wifi.WifiManager.class);
            Object ap = wm.getClass().getMethod("getSoftApConfiguration").invoke(wm);
            add(v, unquote((String) ap.getClass().getMethod("getSsid").invoke(ap)));
        } catch (ReflectiveOperationException | RuntimeException e) {
            throw new Unmaskable("hotspot_name", e);
        }
        try {
            add(v, android.provider.Settings.Global.getString(c.getContentResolver(), "device_name"));
            add(v, android.provider.Settings.Secure.getString(c.getContentResolver(), "bluetooth_name"));
            add(v, android.provider.Settings.System.getString(c.getContentResolver(), "device_name"));
        } catch (RuntimeException e) {
            throw new Unmaskable("device_name", e);
        }
        try {
            android.telephony.TelephonyManager tm = c.getSystemService(android.telephony.TelephonyManager.class);
            for (int slot = 0; slot < 2; slot++) add(v, tm.getImei(slot));
            java.util.List<android.telephony.SubscriptionInfo> subs =
                    c.getSystemService(android.telephony.SubscriptionManager.class).getActiveSubscriptionInfoList();
            if (subs != null) {
                for (android.telephony.SubscriptionInfo si : subs) {
                    android.telephony.TelephonyManager t = tm.createForSubscriptionId(si.getSubscriptionId());
                    add(v, si.getIccId());
                    add(v, si.getNumber());
                    add(v, t.getSubscriberId());
                    add(v, t.getLine1Number());
                }
            }
        } catch (RuntimeException e) {
            throw new Unmaskable("sim_values", e);
        }
        try {
            add(v, android.os.Build.getSerial());
        } catch (RuntimeException e) {
            throw new Unmaskable("serial", e);
        }
        try {
            for (android.accounts.Account a : android.accounts.AccountManager.get(c).getAccounts()) add(v, a.name);
        } catch (RuntimeException e) {
            throw new Unmaskable("accounts", e);
        }
        if (v.isEmpty()) return null;
        StringBuilder b = new StringBuilder();
        for (String s : v) {                       // longest first, so a value that contains another is replaced whole
            if (b.length() > 0) b.append('|');
            b.append(Pattern.quote(s));
            String enc = Uri.encode(s);
            if (!enc.equals(s)) b.append('|').append(Pattern.quote(enc));
        }
        return Pattern.compile(b.toString());
    }

    private static void add(java.util.Set<String> v, String s) {
        if (s == null) return;
        s = s.trim();
        if (s.length() >= 3 && !"unknown".equalsIgnoreCase(s)) v.add(s);
    }

    /** Values that must be masked cannot be read. The message is the name of their source, never a value. */
    static final class Unmaskable extends IOException {
        Unmaskable(String source, Exception why) {
            super(source, why);
            Throwable t = why instanceof java.lang.reflect.InvocationTargetException && why.getCause() != null ? why.getCause() : why;
            android.util.Log.w("K4CAUSE", "K4CAUSE action=netlog_export step=masking/" + source + " expected=values_to_mask got="
                    + t.getClass().getSimpleName() + " waiting_on=none since=unknown last_good=unknown src=abyss");
        }
    }

    private static String unquote(String s) {
        return s != null && s.length() >= 2 && s.startsWith("\"") && s.endsWith("\"") ? s.substring(1, s.length() - 1) : s;
    }

    /** One zip of everything recorded, every line through {@link #scrub}. */
    static File export(Context c, String header) throws IOException {
        // Serialize writers separately so Clear and the recorder never wait for compression.
        synchronized (EXPORT_LOCK) {
            File out = new File(c.getCacheDir(), "netlog-export");
            File tmp;
            synchronized (NetLog.class) {
                out.mkdirs();
                File[] stale = out.listFiles((d, n) -> n.endsWith(".tmp"));
                if (stale != null) for (File f : stale) f.delete();
                tmp = File.createTempFile("netlog-" + stamp() + "-", ".tmp", out);
            }
            try {
                try (ZipOutputStream z = new ZipOutputStream(new FileOutputStream(tmp))) {
                    z.putNextEntry(new ZipEntry("info.txt"));
                    Pattern known = known(c);
                    z.write(scrub(header, known).getBytes(StandardCharsets.UTF_8));
                    z.closeEntry();
                    add(z, dir(c), "", known);
                }
                synchronized (NetLog.class) {
                    // Clear removes the staging file, so an interrupted share cannot reappear.
                    File zip = new File(out, tmp.getName().replace(".tmp", ".zip"));
                    File[] prior = out.listFiles((d, n) -> n.endsWith(".zip"));
                    if (prior == null || zip.exists() || !tmp.renameTo(zip)) throw new IOException("Export canceled");
                    Arrays.sort(prior, (a, b) -> Long.compare(b.lastModified(), a.lastModified()));
                    long cutoff = System.currentTimeMillis() - 86400000L;
                    for (int i = 0; i < prior.length; i++) {
                        if (i >= 2 || prior[i].lastModified() < cutoff) prior[i].delete();
                    }
                    return zip;
                }
            } finally {
                tmp.delete();
            }
        }
    }

    private static final Object EXPORT_LOCK = new Object();

    static String displaySize(long bytes) {
        if (bytes < 1024) return bytes + " B";
        if (bytes < 1048576) return String.format(Locale.getDefault(), "%.1f KiB", bytes / 1024.0);
        return String.format(Locale.getDefault(), "%.1f MiB", bytes / 1048576.0);
    }

    private static void add(ZipOutputStream z, File d, String prefix, Pattern known) throws IOException {
        File[] l = d.listFiles();
        if (l == null) return;
        Arrays.sort(l);
        for (File f : l) {
            if (f.isDirectory()) {
                add(z, f, prefix + f.getName() + "/", known);
                continue;
            }
            z.putNextEntry(new ZipEntry(prefix + f.getName()));
            BufferedWriter w = new BufferedWriter(new OutputStreamWriter(z, StandardCharsets.UTF_8));
            try (BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f), StandardCharsets.UTF_8))) {
                for (String s; (s = r.readLine()) != null; ) {
                    w.write(scrub(s, known));
                    w.write('\n');
                }
            } catch (IOException e) {
                w.write("<read error: " + e + ">\n");
            }
            w.flush();
            z.closeEntry();
        }
    }
}
