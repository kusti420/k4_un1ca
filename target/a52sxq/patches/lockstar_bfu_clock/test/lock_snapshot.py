"""Host replay of the actual snapshot helper against deterministic provider and file stubs."""
from pathlib import Path
import re
import subprocess
import tempfile

here = Path(__file__).resolve().parent
src = here.parent / "src/com/samsung/android/lock/snapshot/LockSnapshot.java"
body = re.sub(r"^(?:package |import (?:android|org)\.).*$", "", src.read_text(), flags=re.M)
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    java = root / "LockSnapshot.java"
    java.write_text(body.replace("import java.io.File;", "") + "\n" + (here / "Probe.java").read_text())
    subprocess.run(["javac", "-J-XX:ActiveProcessorCount=1", "-J-Xmx128m", java], check=True)
    failed = []
    for case in ("normal", "null", "changed", "io", "nullio", "race", "nullrace",
                 "older", "unrelated", "newerthrows", "interrupted", "retry", "exhausted",
                 "silent", "during", "rejected", "coldRead", "lockedRead", "denied",
                 "deniedDelete", "missing", "corrupt", "backup", "legacy", "legacy.bak",
                 "legacy.new", "legacyConflict", "legacyPair", "legacyCurrentBackup", "legacyStageConflict"):
        folder = root / case
        folder.mkdir()
        result = subprocess.run(["java", "-XX:ActiveProcessorCount=1", "-Xmx96m",
                                 "-cp", root, "Probe", case], cwd=folder, timeout=10)
        if result.returncode:
            failed.append(case)
    if failed:
        raise SystemExit("Failed snapshot controls: " + ", ".join(failed))
