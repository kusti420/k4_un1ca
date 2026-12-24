#!/usr/bin/env python3
"""run.py [DECODED_services.jar]: the patch applies and only a non-China phone gets the 15 s screen-off period."""
import pathlib, re, shutil, subprocess, sys, tempfile

HERE = pathlib.Path(__file__).resolve().parents[1]
REL = "smali/com/android/server/am/MARsHandler.smali"
JAR = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else pathlib.Path.home()
                   / "agents/claude-handoff/oneui9-205-private/out/target/a52sxq/apktool/system/framework/services.jar")

def period(method, china):
    """Run the straight-line branch code of the method and return the delay passed to sendMessageDelayed."""
    lines = [l.strip() for l in method.splitlines() if l.strip()]
    regs, i = {}, 0
    while i < len(lines):
        l = lines[i]
        if l.startswith("sget-boolean") and l.endswith("MARsPolicyManager;->isChinaModel:Z"):
            regs[l.split()[1][:-1]] = int(china)
        elif l.startswith("const-wide"):
            regs[l.split()[1][:-1]] = int(l.split()[-1], 16)
        elif l.startswith("if-eqz v1,") and not regs.get("v1"):
            i = lines.index(l.split()[-1])
        elif l.startswith("goto "):
            i = lines.index(l.split()[-1])
        elif "->sendMessageDelayed(" in l:
            return regs["v1"]
        i += 1

def method(text):
    start = text.index(".method public final sendRepeatTriggerMsgToMainHandler()V")
    return text[start:text.index(".end method", start)]

with tempfile.TemporaryDirectory() as t:
    target = pathlib.Path(t) / REL
    target.parent.mkdir(parents=True)
    shutil.copy(JAR / REL, target)
    if "0x3a98" not in method(target.read_text()):     # an already patched tree is checked as it is
        for patch in sorted(HERE.glob("*.patch")):
            subprocess.run(["git", "apply", "--unsafe-paths", str(patch)], cwd=t, check=True)
    got = method(target.read_text())
    assert period(got, False) == 15000, "non-China period: %s" % period(got, False)
    assert period(got, True) == 5000, "China period: %s" % period(got, True)
print("ok")
