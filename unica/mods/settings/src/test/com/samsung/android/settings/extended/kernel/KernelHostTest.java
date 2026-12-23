package com.samsung.android.settings.extended.kernel;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Host test (src/test/run.sh) of KernelModel: manifest, choices, running kernel, switch files, state, script. */
public final class KernelHostTest {
    private static int passed;
    private static int failed;
    private static String section = "";

    static final String R54 = "5.4.302-bone-machine-qgki";
    static final String R612 = "6.12.81-android16-5-g1234-qgki";
    static final String K612VB = "ro.boot.a52sxq.k612vb";
    static final String SUSFS = "ro.boot.a52sxq.susfs";
    static final String NOTES_SUSFS = "Linux 6.12 with root built in (ReSukiSU) and SUSFS root hiding. Experimental: "
            + "proven for one boot on one test phone. Same known issues as 6.12.";

    public static void main(String[] args) throws Exception {
        parsing();
        revision();
        switching();
        outcomes();
        tidy();
        queuedCleanup();
        keeping();
        space();
        lock();
        queuedCommand();
        marker();
        sameRelease();
        tethering();
        battery();
        script();
        System.out.println(passed + " passed, " + failed + " failed");
        if (failed > 0) System.exit(1);
    }

    static void eq(String what, Object got, Object want) {
        if (want == null ? got == null : want.equals(got)) {
            passed++;
        } else {
            failed++;
            System.out.println("FAIL [" + section + "] " + what + ": expected <" + want + ">, got <" + got + ">");
        }
    }

    // ------------------------------------------------------------------ fixtures

    static final class Fx {
        /** what a52_bpfcheck answers for the active module; 2 = cannot tell */
        int moduleCheck = 2;
        File checked;
        final File root;
        final File sys;
        final File ota;
        final File cache;
        final File manifest;
        /** free bytes the model is told, per directory (default: plenty) */
        final Map<File, Long> free = new HashMap<>();
        String sha54;
        String sha612;
        long size54;
        long size612;
        final Map<String, String> props = new HashMap<>();
        long tethering = 371021120L;
        /** how many more battery checks pass: all of them unless a test lets the battery run down */
        int powerChecks = Integer.MAX_VALUE;
        final File known;
        /** the 6.12-susfs entry (same release as 6.12): -1 not listed, 0 listed and disabled, 1 enabled */
        int susfs = -1;
        boolean susfsFirst;
        boolean with612;
        String shaSus;
        long sizeSus;

        Fx(boolean with612Enabled) throws Exception {
            root = Files.createTempDirectory("ksel").toFile();
            sys = new File(root, "system/etc/kernels");
            ota = new File(root, "data/ota_package");
            cache = new File(root, "cache/recovery");
            sys.mkdirs();
            ota.mkdirs();
            cache.mkdirs();
            manifest = new File(sys, "kernels.conf");
            known = new File(root, "system/etc/bpf/a52_netd.known");
            known.getParentFile().mkdirs();
            File fallback = new File(known.getParentFile(), "a52_netd.o");
            write(fallback, "factory");
            String checksum = KernelModel.sha256(fallback, null);
            write(known, "loader 371021120 " + checksum + "\nloader 372038420 " + checksum
                    + "\nloader 373041100 " + checksum + "\naa bb Tethering 371021120 (factory)\n"
                    + "cc dd Tethering 372038420 (train)\n"
                    + "ee ff Tethering 373041100 (train) = 373041100_train\n");
            File z54 = new File(sys, "kernel-5.4.zip");
            File z612 = new File(sys, "kernel-6.12.zip");
            write(z54, "five-four package");
            write(z612, "six-twelve package, a bit longer");
            sha54 = KernelModel.sha256(z54, null);
            sha612 = KernelModel.sha256(z612, null);
            size54 = z54.length();
            size612 = z612.length();
            File zSus = new File(sys, "kernel-6.12-susfs.zip");
            write(zSus, "six-twelve with SUSFS, another package");
            shaSus = KernelModel.sha256(zSus, null);
            sizeSus = zSus.length();
            writeManifest(with612Enabled);
        }

        /** Lists 6.12-susfs too (enabled or not), after 6.12 as the build does or before it. */
        Fx susfs(boolean enabled, boolean first) throws IOException {
            susfs = enabled ? 1 : 0;
            susfsFirst = first;
            writeManifest(with612);
            return this;
        }

        String susfsBlock() {
            if (susfs < 0) return "";
            return String.join("\n",
                    "[6.12-susfs]",
                    "label=6.12 + SUSFS (experimental)",
                    "default=0",
                    "uname=6\\.12\\.[0-9]+.*",
                    "marker=ro.boot.a52sxq.susfs=1",
                    "preferred=1",
                    "backups=a52s-k612-backup",
                    "enabled=" + susfs,
                    "experimental=1",
                    susfs == 1 ? "package=kernel-6.12-susfs.zip" : "",
                    susfs == 1 ? "size=" + sizeSus : "",
                    susfs == 1 ? "sha256=" + shaSus : "",
                    "notes=" + NOTES_SUSFS,
                    "");
        }

        void writeManifest(boolean with612Enabled) throws IOException {
            with612 = with612Enabled;
            write(manifest, String.join("\n",
                    "# generated",
                    "[5.4]",
                    "label=5.4 (default)",
                    "default=1",
                    "uname=5\\.4\\.302-bone-machine-qgki",
                    "kernel=" + R54,
                    "enabled=1",
                    "experimental=0",
                    "package=kernel-5.4.zip",
                    "size=" + size54,
                    "sha256=" + sha54,
                    "boot_sha256=" + sha54,
                    "marker=ro.boot.a52sxq.k54=1",
                    "notes=The kernel of this ROM build.",
                    "",
                    susfsFirst ? susfsBlock() : "",
                    "[6.12]",
                    "label=6.12 (experimental)",
                    "default=0",
                    "uname=6\\.12\\.[0-9]+.*",
                    "marker=ro.boot.a52sxq.k612vb=1",
                    "marker_absent=ro.boot.a52sxq.susfs=1",
                    "backups=a52s-k612-backup",
                    "enabled=" + (with612Enabled ? "1" : "0"),
                    "experimental=1",
                    with612Enabled ? "package=kernel-6.12.zip" : "",
                    with612Enabled ? "size=" + size612 : "",
                    with612Enabled ? "sha256=" + sha612 : "",
                    "notes=Root: KernelSU Next = x",
                    "",
                    susfsFirst ? "" : susfsBlock()));
        }

        KernelModel model(String release, String boot) {
            return new KernelModel(manifest, ota, release, boot, new KernelModel.Env() {
                @Override
                public String prop(String key) {
                    return props.getOrDefault(key, "");
                }

                @Override
                public int moduleCheck(File netdObject) {
                    checked = netdObject;
                    return moduleCheck;
                }
                public long tetheringVersion() {
                    return tethering;
                }

                @Override
                public boolean installPowerOk() {
                    return powerChecks-- > 0;
                }

                @Override
                public long usableSpace(File dir) {
                    return free.getOrDefault(dir, 1L << 40);
                }
            }, known, cache);
        }

        File staged(String id) {
            return new File(cache, "k4-kernel-" + id + ".zip");
        }

        File ors() {
            return new File(cache, "openrecoveryscript");
        }

        String orsText() throws IOException {
            return new String(Files.readAllBytes(ors().toPath()), StandardCharsets.UTF_8);
        }

        File restore() {
            return new File(ota, "kernel-5.4-restore.zip");
        }

        /** Replaces kernel-switch.state ("" removes it). */
        void state(String text) throws IOException {
            File f = new File(ota, "kernel-switch.state");
            if (text.isEmpty()) {
                f.delete();
            } else {
                write(f, text);
            }
        }

        String stateText() throws IOException {
            return new String(Files.readAllBytes(new File(ota, "kernel-switch.state").toPath()), StandardCharsets.UTF_8);
        }
    }

    static void write(File f, String s) throws IOException {
        try (FileOutputStream o = new FileOutputStream(f)) {
            o.write(s.getBytes(StandardCharsets.UTF_8));
        }
    }

    static String ids(List<KernelModel.Entry> l) {
        StringBuilder b = new StringBuilder();
        for (KernelModel.Entry e : l) b.append(b.length() == 0 ? "" : " ").append(e.id);
        return b.toString();
    }

    // ------------------------------------------------------------------ tests

    static void revision() throws Exception {
        for (String rev : new String[]{"0", "1", "00", "00001", "0x0", "0X1", "0x0001"}) {
            section = "early board " + rev;
            Fx fx = susfsDefault(rev);
            KernelModel model = fx.model(R612, "b");
            eq("choices", ids(model.choices()), "5.4 5.4-rootfree");
            eq("safe default", model.defaultEntry().id, "5.4");
            for (String id : new String[]{"6.12", "6.12-susfs"}) {
                eq("blocked " + id, model.prepare(id, false, null), KernelModel.ERR_UNKNOWN);
                eq("no cache writes", fx.cache.list().length, 0);
                eq("no data writes", fx.ota.list().length, 0);
            }
            model.housekeeping();
            eq("safe restore", model.restoreZip().getName(), "kernel-5.4-restore.zip");
            eq("safe restore bytes", KernelModel.sha256(model.restoreZip(), null), fx.sha54);
            eq("stage safe kernel", model.prepare("5.4", false, null), null);
        }
        for (String rev : new String[]{"", "-1", "2", "0x10", "10", "1x", "0x", "+1", "unknown"}) {
            section = "unchanged board " + rev;
            KernelModel model = susfsDefault(rev).model(R54, "b");
            eq("choices", ids(model.choices()), "5.4 6.12 6.12-susfs 5.4-rootfree");
            eq("default", model.defaultEntry().id, "6.12-susfs");
        }
    }

    static Fx susfsDefault(String revision) throws Exception {
        Fx fx = new Fx(true).susfs(true, false);
        fx.props.put("ro.boot.revision", revision);
        String contents = Files.readString(fx.manifest.toPath()).replace("default=1", "default=0");
        int start = contents.indexOf("[6.12-susfs]");
        Files.writeString(fx.manifest.toPath(), contents.substring(0,start)
                + contents.substring(start).replace("default=0", "default=1")
                + "\n[5.4-rootfree]\nenabled=1\npackage=kernel-5.4-rootfree.zip\nsize=1\nsha256=" + fx.sha54);
        return fx;
    }

    static void parsing() throws Exception {
        section = "parse: a disabled entry (6.12 with enabled=0)";
        Fx fx = new Fx(false);
        KernelModel m = fx.model(R54, "b1");
        eq("listed", ids(m.all()), "5.4 6.12");
        eq("offered", ids(m.choices()), "5.4");
        eq("available", m.available(), true);
        eq("default", m.defaultEntry().id, "5.4");
        eq("label", m.defaultEntry().label, "5.4 (default)");
        eq("running", m.runningId(), "5.4");
        eq("6.12 hidden", m.choice("6.12"), null);
        eq("6.12 known", m.entry("6.12").experimental, true);
        eq("notes keep '='", m.entry("6.12").notes, "Root: KernelSU Next = x");

        section = "parse: running kernel";
        eq("6.12 flashed by hand is recognised", fx.model(R612, "b").runningId(), "6.12");
        eq("stock 5.4 is not ours", fx.model("5.4.233-qgki-26627917", "b").running(), null);
        eq("pattern is anchored", fx.model(R54 + "-dirty", "b").running(), null);
        eq("empty release", fx.model("", "b").running(), null);

        section = "parse: 6.12 enabled";
        Fx fx2 = new Fx(true);
        eq("offered", ids(fx2.model(R54, "b").choices()), "5.4 6.12");

        section = "parse: incomplete or broken entries are not offered";
        List<KernelModel.Entry> l = KernelModel.parse(Arrays.asList(
                "[a]", "label=A", "default=1", "enabled=1", "package=a.zip", "size=10", "sha256=" + "0".repeat(64),
                "[b]", "label=B", "enabled=1", "package=../b.zip", "size=10", "sha256=" + "0".repeat(64),
                "[c]", "label=C", "enabled=1", "package=c.zip", "size=0", "sha256=" + "0".repeat(64),
                "[d]", "label=D", "enabled=1", "package=d.zip", "size=10", "sha256=xyz",
                "[e e]", "label=E", "enabled=1",
                "[f]", "label=F", "uname=([", "enabled=1", "package=f.zip", "size=1", "sha256=" + "1".repeat(64),
                "[a]", "label=again"));
        eq("ids", ids(l), "b c d f");
        StringBuilder offered = new StringBuilder();
        for (KernelModel.Entry e : l) if (e.enabled) offered.append(e.id);
        eq("offered", offered.toString(), "f");
        eq("bad regex never matches", l.get(3).matches("anything"), false);

        section = "parse: no manifest (other targets)";
        KernelModel none = new KernelModel(new File(fx.root, "missing.conf"), fx.ota, R54, "b", null, null, fx.cache);
        eq("not available", none.available(), false);
        eq("no choices", none.choices().size(), 0);

        section = "parse: a default that is not enabled hides the selector";
        write(fx.manifest, "[5.4]\nlabel=x\ndefault=1\nenabled=1\n");
        eq("incomplete default", fx.model(R54, "b").available(), false);
    }

    static void switching() throws Exception {
        section = "switch 5.4 -> 6.12";
        Fx fx = new Fx(true);
        KernelModel m = fx.model(R54, "boot1");
        eq("copies", m.plan(m.choice("6.12"), false).copies.size(), 2);
        long[] last = {0, 0};
        eq("prepare", m.prepare("6.12", false, (d, t) -> {
            last[0] = d;
            last[1] = t;
        }), null);
        eq("progress reaches the total", last[0], last[1]);
        eq("restore zip (stays in /data/ota_package)", KernelModel.sha256(fx.restore(), null), fx.sha54);
        eq("6.12 staged in /cache/recovery", KernelModel.sha256(fx.staged("6.12"), null), fx.sha612);
        eq("nothing of 6.12 in /data", new File(fx.ota, "kernel-6.12.zip").exists(), false);
        eq("no .part left", new File(fx.cache, "k4-kernel-6.12.zip.part").exists(), false);
        eq("script written by prepare", fx.orsText(), KernelModel.ors(fx.staged("6.12"), "a52s-k612-backup"));
        eq("no temporary script left", new File(fx.cache, KernelModel.ORS_STAGE).exists(), false);
        eq("plan", m.lastPlan().zip, fx.staged("6.12"));
        Map<String, String> s = m.readState();
        eq("pending", s.get("pending"), "6.12");
        eq("boot", s.get("boot"), "boot1");
        eq("same boot: no banner", m.status().kind, KernelModel.NONE);
        eq("same boot: still pending", m.pending(), true);
        eq("install zip", m.lastPlan().zip.getName(), "k4-kernel-6.12.zip");

        section = "switch: a fresh restore zip is not copied again";
        eq("copies", m.plan(m.choice("6.12"), false).copies.size(), 1);
        eq("copies for 5.4 (only its staged zip)", m.plan(m.choice("5.4"), false).copies.size(), 1);

        section = "switch: a stale restore zip (older ROM build) is replaced";
        write(fx.restore(), "the previous build's kernel");
        eq("not fresh", m.restoreFresh(), false);
        eq("copies", m.plan(m.choice("5.4"), false).copies.size(), 2);
        eq("pending recovery job blocks new switch", m.prepare("5.4", false, null), KernelModel.ERR_QUEUED);
        eq("original pending target retained", m.readState().get("pending"), "6.12");
        Files.delete(fx.ors().toPath()); // simulate TWRP consuming the earlier job
        eq("prepare 5.4", m.prepare("5.4", false, null), null);
        eq("renewed", m.restoreFresh(), true);
        eq("5.4 installs a staged copy of this build's package", KernelModel.sha256(fx.staged("5.4"), null), fx.sha54);
        eq("5.4 script has no prune line", fx.orsText(), KernelModel.ors(fx.staged("5.4"), ""));

        section = "switch: reinstall of the running kernel (5.4 -> 5.4)";
        Fx r = new Fx(false);
        KernelModel rm = r.model(R54, "bootA");
        eq("offered", rm.choice("5.4") != null, true);
        eq("prepare", rm.prepare("5.4", false, null), null);
        eq("restore zip written", r.restore().isFile(), true);
        eq("only the restore zip", Arrays.toString(sortedNames(r.ota)), "[kernel-5.4-restore.zip, kernel-switch.state]");
        eq("staged", Arrays.toString(sortedNames(r.cache)), "[k4-kernel-5.4.zip, openrecoveryscript]");

        section = "switch: refused";
        eq("disabled 6.12", r.model(R54, "b").prepare("6.12", false, null), KernelModel.ERR_UNKNOWN);
        eq("unknown id", rm.prepare("7.0", false, null), KernelModel.ERR_UNKNOWN);
        Fx d = new Fx(true);
        write(new File(d.sys, "kernel-6.12.zip"), "six-twelve package, a bit LONGER");  // same size, other bytes
        KernelModel dm = d.model(R54, "b");
        eq("damaged built-in package", dm.prepare("6.12", false, null), KernelModel.ERR_DAMAGED);
        eq("nothing pending", dm.pending(), false);
        eq("no 6.12 copy", new File(d.ota, "kernel-6.12.zip").exists() || d.staged("6.12").exists(), false);
        eq("no script", d.ors().exists(), false);

        section = "switch: the reboot did not happen";
        rm.abortPrepared();
        eq("not pending", rm.pending(), false);
        eq("script and staged zip gone", Arrays.toString(sortedNames(r.cache)), "[]");
        eq("restore zip stays", r.restore().isFile(), true);

        eq("prepare after cancelled reboot", rm.prepare("5.4", false, null), null);
        write(r.ors(), "print another recovery job");
        rm.abortPrepared();
        eq("foreign job preserved after refused reboot", r.orsText(), "print another recovery job");
        eq("foreign job may still reference the staged package", r.staged("5.4").isFile(), true);
    }

    static void outcomes() throws Exception {
        section = "outcome: unrelated recovery queue";
        for (boolean data : new boolean[]{true,false}) {
            for (boolean success : new boolean[]{true,false}) {
                Fx q = new Fx(true);
                if (data) q.free.put(q.cache, KernelModel.SCRIPT_RESERVE);
                KernelModel first = q.model(R612, "");
                eq("prepare",first.prepare("5.4", false, null),null);
                eq("path",q.orsText().contains("install " + (data ? q.restore() : q.staged("5.4")).getAbsolutePath()),true);
                eq("owned script waits",first.status().kind,KernelModel.NONE);
                String other = "install " + q.staged("5.4").getAbsolutePath() + ".other";
                write(q.ors(),other);
                KernelModel next = q.model(success ? R54 : R612, "boot2");
                eq("outcome",next.status().kind,success ? KernelModel.DONE : KernelModel.FAILED);
                eq("no stale pending",next.pending(),false);
                eq("foreign script untouched",q.orsText(),other);
            }
        }

        section = "outcome: missing boot identity with recovery still queued";
        for (String[] ids : new String[][]{{"boot1", ""}, {"", "boot1"}, {"", ""}}) {
            for (boolean success : new boolean[]{true, false}) {
                Fx q = new Fx(true);
                eq("prepare return", q.model(R612, ids[0]).prepare("5.4", false, null), null);
                KernelModel queued = q.model(R612, ids[1]);
                eq("no early banner", queued.status().kind, KernelModel.NONE);
                eq("pending retained", queued.pending(), true);
                eq("script retained", q.ors().isFile(), true);
                Files.delete(q.ors().toPath());
                KernelModel next = q.model(success ? R54 : R612, "boot2");
                eq("consumed outcome", next.status().kind, success ? KernelModel.DONE : KernelModel.FAILED);
                eq("pending cleared", next.pending(), false);
            }
        }

        section = "outcome: 6.12 started";
        Fx fx = new Fx(true);
        fx.model(R54, "boot1").prepare("6.12", false, null);
        KernelModel after = fx.model(R612, "boot2");
        KernelModel.Status st = after.status();
        eq("done", st.kind, KernelModel.DONE);
        eq("done id", st.id, "6.12");
        eq("pending cleared", after.pending(), false);
        eq("selected", after.readState().get("selected"), "6.12");
        eq("shown until acknowledged", after.status().kind, KernelModel.DONE);
        after.acknowledge();
        eq("acknowledged", after.status().kind, KernelModel.NONE);

        section = "outcome: a ROM update put 5.4 back";
        KernelModel ota = fx.model(R54, "boot3");
        st = ota.status();
        eq("reverted", st.kind, KernelModel.REVERTED);
        eq("reverted id", st.id, "6.12");
        ota.acknowledge();
        eq("acknowledged", ota.status().kind, KernelModel.NONE);
        eq("selected follows", ota.readState().get("selected"), "5.4");

        section = "outcome: 6.12 did not install / start (still 5.4)";
        Files.delete(fx.ors().toPath()); // consumed by recovery on the preceding boot
        fx.model(R54, "boot4").prepare("6.12", false, null);
        KernelModel f = fx.model(R54, "boot5");
        st = f.status();
        eq("failed", st.kind, KernelModel.FAILED);
        eq("failed id", st.id, "6.12");
        eq("selected = what runs", f.readState().get("selected"), "5.4");
        f.acknowledge();
        eq("no REVERTED after a failure", f.status().kind, KernelModel.NONE);

        section = "outcome: 5.4 reinstall";
        Files.delete(fx.ors().toPath()); // consumed by recovery on the preceding boot
        fx.model(R54, "boot6").prepare("5.4", false, null);
        st = fx.model(R54, "boot7").status();
        eq("done", st.kind, KernelModel.DONE);
        eq("done id", st.id, "5.4");

        section = "outcome: a kernel that is not built in";
        Fx u = new Fx(true);
        u.model(R54, "b1").prepare("6.12", false, null);
        KernelModel um = u.model("6.1.0-other", "b2");
        eq("failed", um.status().kind, KernelModel.FAILED);
        um.acknowledge();
        eq("nothing selected", um.readState().containsKey("selected"), false);
        eq("then quiet", um.status().kind, KernelModel.NONE);
    }

    static void queuedCleanup() throws Exception {
        section = "housekeeping: recovery job outlives state";
        Fx fx = new Fx(true);
        KernelModel model = fx.model(R54, "b");
        File data = new File(fx.ota, "kernel-6.12.zip");
        File state = new File(fx.ota, "kernel-switch.state");
        for (File zip : new File[]{fx.staged("6.12"), fx.staged("retired"), data, fx.restore()}) {
            String script = "install " + zip.getAbsolutePath() + "\n";
            write(fx.ors(), script);
            for (String saved : new String[]{"", "boot=b\npend", "pending=6.12\n"}) {
                fx.state(saved);
                write(zip, "queued");
                boolean unreadable = saved.startsWith("pending") && state.setReadable(false, false);
                try {
                    model.housekeeping();
                    eq("kept " + zip.getName() + " state=" + saved.trim(), zip.length(), 6L);
                    eq("script unchanged", fx.orsText(), script);
                } finally {
                    if (unreadable) state.setReadable(true);
                }
            }
            fx.state("");
            write(fx.ors(), "install /data/ota_package/update.zip\n");
            model.housekeeping();
            eq("unrelated OTA allows cleanup", zip.exists(), false);
        }
        Files.write(fx.ors().toPath(), new byte[]{(byte) 0xff});
        write(data, "queued");
        model.housekeeping();
        eq("unreadable script defers cleanup", data.length(), 6L);

        write(fx.ors(), "install /data/ota_package/update.zip\n");
        if (fx.ors().setReadable(false, false)) {
            try {
                if (!fx.ors().canRead()) {
                    write(data, "queued");
                    model.housekeeping();
                    eq("permission denied defers cleanup", data.length(), 6L);
                } else System.out.println("SKIP queue read denial (privileged host)");
            } finally {
                fx.ors().setReadable(true);
            }
        } else System.out.println("SKIP queue read denial (chmod unavailable)");

        section = "staging: unknown recovery queue";
        write(fx.ors(), "install " + data.getAbsolutePath() + "\n");
        write(data, "queued");
        fx.free.put(fx.cache, KernelModel.SCRIPT_RESERVE + 4);
        if (fx.cache.setExecutable(false, false)) {
            try {
                if (!fx.cache.canExecute()) {
                    eq("refuse staging", model.prepare("6.12", false, null), KernelModel.ERR_IO);
                    eq("do not replace queued data", data.length(), 6L);
                } else System.out.println("SKIP queue lookup denial (privileged host)");
            } finally {
                fx.cache.setExecutable(true);
            }
        } else System.out.println("SKIP queue lookup denial (chmod unavailable)");
        Fx abort = new Fx(true);
        KernelModel prepared = abort.model(R54, "b");
        eq("prepare before loss of queue access", prepared.prepare("6.12", false, null), null);
        if (abort.cache.setExecutable(false, false)) {
            try {
                if (!abort.cache.canExecute()) {
                    prepared.abortPrepared();
                    eq("unknown queue retains pending state", prepared.pending(), true);
                } else System.out.println("SKIP queue lookup denial (privileged host)");
            } finally {
                abort.cache.setExecutable(true);
            }
        } else System.out.println("SKIP queue lookup denial (chmod unavailable)");
    }

    static void tidy() throws Exception {
        section = "housekeeping: running 6.12, restore zip missing";
        Fx fx = new Fx(true);
        KernelModel m = fx.model(R612, "b");
        List<String> did = m.housekeeping();
        eq("renewed", did.contains("renewed kernel-5.4-restore.zip"), true);
        eq("restore fresh", m.restoreFresh(), true);

        section = "housekeeping: running 6.12, stale restore zip";
        write(fx.restore(), "older build");
        m.housekeeping();
        eq("restore fresh", m.restoreFresh(), true);

        section = "housekeeping: after the switch, the 6.12 copy and parts go";
        write(new File(fx.ota, "kernel-6.12.zip"), "copy");
        write(new File(fx.ota, "kernel-6.12.zip.part"), "part");
        write(new File(fx.ota, "update.zip"), "the OTA updater's");
        write(fx.staged("6.12"), "staged");
        write(new File(fx.cache, "k4-kernel-5.4.zip.part"), "part");
        write(new File(fx.cache, KernelModel.ORS_STAGE), "half a scr");
        write(fx.ors(), "");
        write(new File(fx.cache, "last_log"), "TWRP's");
        m.housekeeping();
        eq("files", Arrays.toString(sortedNames(fx.ota)), "[kernel-5.4-restore.zip, update.zip]");
        eq("/cache/recovery: keep unowned empty recovery job", Arrays.toString(sortedNames(fx.cache)), "[last_log, openrecoveryscript]");
        write(fx.ors(), "install /data/ota_package/update.zip\n");
        m.housekeeping();
        eq("a script with content is not ours to remove (the updater's)", fx.ors().isFile(), true);
        fx.ors().delete();

        section = "housekeeping: running 5.4, a stale restore zip goes, a fresh one stays";
        KernelModel d = fx.model(R54, "b");
        d.housekeeping();
        eq("fresh kept", fx.restore().isFile(), true);
        write(fx.restore(), "older build");
        d.housekeeping();
        eq("stale removed", fx.restore().exists(), false);

        section = "housekeeping: nothing while a switch is pending";
        fx.model(R54, "b9").prepare("6.12", false, null);
        write(fx.restore(), "older build");
        eq("did nothing", fx.model(R54, "b9").housekeeping().size(), 0);
        eq("staged 6.12 kept", fx.staged("6.12").isFile(), true);
        eq("script kept", fx.ors().isFile(), true);
    }

    /** What twrp/keep-kernel.sh (run by the ROM zip in TWRP) leaves in the state file, and what Settings makes of it. */
    static void keeping() throws Exception {
        section = "ROM update: the selected kernel was kept";
        Fx fx = new Fx(true);
        File state = new File(fx.ota, KernelModel.STATE);
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=kept\nkeepRom=9.3.170-abc\n");
        KernelModel m = fx.model(R612, "b1");
        eq("quiet", m.status().kind, KernelModel.NONE);
        eq("log line", m.keepStatus(), "ROM update 9.3.170-abc: 6.12 kept");
        eq("selected stays", m.readState().get("selected"), "6.12");

        section = "ROM update: it could not be kept (the default kernel runs)";
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=failed\nkeepWhy=installer\nkeepRom=9.3.170-abc\n");
        m = fx.model(R54, "b2");
        KernelModel.Status st = m.status();
        eq("not kept", st.kind, KernelModel.NOT_KEPT);
        eq("id", st.id, "6.12");
        eq("why", st.why, "installer");
        eq("rom", st.rom, "9.3.170-abc");
        eq("log line", m.keepStatus(), "ROM update 9.3.170-abc: 6.12 failed (installer)");
        eq("shown until acknowledged", m.status().kind, KernelModel.NOT_KEPT);
        eq("the wish stays until then (the next update tries again)", m.readState().get("selected"), "6.12");
        m.acknowledge();
        eq("acknowledged", m.status().kind, KernelModel.NONE);
        eq("selected follows", m.readState().get("selected"), "5.4");
        eq("keep lines gone", m.readState().containsKey("keep") || m.readState().containsKey("keepResult")
                || m.readState().containsKey("keepWhy") || m.readState().containsKey("keepRom"), false);
        eq("log line gone", m.keepStatus(), "");

        section = "ROM update: the new build does not ship the selected kernel";
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=failed\nkeepWhy=unavailable\nkeepRom=9.4.0\n");
        st = fx.model(R54, "b3").status();
        eq("not kept", st.kind, KernelModel.NOT_KEPT);
        eq("why", st.why, KernelModel.WHY_UNAVAILABLE);

        section = "ROM update: the install never finished (keepResult=running left over): not kept, interrupted";
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=running\nkeepRom=9.3.170\n");
        m = fx.model(R54, "b4");
        st = m.status();
        eq("not kept", st.kind, KernelModel.NOT_KEPT);
        eq("id", st.id, "6.12");
        eq("why", st.why, KernelModel.WHY_INTERRUPTED);
        eq("why, as shown", st.why, "interrupted");
        eq("rom", st.rom, "9.3.170");
        eq("log line", m.keepStatus(), "ROM update 9.3.170: 6.12 failed (interrupted)");
        eq("the wish stays (the next update tries again)", m.readState().get("selected"), "6.12");
        m.acknowledge();
        eq("acknowledged", m.status().kind, KernelModel.NONE);
        eq("running line gone", m.readState().containsKey("keepResult"), false);
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=running\nkeepWhy=space\nkeepRom=9.3.170\n");
        eq("a stale keepWhy does not explain a running line", fx.model(R54, "b4").status().why, "interrupted");
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=running\nkeepRom=9.3.170\n");
        eq("running, yet the kernel runs (the images were written before it died): quiet",
                fx.model(R612, "b4").status().kind, KernelModel.NONE);
        write(state, "selected=6.12\nkeep=7.0\nkeepResult=running\n");
        eq("running, about another kernel", fx.model(R54, "b4").status().kind, KernelModel.REVERTED);
        write(state, "pending=6.12\nboot=b0\nselected=5.4\nkeep=6.12\nkeepResult=running\nkeepRom=9.3.170\n");
        eq("running during a pending switch: the switch failed", fx.model(R54, "b4").status().kind, KernelModel.FAILED);

        section = "ROM update: the script rewrites its lines in place";
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=running\nkeepResult=kept\nkeepRom=9.3.170\n");
        eq("later lines win over running", fx.model(R54, "b4").status().kind, KernelModel.REVERTED);
        write(state, "selected=6.12\nkeepResult=failed\nkeepResult=kept\nkeep=6.12\n");
        eq("later lines win", fx.model(R54, "b4").status().kind, KernelModel.REVERTED);

        section = "ROM update: keep lines that do not explain what runs";
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=kept\nkeepRom=9.3.170\n");
        eq("kept, yet the default runs (flashed back in TWRP)", fx.model(R54, "b5").status().kind, KernelModel.REVERTED);
        write(state, "selected=6.12\nkeep=7.0\nkeepResult=failed\nkeepWhy=installer\n");
        eq("about another kernel", fx.model(R54, "b5").status().kind, KernelModel.REVERTED);
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=failed\nkeepWhy=installer\n");
        eq("failed, yet it runs (installed again since)", fx.model(R612, "b5").status().kind, KernelModel.NONE);
        write(state, "selected=5.4\nkeep=6.12\nkeepResult=failed\n");
        eq("default selected", fx.model(R54, "b5").status().kind, KernelModel.NONE);
        write(state, "selected=6.12\n");
        eq("no keep lines (a ROM zip without the step)", fx.model(R54, "b5").status().kind, KernelModel.REVERTED);

        section = "ROM update during a pending switch (the ROM zip ran before the first boot of the new kernel)";
        Fx p = new Fx(true);
        File pstate = new File(p.ota, KernelModel.STATE);
        p.model(R54, "boot1").prepare("6.12", false, null);
        write(pstate, String.join("\n", Files.readAllLines(pstate.toPath())) + "\nkeep=6.12\nkeepResult=kept\nkeepRom=9.3.170\n");
        KernelModel after = p.model(R612, "boot2");
        eq("kept: done", after.status().kind, KernelModel.DONE);
        eq("selected", after.readState().get("selected"), "6.12");
        Fx q = new Fx(true);
        File qstate = new File(q.ota, KernelModel.STATE);
        q.model(R54, "boot1").prepare("6.12", false, null);
        write(qstate, String.join("\n", Files.readAllLines(qstate.toPath()))
                + "\nkeep=6.12\nkeepResult=failed\nkeepWhy=space\nkeepRom=9.3.170\n");
        KernelModel qa = q.model(R54, "boot2");
        eq("not kept: the switch failed", qa.status().kind, KernelModel.FAILED);
        eq("selected = what runs", qa.readState().get("selected"), "5.4");
        qa.acknowledge();
        eq("then quiet", qa.status().kind, KernelModel.NONE);

        section = "a new switch forgets what the last ROM update did";
        write(state, "selected=6.12\nkeep=6.12\nkeepResult=failed\nkeepWhy=installer\nkeepRom=9.3.170\n");
        KernelModel again = fx.model(R54, "b6");
        eq("prepare", again.prepare("6.12", false, null), null);
        eq("keep lines gone", again.keepStatus(), "");
        eq("pending", again.readState().get("pending"), "6.12");
    }

    static final long MB = 1L << 20;

    /** Free space is checked before anything is written; where the install zip goes; what the error names. */
    static void battery() throws Exception {
        section = "battery: under the updater's rule nothing is written";
        Fx fx = new Fx(true);
        fx.powerChecks = 0;
        KernelModel m = fx.model(R54, "boot1");
        eq("refused", m.prepare("6.12", false, null), KernelModel.ERR_BATTERY);
        eq("no script", fx.ors().exists(), false);
        eq("nothing staged", fx.staged("6.12").exists(), false);
        eq("no restore zip", fx.restore().exists(), false);
        eq("nothing pending", m.readState().get("pending"), null);

        section = "battery: fell below the rule while the zips were copied";
        fx = new Fx(true);
        fx.powerChecks = 1;
        m = fx.model(R54, "boot1");
        eq("refused", m.prepare("6.12", false, null), KernelModel.ERR_BATTERY);
        eq("no script", fx.ors().exists(), false);
        eq("staged zip removed", fx.staged("6.12").exists(), false);
        eq("nothing pending", m.readState().get("pending"), null);

        section = "battery: the reinstall of the running kernel and the way back are gated too";
        fx = new Fx(true);
        fx.powerChecks = 0;
        eq("reinstall", fx.model(R54, "boot1").prepare("5.4", false, null), KernelModel.ERR_BATTERY);
    }

    static void space() throws Exception {
        section = "space: plan (6.12 from 5.4, no lock screen credential)";
        Fx fx = new Fx(true);
        File cacheRoot = fx.cache.getParentFile();
        KernelModel m = fx.model(R54, "b1");
        KernelModel.Entry e = m.choice("6.12");
        eq("entry knows its backup directory", e.backups, "a52s-k612-backup");
        KernelModel.Plan p = m.plan(e, false);
        eq("zip in /cache", p.zipInCache, true);
        eq("zip", p.zip, fx.staged("6.12"));
        eq("/cache need: script reserve + zip", p.cacheNeed, KernelModel.SCRIPT_RESERVE + fx.size612);
        eq("/data need: restore zip + reserve", p.dataNeed, fx.size54 + KernelModel.DATA_RESERVE);
        eq("fits", p.shortOf, null);

        section = "space: lock screen credential, the package backs up to /cache";
        p = m.plan(e, true);
        eq("/cache need adds the backup reserve", p.cacheNeed,
                KernelModel.SCRIPT_RESERVE + KernelModel.BACKUP_RESERVE + fx.size612);
        fx.free.put(fx.cache, KernelModel.SCRIPT_RESERVE + KernelModel.BACKUP_RESERVE + fx.size612 - 1);
        p = m.plan(e, true);
        eq("one byte short for the zip: it goes to /data", p.zipInCache, false);
        eq("zip", p.zip, new File(fx.ota, "kernel-6.12.zip"));
        eq("/cache need without the zip", p.cacheNeed, KernelModel.SCRIPT_RESERVE + KernelModel.BACKUP_RESERVE);
        eq("/data need with the zip", p.dataNeed, fx.size54 + fx.size612 + KernelModel.DATA_RESERVE);
        eq("fits", p.shortOf, null);
        fx.free.put(fx.cache, 12 * MB);  // the phone of the report: /cache 98 % full
        p = m.plan(e, true);
        eq("no room for the backup: refused", p.shortOf.where, "/cache");
        eq("free", p.shortOf.freeMb(), 12L);
        eq("need", p.shortOf.needMb(), 81L);
        eq("without a credential the backup goes to internal storage: fine", m.plan(e, false).shortOf, null);
        eq("5.4 has no backups: fine with a credential too", m.plan(m.choice("5.4"), true).shortOf, null);

        section = "space: old backups still occupy cache until the installer verifies a replacement";
        new File(cacheRoot, "a52s-k612-backup/20261101-100000").mkdirs();
        p = m.plan(e, true);
        eq("12 MB free cannot cover another backup", p.shortOf != null, true);
        eq("still reserves for backup", p.cacheNeed, KernelModel.SCRIPT_RESERVE + KernelModel.BACKUP_RESERVE);
        KernelModel current = fx.model(R612, "b1");
        eq("unmarked kernel still needs backup", current.plan(e, true).shortOf != null, true);
        fx.props.put("ro.boot.a52sxq.k612vb", "1");
        eq("known 6.12 reinstall takes no extra backup", current.plan(e, true).shortOf, null);
        fx.props.remove("ro.boot.a52sxq.k612vb");
        eq("unlocked can still stage zip in cache", m.plan(e, false).zipInCache, true);
        fx.free.put(fx.cache, KernelModel.SCRIPT_RESERVE + KernelModel.BACKUP_RESERVE + fx.size612 - 1);
        eq("zip to /data when it does not fit", m.plan(e, true).zipInCache, false);
        fx.free.put(fx.cache, KernelModel.SCRIPT_RESERVE - 1);
        p = m.plan(e, true);
        eq("not even the script fits", p.shortOf.where, "/cache");
        eq("need", p.shortOf.need, KernelModel.SCRIPT_RESERVE + KernelModel.BACKUP_RESERVE);

        section = "space: prepare refuses before writing anything";
        eq("prepare", m.prepare("6.12", true, null), KernelModel.ERR_SPACE);
        eq("says where", m.lastShort().where, "/cache");
        eq("free MB", m.lastShort().freeMb(), 0L);
        eq("need MB", m.lastShort().needMb(), 81L);
        eq("no plan", m.lastPlan(), null);
        eq("/cache/recovery untouched (no script, no 0-byte script)", Arrays.toString(sortedNames(fx.cache)), "[]");
        eq("/data/ota_package untouched", Arrays.toString(sortedNames(fx.ota)), "[]");
        eq("nothing pending", m.pending(), false);

        section = "space: /data short";
        fx.free.remove(fx.cache);
        fx.free.put(fx.ota, fx.size54 + KernelModel.DATA_RESERVE - 1);
        eq("prepare", m.prepare("6.12", false, null), KernelModel.ERR_SPACE);
        eq("says where", m.lastShort().where, "/data");
        eq("need", m.lastShort().need, fx.size54 + KernelModel.DATA_RESERVE);
        eq("/cache/recovery untouched", Arrays.toString(sortedNames(fx.cache)), "[]");
        eq("/data/ota_package untouched", Arrays.toString(sortedNames(fx.ota)), "[]");
        fx.free.put(fx.ota, fx.size54 + KernelModel.DATA_RESERVE);
        eq("exactly enough", m.prepare("6.12", false, null), null);
        eq("a later success forgets the shortage", m.lastShort(), null);
        m.abortPrepared();
        fx.free.put(fx.ota, 0L);
        eq("a fresh restore zip and a zip in /cache need nothing from /data", m.prepare("6.12", false, null), null);
        m.abortPrepared();

        section = "space: zip staged in /data when /cache is short (as before this change)";
        fx.free.put(fx.ota, 1L << 40);
        fx.free.put(fx.cache, KernelModel.SCRIPT_RESERVE + KernelModel.BACKUP_RESERVE + 3);
        eq("prepare", m.prepare("6.12", true, null), null);
        eq("zip in /data", new File(fx.ota, "kernel-6.12.zip").isFile(), true);
        eq("script installs it from there", fx.orsText(),
                KernelModel.ors(new File(fx.ota, "kernel-6.12.zip"), "a52s-k612-backup"));
        eq("/cache/recovery holds only the script", Arrays.toString(sortedNames(fx.cache)), "[openrecoveryscript]");
        m.abortPrepared();
        fx.free.put(fx.cache, KernelModel.SCRIPT_RESERVE + 3);
        eq("5.4 from /data: the restore zip itself", m.plan(m.choice("5.4"), true).zip, fx.restore());

        section = "space: the script cannot be written (the directory is gone): nothing staged stays, nothing pending";
        Fx g = new Fx(true);
        KernelModel gm = g.model(R54, "b1");
        // the staged zip is copied, then the script's temporary name is taken by a directory
        new File(g.cache, KernelModel.ORS_STAGE + "/x").mkdirs();
        eq("prepare", gm.prepare("6.12", false, null), KernelModel.ERR_IO);
        eq("no script", g.ors().exists(), false);
        eq("staged zip removed", g.staged("6.12").exists(), false);
        eq("nothing pending", gm.pending(), false);
        g.free.put(g.cache, KernelModel.SCRIPT_RESERVE + g.size612);  // enough for the plan ...
        KernelModel gm2 = new KernelModel(g.manifest, g.ota, R54, "b1", new KernelModel.Env() {
            int calls;

            @Override
            public int moduleCheck(File netdObject) {
                return 2;
            }

            @Override
            public String prop(String key) {
                return "";
            }

            @Override
            public long tetheringVersion() {
                return g.tethering;
            }

            @Override
            public boolean installPowerOk() {
                return true;
            }

            @Override
            public long usableSpace(File dir) {
                // ... and full by the time the script is written
                return dir.equals(g.cache) && calls++ > 0 ? 0 : 1L << 40;
            }
        }, g.known, g.cache);
        eq("prepare: /cache filled up meanwhile", gm2.prepare("6.12", false, null), KernelModel.ERR_SPACE);
        eq("says where", gm2.lastShort().where, "/cache");
        eq("free MB", gm2.lastShort().freeMb(), 0L);
        eq("no 0-byte script", g.ors().exists(), false);
        eq("staged zip removed", g.staged("6.12").exists(), false);

        section = "space: a bad backups name in the manifest is ignored";
        List<KernelModel.Entry> l = KernelModel.parse(Arrays.asList("[x]", "backups=../x", "[y]", "backups=.hidden",
                "[z]", "backups=a b", "[w]", "backups=ok-1.2"));
        eq("..", l.get(0).backups, "");
        eq("hidden", l.get(1).backups, "");
        eq("blank", l.get(2).backups, "");
        eq("plain", l.get(3).backups, "ok-1.2");
    }

    /** What Settings says and asks of recovery on a phone with a lock screen credential. */
    static void lock() {
        section = "lock screen credential";
        eq("note of a kernel: its string", KernelModel.notesString("6.12-susfs"), "sec_ext_kernel_notes_6_12_susfs");
        eq("note of 5.4: its string", KernelModel.notesString("5.4"), "sec_ext_kernel_notes_5_4");
        eq("no credential: nothing to say", KernelModel.lockNotice(false), false);
        // TWRP skips its decrypt page for the recovery argument below: proven on a phone, nothing to warn about
        eq("credential: nothing to say either (the switch is unattended)", KernelModel.lockNotice(true), false);
        eq("proven", KernelModel.UNATTENDED_WITH_LOCK_PROVEN, true);
        File zip = new File("/cache/recovery/k4-kernel-5.4.zip");
        for (boolean secure : new boolean[] {false, true}) {
            String who = secure ? "locked: " : "no credential: ";
            // TWRP 3.7.1 startupArgs: an argument containing "--update_package" becomes "install <value>"; "@" skips
            // the decrypt page. K4 recovery: getopt_long, a unique prefix is the option, the last one wins.
            List<String> twrp = new java.util.ArrayList<>();
            String k4 = null;
            for (String a : KernelModel.recoveryArguments(zip, secure).split("\n")) {
                int eq = a.indexOf('=');
                if (a.contains("--update_package")) twrp.add(a.substring(eq + 1));
                if ("--update_package".startsWith(a.substring(0, eq))) k4 = a.substring(eq + 1);
            }
            eq(who + "TWRP installs nothing from the arguments (the script installs, once)", twrp, secure
                    ? Arrays.asList("@/cache/recovery/k4-kernel-switch") : Arrays.asList());
            eq(who + "K4 recovery installs the staged zip", k4, zip.getPath());
        }
    }

    /** A command file another writer queued is not overridden. */
    static void queuedCommand() throws Exception {
        section = "both recoveries: a queued command file";
        Fx fx = new Fx(true);
        File command = new File(fx.cache, "command");
        write(command, "--wipe_cache\n");
        eq("blocks a switch", fx.model(R54, "bootA").prepare("6.12", false, null), KernelModel.ERR_QUEUED);
        eq("untouched", command.isFile(), true);
        eq("no script beside it", fx.ors().exists(), false);
    }

    static void marker() throws Exception {
        section = "running: the 6.x boot marker (ro.boot.a52sxq.k612vb=1)";
        Fx fx = new Fx(false);
        eq("no marker, unknown release", fx.model("6.18.0-x", "b").running(), null);
        fx.props.put("ro.boot.a52sxq.k612vb", "1");
        eq("marker, unknown release", fx.model("6.18.0-x", "b").runningId(), "6.12");
        eq("release wins over the marker", fx.model(R54, "b").runningId(), "5.4");
        fx.props.put("ro.boot.a52sxq.k612vb", "0");
        eq("other value", fx.model("6.18.0-x", "b").running(), null);
        // root hiding (SUSFS set_uname) replaced the release: the boot markers still tell
        String spoof = "5.4.302--8-g46918896-ab23588680";
        Fx sp = new Fx(false);
        eq("spoofed release, no marker: not built in", sp.model(spoof, "b").running(), null);
        sp.props.put("ro.boot.a52sxq.k54", "1");
        eq("spoofed release, ROM 5.4 marker: 5.4", sp.model(spoof, "b").runningId(), "5.4");
        eq("real release, ROM 5.4 marker: 5.4", sp.model(R54, "b").runningId(), "5.4");
        eq("ROM 5.4 marker under another kernel line (a zip that kept vendor_boot): not 5.4",
                sp.model("6.18.0-x", "b").running(), null);
        List<KernelModel.Entry> l = KernelModel.parse(Arrays.asList("[x]", "marker=persist.sys.x=1", "[y]", "marker=ro.boot.y="));
        eq("non ro.boot marker ignored", l.get(0).markerKey, null);
        eq("empty value ignored", l.get(1).markerKey, null);
    }

    /** 6.12 and 6.12-susfs: one release (uname -r), told apart by ro.boot.a52sxq.susfs=1 only. */
    static final String NONE = "none-marker";
    static void sameRelease() throws Exception {
        for (int listed = 0; listed <= 1; listed++) {
            for (int first = 0; first <= 1; first++) {
                section = "same release: which one runs (6.12-susfs " + (listed == 1 ? "enabled" : "disabled")
                        + (first == 1 ? ", listed first)" : ")");
                Fx fx = new Fx(true).susfs(listed == 1, first == 1);
                // {k612vb, susfs} as the boot set them -> the running kernel
                String[][] matrix = {
                        {"1", "1", "6.12-susfs"}, {"1", "", "6.12"}, {"1", "0", "6.12"},
                        {"", "1", "6.12-susfs"}, {"", "", NONE}, {"", "0", "6.12"}, {"0", "1", "6.12-susfs"},
                };
                // no marker at all: the preferred kernel (6.12 + SUSFS) when it is listed (owner 2026-12-19)
                final String noneId = listed == 1 ? "6.12-susfs" : "6.12";
                for (String[] c : matrix) {
                    if (c[2] == NONE) c = new String[] {c[0], c[1], noneId};
                    fx.props.clear();
                    if (!c[0].isEmpty()) fx.props.put(K612VB, c[0]);
                    if (!c[1].isEmpty()) fx.props.put(SUSFS, c[1]);
                    String what = "k612vb=<" + c[0] + "> susfs=<" + c[1] + ">";
                    // whatever Settings has selected or pending: the running kernel is read from the boot alone
                    for (String sel : new String[] {"", "5.4", "6.12", "6.12-susfs"}) {
                        fx.state(sel.isEmpty() ? "" : "selected=" + sel + "\n");
                        eq(what + ", selected=<" + sel + ">", fx.model(R612, "b").runningId(), c[2]);
                    }
                    fx.state("");
                }
                fx.props.clear();
                fx.props.put(K612VB, "1");
                eq("release no pattern matches, 6.x marker only", fx.model("6.18.0-x", "b").runningId(), "6.12");
                fx.props.put(SUSFS, "1");
                eq("release no pattern matches, both markers", fx.model("6.18.0-x", "b").runningId(), "6.12-susfs");
                eq("the default's release wins over any marker", fx.model(R54, "b").runningId(), "5.4");
                fx.props.remove(K612VB);
                eq("release no pattern matches, SUSFS marker only", fx.model("6.18.0-x", "b").runningId(), "6.12-susfs");
                fx.props.clear();
                eq("release no pattern matches, no marker: not built in", fx.model("6.18.0-x", "b").running(), null);
            }
        }

        section = "same release: what Settings offers";
        Fx off = new Fx(true).susfs(false, false);
        KernelModel m = off.model(R54, "b");
        eq("disabled: listed", ids(m.all()), "5.4 6.12 6.12-susfs");
        eq("disabled: not offered", ids(m.choices()), "5.4 6.12");
        eq("disabled: no choice", m.choice("6.12-susfs"), null);
        eq("disabled: cannot be switched to", m.prepare("6.12-susfs", false, null), KernelModel.ERR_UNKNOWN);
        eq("disabled: nothing written", off.ota.list().length + off.cache.list().length, 0);
        off.props.put(K612VB, "1");
        off.props.put(SUSFS, "1");
        eq("disabled, flashed by hand: recognised, with its label", off.model(R612, "b").running().label, "6.12 + SUSFS (experimental)");
        eq("disabled, flashed by hand: back to 6.12 is a switch, not a reinstall",
                off.model(R612, "b").choice("6.12").id.equals(off.model(R612, "b").runningId()), false);
        Fx fx = new Fx(true).susfs(true, false);
        m = fx.model(R54, "b");
        eq("enabled: three kernels, manifest order", ids(m.choices()), "5.4 6.12 6.12-susfs");
        KernelModel.Entry sus = m.choice("6.12-susfs");
        eq("label", sus.label, "6.12 + SUSFS (experimental)");
        eq("notes (the confirm dialog)", sus.notes, NOTES_SUSFS);
        eq("experimental", sus.experimental, true);
        eq("marker", sus.markerKey + "=" + sus.markerValue, "ro.boot.a52sxq.susfs=1");
        eq("no marker_absent", sus.absentKey, null);
        eq("6.12 marker_absent", m.entry("6.12").absentKey + "=" + m.entry("6.12").absentValue, "ro.boot.a52sxq.susfs=1");
        eq("6.12 marker", m.entry("6.12").markerKey + "=" + m.entry("6.12").markerValue, "ro.boot.a52sxq.k612vb=1");
        eq("6.12 notes are its own", m.choice("6.12").notes, "Root: KernelSU Next = x");
        eq("backups", sus.backups, "a52s-k612-backup");
        List<KernelModel.Entry> l = KernelModel.parse(Arrays.asList("[x]", "marker_absent=persist.sys.x=1", "[y]", "marker_absent=ro.boot.y="));
        eq("non ro.boot marker_absent ignored", l.get(0).absentKey, null);
        eq("empty marker_absent value ignored", l.get(1).absentKey, null);

        section = "same release: 6.12 -> 6.12-susfs directly";
        fx.props.put(K612VB, "1");
        fx.state("selected=6.12\n");
        m = fx.model(R612, "boot1");
        eq("on 6.12", m.runningId(), "6.12");
        eq("not blocked by the Tethering guard", m.tetheringBlock(m.choice("6.12-susfs")), null);
        eq("prepare", m.prepare("6.12-susfs", true, null), null);
        eq("staged under its id in /cache/recovery", KernelModel.sha256(fx.staged("6.12-susfs"), null), fx.shaSus);
        eq("it is not the 6.12 package", fx.shaSus.equals(fx.sha612), false);
        eq("nothing staged for 6.12", fx.staged("6.12").exists(), false);
        eq("the way back is there", KernelModel.sha256(fx.restore(), null), fx.sha54);
        eq("script", fx.orsText(), KernelModel.ors(fx.staged("6.12-susfs"), "a52s-k612-backup"));
        eq("script installs that zip", fx.orsText().contains("install " + fx.staged("6.12-susfs").getAbsolutePath() + "\n"), true);
        eq("pending", m.readState().get("pending"), "6.12-susfs");
        eq("same boot: no banner", m.status().kind, KernelModel.NONE);
        String pendingState = fx.stateText();
        // next boot, the SUSFS kernel runs: same release as before, the marker says so
        fx.props.put(SUSFS, "1");
        KernelModel next = fx.model(R612, "boot2");
        KernelModel.Status st = next.status();
        eq("installed: DONE", st.kind, KernelModel.DONE);
        eq("installed: id", st.id, "6.12-susfs");
        eq("installed: selected", next.readState().get("selected"), "6.12-susfs");
        eq("installed: no longer pending", next.pending(), false);
        next.acknowledge();
        eq("acknowledged", next.status().kind, KernelModel.NONE);
        eq("acknowledged: selected stays", next.readState().get("selected"), "6.12-susfs");
        // next boot, the plain 6.12 still runs (the install did not happen): same release, no marker -> FAILED
        fx.state(pendingState);
        fx.props.remove(SUSFS);
        next = fx.model(R612, "boot2");
        st = next.status();
        eq("not installed (same release still running): FAILED", st.kind, KernelModel.FAILED);
        eq("not installed: id", st.id, "6.12-susfs");
        eq("not installed: selected follows what runs", next.readState().get("selected"), "6.12");

        section = "same release: 6.12-susfs -> 6.12 directly";
        fx = new Fx(true).susfs(true, false);
        fx.props.put(K612VB, "1");
        fx.props.put(SUSFS, "1");
        fx.state("selected=6.12-susfs\n");
        m = fx.model(R612, "boot1");
        eq("reinstall is told from a switch", m.runningId(), "6.12-susfs");
        eq("prepare", m.prepare("6.12", false, null), null);
        eq("staged", KernelModel.sha256(fx.staged("6.12"), null), fx.sha612);
        eq("nothing staged for 6.12-susfs", fx.staged("6.12-susfs").exists(), false);
        pendingState = fx.stateText();
        next = fx.model(R612, "boot2");  // the marker is still set: the SUSFS kernel still runs
        st = next.status();
        eq("still the SUSFS kernel: FAILED", st.kind, KernelModel.FAILED);
        eq("still the SUSFS kernel: id", st.id, "6.12");
        eq("still the SUSFS kernel: selected", next.readState().get("selected"), "6.12-susfs");
        fx.state(pendingState);
        fx.props.remove(SUSFS);
        next = fx.model(R612, "boot2");
        st = next.status();
        eq("the plain 6.12 runs: DONE", st.kind, KernelModel.DONE);
        eq("the plain 6.12 runs: id", st.id, "6.12");
        eq("the plain 6.12 runs: selected", next.readState().get("selected"), "6.12");

        section = "same release: 5.4 <-> 6.12-susfs";
        fx = new Fx(true).susfs(true, false);
        m = fx.model(R54, "boot1");
        eq("copies: the restore zip and the package", m.plan(m.choice("6.12-susfs"), false).copies.size(), 2);
        eq("prepare", m.prepare("6.12-susfs", false, null), null);
        fx.props.put(K612VB, "1");
        fx.props.put(SUSFS, "1");
        next = fx.model(R612, "boot2");
        eq("DONE", next.status().kind, KernelModel.DONE);
        eq("selected", next.readState().get("selected"), "6.12-susfs");
        next.acknowledge();
        // A boot result by itself cannot consume the published recovery job.
        next.housekeeping();
        eq("still queued after status", fx.staged("6.12-susfs").isFile(), true);
        write(fx.ors(), ""); // recovery consumed the job
        // while it runs the way back is kept fresh, its own copies go (ids with "-" in every file name)
        write(fx.restore(), "older build");
        write(new File(fx.ota, "kernel-6.12-susfs.zip"), "copy");
        write(new File(fx.ota, "kernel-6.12-susfs.zip.part"), "part");
        write(new File(fx.ota, "kernel-6.12.zip"), "copy");
        write(new File(fx.cache, "k4-kernel-6.12-susfs.zip.part"), "part");
        write(new File(fx.ota, "update.zip"), "the OTA updater's");
        List<String> did = next.housekeeping();
        eq("housekeeping: restore zip renewed while 6.12-susfs runs", did.contains("renewed kernel-5.4-restore.zip"), true);
        eq("housekeeping: restore fresh", next.restoreFresh(), true);
        eq("housekeeping: /data/ota_package", Arrays.toString(sortedNames(fx.ota)),
                "[kernel-5.4-restore.zip, kernel-switch.state, update.zip]");
        eq("housekeeping: /cache/recovery (the staged zip and the script of the finished switch go)",
                Arrays.toString(sortedNames(fx.cache)), "[openrecoveryscript]");
        // back to 5.4: the Tethering guard holds for this kernel as for 6.12
        KernelModel.Entry d = next.choice("5.4");
        eq("known train: not blocked", next.tetheringBlock(d), null);
        fx.tethering = 374000000L;
        next = fx.model(R612, "boot2");
        eq("unknown train blocks the way back to 5.4", next.tetheringBlock(d), "374000000");
        fx.moduleCheck = 0; // a Google update no list has, whose objects work on 5.4
        eq("unlisted compatible module: not blocked", next.tetheringBlock(d), null);
        eq("checked against the object the loader picks", fx.checked.getName(), "a52_netd.o");
        fx.moduleCheck = 1;
        eq("unlisted incompatible module: blocked", next.tetheringBlock(d), "374000000");
        eq("proven: nothing to accept", next.moduleFails(), true);
        next.acceptTethering("374000000");
        eq("accepted earlier, still refused", next.prepare("5.4", false, null), KernelModel.ERR_TETHERING);
        next.acceptTethering(null);
        fx.moduleCheck = 2;
        eq("cannot tell: warned", next.tetheringBlock(d), "374000000");
        eq("cannot tell: may be accepted", next.moduleFails(), false);
        eq("prepare refuses", next.prepare("5.4", false, null), KernelModel.ERR_TETHERING);
        // owner 2026-12-19: a warning, not a block: after "Switch anyway" for this exact version the switch goes on
        next.acceptTethering("373999999");
        eq("accepting another version does not unblock", next.prepare("5.4", false, null), KernelModel.ERR_TETHERING);
        next.acceptTethering("374000000");
        String anyway = next.prepare("5.4", false, null);
        eq("switch anyway: no Tethering refusal", KernelModel.ERR_TETHERING.equals(anyway), false);
        next.abortPrepared();
        eq("going on to 6.12 is not blocked", next.tetheringBlock(next.choice("6.12")), null);
        for (int mask=1; mask<=3; mask++) {
            Fx conflict = new Fx(true).susfs(true, false);
            if ((mask & 1)!=0) conflict.props.put(K612VB,"1");
            if ((mask & 2)!=0) conflict.props.put(SUSFS,"1");
            conflict.tethering=374242000L;
            KernelModel cm = conflict.model(R54,"same-uname");
            eq("conflicting markers "+mask,cm.tetheringBlock(cm.choice("5.4")),"374242000");
            eq("conflict refused "+mask,cm.prepare("5.4",false,null),KernelModel.ERR_TETHERING);
            eq("no queue "+mask,conflict.ors().exists(),false);
            conflict.tethering=372038420L;
            eq("listed train "+mask,cm.tetheringBlock(cm.choice("5.4")),null);
        }
        for (String release : new String[]{"5.4.302--2-g89102094-ab40235905", "5.4.302--8-g46918896-ab23588680"}) {
            Fx mixed = new Fx(true).susfs(true, false);
            mixed.props.put(K612VB, "1");
            mixed.props.put(SUSFS, "1");
            mixed.tethering = 374000000L;
            KernelModel active = mixed.model(release, "mixed");
            eq("6.12 identity with changed release", active.runningId(), "6.12-susfs");
            eq("unknown train guarded with changed release", active.tetheringBlock(active.choice("5.4")), "374000000");
            eq("unsafe switch refused", active.prepare("5.4", false, null), KernelModel.ERR_TETHERING);
            eq("no queued install", mixed.ors().exists(), false);
            mixed.tethering = 372038420L;
            eq("known train permitted", mixed.model(release, "mixed").tetheringBlock(active.choice("5.4")), null);
        }
        fx.tethering = 372038420L;
        next = fx.model(R612, "boot2");
        fx.ors().delete();
        eq("prepare 5.4", next.prepare("5.4", false, null), null);
        eq("5.4 staged", KernelModel.sha256(fx.staged("5.4"), null), fx.sha54);
        fx.props.clear();
        next = fx.model(R54, "boot3");
        eq("back on 5.4: DONE", next.status().kind, KernelModel.DONE);
        eq("back on 5.4: selected", next.readState().get("selected"), "5.4");

        section = "same release: 6.12-susfs selected, the default runs";
        fx = new Fx(true).susfs(true, false);
        fx.state("selected=6.12-susfs\n");
        st = fx.model(R54, "b").status();
        eq("REVERTED", st.kind, KernelModel.REVERTED);
        eq("REVERTED: id", st.id, "6.12-susfs");
        fx.state("selected=6.12-susfs\nkeep=6.12-susfs\nkeepResult=failed\nkeepWhy=installer\nkeepRom=9.3.180\n");
        st = fx.model(R54, "b").status();
        eq("NOT_KEPT", st.kind, KernelModel.NOT_KEPT);
        eq("NOT_KEPT: id, why, rom", st.id + " " + st.why + " " + st.rom, "6.12-susfs installer 9.3.180");
        fx.state("selected=6.12-susfs\nkeep=6.12\nkeepResult=failed\nkeepWhy=installer\nkeepRom=9.3.180\n");
        eq("a keep record of the other 6.12 is not this one's", fx.model(R54, "b").status().kind, KernelModel.REVERTED);
        // selected 6.12-susfs, the plain 6.12 runs (flashed by hand): no banner about the default, the page shows 6.12
        fx.state("selected=6.12-susfs\n");
        fx.props.put(K612VB, "1");
        m = fx.model(R612, "b");
        eq("the other 6.12 runs: no default-kernel banner", m.status().kind, KernelModel.NONE);
        eq("the other 6.12 runs: shown as it is", m.runningId(), "6.12");

        section = "same release: /cache too full, the package goes to /data/ota_package under its id";
        fx = new Fx(true).susfs(true, false);
        fx.free.put(fx.cache, KernelModel.SCRIPT_RESERVE + 4);
        m = fx.model(R54, "b1");
        eq("prepare", m.prepare("6.12-susfs", false, null), null);
        eq("zip", m.lastPlan().zip, new File(fx.ota, "kernel-6.12-susfs.zip"));
        eq("content", KernelModel.sha256(new File(fx.ota, "kernel-6.12-susfs.zip"), null), fx.shaSus);
        eq("script", fx.orsText().contains("install " + new File(fx.ota, "kernel-6.12-susfs.zip").getAbsolutePath() + "\n"), true);
        m.abortPrepared();
        eq("aborted: not pending", m.pending(), false);
        eq("aborted: housekeeping removes the copy", m.housekeeping().contains("deleted kernel-6.12-susfs.zip"), true);
        fx.free.clear();
        eq("prepare again (staged in /cache)", m.prepare("6.12-susfs", false, null), null);
        m.abortPrepared();
        eq("aborted: nothing of ours left in /cache/recovery", Arrays.toString(sortedNames(fx.cache)), "[]");
    }

    static void tethering() throws Exception {
        section = "tethering: back to 5.4 from 6.12 needs a train this build knows";
        Fx fx = new Fx(true);
        KernelModel on612 = fx.model(R612, "b");
        KernelModel.Entry d = on612.choice("5.4");
        String rootfree = "5.4-rootfree";
        String alternate = "\n[5.4-rootfree]\nuname=5.*\nmarker=ro.boot.a52sxq.rootfree=1\n";
        write(fx.manifest, new String(java.nio.file.Files.readAllBytes(fx.manifest.toPath())) + alternate);
        fx.tethering = 374000000L;
        KernelModel model = fx.model(R612, "b");
        eq("alternate 5.4 needs a known train", model.tetheringBlock(model.entry(rootfree)), "374000000");
        eq("unmarked old 5.4 never reported as root-free", fx.model("5.4.250-old", "b").runningId(), "");
        fx.props.put("ro.boot.a52sxq.rootfree", "1");
        eq("matching positive identity", fx.model(R54, "b").runningId(), rootfree);
        eq("marker without a 5.4 kernel", fx.model("6.18.1", "b").runningId(), "");
        eq("root-free to ordinary 5.4", fx.model(R54, "b").tetheringBlock(d), null);
        fx.props.clear();
        fx.tethering = 373041100L;
        eq("factory train", on612.tetheringBlock(d), null);
        fx.tethering = 373041100L;
        eq("known train", fx.model(R612, "b").tetheringBlock(d), null);
        fx.tethering = 374000000L;
        KernelModel m = fx.model(R612, "b");
        eq("unknown train blocks", m.tetheringBlock(d), "374000000");
        eq("prepare refuses", m.prepare("5.4", false, null), KernelModel.ERR_TETHERING);
        fx.tethering = 373041100L;
        eq("keep the refusal version even after another lookup", m.tetheringBlock(d), null);
        eq("refusal version", m.lastBlockedVersion(), "374000000");
        fx.tethering = -1;
        eq("unreadable version refused", m.prepare("5.4", false, null), KernelModel.ERR_TETHERING);
        eq("unreadable version marker", m.lastBlockedVersion(), "?");
        eq("new request resets failure", m.prepare("invalid", false, null), KernelModel.ERR_UNKNOWN);
        eq("no stale version", m.lastBlockedVersion(), null);
        fx.tethering = 374000000L;
        eq("nothing pending", m.pending(), false);
        eq("nothing copied", new File(fx.ota, "kernel-5.4-restore.zip").exists(), false);
        eq("switching on to 6.12 is not blocked", m.tetheringBlock(m.choice("6.12")), null);
        eq("5.4 reinstall on 5.4 is not blocked", fx.model(R54, "b").tetheringBlock(d), null);
        eq("from a non-built-in kernel too", fx.model("6.1.0-other", "b").tetheringBlock(d), "374000000");
        eq("status line, unknown", fx.model(R54, "b").tetheringStatus(), "Tethering 374000000 is NOT in a52_netd.known");
        fx.tethering = 372038420L;
        eq("status line, known", fx.model(R54, "b").tetheringStatus(), "Tethering 372038420 is in a52_netd.known");
        fx.tethering = -1;
        eq("version unknown blocks", fx.model(R612, "b").tetheringBlock(d), "?");
        // A listed train is only safe if the 5.4 loader will actually find its verified object.
        File base = new File(fx.known.getParentFile(), "a52_netd.o");
        File newer = new File(fx.known.getParentFile(), "a52_netd.373041100.o");
        write(base, "factory");
        write(newer, "updated");
        String entries = "aa bb Tethering 373041100 (train)\naa bb Tethering 371021120 (factory)\n";
        write(fx.known, "loader 373041100 " + KernelModel.sha256(newer, null) + "\n"
                + "loader 371021120 " + KernelModel.sha256(base, null) + "\n" + entries);
        fx.tethering = 373041100L;
        if (model.tetheringBlock(d) != null) throw new AssertionError("verified update refused");
        Files.delete(newer.toPath());
        if (!KernelModel.ERR_TETHERING.equals(model.prepare("5.4", false, null)) || model.pending())
            throw new AssertionError("5.4 allowed with incompatible fallback");
        write(newer, "other");
        if (model.tetheringBlock(model.entry(rootfree)) == null) throw new AssertionError("wrong object");
        if (model.tetheringBlock(model.choice("6.12")) != null) throw new AssertionError("6.12 blocked");
        fx.tethering = 371021120L;
        if (model.tetheringBlock(d) != null) throw new AssertionError("verified default refused");
        write(fx.known, entries);
        if (model.tetheringBlock(d) == null) throw new AssertionError("missing loader checksums");
        Files.delete(fx.known.toPath());
        if (model.tetheringBlock(d) == null) throw new AssertionError("missing list");
        Files.delete(base.toPath());
        Files.delete(newer.toPath());
        eq("no list in this build: no gate, no block", fx.model(R612, "b").tetheringBlock(d), null);
        eq("line format", KernelModel.tetheringKnown(37304110L, Arrays.asList("x Tethering 373041100 (train)")), false);
    }

    static void script() throws Exception {
        section = "TWRP script (same lines as Ota.installAndReboot)";
        File zip = new File("/cache/recovery/k4-kernel-6.12.zip");
        eq("text", KernelModel.ors(zip, ""), "set tw_screen_timeout_secs 0\n"
                + "set tw_no_screen_timeout 1\n"
                + "cmd printf '\\001' | dd of=/dev/block/by-name/param bs=1 count=1 conv=notrunc\n"
                + "install /cache/recovery/k4-kernel-6.12.zip\n"
                + "reboot\n");
        String sharedScript = KernelModel.ors(zip, "a52s-k612-backup");
        String[] lines = sharedScript.split("\n");
        eq("only sharing added after install", lines.length, 6);
        eq("same script through install", Arrays.toString(Arrays.copyOf(lines, 4)),
                Arrays.toString(Arrays.copyOf(KernelModel.ors(zip, "").split("\n"), 4)));
        eq("post-install shares internal backups", lines[4].startsWith("cmd b=/data/media/0;"), true);
        eq("no removal in any command", sharedScript.contains("rm "), false);
        eq("reboot immediately after sharing", sharedScript.endsWith(lines[4] + "\nreboot\n"), true);
        File susfs = new File(zip.getParentFile(), "k4-kernel-6.12-susfs.zip");
        eq("same backup handling for SUSFS", KernelModel.ors(susfs, "a52s-k612-backup"),
                sharedScript.replace(zip.getAbsolutePath(), susfs.getAbsolutePath()));
        for (String other : new String[] {"other-backup", "a52s-k612-backup-old", "A52S-K612-BACKUP"}) {
            eq("no deletion or sharing for " + other, KernelModel.ors(zip, other), KernelModel.ors(zip, ""));
        }
        eq("null backup directory", KernelModel.ors(zip, null), KernelModel.ors(zip, ""));
        for (String l : lines) eq("line fits TWRP's 512-byte command buffer: " + l, l.length() < 480, true);
        eq("a name that is not a plain directory name is never put into the script", KernelModel.ors(zip, "x; rm -rf /"),
                KernelModel.ors(zip, ""));
        eq("nor ..", KernelModel.ors(zip, ".."), KernelModel.ors(zip, null));
        Fx fx = new Fx(false);
        for (String path : new String[]{"/cache/recovery/", "/data/ota_package/"}) {
            for (String id : new String[]{"6.12", "6.12-susfs"}) {
                File staged = new File(path + "kernel-" + id + ".zip");
                String script = KernelModel.ors(staged, "a52s-k612-backup");
                eq("no cache backup access " + staged, script.contains("/cache/a52s-k612-backup"), false);
                for (String l : script.split("\n")) eq("line fits " + staged, l.length() < 480, true);
            }
        }
        File ors = new File(fx.root, "openrecoveryscript");
        eq("written", KernelModel.writeOrs(ors, sharedScript), true);
        eq("content", new String(Files.readAllBytes(ors.toPath()), StandardCharsets.UTF_8), sharedScript);
        eq("no temporary file", new File(fx.root, KernelModel.ORS_STAGE).exists(), false);

        section = "TWRP script: whole or not at all";
        File noDir = new File(fx.root, "missing-dir/openrecoveryscript");
        eq("cannot write", KernelModel.writeOrs(noDir, sharedScript), false);
        eq("nothing left", noDir.exists() || new File(noDir.getParentFile(),KernelModel.ORS_STAGE).exists(), false);
        // the rename fails (the target is a non-empty directory): the old content stays, the temporary file goes
        File blocked = new File(fx.root, "blocked");
        new File(blocked, "x").mkdirs();
        eq("rename refused", KernelModel.writeOrs(blocked, sharedScript), false);
        eq("temporary file removed", new File(blocked.getParentFile(),KernelModel.ORS_STAGE).exists(), false);
        // A symlink already occupying the private stage must never be opened for writing.
        File full = new File("/dev/full");
        if (full.exists()) {
            File link = new File(fx.root, "full/" + KernelModel.ORS_STAGE);
            link.getParentFile().mkdirs();
            Files.createSymbolicLink(link.toPath(), full.toPath());
            File target = new File(fx.root, "full/openrecoveryscript");
            eq("foreign symlink at stage", KernelModel.writeOrs(target, sharedScript), false);
            eq("no 0-byte script", target.exists(), false);
        }
    }

    static String[] sortedNames(File dir) {
        String[] n = dir.list();
        if (n == null) return new String[0];
        Arrays.sort(n);
        return n;
    }
}
