"""Offline regression for wrapper-backed dex verification results."""
from concurrent.futures import ThreadPoolExecutor
import os
import sys
import subprocess
import json
from threading import Barrier
from pathlib import Path
import tempfile
import zipfile
from unittest.mock import patch

from verify_dex import ApexCache, Runner, prune


def check_apex(root):
    # Independent verifier processes can finish extracting the same key
    # after another process has already begun consuming its files.
    package = root / "test.apex"
    with zipfile.ZipFile(package, "w") as archive:
        archive.writestr("apex_manifest.pb", b"fixture")
        archive.writestr("apex_payload.img", bytes(2048))
    cache = ApexCache(str(root))
    cache.debugfs = "/bin/true"
    out = str(Path(cache.dir) / "fixture")
    with zipfile.ZipFile(package) as archive:
        for i in range(2):
            assert cache._extract(archive, "apex_payload.img", out) == out
            if i == 0:
                reader = open(Path(out) / "apex_manifest.pb", "rb")
    with reader:
        assert os.path.samefile(reader.fileno(), Path(out) / "apex_manifest.pb")
    assert (Path(out) / ".done").is_file()
    scratch = Path(cache.dir) / "fixture.tmp123"
    scratch.mkdir()
    stale = Path(cache.dir) / "stale"
    stale.mkdir()
    prune(str(root))
    assert not stale.exists() and scratch.exists() and Path(out).exists()
    print("PASS concurrent APEX publication retains active reader")


def check(root):
    check_apex(root)
    apex = root / "system/system/apex"
    apex.mkdir(parents=True)
    for name in ("art", "runtime", "i18n", "os.statsd", "tzdata"):
        (apex / f"com.android.{name}.apex").write_bytes(name.encode())
    host = root / "classes.dex"
    host.write_bytes(b"unchanged dex")
    job = dict(host=str(host), device="/system/app/test.apk", mode="app", files=[], args=[])

    # Force two successful jobs to reach publication before either renames.
    runner = Runner("/bin/true", str(root / "cache"))
    barrier = Barrier(2, timeout=5)
    replace = os.replace

    def publish(source, target):
        barrier.wait()
        replace(source, target)

    try:
        with patch("verify_dex.os.replace", publish), ThreadPoolExecutor(2) as pool:
            results = list(pool.map(runner.run, [job, job]))
        assert all(not result["cached"] for result in results)
        assert runner.run(job)["cached"]
        assert len(list(Path(runner.cache_dir).iterdir())) == 1
        print("PASS concurrent publication")
    finally:
        runner.cleanup()

    def key(tool):
        runner = Runner(str(tool), str(root / "cache"))
        try:
            return runner.key(job)
        finally:
            runner.cleanup()

    wrapper = Path(__file__).with_name("art_dex2oat64")
    with patch.dict(os.environ, WORK_DIR=str(root), QEMU_AARCH64="/bin/false"):
        original = key(wrapper)
        native = key("/bin/true")
        assert original == key(wrapper)
        for package in sorted(apex.glob("*.apex")):
            data = package.read_bytes()
            package.write_bytes(data.upper())
            assert key(wrapper) != original, package.name
            assert key("/bin/true") == native
            package.write_bytes(data)
            assert key(wrapper) == original
            print("PASS", package.name)


def check_old_results_dropped(root):
    """What version 1 cached came from runs that logged nowhere: it must be verified again."""
    jar = root / "old-cache.jar"
    with zipfile.ZipFile(jar, "w") as archive:
        archive.writestr("classes.dex", b"fixture")
    job = {"device": "/system/app.jar", "mode": "app", "host": str(jar), "files": [], "args": []}
    runner = Runner("/bin/true", str(root / "old-cache"))
    try:
        with patch("verify_dex.CACHE_VERSION", "1"):
            (Path(runner.cache_dir) / (runner.key(job) + ".json")).write_text('{"failures": [], "rc": 0, "seconds": 1}')
        assert not runner.run(job)["cached"], "a result of the blind version was reused"
        print("PASS old results dropped")
    finally:
        runner.cleanup()


def check_log_reaches_us(root):
    """ART under qemu logs to logd, which is not there: it must be told to use stderr, and silence must not pass."""
    android = root / "android-dex2oat"
    android.write_text("""#!/bin/sh
case "$*" in *-Xuse-stderr-logger*)
    for c in VerifyDexCanary Broken; do
        echo "01-01 00:00:00.000 1 1 W dex2oat64: method_verifier.cc:1 Verification error in void $c.f()"
    done ;;
esac
""")
    silent = root / "silent-dex2oat"
    silent.write_text("#!/bin/sh\nexit 0\n")
    broken = root / "broken-dex2oat"
    broken.write_text("#!/bin/sh\necho nope\nexit 1\n")
    for tool in (android, silent, broken):
        tool.chmod(0o755)
    jar = root / "app.jar"
    with zipfile.ZipFile(jar, "w") as archive:
        archive.writestr("classes.dex", b"fixture")
    job = {"device": "/system/app.jar", "mode": "app", "host": str(jar), "files": [], "args": []}

    class Tree:
        def bcp_args(self):
            return [], []

    for tool, seen, blind in ((android, 2, None), (silent, 0, "reported nothing"), (broken, 0, "dex2oat failed")):
        runner = Runner(str(tool), str(root / (tool.name + "-cache")))
        try:
            assert len(runner.run(job)["failures"]) == seen, tool.name
            why = runner.blind(Tree())
            assert why is None if blind is None else blind in (why or ""), (tool.name, why)
            print("PASS", tool.name)
        finally:
            runner.cleanup()


# Faults planted the way a patch would plant them. True: ART rejects the class. False: ART accepts it by design.
GC = "invoke-static {}, Ljava/lang/System;->gc()V"
LEN = "invoke-virtual {p0}, Ljava/lang/String;->length()I"
CATCH = ".catch Ljava/lang/Exception; {:s .. :e} :h"
PLANTED = {
    "Clean": (False, [LEN, "move-result v0", GC, "return-void"]),
    "InvokeBeforeMoveResult": (True, [LEN, GC, "move-result v0", "return-void"]),
    "MoveResultAfterNoInvoke": (True, ["const/4 v0, 0x0", "move-result v1", "return-void"]),
    "UndefinedRegister": (True, ["invoke-virtual {v0}, Ljava/lang/String;->length()I", "return-void"]),
    "WrongTypeRegister": (True, ["const/4 v0, 0x1", "invoke-virtual {v0}, Ljava/lang/String;->length()I",
                                 "return-void"]),
    "WrongArgumentCount": (True, ["invoke-static {p0, p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V",
                                  "return-void"]),
    "FallsOffEnd": (True, [GC]),
    "InvokeBeforeMoveResultInTry": (True, [":s", LEN, GC, "move-result v0", ":e", CATCH, "return-void",
                                           ":h", "move-exception v0", "return-void"]),
    "CallBeforeMoveException": (True, [":s", LEN, ":e", CATCH, "return-void",
                                       ":h", GC, "move-exception v0", "return-void"]),
    "WrongArgumentClass": (True, ["invoke-static {p0, p0, p0}, Ljava/io/File;->createTempFile("
                                  "Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;",
                                  "return-void"]),
    "WrongReceiver": (True, ["invoke-virtual {p0}, Ljava/lang/Thread;->start()V", "return-void"]),
    "WrongUnknownReceiver": (True, ["invoke-virtual {p0}, Lno/such/Cls;->x()V", "return-void"]),
    "ThisUsedBeforeSuper": (True, ["invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I",
                                   "invoke-direct {p0}, Ljava/lang/Object;-><init>()V", "return-void"]),
    "StaticCallBeforeSuper": (False, [GC, "invoke-direct {p0}, Ljava/lang/Object;-><init>()V", "return-void"]),
    "CodeAfterReturn": (False, ["return-void", GC, "return-void"]),
    "ExtraCallInTry": (False, [":s", LEN, GC, ":e", CATCH, "return-void",
                               ":h", "move-exception v0", "return-void"]),
    "StaticCallOfInstanceMethod": (False, ["invoke-static {}, LStaticCallOfInstanceMethod;->inst()V", "return-void"]),
    "VirtualCallOfStaticMethod": (False, ["const/4 v0, 0x0",
                                          "invoke-virtual {v0}, LVirtualCallOfStaticMethod;->stat()V", "return-void"]),
    "MissingMethod": (False, ["invoke-static {}, Ljava/lang/System;->noSuchMethod()V", "return-void"]),
}


def check_planted(root, rom, apktool_jar):
    """The whole tool with the ROM's own ART: arguments <work dir> <apktool.jar>."""
    sources = []
    for name, (_, body) in PLANTED.items():
        head = "constructor <init>()V" if "Super" in name else "static f(Ljava/lang/String;)V"
        extra = "".join(".method public %s()V\n.locals 0\nreturn-void\n.end method\n" % m for m in ("inst", "static stat"))
        source = root / (name + ".smali")
        source.write_text(".class public L%s;\n.super Ljava/lang/Object;\n%s.method public %s\n.locals %d\n%s\n"
                          ".end method\n" % (name, extra, head, 0 if "Super" in name else 2, "\n".join(body)))
        sources.append(str(source))

    def verify(label, files):
        jar = root / (label + ".jar")
        subprocess.run(["java", "-cp", apktool_jar, "com.android.tools.smali.smali.Main", "a", "-o",
                        str(root / "classes.dex")] + files, check=True)
        with zipfile.ZipFile(jar, "w") as archive:
            archive.write(root / "classes.dex", "classes.dex")
        report = root / (label + ".json")
        here = Path(__file__).parent
        result = subprocess.run(
            [sys.executable, str(here / "verify_dex.py"), "--dex2oat", str(here / "art_dex2oat64"), "--rom", rom,
             "--cache", str(root / "planted-cache"), "--report", str(report),
             "--target", "%s=/system/framework/%s.jar" % (jar, label)],
            env=dict(os.environ, WORK_DIR=rom, TMP_DIR=str(root),
                     PATH=os.path.dirname(apktool_jar) + os.pathsep + os.environ["PATH"]), capture_output=True, text=True)
        assert report.is_file(), result.stdout + result.stderr
        failed = {f["method"].split()[1].split(".")[0] for f in json.loads(report.read_text())[0]["new"]}
        return result.returncode, failed

    assert verify("control", [sources[list(PLANTED).index("Clean")]]) == (0, set())
    print("PASS clean control")
    code, failed = verify("planted", sources)
    expected = {name for name, (rejected, _) in PLANTED.items() if rejected}
    assert code == 1 and failed == expected, "exit %d, missed %s, unexpected %s" % (
        code, sorted(expected - failed), sorted(failed - expected))
    print("PASS %d planted faults rejected" % len(expected))
    # every one of many errors, not most of them
    many = {"LMany%d;" % i for i in range(400)}
    sources = []
    for name in sorted(many):
        source = root / (name[1:-1] + ".smali")
        source.write_text(".class public %s\n.super Ljava/lang/Object;\n.method public static f()V\n.locals 1\n"
                          "const/4 v0, 0x0\nreturn-object v0\n.end method\n" % name)
        sources.append(str(source))
    code, failed = verify("many", sources)
    failed = {"L%s;" % name.removeprefix("L").rstrip(";") for name in failed}
    assert code == 1 and failed == many, "exit %d, %d of %d errors lost" % (code, len(many - failed), len(many))
    print("PASS all of %d errors in one file reported" % len(many))


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as work:
        check(Path(work))
        check_old_results_dropped(Path(work))
        check_log_reaches_us(Path(work))
        if len(sys.argv) == 3:
            check_planted(Path(work), os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2]))
        else:
            print("SKIPPED PART planted faults: give <work dir> <apktool.jar>")
