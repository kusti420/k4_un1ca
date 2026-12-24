#!/usr/bin/env python3
"""SemL4sController's netd calls (about 210 ms) must not run on the looper its constructor is given, which is
system_server's main looper.

thread.py [DECODED_SEMWIFI_DIR [APKTOOL_JAR]]
With a decoded semwifi-service.jar the patch also runs on a copy of the real class; with apktool.jar it is assembled.
Without the patch (UNPATCHED=1) the check fails.
"""
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

PATCH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "customize.sh")
REL = "smali/com/samsung/android/server/wifi/SemL4sController.smali"
H = "Lcom/samsung/android/server/wifi/SemL4sController$3;"
FIXTURE = """.class public Lcom/samsung/android/server/wifi/SemL4sController;
.super Ljava/lang/Object;


# virtual methods
.method public constructor <init>(Landroid/os/Looper;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1}, Lcom/samsung/android/server/wifi/SemL4sController;->makeMainHandler(Landroid/os/Looper;)Landroid/os/Handler;

    return-void
.end method

.method public final makeMainHandler(Landroid/os/Looper;)Landroid/os/Handler;
    .locals 1

    new-instance v0, %s

    invoke-direct {v0, p0, p1}, %s-><init>(Lcom/samsung/android/server/wifi/SemL4sController;Landroid/os/Looper;)V

    return-object v0
.end method
""" % (H, H)


def patch(root):
    if os.environ.get("UNPATCHED") == "1":
        return subprocess.CompletedProcess([], 0, "", "")
    code = re.search(r"<< 'PYEOF'[^\n]*\n(.*?)\nPYEOF\n", open(PATCH).read(), re.S).group(1)
    return subprocess.run([sys.executable, "-I", "-", root], input=code, text=True, capture_output=True)


def check(root):
    """The looper the handler is built on must come from a thread started inside the method."""
    for run in (1, 2):
        r = patch(root)
        assert r.returncode == 0, r.stderr
        text = open(os.path.join(root, REL)).read()
        m = re.search(r"^\.method public final makeMainHandler.*?^\.end method", text, re.M | re.S)
        ops = [l.strip() for l in m[0].splitlines() if l.strip() and not l.strip().startswith(".")]
        build = [i for i, o in enumerate(ops) if o.startswith("invoke-direct {v0, p0, p1}, " + H)]
        assert len(build) == 1, ops
        before = ops[:build[0]]
        start = [i for i, o in enumerate(before) if "Landroid/os/HandlerThread;->start()V" in o]
        looper = [i for i, o in enumerate(before) if "Landroid/os/HandlerThread;->getLooper()" in o]
        assert start and looper and start[0] < looper[0], "handler is built on the caller's (main) looper"
        assert before[looper[0] + 1] == "move-result-object p1", before
        assert text.count("Landroid/os/HandlerThread;->start()V") == 1, "run %d" % run


with tempfile.TemporaryDirectory() as tmp:
    fix = os.path.join(tmp, "fixture")
    os.makedirs(os.path.dirname(os.path.join(fix, REL)))
    open(os.path.join(fix, REL), "w").write(FIXTURE)
    check(fix)
    other = os.path.join(tmp, "other")
    os.makedirs(os.path.dirname(os.path.join(other, REL)))
    open(os.path.join(other, REL), "w").write(FIXTURE.replace("return-object v0", "return-object p1"))
    assert patch(other).returncode != 0, "a changed method must stop the build"
    empty = os.path.join(tmp, "empty")
    os.makedirs(empty)
    assert patch(empty).returncode == 0, "a firmware without the class is left alone"
    print("fixture: own thread, idempotent, changed method refused")
    if len(sys.argv) > 1:
        real = glob.glob(sys.argv[1] + "/smali*/com/samsung/android/server/wifi/SemL4sController*.smali")
        assert real, sys.argv[1]
        proj = os.path.join(tmp, "real")
        os.makedirs(os.path.dirname(os.path.join(proj, REL)))
        for f in real:
            shutil.copy(f, os.path.join(proj, os.path.dirname(REL)))
        check(proj)
        print("real semwifi-service.jar class: own thread")
        if len(sys.argv) > 2:
            with open(os.path.join(proj, "apktool.yml"), "w") as f:
                f.write("version: 2.9.3\napkFileName: c.jar\n")
            subprocess.run(["java", "-Xmx1g", "-jar", sys.argv[2], "b", "-f", proj, "-o", os.path.join(tmp, "c.jar")],
                           check=True, capture_output=True)
            print("real class: assembled")
print("PASS")
