"""Run callback regression fixtures on the supplied decoded, prepatch telephony-common.jar."""
import argparse
from pathlib import Path
import re
import shutil
import subprocess as sp
import tempfile

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("decoded", type=Path)
parser.add_argument("apktool", type=Path)
args = parser.parse_args()
tool = args.apktool.resolve()
test = Path(__file__).resolve().parent
patch, = (test.parent / "smali/system/framework/telephony-common.jar").glob("*.patch")
file = Path("smali/com/android/internal/telephony/RadioResponse.smali")
name = "com.android.internal.telephony.RadioResponse"
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    (root / file).parent.mkdir(parents=True)
    shutil.copyfile(args.decoded / file, root / file)
    for version in ("original", "candidate"):
        if version == "candidate":
            sp.run(["git", "apply", patch], cwd=root, check=True)
        text = (root / file).read_text()
        # Isolate the actual callback and its old failure helper. The harness
        # supplies the RIL, converter and message boundary to observe effects.
        signatures = (".method public blacklist getDataCallListResponse(",
                      ".method private blacklist responseNotSupported(")
        helper = ".method private static convertLegacyDataCalls("
        if helper in text:
            signatures += (helper,)
        methods = [re.search("^" + re.escape(s) + ".*?^\\.end method", text, re.M | re.S)[0]
                   for s in signatures]
        unit = root / version
        unit.mkdir()
        src = unit / "RadioResponse.smali"
        src.write_text(".class public Lcom/android/internal/telephony/RadioResponse;\n"
                       ".super Ljava/lang/Object;\n"
                       ".field mRil:Lcom/android/internal/telephony/RIL;\n" + "\n".join(methods))
        dex = unit / "classes.dex"
        sp.run(["java", "-cp", tool, "com.android.tools.smali.smali.Main", "a", "-a", "29", src, "-o", dex], check=True)
        java = unit / "RadioResponse.java"
        sp.run(["jadx", "-q", "--single-class", name, "--single-class-output", java, dex], check=True)
        body = "\n".join(l for l in java.read_text().splitlines() if not l.startswith(("import android.", "package ")))
        anchor = "public class RadioResponse {"
        assert body.count(anchor) == 1
        java.write_text(body.replace(anchor, anchor + """
            static ArrayList<Object> delivered = new ArrayList<>();
            static void sendMessageResponse(Object message, Object payload) {
                if (message == null) throw new AssertionError();
                delivered.add(payload);
            }
        """))
        sp.run(["javac", "-d", unit, java, test / "CallbackTest.java"], check=True)
        sp.run(["java", "-cp", unit, "CallbackTest", version], check=True)
