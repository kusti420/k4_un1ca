#!/usr/bin/env python3
"""getInHouse() must be false, and SemInputTaas must then start nothing. usage: run.py [decoded secinputdev-service.jar]
UNPATCHED=1 checks the jar without our patch (must fail)."""
import os, pathlib, re, shutil, subprocess, sys, tempfile
HERE = pathlib.Path(__file__).resolve().parent.parent
JAR = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path.home() / \
    "agents/claude-handoff/oneui9-205-private/out/target/a52sxq/apktool/system/framework/secinputdev-service.jar"
D = "smali/com/samsung/android/hardware/secinputdev/taas/"

def method(text, sig):
    start = text.index(".method " + sig)
    return [l.strip() for l in text[start:text.index(".end method", start)].splitlines()[1:]
            if l.strip() and not l.strip().startswith((".line", ".locals", "nop"))]

with tempfile.TemporaryDirectory() as t:
    for f in ("ExternalApi", "SemInputTaas"):
        to = pathlib.Path(t) / D / (f + ".smali")
        to.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy(JAR / D / (f + ".smali"), to)
    api = pathlib.Path(t) / D / "ExternalApi.smali"
    if not os.environ.get("UNPATCHED") and "IS_IN_HOUSE_PROJECT" in "".join(method(api.read_text(), "public static getInHouse()Z")):
        subprocess.run(["git", "apply", "--unsafe-paths", str(next(HERE.glob("*.patch")))], cwd=t, check=True)
    assert method(api.read_text(), "public static getInHouse()Z") == ["const/4 v0, 0x0", "return v0"], "diagnostics are on"
    init = method((pathlib.Path(t) / D / "SemInputTaas.smali").read_text(), "public constructor <init>(")
    call = next(i for i, l in enumerate(init) if "->getInHouse()Z" in l)
    assert not any("ExternalApi;-><init>" in l for l in init[:call]), "started before the check"
    jump = next(l for l in init[call:] if l.startswith("if-"))
    # false path: fall through for if-nez, the label for if-eqz
    i = init.index(jump) + 1 if jump.startswith("if-nez") else init.index(jump.split()[-1])
    path = []
    while init[i] != "return-void":
        i = init.index(init[i].split()[-1]) if init[i].startswith("goto") else i + 1
        path.append(init[i])
    assert not any("new-instance" in l or "->create(" in l for l in path), "false path starts something"
print("ok")
