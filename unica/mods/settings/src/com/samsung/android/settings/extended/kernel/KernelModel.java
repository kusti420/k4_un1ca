package com.samsung.android.settings.extended.kernel;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.attribute.BasicFileAttributes;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;
import java.util.regex.PatternSyntaxException;

/**
 * The kernel selector's state (no Android dependencies, host-tested by src/test): the built-in kernels, which one runs,
 * the files a switch needs and what happened to the last switch.
 *
 * Built-in kernels: /system/etc/kernels/kernels.conf (written at build time by
 * target/a52sxq/patches/kernel_selector/package.sh): "[id]" blocks of key=value lines (label, default, uname = a regex
 * the running kernel's release must match in full, enabled, experimental, package = a TWRP zip next to the manifest,
 * size, sha256, notes). Disabled entries are listed but never offered. The default entry is this ROM build's own kernel.
 * Two entries may share a release (6.12 and 6.12-susfs are the same Linux 6.12, one with SUSFS): they are told apart
 * by boot properties (marker = set by this kernel's boot, marker_absent = this entry is not the kernel that set it),
 * see running(). Everything else works on ids, which may contain "-" and ".".
 *
 * A switch: this build's own kernel is always kept in /data/ota_package as kernel-&lt;default&gt;-restore.zip, the way
 * back from a kernel that does not start (there are no A/B slots). The zip TWRP installs (sha256 checked) is staged
 * in /cache/recovery (unencrypted ext4: the install then needs nothing from /data, whatever the lock screen; Android
 * empties that directory after the next boot), or, when /cache is too full for it, in /data/ota_package as before
 * (readable with CE storage locked). Then /cache/recovery/openrecoveryscript (the in-ROM updater's script,
 * target/a52sxq/patches/ota_updater Ota.installAndReboot) and a reboot to recovery.
 * TWRP installs and reboots. Free space on /cache and /data is checked before
 * anything is written (plan()); the script is written to a temporary name, synced and renamed, never left partial.
 * State, in /data/ota_package/kernel-switch.state: pending (the id being installed) + boot (the boot it was started
 * from), selected (the last kernel the user switched to successfully), result / resultId (the outcome shown once).
 *
 * A ROM update keeps the selected kernel: the ROM zip writes its own kernel and then, in TWRP, runs
 * target/a52sxq/patches/kernel_selector/twrp/keep-kernel.sh, which reads this state file (pending, else selected),
 * renews the restore zip, installs the NEW build's package of that kernel and records what happened in the same file:
 * keep (the id), keepResult (running while the install is in progress, then kept / failed), keepWhy (failed: space,
 * package, restore, installer, verify, system, unavailable = the new build does not ship it), keepRom (the build that
 * was installed). A "running" still there at the next boot means the recovery died half-way: it counts as failed
 * with the reason "interrupted". On any failure the default kernel stays; status() then reports NOT_KEPT instead of
 * the plain REVERTED.
 */
final class KernelModel {
    static final String MANIFEST = "/system/etc/kernels/kernels.conf";
    static final String OTA_DIR = "/data/ota_package";
    static final String CACHE_DIR = "/cache/recovery";
    static final String ORS_NAME = "openrecoveryscript";
    static final String ORS_STAGE = "k4-kernel-script.stage";
    static final String ORS = CACHE_DIR + "/" + ORS_NAME;
    /** /cache must keep this much free for the script itself (and TWRP's log). */
    static final long SCRIPT_RESERVE = 1L << 20;
    /** What a package that backs up the images it replaces (manifest key backups=) writes to /cache when TWRP cannot
     *  use internal storage (lock screen credential): boot, vendor_boot and dtbo without their zero blocks, about
     *  52 MiB for this ROM's images. */
    static final long BACKUP_RESERVE = 80L << 20;
    static final long DATA_RESERVE = 16L << 20;
    /**
     * With a lock screen credential TWRP 3.7.1 stops at its decrypt page before it runs the script. The switch asks
     * it to skip that page (recoveryArguments()), which this TWRP does for "--update_package=@...": proven on a
     * pattern-locked phone in both directions, so the confirm dialog no longer says that recovery may ask for the
     * credential (lockNotice()). false brings that sentence back.
     */
    static final boolean UNATTENDED_WITH_LOCK_PROVEN = true;
    static final String STATE = "kernel-switch.state";
    /** Every Tethering versionCode this ROM build verified ("... Tethering <ver> (<label>)"), target/a52sxq/patches/
     *  tethering_trains; its boot-time gate (tethering_gate) only checks a train on the boot that activates it. */
    static final String TETHERING_KNOWN = "/system/etc/bpf/a52_netd.known";

    static final String ERR_UNKNOWN = "unknown";
    static final String ERR_DAMAGED = "damaged";
    static final String ERR_SPACE = "space";
    static final String ERR_IO = "io";
    /** Another job waits for recovery. It is not ours to remove: the user lets recovery run it. */
    static final String ERR_QUEUED = "queued";
    static final String ERR_TETHERING = "tethering";
    static final String ERR_BATTERY = "battery";

    /** Status kinds (banner). */
    static final int NONE = 0;
    static final int DONE = 1;
    static final int FAILED = 2;
    static final int REVERTED = 3;
    /** REVERTED, and the ROM update says why: it tried to keep the selected kernel and could not. */
    static final int NOT_KEPT = 4;

    /** keepWhy: the new build does not ship the selected kernel (nothing to install again). */
    static final String WHY_UNAVAILABLE = "unavailable";
    /** The reason shown for a keepResult=running left over by an install that never finished. */
    static final String WHY_INTERRUPTED = "interrupted";
    private static final String[] KEEP_KEYS = {"keep", "keepResult", "keepWhy", "keepRom"};

    /** prepare() and housekeeping() both write /data/ota_package (Settings' activity and page, one process). */
    // A refresh must not consume pending state before its recovery script is published.
    private static final java.util.concurrent.locks.ReentrantLock PUBLICATION =
            new java.util.concurrent.locks.ReentrantLock();
    private static final Object LOCK = new Object();
    private static final Pattern ID = Pattern.compile("[A-Za-z0-9._-]+");
    private static final Pattern FILE = Pattern.compile("[A-Za-z0-9._-]+\\.zip");
    private static final Pattern SHA = Pattern.compile("[0-9a-f]{64}");
    private static final Pattern MARKER = Pattern.compile("ro\\.boot\\.[A-Za-z0-9._]+");
    private static final Pattern DIRNAME = Pattern.compile("[A-Za-z0-9_-][A-Za-z0-9._-]*");

    /** What the model reads from the running system (SemSystemProperties / PackageManager on the phone). */
    interface Env {
        /** a system property, "" if unset */
        String prop(String key);

        /** the active Tethering module's versionCode, or -1 if it cannot be told */
        long tetheringVersion();
        /** a52_bpfcheck on the active module with our netd object: 0 it works on 5.4, 1 it cannot, 2 cannot tell */
        int moduleCheck(File netdObject);

        /** the in-ROM updater's battery rule (InstallPower.ok): enough charge, or on the charger */
        boolean installPowerOk();

        /** bytes this app can still write under dir (File.getUsableSpace) */
        long usableSpace(File dir);
    }

    static final class Entry {
        final String id;
        final String label;
        final boolean isDefault;
        final boolean enabled;
        final boolean experimental;
        /** manifest preferred=1: the kernel of choice (6.12 + SUSFS); it wins a tie no boot marker decides */
        final boolean preferred;
        final Pattern uname;
        final String pkg;
        final long size;
        final String sha256;
        final String notes;
        /** "ro.boot.x=v": a boot property this kernel's boot sets (e.g. the 6.12 vendor_boot's
         *  androidboot.a52sxq.k612vb=1): it decides between entries whose pattern matches the same release and
         *  recognises the kernel when the release matches no pattern; null = none */
        final String markerKey;
        final String markerValue;
        /** "ro.boot.x=v" (manifest key marker_absent): while that property has that value this entry is not the
         *  running kernel, whatever its pattern says (the plain 6.12 and ro.boot.a52sxq.susfs=1); null = none */
        final String absentKey;
        final String absentValue;
        /** "" or a directory name: this package's installer keeps backup sets of the images it replaces in
         *  /cache/&lt;backups&gt;/ when internal storage is locked in TWRP */
        final String backups;

        Entry(String id, Map<String, String> kv) {
            this.id = id;
            this.label = kv.getOrDefault("label", id);
            this.isDefault = "1".equals(kv.get("default"));
            this.experimental = "1".equals(kv.get("experimental"));
            this.preferred = "1".equals(kv.get("preferred"));
            this.notes = kv.getOrDefault("notes", "");
            Pattern p = null;
            try {
                String u = kv.get("uname");
                if (u != null && !u.isEmpty()) p = Pattern.compile(u);
            } catch (PatternSyntaxException ignored) {
            }
            this.uname = p;
            String[] mk = marker(kv.get("marker"));
            this.markerKey = mk[0];
            this.markerValue = mk[1];
            mk = marker(kv.get("marker_absent"));
            this.absentKey = mk[0];
            this.absentValue = mk[1];
            String bk = kv.getOrDefault("backups", "");
            this.backups = DIRNAME.matcher(bk).matches() ? bk : "";
            String pk = kv.getOrDefault("package", "");
            long sz;
            try {
                sz = Long.parseLong(kv.getOrDefault("size", "0"));
            } catch (NumberFormatException e) {
                sz = 0;
            }
            String sha = kv.getOrDefault("sha256", "");
            this.pkg = pk;
            this.size = sz;
            this.sha256 = sha;
            // offered only when it is complete: a package name, a size, a hash
            this.enabled = "1".equals(kv.get("enabled")) && FILE.matcher(pk).matches() && sz > 0
                    && SHA.matcher(sha).matches();
        }

        /** "ro.boot.x=v" as {key, value}; {null, null} for anything else. */
        private static String[] marker(String s) {
            if (s == null) return new String[] {null, null};
            int eq = s.indexOf('=');
            if (eq <= 0 || eq >= s.length() - 1 || !MARKER.matcher(s.substring(0, eq)).matches()) return new String[] {null, null};
            return new String[] {s.substring(0, eq), s.substring(eq + 1)};
        }

        boolean matches(String release) {
            return uname != null && release != null && uname.matcher(release).matches();
        }

        /** This kernel's boot marker is set (false without a marker, or when the properties cannot be read). */
        boolean markerSet(Env env) {
            return markerKey != null && env != null && markerValue.equals(env.prop(markerKey));
        }

        /** Another kernel's marker rules this entry out (marker_absent). */
        boolean ruledOut(Env env) {
            return absentKey != null && env != null && absentValue.equals(env.prop(absentKey));
        }
    }

    /** One file a switch copies to /data/ota_package. */
    static final class Copy {
        final File src;
        final File dst;
        final long size;
        final String sha256;

        Copy(File src, File dst, long size, String sha256) {
            this.src = src;
            this.dst = dst;
            this.size = size;
            this.sha256 = sha256;
        }
    }

    static final class Status {
        final int kind;
        /** DONE: the kernel installed; FAILED: the one that was being installed; REVERTED / NOT_KEPT: the one replaced. */
        final String id;
        /** NOT_KEPT: keepWhy and keepRom as the ROM update recorded them ("" if it did not) */
        final String why;
        final String rom;

        Status(int kind, String id) {
            this(kind, id, "", "");
        }

        Status(int kind, String id, String why, String rom) {
            this.kind = kind;
            this.id = id;
            this.why = why;
            this.rom = rom;
        }
    }

    interface Progress {
        void progress(long done, long total);
    }

    /** A place without the free space a switch needs. */
    static final class Short {
        /** "/cache" or "/data" */
        final String where;
        final long free;
        final long need;

        Short(String where, long free, long need) {
            this.where = where;
            this.free = free;
            this.need = need;
        }

        long freeMb() {
            return free >> 20;
        }

        long needMb() {
            return (need + (1L << 20) - 1) >> 20;
        }
    }

    /** Where a switch puts its files and what it needs, decided before anything is written. */
    static final class Plan {
        /** the zip TWRP installs */
        final File zip;
        final boolean zipInCache;
        final List<Copy> copies;
        final long cacheNeed;
        final long dataNeed;
        /** null when everything fits */
        final Short shortOf;

        Plan(File zip, boolean zipInCache, List<Copy> copies, long cacheNeed, long dataNeed, Short shortOf) {
            this.zip = zip;
            this.zipInCache = zipInCache;
            this.copies = copies;
            this.cacheNeed = cacheNeed;
            this.dataNeed = dataNeed;
            this.shortOf = shortOf;
        }
    }

    private final File mManifest;
    private final File mSystemDir;
    private final File mOtaDir;
    private final String mRelease;
    private final String mBootId;
    private final List<Entry> mEntries;
    private final Env mEnv;
    private final File mTetheringKnown;
    private final File mCacheDir;
    private Short mShort;
    private String mBlockedVersion;

    /** The last tetheringBlock() proved that 5.4 cannot run the module: no "Switch anyway" (it would not start). */
    private boolean mModuleFails;

    boolean moduleFails() {
        return mModuleFails;
    }

    String lastBlockedVersion() {
        return mBlockedVersion;
    }
    /** The Tethering version the user accepted with "Switch anyway" (owner 2026-12-19: a warning, not a block). */
    private String mTetheringAccepted;

    void acceptTethering(String version) {
        mTetheringAccepted = version;
    }
    private Plan mPlan;
    private byte[] mPreparedScript;
    private Object mPreparedFileKey;

    /**
     * @param manifest the installed kernels.conf (its directory holds the packages)
     * @param otaDir   /data/ota_package
     * @param release  the running kernel's release (uname -r)
     * @param bootId   an id of this boot (/proc/sys/kernel/random/boot_id)
     * @param env      system properties and the active Tethering version
     * @param tetheringKnown /system/etc/bpf/a52_netd.known
     * @param cacheDir /cache/recovery
     */
    KernelModel(File manifest, File otaDir, String release, String bootId, Env env, File tetheringKnown, File cacheDir) {
        mCacheDir = cacheDir;
        mEnv = env;
        mTetheringKnown = tetheringKnown;
        mManifest = manifest;
        mSystemDir = manifest.getParentFile();
        mOtaDir = otaDir;
        mRelease = release == null ? "" : release.trim();
        mBootId = bootId == null ? "" : bootId.trim();
        // The same boot property governs the picker, switch and restore copy.
        // Unknown revisions keep the manifest policy.
        String revision = env == null ? null : env.prop("ro.boot.revision");
        boolean earlyBoard = revision != null && revision.matches("(?:0[xX])?0*[01]");
        mEntries = Collections.unmodifiableList(parse(readLines(manifest), earlyBoard));
    }

    /** "[id]" blocks of key=value lines; "#" comments; ids that repeat or are malformed are dropped. */
    static List<Entry> parse(List<String> lines) {
        return parse(lines, false);
    }

    private static List<Entry> parse(List<String> lines, boolean earlyBoard) {
        List<Entry> out = new ArrayList<>();
        Map<String, Map<String, String>> blocks = new LinkedHashMap<>();
        Map<String, String> cur = null;
        for (String raw : lines) {
            String line = raw.trim();
            if (line.isEmpty() || line.startsWith("#")) continue;
            if (line.startsWith("[") && line.endsWith("]")) {
                String id = line.substring(1, line.length() - 1);
                if (!ID.matcher(id).matches() || blocks.containsKey(id)) {
                    cur = null;
                    if (blocks.containsKey(id)) blocks.put(id, null);  // a repeated id: drop both
                    continue;
                }
                cur = new LinkedHashMap<>();
                blocks.put(id, cur);
                continue;
            }
            int eq = line.indexOf('=');
            if (cur == null || eq <= 0) continue;
            String k = line.substring(0, eq).trim();
            if (!cur.containsKey(k)) cur.put(k, line.substring(eq + 1).trim());
        }
        for (Map.Entry<String, Map<String, String>> b : blocks.entrySet()) {
            String id = b.getKey();
            Map<String, String> fields = b.getValue();
            if (fields == null) continue;
            if (earlyBoard) {
                fields.put("default", "5.4".equals(id) ? "1" : "0");
                // Keep disabled entries for detecting an already running kernel.
                if ("6.12".equals(id) || id.startsWith("6.12-")
                        || fields.getOrDefault("package", "").startsWith("kernel-6.12")) {
                    fields.put("enabled", "0");
                }
            }
            out.add(new Entry(id, fields));
        }
        return out;
    }

    List<Entry> all() {
        return mEntries;
    }

    String release() {
        return mRelease;
    }

    /** The default kernel (this ROM build's own), or null; only an enabled one counts. */
    Entry defaultEntry() {
        for (Entry e : mEntries) if (e.isDefault && e.enabled) return e;
        return null;
    }

    /** The selector is shown when the build installed a manifest with a usable default kernel. */
    boolean available() {
        return defaultEntry() != null;
    }

    /** What Settings offers: the enabled kernels, in manifest order. */
    List<Entry> choices() {
        List<Entry> out = new ArrayList<>();
        for (Entry e : mEntries) if (e.enabled) out.add(e);
        return out;
    }

    Entry choice(String id) {
        for (Entry e : choices()) if (e.id.equals(id)) return e;
        return null;
    }

    /** Any listed entry (also a disabled one), or null. */
    Entry entry(String id) {
        if (id == null) return null;
        for (Entry e : mEntries) if (e.id.equals(id)) return e;
        return null;
    }

    /**
     * The built-in kernel that is running (also a disabled entry, e.g. flashed by hand), or null. An entry ruled out
     * by its marker_absent property never is. Of the others, those whose pattern matches the release, the most
     * specific first: one whose boot marker is set, else one without a marker, else one whose marker is not set (the
     * release alone; there an entry with a marker_absent, which says what it is not, before one without); in manifest
     * order within each. When no pattern matches: the first one whose marker is set. That is how a kernel whose uname
     * root hiding replaced (SUSFS set_uname: any string) is still recognised: the ROM's 5.4 boot sets
     * ro.boot.a52sxq.k54 (kernel_selector/package.sh), 6.12 its own markers, the root-free 5.4 ro.boot.a52sxq.rootfree.
     * So of two entries with the same release (6.12, 6.12-susfs) the one whose marker the boot set is the running
     * one, and the other one is when it did not: never both, never none.
     */
    /** Some built-in kernel's uname pattern matches the running release. */
    private boolean anyMatches() {
        for (Entry e : mEntries) if (e.matches(mRelease)) return true;
        return false;
    }

    /** No boot property of that name at all (a property with another value says "not this one"). */
    private boolean unset(String key) {
        String v = mEnv == null || key == null ? null : mEnv.prop(key);
        return v == null || v.isEmpty();
    }

    /** Wins a same-release tie no marker decides: the preferred kernel this build ships, its marker key unset. */
    private boolean tieWinner(Entry e) {
        return e.preferred && e.enabled && unset(e.markerKey);
    }

    Entry running() {
        Entry plain = null, byRelease = null, byMarker = null;
        boolean rootFree = mEnv != null && "1".equals(mEnv.prop("ro.boot.a52sxq.rootfree"));
        for (Entry e : mEntries) {
            // The root-free and original 5.4 kernels can share uname. Only a marked 5.4 boot qualifies.
            if (rootFree || "5.4-rootfree".equals(e.id)) {
                // (a release no built-in pattern matches: root hiding changed uname, the boot marker still tells)
                if (rootFree && "5.4-rootfree".equals(e.id) && mRelease.startsWith("5.4.")
                        && (e.matches(mRelease) || !anyMatches())) return e;
                continue;
            }
            if (e.ruledOut(mEnv)) continue;
            boolean marked = e.markerSet(mEnv);
            if (e.matches(mRelease)) {
                if (marked) return e;
                if (e.markerKey == null) {
                    if (plain == null) plain = e;
                } else if (byRelease == null || (!tieWinner(byRelease) && (tieWinner(e)
                        || (byRelease.absentKey == null && e.absentKey != null)))) {
                    // no marker decides (a SUSFS build whose vendor_boot sets none): the preferred kernel, 6.12 +
                    // SUSFS, not the plain one (owner 2026-12-19)
                    byRelease = e;
                }
            } else if (marked && byMarker == null && (!e.id.startsWith("5.4") || mRelease.startsWith("5.4."))) {
                // a 5.4 marker only with a 5.4 release: a kernel zip that keeps the ROM's vendor_boot keeps the marker
                byMarker = e;
            }
        }
        if (plain != null) return plain;
        return byRelease != null ? byRelease : byMarker;
    }

    /**
     * A Tethering update activated on another kernel can boot-loop the 5.4 BPF loader.
     * A version this build verified (with the object selected by netdObjectPath()) passes; any other module is
     * judged by its own BPF objects (Env.moduleCheck), so a Google update needs no new list.
     * Return null to allow the switch, otherwise the blocking version or "?" if unknown.
     */
    String tetheringBlock(Entry target) {
        mModuleFails = false;
        if (!tetheringMatters(target)) return null;
        File dir = mTetheringKnown.getParentFile();
        File fallback = new File(dir, "a52_netd.o");
        long v = mEnv == null ? -1 : mEnv.tetheringVersion();
        if (v <= 0) return "?";
        List<String> lines = readLines(mTetheringKnown);
        // An update activated on 6.12 won't trigger the update-only gate again on 5.4.
        // Match the loader's preference for a version-specific object, including its
        // fallback when a package lost that file. Only hash on explicit switch requests.
        File specific = new File(dir, "a52_netd." + v + ".o");
        File selected = specific.exists() ? specific : fallback;
        try {
            if (tetheringKnown(v, lines) && selected.isFile()
                    && lines.contains("loader " + v + " " + sha256(selected, null)))
                return null;
        } catch (IOException | SecurityException ignored) {
            // An unreadable object cannot be verified.
        }
        int check = mEnv.moduleCheck(selected);
        if (check == 0) return null;
        mModuleFails = check == 1;
        return String.valueOf(v);
    }

    /**
     * Whether tetheringBlock() has something to look up for this switch (5.4 from another kernel, on a ROM with the
     * gate's files). Quick enough for the main thread; tetheringBlock() is not: it hashes a file and may run
     * a52_bpfcheck for up to 10 seconds.
     */
    boolean tetheringMatters(Entry target) {
        if (target == null || !(target.id.equals("5.4") || target.id.startsWith("5.4-"))) return false;
        // The reported release can differ from the kernel identified by boot markers.
        String active = runningId();
        boolean marked612 = mEnv != null && ("1".equals(mEnv.prop("ro.boot.a52sxq.k612vb"))
                || "1".equals(mEnv.prop("ro.boot.a52sxq.susfs")));
        if (!marked612 && (active.equals("5.4") || active.startsWith("5.4-"))) return false;
        return mTetheringKnown != null && (mTetheringKnown.isFile()
                || new File(mTetheringKnown.getParentFile(), "a52_netd.o").exists());
    }

    /** For the log (every page refresh, on every kernel): what tetheringBlock() would see. */
    String tetheringStatus() {
        if (mTetheringKnown == null || !mTetheringKnown.isFile()) return "no " + TETHERING_KNOWN;
        long v = mEnv == null ? -1 : mEnv.tetheringVersion();
        if (v <= 0) return "active Tethering version unknown (a switch back to the default would be refused)";
        return "Tethering " + v + (tetheringKnown(v, readLines(mTetheringKnown)) ? " is" : " is NOT") + " in "
                + mTetheringKnown.getName();
    }

    /** a52_netd.known lists v (the line format tethering_gate looks for: "... Tethering <v> (<label>)..."). */
    static boolean tetheringKnown(long v, List<String> knownLines) {
        String needle = "Tethering " + v + " (";
        for (String l : knownLines) if (l.contains(needle)) return true;
        return false;
    }

    String runningId() {
        Entry e = running();
        return e == null ? "" : e.id;
    }

    File systemPackage(Entry e) {
        return new File(mSystemDir, e.pkg);
    }

    /** /data/ota_package/kernel-&lt;default&gt;-restore.zip: this build's own kernel, the way back. */
    File restoreZip() {
        Entry d = defaultEntry();
        return new File(mOtaDir, "kernel-" + (d == null ? "default" : d.id) + "-restore.zip");
    }

    /** The zip TWRP installs for e when /cache has no room for it: the restore zip itself for the default kernel. */
    File installZip(Entry e) {
        return e.isDefault ? restoreZip() : new File(mOtaDir, "kernel-" + e.id + ".zip");
    }

    /** The zip TWRP installs for e, staged in /cache/recovery (no part of /data is needed to install it). */
    File stagedZip(Entry e) {
        return new File(mCacheDir, "k4-kernel-" + e.id + ".zip");
    }

    File orsFile() {
        return new File(mCacheDir, ORS_NAME);
    }

    private long usable(File dir) {
        return mEnv == null ? dir.getUsableSpace() : mEnv.usableSpace(dir);
    }

    /**
     * Where a switch to e puts its files, and whether they fit. /cache (600 MB, shared with TWRP's logs and with the
     * backup sets of earlier installs) must hold the script, the install zip if it goes there, and, on a phone with a
     * lock screen credential (secure: TWRP cannot use internal storage then), the backup a package with backups= takes
     * of the images it replaces. Never count existing backups as free space. A marked project kernel
     * switching within the same backup family keeps the original ROM backup. The package checks
     * the actual images and available space again in recovery before writing.
     * A zip that does not fit /cache goes to /data/ota_package; the restore zip always lives there.
     */
    Plan plan(Entry e, boolean secure) {
        List<Copy> copies = new ArrayList<>();
        Entry d = defaultEntry();
        if (d == null || e == null) return new Plan(null, false, copies, 0, 0, null);
        Entry current = secure && !e.backups.isEmpty() ? running() : null;
        boolean keepsOriginal = current != null && current.matches(mRelease) && current.markerSet(mEnv)
                && "a52s-k612-backup".equals(current.backups) && current.backups.equals(e.backups);
        long reserve = SCRIPT_RESERVE + (secure && !e.backups.isEmpty() && !keepsOriginal ? BACKUP_RESERVE : 0);
        long cacheFree = usable(mCacheDir);
        boolean inCache = cacheFree >= reserve + e.size;
        long cacheNeed = reserve + (inCache ? e.size : 0);
        long dataNeed = 0;
        if (!restoreFresh()) {
            copies.add(new Copy(systemPackage(d), restoreZip(), d.size, d.sha256));
            dataNeed += d.size;
        }
        File zip;
        if (inCache) {
            zip = stagedZip(e);
            copies.add(new Copy(systemPackage(e), zip, e.size, e.sha256));
        } else {
            zip = installZip(e);
            if (!e.isDefault) {
                copies.add(new Copy(systemPackage(e), zip, e.size, e.sha256));
                dataNeed += e.size;
            }
        }
        if (dataNeed > 0) dataNeed += DATA_RESERVE;
        Short shortOf = null;
        if (cacheFree < cacheNeed) {
            shortOf = new Short("/cache", cacheFree, cacheNeed);
        } else if (dataNeed > 0) {
            long dataFree = usable(mOtaDir);
            if (dataFree < dataNeed) shortOf = new Short("/data", dataFree, dataNeed);
        }
        return new Plan(zip, inCache, copies, cacheNeed, dataNeed, shortOf);
    }

    /** After prepare() returned ERR_SPACE: what was short. */
    Short lastShort() {
        return mShort;
    }

    /** After prepare() returned null: what it staged. */
    Plan lastPlan() {
        return mPlan;
    }

    /** Name of the string that holds the note of a built-in kernel ("6.12-susfs": sec_ext_kernel_notes_6_12_susfs). */
    static String notesString(String id) {
        return "sec_ext_kernel_notes_" + id.replace('.', '_').replace('-', '_');
    }

    /** The confirm dialog must say that recovery may stop and ask for the lock screen credential. */
    static boolean lockNotice(boolean deviceSecure) {
        return deviceSecure && !UNATTENDED_WITH_LOCK_PROVEN;
    }

    /**
     * The recovery arguments (bootloader control block) of a switch, next to the TWRP script. K4 recovery does not run
     * that script (only K4 builds that carry twrp_script.h do) and takes its job from here: "--update_pa" is the unique
     * prefix getopt_long reads as update_package, while TWRP 3.7.1 matches the whole option name and does not see it.
     * The job lives only in the bootloader message, which whichever recovery starts clears: no file of it can stay
     * behind (Android's cleanup after a boot keeps /cache/recovery/command).
     *
     * secure (a lock screen credential): TWRP also gets "--update_package=X" with X starting with "@" (a block map:
     * the package of an encrypted /data, readable without decrypting it), which makes it skip its decrypt page and run
     * the scripts right away. Nothing is there: that install fails and the script runs next. It comes first because K4
     * recovery takes the last one.
     */
    static String recoveryArguments(File zip, boolean secure) {
        return (secure ? "--update_package=@" + CACHE_DIR + "/k4-kernel-switch\n" : "")
                + "--update_pa=" + zip.getAbsolutePath() + "\n";
    }

    /** The restore zip is there and is this build's (a ROM update changes the default package). */
    boolean restoreFresh() {
        Entry d = defaultEntry();
        return d != null && fresh(restoreZip(), d.size, d.sha256);
    }

    static boolean fresh(File f, long size, String sha256) {
        if (!f.isFile() || f.length() != size) return false;
        try {
            return sha256.equals(sha256(f, null));
        } catch (IOException e) {
            return false;
        }
    }

    /**
     * Everything before the reboot: checks the free space (ERR_SPACE, lastShort() says where; nothing was written),
     * checks the built-in packages, copies them (verified), records the pending switch and writes the TWRP script.
     * Returns null when done (lastPlan() says what was staged), else ERR_*. Nothing is left half-written: copies and
     * the script go to temporary names and are renamed; a failure removes what this call staged in /cache.
     *
     * @param secure the phone has a lock screen credential (KeyguardManager.isDeviceSecure)
     */
    String prepare(String id, boolean secure, Progress progress) {
        synchronized (LOCK) {
            mShort = null;
            mBlockedVersion = null;
            return prepareLocked(id, secure, progress);
        }
    }

    /** False also when nothing can tell: the same answer as the updater gives without a BatteryManager. */
    boolean powerOk() {
        return mEnv != null && mEnv.installPowerOk();
    }

    private String prepareLocked(String id, boolean secure, Progress progress) {
        Entry e = choice(id);
        if (e == null || defaultEntry() == null) return ERR_UNKNOWN;
        if (!powerOk()) return ERR_BATTERY;
        mBlockedVersion = tetheringBlock(e);
        if (mBlockedVersion != null && (mModuleFails || !mBlockedVersion.equals(mTetheringAccepted)))
            return ERR_TETHERING;
        for (File job : new File[] {orsFile(), new File(mCacheDir, "command")}) {
            if (Files.exists(job.toPath(), LinkOption.NOFOLLOW_LINKS)) return ERR_QUEUED;
            // neither there nor provably absent: the directory cannot be read
            if (!Files.notExists(job.toPath(), LinkOption.NOFOLLOW_LINKS)) return ERR_IO;
        }
        Plan plan = plan(e, secure);
        if (plan.shortOf != null) {
            mShort = plan.shortOf;
            return ERR_SPACE;
        }
        List<Copy> copies = plan.copies;
        long need = 0;
        for (Copy c : copies) need += c.size;
        final long total = 2 * need;  // hashing the source, then the copy
        long[] done = {0};
        Progress p = (d, t) -> {
            if (progress != null) progress.progress(done[0] + d, total);
        };
        for (Copy c : copies) {
            try {
                if (c.src.length() != c.size || !c.sha256.equals(sha256(c.src, p))) return ERR_DAMAGED;
            } catch (IOException ex) {
                return ERR_DAMAGED;
            }
            done[0] += c.size;
            File part = new File(c.dst.getPath() + ".part");
            try {
                copy(c.src, part);
                if (!c.sha256.equals(sha256(part, p))) {
                    part.delete();
                    return ERR_IO;
                }
                if (!part.renameTo(c.dst)) {
                    part.delete();
                    return ERR_IO;
                }
            } catch (IOException ex) {
                part.delete();
                return ERR_IO;
            }
            done[0] += c.size;
        }
        if (!plan.zip.isFile()) return unstage(plan, ERR_IO);
        // hashing and copying took time: nothing is published on a battery that has fallen below the rule meanwhile
        if (!powerOk()) return unstage(plan, ERR_BATTERY);
        PUBLICATION.lock();
        try {
            return publish(plan, e);
        } finally {
            PUBLICATION.unlock();
        }
    }

    private String publish(Plan plan, Entry e) {
        Map<String, String> s = readState();
        s.put("pending", e.id);
        s.put("boot", mBootId);
        s.put("from", mRelease);
        for (String k : KEEP_KEYS) s.remove(k);  // a new switch: what the last ROM update did is history
        if (!writeState(s)) return unstage(plan, ERR_IO);
        String script = ors(plan.zip, e.backups);
        if (!writeOrs(orsFile(), script)) {
            cancelPending();
            // the usual cause: /cache filled up since the check (the script is a few hundred bytes)
            long free = usable(mCacheDir);
            if (free < SCRIPT_RESERVE) {
                mShort = new Short("/cache", free, SCRIPT_RESERVE);
                return unstage(plan, ERR_SPACE);
            }
            return unstage(plan, ERR_IO);
        }
        mPreparedScript = script.getBytes(StandardCharsets.UTF_8);
        try {
            mPreparedFileKey = Files.readAttributes(orsFile().toPath(), BasicFileAttributes.class,
                    LinkOption.NOFOLLOW_LINKS).fileKey();
        } catch (IOException ignored) { mPreparedFileKey = null; }
        mPlan = plan;
        return null;
    }

    // Empty means no commands. Null means the queue could not be inspected.
    private List<String> recoveryQueue() {
        File script = orsFile();
        if (Files.notExists(script.toPath(), LinkOption.NOFOLLOW_LINKS)) return Collections.emptyList();
        if (!Files.isRegularFile(script.toPath(), LinkOption.NOFOLLOW_LINKS)) return null;
        try {
            if (Files.size(script.toPath()) > SCRIPT_RESERVE) return null;
            return Files.readAllLines(script.toPath(), StandardCharsets.UTF_8);
        } catch (IOException ignored) {
            return null;
        }
    }

    // A different recovery job must not keep an old switch pending.
    private boolean switchQueued(String id) {
        Entry e = entry(id);
        if (e == null) return false;
        List<String> lines = recoveryQueue();
        return lines == null || lines.contains("install " + stagedZip(e).getAbsolutePath())
                || lines.contains("install " + installZip(e).getAbsolutePath());
    }

    // A published job may outlive both the state file and its manifest entry.
    private boolean kernelJobQueued() {
        List<String> lines = recoveryQueue();
        if (lines == null) return true;
        String cache = "install " + new File(mCacheDir, "k4-kernel-").getAbsolutePath();
        String data = "install " + new File(mOtaDir, "kernel-").getAbsolutePath();
        for (String line : lines) {
            if (line.startsWith(cache) || line.startsWith(data)) return true;
        }
        return false;
    }

    /** prepare() failed after its copies: the zip it staged in /cache goes (the restore zip in /data stays). */
    private String unstage(Plan plan, String err) {
        if (plan.zipInCache && plan.zip != null) {
            plan.zip.delete();
            new File(plan.zip.getPath() + ".part").delete();
        }
        return err;
    }

    /**
     * The TWRP script: the in-ROM updater's (Ota.installAndReboot), with this zip. Only the package
     * installer knows when a replacement backup has been written and verified.
     */
    static String ors(File zip, String backups) {
        // Direct switches do not go through the OTA backup sharing step. My Files
        // needs write access to the parent for a move to the recycle bin. Only
        // touch internal raw backup directories, never files or packed cache sets.
        String share = "a52s-k612-backup".equals(backups)
                ? "cmd b=/data/media/0; t=$b/a52s-k612-backup; if [ -d \"$t\" ] && [ ! -L \"$t\" ]; then "
                + "u=$(stat -c %u \"$b/Download\" 2>/dev/null) || u=1023; case \"$u\" in ''|0|*[!0-9]*) u=1023;; esac; "
                + "for d in \"$t\"/*; do [ -d \"$d\" ] && [ ! -L \"$d\" ] && "
                + "[ -f \"$d/info.txt\" ] && [ -f \"$d/SHA256SUMS\" ] && [ -f \"$d/boot.img\" ] || continue; "
                + "chown \"$u:1023\" \"$t\" \"$d\" && chmod 2770 \"$t\" \"$d\"; done; fi; true\n" : "";
        return "set tw_screen_timeout_secs 0\n"
                + "set tw_no_screen_timeout 1\n"
                // Samsung param flag back to "normal boot" first: even a failed install then reboots to the system
                + "cmd printf '\\001' | dd of=/dev/block/by-name/param bs=1 count=1 conv=notrunc\n"
                + "install " + zip.getAbsolutePath() + "\n"
                + share
                + "reboot\n";
    }

    /**
     * Writes the script whole or not at all: to a temporary name, synced, checked, then linked without overwriting an existing job. On any failure the
     * temporary file goes and an existing script is left as it was (never a 0-byte or partial one: TWRP would run it).
     */
    static boolean writeOrs(File orsFile, String text) {
        byte[] b = text.getBytes(StandardCharsets.UTF_8);
        File tmp = new File(orsFile.getParentFile(), ORS_STAGE);
        try {
            if (Files.isRegularFile(tmp.toPath(), LinkOption.NOFOLLOW_LINKS)) Files.delete(tmp.toPath());
            Files.createFile(tmp.toPath());
            try (FileOutputStream o = new FileOutputStream(tmp)) {
                o.write(b);
                o.getFD().sync();
            }
            if (tmp.length() != b.length) {
                tmp.delete();
                return false;
            }
            Files.createLink(orsFile.toPath(), tmp.toPath());
            tmp.delete();
            return true;
        } catch (IOException e) {
            tmp.delete();
            return false;
        }
    }

    /** The reboot did not happen: forget the pending switch (abortPrepared() also removes the script and the zip). */
    void cancelPending() {
        Map<String, String> s = readState();
        s.remove("pending");
        s.remove("boot");
        s.remove("from");
        writeState(s);
    }

    /** prepare() succeeded but the phone did not restart: nothing may stay that a later visit to TWRP would run. */
    void abortPrepared() {
        synchronized (LOCK) {
            if (mPlan == null) return;
            File f = orsFile();
            PUBLICATION.lock();
            try {
                if (!Files.notExists(f.toPath(), LinkOption.NOFOLLOW_LINKS)) {
                    BasicFileAttributes attr = Files.readAttributes(f.toPath(), BasicFileAttributes.class,
                            LinkOption.NOFOLLOW_LINKS);
                    if (!attr.isRegularFile() || mPreparedFileKey == null || !mPreparedFileKey.equals(attr.fileKey())
                            || attr.size() != mPreparedScript.length
                            || !java.util.Arrays.equals(mPreparedScript, Files.readAllBytes(f.toPath()))) return;
                    Files.delete(f.toPath());
                }
                cancelPending();
                unstage(mPlan, ERR_IO);
            } catch (IOException ignored) {
                // Leave the staged package intact if the queue could not be inspected.
            } finally {
                mPreparedFileKey = null;
                mPreparedScript = null;
                mPlan = null;
                PUBLICATION.unlock();
            }
        }
    }

    /**
     * What to tell the user, and the state change a new boot implies: a switch started in an earlier boot is decided
     * now (DONE if its kernel runs, FAILED if not; the result is kept until acknowledged); a selected non-default
     * kernel that no longer runs while the default does is NOT_KEPT when the last ROM update recorded that it could
     * not install it again (keep-kernel.sh: keep = that id, keepResult = failed, or running: it never finished), else
     * REVERTED (a flash in TWRP, or a
     * ROM zip without the keep step, put the ROM's kernel back). In the boot that started a switch nothing changes.
     */
    Status status() {
        if (!PUBLICATION.tryLock()) return new Status(NONE, "");
        try {
            return readStatus();
        } finally {
            PUBLICATION.unlock();
        }
    }

    private Status readStatus() {
        Map<String, String> s = readState();
        String pending = s.getOrDefault("pending", "");
        String running = runningId();
        if (!pending.isEmpty()) {
            String queuedBoot = s.getOrDefault("boot", "");
            // A missing boot ID alone cannot establish that recovery ran.
            if (mBootId.isEmpty() || queuedBoot.isEmpty()) {
                if (switchQueued(pending)) return new Status(NONE, "");
            } else if (mBootId.equals(queuedBoot)) return new Status(NONE, "");
            boolean ok = pending.equals(running);
            s.remove("pending");
            s.remove("boot");
            s.remove("from");
            s.put("result", ok ? "done" : "failed");
            s.put("resultId", pending);
            if (ok) {
                s.put("selected", pending);
            } else if (!running.isEmpty()) {
                s.put("selected", running);
            } else {
                s.remove("selected");
            }
            writeState(s);
        }
        String result = s.getOrDefault("result", "");
        String resultId = s.getOrDefault("resultId", "");
        if ("done".equals(result)) return new Status(DONE, resultId);
        if ("failed".equals(result)) return new Status(FAILED, resultId);
        Entry d = defaultEntry();
        String selected = s.getOrDefault("selected", "");
        if (d != null && !selected.isEmpty() && !selected.equals(d.id) && d.id.equals(running)) {
            String kr = s.getOrDefault("keepResult", "");
            if (selected.equals(s.get("keep")) && ("failed".equals(kr) || "running".equals(kr))) {
                String why = "running".equals(kr) ? WHY_INTERRUPTED : s.getOrDefault("keepWhy", "");
                return new Status(NOT_KEPT, selected, why, s.getOrDefault("keepRom", ""));
            }
            return new Status(REVERTED, selected);
        }
        return new Status(NONE, "");
    }

    /** The banner was acknowledged. */
    void acknowledge() {
        Map<String, String> s = readState();
        s.remove("result");
        s.remove("resultId");
        for (String k : KEEP_KEYS) s.remove(k);
        String running = runningId();
        if (running.isEmpty()) {
            s.remove("selected");
        } else {
            s.put("selected", running);
        }
        writeState(s);
    }

    boolean pending() {
        return !readState().getOrDefault("pending", "").isEmpty();
    }

    /** For the log: what the last ROM update did about the selected kernel ("" if it had nothing to do). */
    String keepStatus() {
        Map<String, String> s = readState();
        String id = s.getOrDefault("keep", "");
        if (id.isEmpty()) return "";
        String kr = s.getOrDefault("keepResult", "?");
        String why = s.getOrDefault("keepWhy", "");
        if ("running".equals(kr)) {  // only ever seen after the boot that followed: the install did not finish
            kr = "failed";
            why = WHY_INTERRUPTED;
        }
        return "ROM update " + s.getOrDefault("keepRom", "?") + ": " + id + " " + kr
                + (why.isEmpty() ? "" : " (" + why + ")");
    }

    /**
     * Keeps /data/ota_package tidy and safe (run off the main thread; may copy the default package): unless a switch is
     * pending, the copies of non-default kernels, leftover *.part files, the zips staged in /cache/recovery and an
     * abandoned private script stage go; the restore zip is renewed while a
     * kernel other than the default runs (it must always be there to go back) and removed when stale while the default
     * runs (a ROM update's, no use any more). Returns what it did, for the log.
     */
    List<String> housekeeping() {
        synchronized (LOCK) {
            return housekeepingLocked();
        }
    }

    private List<String> housekeepingLocked() {
        List<String> did = new ArrayList<>();
        if (pending() || defaultEntry() == null || kernelJobQueued()) return did;
        for (Entry e : mEntries) {
            if (e.isDefault) continue;
            File f = new File(mOtaDir, "kernel-" + e.id + ".zip");
            if (f.exists() && f.delete()) did.add("deleted " + f.getName());
        }
        String[] names = mOtaDir.list();
        if (names != null) {
            for (String n : names) {
                if (n.startsWith("kernel-") && n.endsWith(".zip.part") && new File(mOtaDir, n).delete()) did.add("deleted " + n);
            }
        }
        // /cache/recovery: zips staged for a switch that is over (Android empties the directory after a boot from
        // recovery, not after a switch that never restarted), a private script stage abandoned before publication
        names = mCacheDir.list();
        if (names != null) {
            for (String n : names) {
                boolean ours = n.startsWith("k4-kernel-") && (n.endsWith(".zip") || n.endsWith(".zip.part"));
                File f = new File(mCacheDir, n);
                boolean deadScript = n.equals(ORS_STAGE);
                if ((ours || deadScript) && f.delete()) did.add("deleted " + f.getPath());
            }
        }
        Entry d = defaultEntry();
        boolean onDefault = d.id.equals(runningId());
        if (!restoreFresh()) {
            File r = restoreZip();
            if (onDefault) {
                if (r.exists() && r.delete()) did.add("deleted stale " + r.getName());
            } else {
                String err = copyVerified(new Copy(systemPackage(d), r, d.size, d.sha256));
                did.add(err == null ? "renewed " + r.getName() : "could not renew " + r.getName() + ": " + err);
            }
        }
        return did;
    }

    private static String copyVerified(Copy c) {
        File part = new File(c.dst.getPath() + ".part");
        try {
            if (c.src.length() != c.size || !c.sha256.equals(sha256(c.src, null))) return ERR_DAMAGED;
            copy(c.src, part);
            if (!c.sha256.equals(sha256(part, null)) || !part.renameTo(c.dst)) {
                part.delete();
                return ERR_IO;
            }
            return null;
        } catch (IOException e) {
            part.delete();
            return ERR_IO;
        }
    }

    // ------------------------------------------------------------------ state file

    Map<String, String> readState() {
        Map<String, String> m = new LinkedHashMap<>();
        for (String line : readLines(new File(mOtaDir, STATE))) {
            int eq = line.indexOf('=');
            if (eq > 0) m.put(line.substring(0, eq), line.substring(eq + 1).trim());
        }
        return m;
    }

    boolean writeState(Map<String, String> m) {
        File f = new File(mOtaDir, STATE);
        File tmp = new File(mOtaDir, STATE + ".tmp");
        StringBuilder b = new StringBuilder();
        for (Map.Entry<String, String> e : m.entrySet()) {
            if (e.getValue() != null && !e.getValue().isEmpty()) b.append(e.getKey()).append('=').append(e.getValue()).append('\n');
        }
        try (FileOutputStream o = new FileOutputStream(tmp)) {
            o.write(b.toString().getBytes(StandardCharsets.UTF_8));
            o.getFD().sync();
        } catch (IOException e) {
            tmp.delete();
            return false;
        }
        return tmp.renameTo(f);
    }

    // ------------------------------------------------------------------ files

    static String sha256(File f, Progress p) throws IOException {
        MessageDigest md;
        try {
            md = MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException e) {
            throw new IOException(e);
        }
        long total = f.length(), done = 0;
        try (InputStream in = new FileInputStream(f)) {
            byte[] b = new byte[1 << 20];
            for (int n; (n = in.read(b)) > 0; ) {
                md.update(b, 0, n);
                done += n;
                if (p != null) p.progress(done, total);
            }
        }
        StringBuilder sb = new StringBuilder();
        for (byte x : md.digest()) sb.append(String.format("%02x", x));
        return sb.toString();
    }

    static void copy(File src, File dst) throws IOException {
        try (InputStream in = new FileInputStream(src); FileOutputStream o = new FileOutputStream(dst)) {
            byte[] b = new byte[1 << 20];
            for (int n; (n = in.read(b)) > 0; ) o.write(b, 0, n);
            o.getFD().sync();
        }
    }

    static List<String> readLines(File f) {
        List<String> out = new ArrayList<>();
        if (!f.isFile()) return out;
        try (BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f), StandardCharsets.UTF_8))) {
            String line;
            while ((line = r.readLine()) != null && out.size() < 1024) out.add(line);
        } catch (IOException ignored) {
        }
        return out;
    }

    /** This boot's id, for telling a later boot from the one that started a switch. */
    static String bootId() {
        List<String> l = readLines(new File("/proc/sys/kernel/random/boot_id"));
        return l.isEmpty() ? "" : l.get(0).trim();
    }
}
