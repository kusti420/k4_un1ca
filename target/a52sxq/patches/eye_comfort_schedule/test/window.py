"""Replay the service dispatch branch, optionally from a decoded production observer."""
from itertools import product
from pathlib import Path
import runpy
import sys

module = Path(__file__).resolve().parents[1]
if len(sys.argv) > 1:
    source = Path(sys.argv[1]).read_text()
else:
    source = (module / "test/observer.txt").read_text()
    source = runpy.run_path(str(module / "window.py"))["patch"](source)
body = source.split("    :pswitch_4\n")[1].split("    return-void")[0]
assert source.count("        :pswitch_4\n") == 2

def dispatch(master, mode, owner):
    registers = {"v8": master, "v7": mode, "v6": owner, "v9": 2, "v10": 1}
    for line in map(str.strip, body.splitlines()):
        if "->getIntForUser(" in line:
            result = registers[line.split(", ")[1]]
        elif line == "move-result p1":
            registers["p1"] = result
        elif line == "if-eqz p1, :cond_1f":
            if registers["p1"] == 0:
                return False
        elif line == "if-eq p1, v9, :cond_1f":
            if registers["p1"] == registers["v9"]:
                return False
        elif "Ld/a;->d(" in line:
            return registers["v10"] == 1
        elif line.startswith("if-"):
            raise AssertionError(line)
    raise AssertionError("missing dispatch")

errors = []
for master, mode, owner in product((0, 1), (-1, 0, 1, 2, 3), (0, 1)):
    if dispatch(master, mode, owner) != bool(master and owner and mode not in (0, 2)):
        errors.append((master, mode, owner))
assert not errors, ("wrong manual alarm dispatch for master/type/owner", errors)
print("Eye comfort time observer: both keys share the branch, 20 combinations passed")
