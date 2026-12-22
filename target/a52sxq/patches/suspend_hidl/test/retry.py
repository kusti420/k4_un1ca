#!/usr/bin/env python3
"""Exercise the real lock ownership and retry implementation with fault-injected sysfs."""
from pathlib import Path
import subprocess
import sys
import tempfile

here = Path(__file__).resolve().parent
src = Path(sys.argv[1]) if len(sys.argv) > 1 else here.parent / "src/main.cpp"
code = src.read_text()
# Leave the production lock class, release, naming and stale-lock handling unchanged.
# The HIDL service registry and calling process have no host equivalents.
core = code.split("namespace {\n", 1)[1].split("class SystemSuspendShim", 1)[0]
core = core[:core.index("int getCallingPid()")] + core[core.index("class WakeLock"):]
stale = code[code.index("bool isShimName("):code.index("}  // namespace")]
fixture = (here / "retry_fixture.cpp").read_text()
with tempfile.TemporaryDirectory() as tmp:
    root = Path(tmp)
    unit = root / "test.cpp"
    unit.write_text(fixture.replace("/* production lock implementation */", core + stale))
    subprocess.run(["c++", "-std=c++17", "-Wall", "-Wextra", "-Werror", "-pthread", unit,
                    "-o", root / "test"], check=True)
    subprocess.run([root / "test"], timeout=14, check=True)
