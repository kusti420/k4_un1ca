#!/usr/bin/env python3
"""Runs customize.sh on small smali files and follows the transaction through onAnimationEnd.
Optional argument: a decoded TouchWizHome_2017.apk, whose real classes are then used too (copied, not changed)."""
import glob, os, re, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TX = "Lcom/android/systemui/shared/launcher/ScTransactionCompat;"
INFO = "Lcom/android/systemui/shared/launcher/EarlyWakeupInfoCompat;"
DIR = "smali_classes3/com/honeyspace/gesture/recentsanimation/"
NAME = DIR + "LeashUpdater$leashOverLayBlurAnimation$lambda$0$1$$inlined$doOn%s$1.smali"
END = """.method public onAnimationEnd(Landroid/animation/Animator;)V
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->apply()V

    :cond_0
    invoke-virtual {p1, v0}, %s->setEarlyWakeupEnd(%s)%s

    return-void
.end method
""" % (TX, INFO, TX)
START = """.method public onAnimationStart(Landroid/animation/Animator;)V
    invoke-virtual {p1, p0}, %s->setEarlyWakeupStart(%s)%s

    return-void
.end method
""" % (TX, INFO, TX)


def run(root):
    script = 'DECODE_APK(){ :; }; ABORT(){ echo "$1" >&2; exit 1; }; . "%s/customize.sh"' % HERE
    return subprocess.run(["bash", "-c", script], env=dict(os.environ, APKTOOL_DIR=root), capture_output=True, text=True)


def tree(root, files):
    apk = root + "/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk/"
    for name, text in files.items():
        os.makedirs(os.path.dirname(apk + name), exist_ok=True)
        open(apk + name, "w").write(text)
    return apk


def sent(text):
    """True if an end request on a transaction is followed by apply() on the same register before the return."""
    pending = None
    for line in text.splitlines():
        m = re.match(r"\s+invoke-virtual \{(\w+), \w+\}, \S+->setEarlyWakeupEnd\(", line)
        if m:
            pending = m[1]
        elif pending and "invoke-virtual {%s}, %s->apply()V" % (pending, TX) in line:
            return True
        elif pending and "return-void" in line:
            return False
    raise AssertionError("no end request")


bad = 0


def check(name, ok):
    global bad
    bad += not ok
    print("ok  " if ok else "FAIL", name)


sets = {"fixture": {NAME % "End": END, NAME % "Start": START}}
if len(sys.argv) > 1:
    sets["real"] = {NAME % k: open(os.path.join(sys.argv[1], NAME % k)).read() for k in ("End", "Start")}
for label, files in sets.items():
    root = tempfile.mkdtemp()
    apk = tree(root, files)
    check(label + ": stock never sends the end", not sent(files[NAME % "End"]))
    r = run(root)
    once = open(apk + NAME % "End").read()
    check(label + ": patched sends the end " + r.stderr.strip(), r.returncode == 0 and sent(once))
    check(label + ": start untouched", open(apk + NAME % "Start").read() == files[NAME % "Start"])
    check(label + ": second run changes nothing", run(root).returncode == 0 and open(apk + NAME % "End").read() == once)
    shutil.rmtree(root)
for label, files in {
    "second end site": {NAME % "End": END, NAME % "Start": START, DIR + "Other.smali": END},
    "no start": {NAME % "End": END},
    "already sent by Samsung in another way": {NAME % "End": END.replace("    return-void", "    invoke-virtual {v2}, %s->apply()V\n\n    return-void" % TX), NAME % "Start": START},
}.items():
    root = tempfile.mkdtemp()
    tree(root, files)
    check("refused: " + label, run(root).returncode != 0)
    shutil.rmtree(root)
sys.exit(bad != 0)
