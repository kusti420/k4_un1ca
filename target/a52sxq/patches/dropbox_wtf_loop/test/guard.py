#!/usr/bin/env python3
"""addErrorToDropBox must not look up DropBoxManager before the dropbox service exists: that lookup raises a WTF,
which calls addErrorToDropBox again.

guard.py [DECODED_SERVICES_DIR [APKTOOL_JAR]]
With a decoded services.jar the patch also runs on a copy of the real class; with apktool.jar it is assembled.
"""
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

PATCH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "customize.sh")
REL = "smali/com/android/server/am/ActivityManagerService.smali"
FIXTURE = """.class public final Lcom/android/server/am/ActivityManagerService;
.super Ljava/lang/Object;


# virtual methods
.method public final addErrorToDropBox(Ljava/lang/String;)V
    .locals 20

    move-object/from16 v0, p1

    invoke-virtual {v0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    return-void
.end method
"""


def patch(root):
    code = re.search(r"<< 'PYEOF'[^\n]*\n(.*?)\nPYEOF\n", open(PATCH).read(), re.S).group(1)
    return subprocess.run([sys.executable, "-I", "-", root], input=code, text=True, capture_output=True)


def method(path):
    return re.search(r"^\.method [^\n]* addErrorToDropBox\(.*?^\.end method", open(path).read(), re.M | re.S).group(0)


def check(root):
    path = glob.glob(root + "/smali*/com/android/server/am/ActivityManagerService.smali")[0]
    for run in ("first", "second"):
        r = patch(root)
        assert r.returncode == 0, r.stderr
        ops = [x.strip() for x in method(path).split("\n")[2:] if x.strip()]
        assert ops[:6] == [
            'const-string v0, "dropbox"',
            "invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;",
            "move-result-object v0",
            "if-nez v0, :sec_dropbox_published",
            "return-void",
            ":sec_dropbox_published",
        ], (run, ops[:6])
        assert method(path).count("->checkService(") == 1, run


with tempfile.TemporaryDirectory() as tmp:
    fixture = os.path.join(tmp, "fixture")
    os.makedirs(os.path.dirname(os.path.join(fixture, REL)))
    with open(os.path.join(fixture, REL), "w") as f:
        f.write(FIXTURE)
    check(fixture)
    empty = os.path.join(tmp, "empty")
    os.mkdir(empty)
    assert patch(empty).returncode != 0, "a missing class must stop the build"
    print("fixture: guarded, idempotent, missing class refused")
    if len(sys.argv) > 1:
        real = glob.glob(sys.argv[1] + "/smali*/com/android/server/am/ActivityManagerService.smali")
        assert len(real) == 1, real
        proj = os.path.join(tmp, "real")
        os.makedirs(os.path.dirname(os.path.join(proj, REL)))
        shutil.copy(real[0], os.path.join(proj, REL))
        check(proj)
        print("real services.jar class: guarded")
        if len(sys.argv) > 2:
            with open(os.path.join(proj, "apktool.yml"), "w") as f:
                f.write("version: 2.9.3\napkFileName: c.jar\n")
            subprocess.run(["java", "-Xmx1g", "-jar", sys.argv[2], "b", "-f", proj, "-o", os.path.join(tmp, "c.jar")],
                           check=True, capture_output=True)
            print("real class: assembled")
print("PASS")
