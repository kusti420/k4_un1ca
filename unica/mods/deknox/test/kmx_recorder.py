#!/usr/bin/env python3
"""system_server must not feed a KmxService that the ROM deletes.
Usage: kmx_recorder.py [decoded framework.jar]. UNPATCHED=1 checks the jar without our change (must fail).
Follows write(int, int, String, int) from its first instruction: with the provider missing nothing may be recorded or flushed."""
import os
import pathlib
import re
import shutil
import subprocess
import sys
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
JAR = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser(
    "~/agents/claude-handoff/oneui9-205-private/out/target/a52sxq/apktool/system/framework/framework.jar"))
NAME = "com/samsung/android/kmxservice/ai/privacy/PermissionDataController.smali"
src = [p for p in JAR.glob("smali*/" + NAME)]
assert len(src) == 1, f"{NAME}: {len(src)} files"
mod = (HERE.parent / "customize.sh").read_text()
assert re.search(r'^DELETE_FROM_WORK_DIR "system" "system/priv-app/KmxService"$', mod, re.M), \
    "KmxService is in the ROM again: remove no_kmx_recorder.py"
with tempfile.TemporaryDirectory() as t:
    f = pathlib.Path(t) / "c.smali"
    shutil.copy(src[0], f)
    before = f.read_text()
    if not os.environ.get("UNPATCHED"):
        assert re.search(r'^python3 "\$SRC_DIR/unica/mods/deknox/no_kmx_recorder.py"', mod, re.M), "not called by the module"
        for _ in range(2):   # a second run must change nothing
            subprocess.run([sys.executable, HERE.parent / "no_kmx_recorder.py", f], check=True)
    s = f.read_text()
    cut = re.compile(r"^\.method public (?:blacklist )?write\(IILjava/lang/String;I\)V\n(.*?)^\.end method", re.S | re.M)
    body = [l.strip() for l in cut.search(s)[1].splitlines() if l.strip() and not l.strip().startswith((".locals", ".line"))]
    assert body == ["return-void"], f"still recorded: {sum('invoke' in l for l in body)} calls, " \
        f"flushAsync {sum('flushAsync' in l for l in body)} times"
    assert cut.sub("", s) == cut.sub("", before), "something else changed"
print("ok")
