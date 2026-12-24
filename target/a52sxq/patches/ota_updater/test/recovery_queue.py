#!/usr/bin/env python3
"""Exercise the actual Java queue methods in separate JVMs with persistent test preferences.

The fixture supplies Android state, a fake reboot that exits the process, and temporary
recovery/data directories. No Android device, account or real recovery queue is used.
"""
from pathlib import Path
import subprocess
import sys
import tempfile

here = Path(__file__).resolve().parent
ota = (here.parent / "src/com/android/systemupdater/Ota.java").read_text()
# the shared battery rule, as a nested class of the fixture
power = (here.parent / "src/com/android/systemupdater/InstallPower.java").read_text()
power = power[power.index("public final class"):].replace("public final class", "static final class")
methods = ota[ota.index("    private static String script()"):ota.rindex("}")]
# DownloadService's own answer to "may the download change?"
service = (here.parent / "src/com/android/systemupdater/DownloadService.java").read_text()
pending = service[service.index("    private boolean recoveryPending()"):]
pending = pending[:pending.index("\n    }\n") + 7]
pending = pending.replace("private boolean", "static boolean").replace("Ota.prefs(this)", "prefs(new Context())")
pending = pending.replace("Ota.", "")
kernel = here.parents[4] / "unica/mods/settings/src/com/samsung/android/settings/extended/kernel/KernelModel.java"

fixture = r'''
package com.samsung.android.settings.extended.kernel;
import java.io.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.io.FileDescriptor;

class QueueTest {
    static final File ORS = new File("cache/openrecoveryscript");
    static final File ZIP = new File("data/update.zip");
    static final File PART = new File("data/update.part");
    static final Path STORE = Path.of("preferences");
    static String mode;
    static class Meta { String version="9.3.195", sha256="old"; }
    /*POWER*/
    static class Settings {
        static class Global {
            static String BOOT_COUNT = "boot_count";
            static int getInt(Object c,String key,int fallback) {
                if ("denied".equals(System.getProperty("boot"))) throw new SecurityException();
                return Integer.getInteger("boot",1);
            }
        }
    }
    static class Build { static String DISPLAY = System.getProperty("build","old-build"); }
    static class UserHandle { static String getUserHandleForUid(int uid){return "owner";} }
    static class AndroidProcess { static String myUserHandle(){return mode.startsWith("secondary") ? "profile" : "owner";} }
    static class Context {
        Object getContentResolver() { return this; }
        <T> T getSystemService(Class<T> cls) {
            if (cls == BatteryManager.class && mode.equals("power-missing")) return null;
            return cls.cast(cls == BatteryManager.class ? new BatteryManager() : new PowerManager());
        }
    }
    static class BatteryManager {
        static final int BATTERY_PROPERTY_CAPACITY = 4;
        int getIntProperty(int property) {
            if (property != BATTERY_PROPERTY_CAPACITY) throw new AssertionError();
            if (mode.equals("power-threshold")) return 30;
            if (mode.equals("power-29")) return 29;
            return mode.startsWith("power-") ? 5 : 90;
        }
        boolean isCharging() {
            if (mode.equals("power-commit")) return !preferences.contains("installing");
            if (mode.equals("power-publish")) return !ORS.exists();
            return mode.equals("power-charging");
        }
    }
    static void publish(Path path, Path staged) throws IOException {
        Files.createLink(path, staged);
        if (mode.startsWith("power-") && !Files.exists(Path.of("published"))) Files.createFile(Path.of("published"));
        if (mode.equals("die-link" + ++links)) Runtime.getRuntime().halt(71);
    }
    static int links;
    static void unpublish(Path path) throws IOException {
        if (mode.equals("cleanup-delete-failure") && path.getFileName().toString().equals("openrecoveryscript"))
            throw new IOException("disk error");
        Files.delete(path);
        // Stop at a named removal, whatever order the source removes in.
        boolean command = path.getFileName().toString().equals("command");
        if (mode.equals("die-retract") || mode.equals("die-cleanup") && command
                || mode.equals("die-retracted") && !Files.exists(ORS.toPath())
                        && !Files.exists(ORS.toPath().resolveSibling("command"))) Runtime.getRuntime().halt(71);
    }
    static class PowerManager {
        void reboot(String target) {
            if (!target.equals("recovery")) throw new AssertionError(target);
            if (mode.equals("powercut")) Os.powerCut();
            if (mode.startsWith("refuse") || mode.startsWith("die-retract")) throw new SecurityException("mock refused reboot");
            Runtime.getRuntime().halt(72); // an accepted reboot does not return through finally
        }
    }
    // android.system on the host. "durable" is what a power cut keeps of the folder: the names present at the last fsync.
    static class ErrnoException extends Exception {}
    static class OsConstants { static final int O_RDONLY = 0; }
    static class Os {
        static final Map<Path, Path> durable = new HashMap<>(); // name -> a hard link that outlives its removal
        static int failures;
        static void settle() {
            try {
                Path shadow = Files.createTempDirectory(Path.of("."), "disk");
                for (File name : new File[] {ORS, new File(ORS.getParentFile(), "command")}) {
                    Path path = name.toPath().toAbsolutePath();
                    durable.remove(path);
                    if (Files.exists(path)) durable.put(path, Files.createLink(shadow.resolve(name.getName()), path));
                }
            } catch (IOException e) { throw new UncheckedIOException(e); }
        }
        static final Map<FileDescriptor, Path> open = new HashMap<>();
        static FileDescriptor open(String path, int flags, int perms) throws ErrnoException {
            if (mode.startsWith("sync-open-failure")) throw new ErrnoException();
            FileDescriptor fd = new FileDescriptor();
            Os.open.put(fd, Path.of(path));
            return fd;
        }
        static void fsync(FileDescriptor fd) throws ErrnoException {
            if (mode.contains("sync-failure") && (!mode.endsWith("-once") || failures++ == 0)) throw new ErrnoException();
            if (mode.equals("die-sync")) Runtime.getRuntime().halt(71);
            settle();
        }
        static void close(FileDescriptor fd) { Os.open.remove(fd); }
        static void powerCut() {
            try {
                for (File name : new File[] {ORS, new File(ORS.getParentFile(), "command")}) {
                    Path path = name.toPath().toAbsolutePath();
                    Files.deleteIfExists(path);
                    if (durable.containsKey(path)) Files.createLink(path, durable.get(path));
                }
            } catch (IOException e) { throw new UncheckedIOException(e); }
            Runtime.getRuntime().halt(71);
        }
    }
    static class SharedPreferences {
        Properties data = new Properties();
        SharedPreferences() {
            if (Files.exists(STORE)) try(InputStream in = Files.newInputStream(STORE)) {data.load(in);}
            catch(IOException e) {throw new UncheckedIOException(e);}
        }
        SharedPreferences edit(){return this;}
        boolean contains(String k){return data.containsKey(k);}
        String getString(String k,String def){return data.getProperty(k,def);}
        int getInt(String k,int def){return Integer.parseInt(getString(k,Integer.toString(def)));}
        SharedPreferences putString(String k,String v){if (v == null) data.remove(k); else data.setProperty(k,v);return this;}
        SharedPreferences putInt(String k,int v){return putString(k,Integer.toString(v));}
        SharedPreferences remove(String k){data.remove(k);return this;}
        SharedPreferences putLong(String k,long v){return putString(k,Long.toString(v));}
        long getLong(String k,long def){return Long.parseLong(getString(k,Long.toString(def)));}
        int failedWrites;
        boolean commit(){
            if (mode.equals("die-stage") && data.containsKey("installing")) Runtime.getRuntime().halt(71);
            if (mode.equals("queued-failure") && "queued".equals(data.getProperty("install_state"))
                    && failedWrites++ == 0) return false;
            // Framework commits change memory first. On disk failure, the previous
            // file survives but the changed map can leak to disk on a later write.
            if (mode.equals("prepare-failure") && data.containsKey("installing") && failedWrites++ == 0)
                return false;
            if (!data.containsKey("installing")) {
                if (mode.equals("refuse-persistent")) return false;
                if (mode.endsWith("-transient") && failedWrites++ == 0) return false;
            }
            try(OutputStream out=Files.newOutputStream(STORE)){data.store(out,null);}
            catch(IOException e){throw new UncheckedIOException(e);}
            if (mode.endsWith("-powercut") && !data.containsKey("installing")) Os.powerCut();
            if (mode.equals("publish-transient") && data.containsKey("installing")) {
                try { Files.writeString(ORS.toPath(), "print independent\n", StandardOpenOption.CREATE_NEW); }
                catch(IOException e){throw new UncheckedIOException(e);}
            }
            if (mode.equals("die-before-publish")) Runtime.getRuntime().halt(71);
            if (mode.equals("interleave") && data.containsKey("installing") && !Files.exists(Path.of("ready"))) {
                try { Files.createFile(Path.of("ready")); while(!Files.exists(Path.of("continue"))) Thread.sleep(5); }
                catch(Exception e){throw new AssertionError(e);}
            }
            return true;
        }
        void apply(){commit();}
    }
    static final SharedPreferences preferences = new SharedPreferences();
    static SharedPreferences prefs(Context c){return preferences;}
    static Meta cached(Context c){return mode.equals("secondary") || mode.equals("missing") ? null : new Meta();}
    static String currentVersion(){return System.getProperty("running","9.3.193");}
    static int compare(String a,String b){return a.compareTo(b);}
    static boolean readyFor(Context c,Meta m){return ZIP.isFile();}
    enum Reason { QUEUED, OTHER }
    static class Failure extends IOException { Failure(String detail, Reason reason) { super(detail); } }
    public static void main(String[] args) throws Exception {
        mode=args[0];
        if(mode.endsWith("powercut")) Os.settle(); // what is there at the start is on disk
        if(mode.equals("twice-commit-transient")) {
            System.out.println("announce=" + cleanup(new Context()));
            System.out.println("announce=" + cleanupMissed(new Context())); return;
        }
        if(mode.equals("open") || mode.equals("secondary-open")) {
            // By name, so that a source without it answers "nothing ran" and fails on behaviour.
            Object ran = false;
            try { ran = QueueTest.class.getDeclaredMethod("cleanupMissed", Context.class).invoke(null, new Context()); }
            catch (NoSuchMethodException absent) {}
            System.out.println("announce=" + ran); return;
        }
        if(mode.equals("pending")) { System.out.println("pending=" + recoveryPending()); return; }
        if(mode.equals("cleanup") || mode.startsWith("cleanup-") || mode.equals("secondary") || mode.equals("missing")
                || mode.equals("die-cleanup")) System.out.println("announce=" + cleanup(new Context()));
        else if(mode.equals("kernel")) {
            if (!KernelModel.writeOrs(ORS,"print kernel-test\n")) System.exit(2);
        } else if(mode.equals("legacy")){
            prefs(new Context()).edit().putString("installing",new Meta().version).commit();
            Files.writeString(ORS.toPath(),script());
        } else {
            try { installAndReboot(new Context(),new Meta()); }
            catch(IOException|SecurityException e){
                if (mode.equals("prepare-failure"))
                    prefs(new Context()).edit().putString("meta","later").commit();
                System.out.println(e.getMessage());
                System.exit(1);
            }
        }
    }
'''
with tempfile.TemporaryDirectory() as d:
    root = Path(d)
    source = root / "QueueTest.java"
    methods = methods.replace("android.os.Process.myUid()", "Ownership.myUid()")
    methods = methods.replace("android.system.OsConstants.", "OsConstants.")
    for call in ("open(", "fsync(", "close("):
        methods = methods.replace("android.system.Os." + call, "Os." + call)
    methods = methods.replace("android.system.ErrnoException e)", "ErrnoException e)")
    methods = methods.replace("android.system.Os.", "Ownership.").replace("android.system.ErrnoException", "Ownership.ErrnoException")
    assert methods.count("Files.createLink(") == 1
    methods = methods.replace("Files.createLink(", "publish(").replace("Files.delete(", "unpublish(")
    source.write_text(fixture.replace("/*POWER*/", power) + methods.replace("android.os.Process.", "AndroidProcess.") + pending + "}\n"
                      + (here / "Ownership.java").read_text())
    log = root / "Log.java"
    log.write_text("package android.util; public class Log { public static void w(String a,String b,Throwable c){} }")
    subprocess.run(["javac", "--release", "11", "-d", root, log, source, kernel], check=True)

    def test(name):
        case = root / name
        (case/"cache").mkdir(parents=True)
        (case/"data").mkdir()
        (case/"data/update.zip").write_bytes(b"fixture")
        return case, case/"cache/openrecoveryscript"

    def cmd(mode, boot=1, running="9.3.193", build="old-build"):
        return ["java",f"-Dboot={boot}",f"-Drunning={running}",f"-Dbuild={build}","-cp",root,
                "com.samsung.android.settings.extended.kernel.QueueTest",mode]

    def run(case, mode, rc=0, **kwargs):
        p = subprocess.run(cmd(mode, **kwargs),cwd=case,capture_output=True,timeout=10)
        assert p.returncode == rc,(mode,p.returncode,p.stdout,p.stderr)
        return p.stdout.decode()

    # One row per point where the process, the power or the phone can stop.
    def row(name, mode, code=71, boot=1):
        case, queue = test("stop-" + name)
        (case/"preferences").write_text("result=ok:9.3.190\n")
        run(case, mode, code, boot=boot)
        return case, queue

    def saved(case):
        return (case/"preferences").read_text()

    def reboot(case, android=True, **how):
        # Android's cleanup after a boot removes the script and our private names but keeps "command".
        if android:
            for name in ("openrecoveryscript", "k4-update-script", "k4-update-command"):
                (case/"cache"/name).unlink(missing_ok=True)
        how.setdefault("boot", 2)
        return run(case, "cleanup", **how)

    def silent(case):
        output = reboot(case)
        state = saved(case)
        assert "announce=false" in output and "fail" not in state, (case.name, output, state)
        assert "install" not in state, (case.name, state)
        assert not (case/"cache/command").exists() and not (case/"cache/openrecoveryscript").exists()

    def check_stage():
        case, queue = row("after-stage", "die-stage")
        assert not queue.exists() and "installing" not in saved(case)
        assert "pending=false" in run(case, "pending")
        silent(case)

    def check_commit():
        case, queue = row("after-commit", "die-before-publish")
        assert not queue.exists() and not (case/"cache/command").exists()
        assert "pending=false" in run(case, "pending"), "a job never published blocks the next download"
        silent(case)
        case, queue = row("after-commit-retry", "die-before-publish")
        run(case, "install", 72)
        assert "install_state=queued" in saved(case) and (case/"cache/command").exists()

    def check_first_link():
        case, queue = row("after-first-link", "die-link1")
        assert queue.exists() and not (case/"cache/command").exists()
        assert "pending=true" in run(case, "pending"), "a published script lost its download"
        silent(case)
        case, queue = row("first-link-retry", "die-link1")
        run(case, "install", 72)
        assert (case/"cache/command").exists() and "install_state=queued" in saved(case)
        case, queue = row("first-link-twrp-installed", "die-link1")
        queue.unlink()   # the user opened TWRP by hand and it installed
        assert "announce=true" in reboot(case, running="9.3.195", build="new-build")

    def check_second_link():
        case, queue = row("after-second-link", "die-link2")
        assert queue.exists() and (case/"cache/command").exists()
        silent(case)
        for code, why in ((20, "ota_result_battery"), (999, None)):
            case, queue = row(f"second-link-recovery-failed-{code}", "die-link2")
            queue.unlink(); (case/"cache/command").unlink()
            (case/"cache/last_install").write_text(f"{case/'data/update.zip'}\n0\nerror: {code}\n")
            assert "announce=true" in reboot(case), "the recovery's own report of a failure was dropped"
            assert "result=fail" in saved(case) and (why is None) == ("result_why" not in saved(case))

    def check_queued():
        case, queue = row("after-reboot-accepted", "install", 72)
        assert "installing" in saved(case) and "pending=true" in run(case, "pending")
        (case/"cache/command").unlink()   # the recovery ran and left
        assert "announce=true" in reboot(case) and "result=fail" in saved(case)

    def check_retract():
        case, queue = row("while-retracting", "die-retract")
        assert queue.exists() != (case/"cache/command").exists(), "not stopped between the two removals"
        silent(case)
        case, queue = row("retracted-receipt-left", "die-retracted")
        assert not queue.exists() and not (case/"cache/command").exists() and "installing" in saved(case)
        silent(case)
        case, queue = row("retracting-retry", "die-retract")
        run(case, "install", 72)
        assert queue.exists() and (case/"cache/command").exists()

    def check_cleanup():
        case, queue = row("queued-for-cleanup", "install", 72)
        run(case, "die-cleanup", 71, boot=2)
        assert not (case/"cache/command").exists() and "installing" in saved(case)
        output = run(case, "cleanup", boot=3)
        assert "announce=false" in output and "fail" not in saved(case), (output, saved(case))

    def check_queued_write():
        case, queue = row("queued-write-failed", "queued-failure", 1)
        assert not queue.exists() and not (case/"cache/command").exists() and "installing" not in saved(case)

    def check_old_receipt():
        # 242 wrote the receipt with no state: it keeps meaning "queued".
        case, queue = test("stop-old-receipt")
        (case/"preferences").write_text("installing=9.3.195\ninstall_boot=1\ninstall_build=old-build\n"
                                        "install_sha=old\ninstall_log=0\n")
        assert "pending=true" in run(case, "pending")
        assert "announce=true" in reboot(case) and "result=fail" in saved(case)

    rows = (check_stage, check_commit, check_first_link, check_second_link, check_queued, check_retract,
            check_cleanup, check_queued_write, check_old_receipt)
    def check_power_cut():
        # The names are linked and "queued" is saved, then the power goes before the reboot.
        for name, first in (("power-cut", None), ("power-cut-retry", "die-before-publish"),
                            ("power-cut-half", "die-link1")):
            case, queue = row(name, first) if first else test("stop-" + name)
            run(case, "powercut", 71)
            assert "install_state=queued" in saved(case), saved(case)
            assert queue.exists() and (case/"cache/command").exists(), "the job's names were lost"
            output = run(case, "cleanup", boot=2)
            assert "announce=false" in output and "fail" not in saved(case), ("a false report", saved(case))

    def check_sync_order():
        case, queue = row("die-sync", "die-sync")
        assert queue.exists() and (case/"cache/command").exists(), "synced before both names were linked"
        assert "install_state=prepared" in saved(case), "queued saved before the names were on disk"

    def check_sync_failure():
        for name, mode, first in (("sync", "sync-failure-once", None),
                                  ("sync-retry", "sync-failure-once", "die-link1")):
            case, queue = row(name, first) if first else test("stop-" + name)
            output = run(case, mode, 1)
            assert "Could not queue update." in output, output
            assert not queue.exists() and not (case/"cache/command").exists(), "job left behind"
            assert "installing" not in saved(case) and "pending=false" in run(case, "pending")

    # The disk keeps refusing: the job is taken back, "withdrawn" stays and the next boot says nothing.
    def check_takeback_unsynced():
        for name, mode in (("sync-dead", "sync-failure"), ("sync-open-dead", "sync-open-failure")):
            case, queue = test("stop-" + name)
            run(case, mode, 1)
            assert not queue.exists() and not (case/"cache/command").exists(), "job left behind"
            assert "install_state=withdrawn" in saved(case) and "pending=false" in run(case, "pending")
            assert "announce=false" in run(case, "cleanup", boot=2) and "fail" not in saved(case)
            assert "installing" not in saved(case)

    def check_takeback_power_cut():
        case, queue = test("stop-takeback-cut")
        run(case, "refuse-powercut", 71)
        assert not queue.exists() and not (case/"cache/command").exists(), "a taken back job came back"

    def check_cleanup_power_cut():
        case, queue = test("stop-cleanup-cut")
        run(case, "install", 72)
        run(case, "cleanup-powercut", 71, boot=2)
        assert not queue.exists() and not (case/"cache/command").exists(), "a removed job came back"

    def check_delete_error_then_open():
        for name, finished, mode in (("delete-withdrawn", False, "cleanup-delete-failure"),
                                     ("delete-finished", True, "cleanup-delete-failure"),
                                     ("unsynced-finished", True, "cleanup-sync-failure")):
            case, queue = test("stop-" + name)
            run(case, "install", 72)
            if finished: (case/"cache/command").unlink()
            assert "announce=false" in run(case, mode, boot=2) and "installing" in saved(case)
            assert not (case/"cache/command").exists()
            assert ("install_state=withdrawn" in saved(case)) != finished
            output = run(case, "open", boot=2)
            assert f"announce={str(finished).lower()}" in output, (name, output)
            assert "installing" not in saved(case) and ("result=fail" in saved(case)) == finished
            assert not queue.exists() and "announce=false" in run(case, "open", boot=2)

    def check_commit_error_then_open():
        for name, finished in (("commit-withdrawn", False), ("commit-finished", True)):
            for one_process in (False, True):
                case, queue = test(f"stop-{name}-{one_process}")
                run(case, "install", 72)
                if finished: (case/"cache/command").unlink()
                if one_process:
                    said = run(case, "twice-commit-transient", boot=2).split()
                else:
                    said = [run(case, m, boot=2).strip() for m in ("cleanup-commit-transient", "open")]
                assert said == ["announce=false", f"announce={str(finished).lower()}"], (name, one_process, said)
                assert "installing" not in saved(case) and ("result=fail" in saved(case)) == finished
                assert "announce=false" in run(case, "open", boot=2)

    # The boot cleanup when BOOT_COMPLETED is late or never comes: the updater is opened instead.
    def old_job(name, state=True):
        case, queue = test("stop-" + name)
        run(case, "install", 72)
        (case/"cache/command").unlink()   # the recovery ran and left
        if not state:   # 242 and earlier: no state in the receipt
            (case/"preferences").write_text("\n".join(line for line in saved(case).splitlines()
                if not line.startswith(("install_state", "cleanup_boot"))) + "\n")
        return case, queue

    def check_open_after_broadcast():
        case, queue = old_job("broadcast-open")
        assert "announce=true" in run(case, "cleanup", boot=2)
        before = saved(case)
        assert "announce=false" in run(case, "open", boot=2) and saved(case) == before

    def check_open_first():
        for name, state in (("open-broadcast", True), ("open-242-receipt", False)):
            case, queue = old_job(name, state)
            assert "pending=true" in run(case, "pending")
            assert "announce=true" in run(case, "open", boot=2), "the open did not finish the old job"
            assert "result=fail" in saved(case) and "installing" not in saved(case)
            assert not queue.exists() and "pending=false" in run(case, "pending")
            for late in ("cleanup", "open"):
                assert "announce=false" in run(case, late, boot=2), "announced twice"

    def check_once_per_boot():
        case, queue = test("stop-once-per-boot")
        run(case, "open", boot=2)
        # A receipt that would be finished if the cleanup ran a second time in this boot.
        with (case/"preferences").open("a") as f: f.write("installing=9.3.195\ninstall_boot=1\n")
        for again in ("open", "cleanup"):
            run(case, again, boot=2)
            assert "installing" in saved(case), again + " ran the cleanup again"
        run(case, "cleanup", boot=3)
        assert "installing" not in saved(case)

    def check_open_queued_now():
        for name, opened_before in (("queued-open", False), ("open-queued-broadcast", True)):
            case, queue = test("stop-" + name)
            if opened_before: run(case, "open", boot=1)
            run(case, "install", 72)
            for late in ("open", "cleanup"):
                assert "announce=false" in run(case, late, boot=1)
                assert queue.exists() and (case/"cache/command").exists(), late + " took back a waiting job"
                assert "install_state=queued" in saved(case)

    def check_open_second_user():
        case, queue = old_job("open-profile")
        before = saved(case)
        assert "announce=false" in run(case, "secondary-open", boot=2)
        assert saved(case) == before and queue.exists(), "a second user touched the owner's state"

    def check_open_unknown_boot():
        case, queue = old_job("open-unknown-boot")
        before = saved(case)
        for boot in (-1, "denied"):
            assert "announce=false" in run(case, "open", boot=boot)
            assert saved(case) == before and queue.exists()

    def check_killed_cleanup():
        case, queue = old_job("killed-cleanup")
        (case/"cache/command").write_text(f"--update_package={case/'data/update.zip'}\n")
        run(case, "die-cleanup", 71, boot=2)
        assert "installing" in saved(case)
        run(case, "open", boot=2)
        assert "installing" not in saved(case), "a cleanup that never finished counted as run"

    rows += (check_power_cut, check_sync_order, check_sync_failure, check_open_after_broadcast, check_open_first,
             check_once_per_boot, check_open_queued_now, check_open_second_user, check_open_unknown_boot,
             check_killed_cleanup, check_takeback_unsynced, check_takeback_power_cut, check_cleanup_power_cut,
             check_delete_error_then_open, check_commit_error_then_open)
    wrong = []
    for check in rows:
        try:
            check()
            print("PASS stop", check.__name__[6:])
        except AssertionError as error:
            wrong.append(check.__name__[6:])
            print("FAIL stop", check.__name__[6:], str(error)[:200])
    assert not wrong, wrong

    case, queue = test("unknown-delivery")
    run(case,"install",72,boot=0)
    state = case/"preferences"
    original = state.read_bytes()
    for boot in (-1, "denied"):
        run(case,"cleanup",boot=boot)
        assert queue.exists() and state.read_bytes() == original, "unknown delivery cancelled queue"
        run(case,"install",1,boot=boot)
        assert queue.exists() and state.read_bytes() == original, "unknown retry changed queue"
    (case/"cache/command").unlink()   # the recovery ran and left
    run(case,"cleanup",boot=1)
    assert not queue.exists() and "fail" in state.read_text()

    case, queue = test("unknown-preparation")
    run(case,"install",1,boot=-1)
    assert not queue.exists() and not (case/"cache/k4-update-script").exists()
    assert not (case/"preferences").exists()
    run(case,"install",72,boot=1)
    state = case/"preferences"
    state.write_text(state.read_text().replace("install_boot=1", "install_boot=-1"))
    for boot in (-1, 2, 2):
        run(case,"cleanup",boot=boot)
        assert queue.samefile(case/"cache/k4-update-script") and "result=" not in state.read_text()
    assert "install_boot=2" in state.read_text()
    (case/"cache/command").unlink()
    run(case,"cleanup",boot=3)
    assert not queue.exists() and "fail" in state.read_text()

    case, queue = test("retry-new-boot")
    run(case,"install",72,boot=1)
    run(case,"install",72,boot=2)
    run(case,"cleanup",boot=2)
    assert queue.exists()
    run(case,"cleanup",boot=3,running="9.3.195")
    assert not queue.exists() and "ok" in (case/"preferences").read_text()
    print("PASS unknown counts, baseline recovery, zero count and retry before boot delivery")

    case, queue = test("foreign")
    queue.write_text("print independent\n")
    run(case,"cleanup"); run(case,"install",1)
    assert queue.read_text() == "print independent\n"
    print("PASS independent job survives boot cleanup and install attempt")

    case, queue = test("crash-before-publish")
    run(case,"die-before-publish",71)
    assert not queue.exists()
    run(case,"install",72)
    assert "install " in queue.read_text() and queue.read_text().endswith("reboot\n")
    run(case,"cleanup")
    assert queue.exists()
    run(case,"install",72)
    run(case,"kernel",2)
    assert queue.samefile(case/"cache/k4-update-script")
    queue.unlink()  # TWRP consumed the actual script and installed the ROM
    run(case,"cleanup",boot=2,running="9.3.195")
    assert not (case/"data/update.zip").exists() and not (case/"cache/k4-update-script").exists()
    assert "ok" in (case/"preferences").read_text()
    print("PASS interrupted preparation, retry, repeated reboot request, same-boot delivery and installed cleanup")

    case, queue = test("abandoned")
    run(case,"install",72); run(case,"cleanup",boot=2)
    # No recovery ran it ("command" is still there), so there is no failure to report.
    assert not queue.exists() and "result=" not in (case/"preferences").read_text()
    run(case,"refuse",1)
    assert not queue.exists() and not (case/"cache/k4-update-script").exists()
    print("PASS abandoned owned queue, failed reboot and retry")

    for replace in ("rename","overwrite"):
        case, queue = test(replace)
        run(case,"install",72)
        if replace=="rename":queue.unlink()
        queue.write_text("print independent\n")
        run(case,"cleanup",boot=2)
        assert queue.read_text()=="print independent\n"
    print("PASS external rename and in-place edit are both preserved")

    case, queue = test("legacy")
    run(case,"legacy"); run(case,"cleanup",boot=2)
    assert not queue.exists()
    run(case,"legacy"); queue.write_text("print unrelated"); run(case,"cleanup",boot=3)
    assert queue.read_text()=="print unrelated"
    print("PASS migration of previous updater's known script and mismatching replacement")

    case, queue = test("concurrency")
    from time import monotonic, sleep
    with subprocess.Popen(cmd("interleave"),cwd=case,stdout=subprocess.PIPE,stderr=subprocess.PIPE) as ota_run:
        try:
            end=monotonic()+10
            while not (case/"ready").exists():
                assert ota_run.poll() is None and monotonic()<end
                sleep(.01)
            run(case,"kernel")
            (case/"continue").touch()
            assert ota_run.wait(timeout=10)==1 and queue.read_text()=="print kernel-test\n"
        finally:
            if ota_run.poll() is None:ota_run.kill()
    assert not (case/"cache/k4-update-script").exists()
    print("PASS kernel producer wins contested atomic publication; loser leaves its payload and queue intact")

    case, queue = test("secondary")
    run(case, "install", 72)
    part = case/"data/update.part"
    part.write_bytes(b"partial")
    run(case, "secondary", boot=2)
    assert (case/"data/update.zip").is_file() and part.is_file() and queue.exists(), "profile deleted owner data"
    run(case, "cleanup", boot=2, running="9.3.195")
    assert not (case/"data/update.zip").exists() and not part.exists() and not queue.exists()

    case, queue = test("secondary-install")
    run(case, "secondary-install", 1)
    assert not queue.exists() and not (case/"cache/k4-update-script").exists(), "a second user queued an install"
    assert not (case/"preferences").exists()
    print("PASS a second user cannot queue an install")

    # Owner cached metadata can be obsolete while a different user has downloaded a newer build.
    for suffix in ("secondary", "unknown"):
        for retained in ({"zip"}, {"part"}, {"zip", "part"}):
            case, queue = test("ownership-" + suffix + "-" + "-".join(sorted(retained)))
            files = {"zip": case/"data/update.zip", "part": case/"data/update.part"}
            for kind, path in files.items():
                path.write_bytes(kind.encode())
                if kind in retained:
                    Path(str(path) + "." + suffix).touch()
            (case/"preferences").write_text("part_sha=old\nverified_sha=old\n")
            run(case, "cleanup", boot=2, running="9.3.195")
            state = (case/"preferences").read_text()
            assert "part_sha" not in state and "verified_sha" not in state
            for kind, path in files.items():
                if kind in retained:
                    assert path.exists() and path.read_bytes() == kind.encode(), (suffix, kind, "download lost")
                else:
                    assert not path.exists(), (suffix, kind, "owner cleanup missed")
    print("PASS secondary and unknown download owners preserved independently", file=sys.stderr)

    # A previous ZIP and a more recent partial can coexist, or vice versa.
    for recent in ("verified", "part"):
        for legacy in (False, True):
            case, queue = test(f"mixed-{recent}-{legacy}")
            files = {"verified": case/"data/update.zip", "part": case/"data/update.part"}
            props = []
            for key, path in files.items():
                path.write_bytes(key.encode())
                props.append(key + "_sha=" + ("new" if key == recent else "old"))
                if not legacy:
                    props.append(key + "_version=" + ("9.3.196" if key == recent else "9.3.195"))
            (case/"preferences").write_text("\n".join(props) + "\n")
            run(case, "cleanup", boot=2, running="9.3.195")
            state = (case/"preferences").read_text()
            for key, path in files.items():
                assert path.exists() == (key == recent)
                assert (key + "_sha=" in state) == (key == recent)
                if key == recent:
                    assert path.read_bytes() == key.encode()

    case, queue = test("manual")
    run(case, "install", 72)
    (case/"cache/command").unlink()
    run(case, "cleanup", boot=2)
    run(case, "cleanup", boot=3, running="9.3.194")
    assert "fail" in (case/"preferences").read_text()
    run(case, "cleanup", boot=4, running="9.3.196")
    assert "fail" not in (case/"preferences").read_text(), "obsolete failure after manual flash"

    for mode, running, install, obsolete in (
            ("cleanup", "9.3.195", False, True),
            ("cleanup", "9.3.196", False, True),
            ("cleanup", "9.3.194", False, False),
            ("missing", "9.3.194", True, False),
            ("missing", "9.3.195", True, True)):
        case, queue = test(f"cache-{mode}-{running}")
        part = case/"data/update.part"
        part.write_bytes(b"partial")
        (case/"preferences").write_text("part_sha=prefix\npart_version=9.3.195\nverified_sha=zip\nverified_version=9.3.195\n")
        if install:
            run(case,"install",72)
            queue.unlink()
            (case/"cache/command").unlink()
        run(case,mode,boot=2,running=running)
        state = (case/"preferences").read_text()
        assert (case/"data/update.zip").exists() != obsolete and part.exists() != obsolete
        assert ("part_sha=prefix" in state) != obsolete
        assert ("verified_sha=zip" in state) == (mode == "cleanup" and not obsolete)
        if install:
            assert ("ok" if obsolete else "fail") in state
    print("PASS current, obsolete, pending, failed and successful install cache cleanup")

    stale = []
    for mode in ("refuse-transient", "publish-transient", "prepare-failure"):
        case, queue = test(mode)
        store = case/"preferences"
        store.write_text("result=ok:9.3.192\n")
        run(case,mode,1)
        if mode == "publish-transient":
            assert queue.read_text() == "print independent\n"
        else:
            assert not queue.exists()
        run(case,"cleanup",boot=2)
        result = store.read_text().replace(r"\:", ":")
        if "result=ok:9.3.192" not in result or "installing=" in result:
            stale.append((mode, result))
            continue
        assert not (case/"cache/k4-update-script").exists()
        if mode == "publish-transient":
            assert queue.read_text() == "print independent\n"
        if mode == "prepare-failure":
            assert "meta=later" in result
        print("PASS cancelled preparation preserves previous result after", mode)

    assert not stale, stale

    case, queue = test("refuse-persistent")
    assert "Could not clear" in run(case,"refuse-persistent",1)
    assert not queue.exists() and not (case/"cache/k4-update-script").exists()
    print("PASS persistent cleanup failure is surfaced without leaving queued work")

    # K4 recovery reads only /cache/recovery/command, TWRP only the script: the same job in both forms.
    case, queue = test("both-queued")
    command = case/"cache/command"
    run(case,"install",72)
    assert command.read_text() == f"--update_package={case.resolve()}/data/update.zip\n", "no job for K4 recovery"
    assert command.samefile(case/"cache/k4-update-command")
    command.unlink()  # K4 recovery consumed its file; the script is left
    run(case,"cleanup",boot=2,running="9.3.195")
    assert not queue.exists() and not command.exists(), "a script for TWRP stayed after K4 recovery installed"
    # Android's sweep after a boot: everything in /cache/recovery except "command" goes, the receipts too.
    case, queue = test("both-swept")
    run(case,"install",72)
    for swept in (queue, case/"cache/k4-update-script", case/"cache/k4-update-command"):
        swept.unlink()
    run(case,"cleanup",boot=2,running="9.3.193")
    assert not (case/"cache/command").exists(), "a stale command would install at some later recovery boot"
    case, queue = test("both-twrp")
    command = case/"cache/command"
    run(case,"install",72)
    queue.unlink()  # TWRP consumed the script
    run(case,"cleanup",boot=2,running="9.3.195")
    assert not command.exists() and not (case/"cache/k4-update-command").exists(), "a command for K4 recovery stayed"
    case, queue = test("both-foreign")
    command = case/"cache/command"
    command.write_text("--wipe_cache\n")
    assert "Another recovery" in run(case,"install",1)
    assert command.read_text() == "--wipe_cache\n" and not queue.exists() and "installing=" not in (
        (case/"preferences").read_text() if (case/"preferences").exists() else "")
    case, queue = test("both-half")
    command = case/"cache/command"
    run(case,"install",72)
    command.unlink()  # died between the two names
    run(case,"install",72)
    assert command.samefile(case/"cache/k4-update-command") and queue.samefile(case/"cache/k4-update-script")
    case, queue = test("both-refused")
    run(case,"refuse-transient",1)
    assert not queue.exists() and not (case/"cache/command").exists(), "a refused restart left a job"
    print("PASS both recoveries: one job each, consumed once, foreign kept, half publication, refused restart")

    failures = []
    for mode in ("power-low", "power-29", "power-missing", "power-commit", "power-publish",
                 "power-owned", "power-foreign", "power-threshold", "power-charging"):
        case, queue = test(mode)
        independent = mode == "power-foreign"
        if independent:
            queue.write_text("print independent")
        if mode == "power-owned":
            run(case, "install", 72)
        accepted = mode in ("power-threshold", "power-charging")
        proc = subprocess.run(cmd(mode), cwd=case, capture_output=True, timeout=10)
        state = case / "preferences"
        saved = state.read_text() if state.exists() else ""
        try:
            assert proc.returncode == (72 if accepted else 1), (proc.returncode, proc.stderr)
            if not accepted and not independent:
                assert b"Low battery" in proc.stdout, proc.stdout
            assert (case/"published").exists() == (accepted or mode == "power-publish")
            assert (case/"cache/k4-update-script").exists() == accepted
            assert ("installing=" in saved) == ("install_boot=" in saved) == accepted
            if independent:
                assert queue.read_text() == "print independent"
            else:
                assert queue.exists() == accepted
        except AssertionError as error:
            failures.append((mode, error.args))
    print("Power handoff: 9 cases, failures", failures)
    assert not failures

    # After the reboot: every way a queued install can end, and what is recorded and announced for it.
    zip_log = lambda code, package=None: lambda case: (case/"cache/last_install").write_text(
        f"{package or case/'data/update.zip'}\n0\ntime_total: 3\nerror: {code}\n")
    def outcome(name, log=None, finished=True, running="9.3.193", build="old-build", before=None):
        case, queue = test("outcome-" + name)
        if before: before(case)
        run(case, "install", 72)
        if finished: (case/"cache/command").unlink()   # what a recovery does when it leaves
        if log: log(case)
        said = run(case, "cleanup", boot=2, running=running, build=build)
        saved = dict(line.split("=", 1) for line in (case/"preferences").read_text().replace("\\:", ":").splitlines()
                     if "=" in line)
        return case, "announce=true" in said, saved.get("result"), saved.get("result_why")

    def unreadable(case):
        zip_log(20)(case)
        (case/"cache/last_install").chmod(0)
    cut = lambda text: lambda case: (case/"cache/last_install").write_text(f"{case/'data/update.zip'}" + text)
    def old_log(case):
        zip_log(20)(case)
        os.utime(case/"cache/last_install", (1, 1))
    failed, silent = "fail:9.3.195", (False, None, None)
    table = [
        ("no-word-from-recovery", {}, (True, failed, None)),
        ("battery", dict(log=zip_log(20)), (True, failed, "ota_result_battery")),
        ("damaged", dict(log=zip_log(21)), (True, failed, "ota_result_file")),
        ("installer", dict(log=zip_log(25)), (True, failed, "ota_result_installer")),
        ("unknown-code", dict(log=zip_log(999)), (True, failed, None)),
        ("log-unreadable", dict(log=unreadable), (True, failed, None)),
        ("log-cut-after-path", dict(log=cut("\\n")), (True, failed, None)),
        ("log-cut-in-code", dict(log=cut("\\n0\\nerror: 2")), (True, failed, None)),
        ("log-empty", dict(log=lambda case: (case/"cache/last_install").write_text("")), (True, failed, None)),
        ("log-is-a-directory", dict(log=lambda case: (case/"cache/last_install").mkdir()), (True, failed, None)),
        ("log-of-earlier-attempt", dict(before=old_log), (True, failed, None)),
        ("log-of-other-package", dict(log=zip_log(20, "/sdcard/other.zip")), (True, failed, None)),
        ("recovery-never-finished", dict(finished=False), silent),
        ("flashed-another-build", dict(build="other-build"), silent),
        ("success", dict(running="9.3.195", build="new-build"), (True, "ok:9.3.195", None)),
    ]
    import os
    wrong = []
    for name, how, want in table:
        got = outcome(name, **how)[1:]
        if got != want: wrong.append((name, got, want))
    assert not wrong, wrong
    case = outcome("once")[0]
    assert "announce=false" in run(case, "cleanup", boot=3), "announced a second time"
    assert "result=fail" in (case/"preferences").read_text(), "failure forgotten without cause"
    run(case, "cleanup", boot=4, build="other-build")
    assert "result=fail" not in (case/"preferences").read_text(), "failure kept after another build was flashed"
    case = outcome("next-attempt")[0]
    run(case, "install", 72, boot=3)
    run(case, "cleanup", boot=4)   # this time no recovery finishes the job
    assert "result=fail" not in (case/"preferences").read_text(), "old failure kept after a new attempt"
    assert "announce=false" in run(test("outcome-wiped")[0], "cleanup", boot=2)
    # Queued by the 9.3.241 updater (version and boot count only), finished under this one.
    for command_left in (False, True):
        case, queue = test(f"outcome-from-241-{command_left}")
        (case/"preferences").write_text("installing=9.3.195\ninstall_boot=1\n")
        if command_left: (case/"cache/command").write_text(f"--update_package={case/'data/update.zip'}\n")
        assert "announce=true" in run(case, "cleanup", boot=2, running="9.3.195", build="new-build")
        state = (case/"preferences").read_text()
        assert "result=ok" in state and "installing" not in state and "result_why" not in state, state
        assert "announce=false" in run(case, "cleanup", boot=3, running="9.3.195", build="new-build")
    print("PASS outcomes after the reboot:", len(table), "ways, announced once, cleared by another build or attempt")

