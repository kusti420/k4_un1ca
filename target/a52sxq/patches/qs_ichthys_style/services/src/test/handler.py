"""Run on a decoded services.jar directory, using only private copies of the input."""
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

services = Path(__file__).resolve().parents[2]
patch = (services / "services.sh").read_text().split("<< 'PYEOF'", 1)[1].split("\n", 1)[1].split("\nPYEOF", 1)[0]
handler = "DisplayPowerController$DisplayControllerHandler"
with tempfile.TemporaryDirectory() as tmp:
    display = Path(tmp) / "smali/com/android/server/display"
    display.mkdir(parents=True)
    for cls in ("AutomaticBrightnessController", "AutomaticBrightnessController$AutomaticBrightnessHandler",
                "BrightnessRangeController", "HighBrightnessModeController", handler):
        path, = Path(sys.argv[1]).glob("smali*/com/android/server/display/" + cls + ".smali")
        shutil.copyfile(path, display / path.name)
    source = display / (handler + ".smali")
    cmd = [sys.executable, "-c", patch, tmp, services / "K4AutoBrightnessFloor.smali"]
    # A decoded donor, previous build or current build can have zero, one or
    # both hooks. Validate the real input before constructing the same replay.
    subprocess.run(cmd, check=True, stdout=subprocess.PIPE)
    injected = source.read_text()
    switch = ("    invoke-static {v1, v0}, Lcom/android/server/display/K4AutoBrightnessFloor;"
              "->userSwitched(Lcom/android/server/display/AutomaticBrightnessController;I)V\n\n")
    assert injected.count(switch) == 1
    original = injected.replace(switch, "")
    source.write_text(original)
    subprocess.run(cmd, check=True)
    assert source.read_text() == injected
    once = source.read_text()
    assert once.count("invoke-static {v1, v0}, Lcom/android/server/display/K4AutoBrightnessFloor;->userSwitched(") == 1
    subprocess.run(cmd, check=True)
    assert source.read_text() == once
    if len(sys.argv) == 3:
        dex = Path(tmp) / "display.dex"
        subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx1g", "-cp", sys.argv[2],
                        "com.android.tools.smali.smali.Main", "assemble", "-a", "34", "-j", "1",
                        "-o", dex, display], check=True)
        assert dex.read_bytes().startswith(b"dex\n")
        print("Patched display classes assembled")
    source.write_text(original.replace("iget v0, p1, Landroid/os/Message;->arg1:I",
                                       "iget v5, p1, Landroid/os/Message;->arg1:I"))
    result = subprocess.run(cmd, capture_output=True, text=True)
    assert result.returncode and "unexpected display user switch" in result.stderr, result.stderr
    print("Display switch insertion, idempotence and wrong-register refusal passed")
