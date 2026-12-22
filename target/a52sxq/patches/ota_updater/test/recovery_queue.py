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
kernel = here.parents[4] / "unica/mods/settings/src/com/samsung/android/settings/extended/kernel/KernelModel.java"

fixture = r'''
package com.samsung.android.settings.extended.kernel;
import java.io.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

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
    }
    static class PowerManager {
        void reboot(String target) {
            if (!target.equals("recovery")) throw new AssertionError(target);
            if (mode.startsWith("refuse")) throw new SecurityException("mock refused reboot");
            Runtime.getRuntime().halt(72); // an accepted reboot does not return through finally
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
        SharedPreferences putString(String k,String v){data.setProperty(k,v);return this;}
        SharedPreferences putInt(String k,int v){return putString(k,Integer.toString(v));}
        SharedPreferences remove(String k){data.remove(k);return this;}
        int failedWrites;
        boolean commit(){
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
            if (mode.equals("publish-transient") && data.containsKey("installing")) {
                try { Files.writeString(ORS.toPath(), "print independent\n", StandardOpenOption.CREATE_NEW); }
                catch(IOException e){throw new UncheckedIOException(e);}
            }
            if (mode.equals("die-before-publish")) Runtime.getRuntime().halt(71);
            if (mode.equals("interleave") && data.containsKey("installing")) {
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
        if(mode.equals("cleanup") || mode.equals("secondary") || mode.equals("missing")) cleanup(new Context());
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
    methods = methods.replace("android.system.Os.", "Ownership.").replace("android.system.ErrnoException", "Ownership.ErrnoException")
    assert methods.count("Files.createLink(") == 1
    methods = methods.replace("Files.createLink(", "publish(")
    source.write_text(fixture.replace("/*POWER*/", power) + methods.replace("android.os.Process.", "AndroidProcess.") + "}\n"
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

    def cmd(mode, boot=1, running="9.3.193"):
        return ["java",f"-Dboot={boot}",f"-Drunning={running}","-cp",root,
                "com.samsung.android.settings.extended.kernel.QueueTest",mode]

    def run(case, mode, rc=0, **kwargs):
        p = subprocess.run(cmd(mode, **kwargs),cwd=case,capture_output=True,timeout=10)
        assert p.returncode == rc,(mode,p.returncode,p.stdout,p.stderr)
        return p.stdout.decode()

    case, queue = test("unknown-delivery")
    run(case,"install",72,boot=0)
    state = case/"preferences"
    original = state.read_bytes()
    for boot in (-1, "denied"):
        run(case,"cleanup",boot=boot)
        assert queue.exists() and state.read_bytes() == original, "unknown delivery cancelled queue"
        run(case,"install",1,boot=boot)
        assert queue.exists() and state.read_bytes() == original, "unknown retry changed queue"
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
    assert not queue.exists() and "fail" in (case/"preferences").read_text()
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
