"""Follow the Photos switch's actual setChecked control flow with canned provider replies."""
from pathlib import Path

source = (Path(__file__).resolve().parents[2] / "SecSettings.apk/smali_classes3/com/samsung/android/settings"
          / "extended/extra/GooglePhotosPreferenceController.smali")
body = source.read_text().split(".method public setChecked(Z)Z", 1)[1].split(".end method", 1)[0]
lines = [line.strip() for line in body.splitlines() if line.strip()]


def replay(enabled, reply, owner=True):
    regs = {"p1": enabled}
    writes, stops, pc = [], [], 0
    answer = None
    for _ in range(len(lines) * 2):
        line = lines[pc]
        pc += 1
        op, _, arg = line.partition(" ")
        if "->putInt(" in line:
            _, key, value = arg.split("}")[0][1:].split(", ")
            writes.append((regs[key], regs[value]))
            if reply is None:
                handler = next(x for x in lines if x.startswith(".catch Ljava/lang/SecurityException;"))
                start, end = handler.split("{")[1].split("}")[0].split(" .. ")
                assert lines.index(start) < pc - 1 < lines.index(end)
                pc = lines.index(handler.split()[-1])
        elif "OwnerOnly;->isOwner(" in line:
            answer = owner
        elif "->forceStopPackage(" in line:
            stops.append(regs[arg.split("}")[0].split(", ")[1]])
        elif op == "const-string":
            register, text = arg.split(", ")
            regs[register] = text.strip('"')
        elif op == "move-result":
            regs[arg] = reply if answer is None else answer
            answer = None
        elif op == "if-nez":
            register, label = arg.split(", ")
            if regs[register]:
                pc = lines.index(label)
        elif op == "if-eqz":
            register, label = arg.split(", ")
            if not regs[register]:
                pc = lines.index(label)
        elif op == "const/4":
            register, value = arg.split(", ")
            regs[register] = int(value, 0)
        elif op == "return":
            return regs[arg], writes, stops
        elif not (op.startswith((":", ".catch")) or op in {
                ".locals", "iget-object", "invoke-virtual", "move-result-object", "move-exception", "check-cast"}):
            raise AssertionError(line)
    raise AssertionError("no return")


for enabled in (0, 1):
    for reply in (True, False, None):
        result = replay(enabled, reply)
        assert result == (bool(reply), [("ichthys_gphotos_props", enabled)],
                          ["com.google.android.apps.photos"] if reply else []), (enabled, reply, result)
assert replay(1, True, owner=False) == (0, [], []), "another user must not write"
