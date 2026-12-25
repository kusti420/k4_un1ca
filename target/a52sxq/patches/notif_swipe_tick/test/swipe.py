#!/usr/bin/env python3
"""The tick of a dragged notification: one tap on a DC motor, the original TICK primitive on every other one.

swipe.py [DECODED_SYSTEMUI_DIR]
Runs the decoded playThresholdHaptics() with the decoded VibratorHelper (fixtures next to this file, or the classes of a
decoded SystemUI.apk) in a small smali interpreter. UNPATCHED=1 runs the same checks on the untouched code and must fail.
qs_ichthys_style/src/test/replay/dc-motor.py uses the interpreter and the server fixture too.
"""
import os, re, shutil, subprocess, sys, tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
MNG = "com/android/systemui/statusbar/notification/stack/MagneticNotificationRowManagerImpl"
HELPER = "com/android/systemui/statusbar/VibratorHelper"
TICK = 7
TAP = 100


def method(text, name):
    hits = re.findall(r"^\.method [^\n]*\b" + re.escape(name) + r"[^\n]*\n(.*?)^\.end method$", text, re.M | re.S)
    assert len(hits) == 1, "%s: %d" % (name, len(hits))
    return hits[0]


def execute(text, name, args, call, sget):
    """Runs one method. args: p0, p1, ...; objects are dicts of fields; call(signature, values) is everything outside."""
    code, labels = [], {}
    for line in (l.split("    #")[0].strip() for l in method(text, name).split("\n")):
        if line.startswith(":"):
            labels[line] = len(code)
        elif line and not line.startswith("."):
            code.append(line)
    reg = {"p%d" % i: a for i, a in enumerate(args)}
    pc, result = 0, None
    for _ in range(1000):
        line = code[pc]
        pc += 1
        op, _, rest = line.partition(" ")
        a = [x.strip() for x in rest.split(",")]
        if op.startswith("invoke") or op == "filled-new-array":
            values = [reg[r] for r in re.search(r"\{(.*?)\}", line)[1].split(", ") if r]
            result = values if op == "filled-new-array" else call(line.split("}, ")[1], values)
        elif op.startswith("move-result"):
            reg[a[0]] = result
        elif op == "move":
            reg[a[0]] = reg[a[1]]
        elif op.startswith("iget"):
            reg[a[0]] = reg[a[1]][a[2].split("->")[1].split(":")[0]]
        elif op.startswith("sget"):
            reg[a[0]] = sget(a[1])
        elif op.startswith("const"):
            reg[a[0]] = int(a[1], 16)
        elif op.startswith("goto"):
            pc = labels[a[0]]
        elif op in ("if-eqz", "if-nez"):
            if (not reg[a[0]]) == (op == "if-eqz"):
                pc = labels[a[1]]
        elif op in ("if-eq", "if-ne"):
            if (reg[a[0]] == reg[a[1]]) == (op == "if-eq"):
                pc = labels[a[2]]
        elif op == "return-void":
            return None
        elif op.startswith("return"):
            return reg[a[0]]
        elif op == "packed-switch":
            raise AssertionError("only the DC motor's path is modelled: " + line)
        elif op != "nop":
            raise AssertionError("not modelled: " + line)
    raise AssertionError("endless loop")


def swipe(row, helper, rune, kind, primitives, feedback, present=True):
    """What the vibrator service is asked for."""
    sent = []
    vibrator = {"kind": kind}
    obj = {"mVibrator": vibrator, "mSettingsHelper": {}}

    def call(sig, v):
        cls, name = sig.split("(")[0].split("->")
        if cls == "L" + HELPER + ";":
            if name == "vibrate":
                if execute(helper, "hasVibrator()Z", [obj], call, sget):
                    sent.append(v[1])
                return None
            return execute(helper, sig.split("->")[1], v, call, sget)
        return {
            "startComposition": lambda: [],
            "addPrimitive": lambda: v[0] + [(v[1], v[2])],
            "compose": lambda: ("primitives", tuple(v[0])),
            "hasVibrator": lambda: present,
            "semGetSupportedVibrationType": lambda: kind,
            "areAllPrimitivesSupported": lambda: all(p in primitives for p in v[1]),
            "isHapticFeedbackEnabled": lambda: feedback,
            "semGetVibrationIndex": lambda: v[0],
            "semCreateWaveform": lambda: ("index", v[0], v[2]),
        }[name]()

    def sget(field):
        name = field.split("->")[1].split(":")[0]
        return {"NAVBAR_DC_MOTOR_HAPTIC_FEEDBACK": rune, "TYPE_TOUCH": "TOUCH"}[name]

    execute(row, "playThresholdHaptics()V", [{"vibratorHelper": obj}], call, sget)
    return sent


def main():
    failures = []

    def eq(got, want, what):
        if got != want:
            failures.append(what)
            print("FAIL %s: got %r, want %r" % (what, got, want))

    with tempfile.TemporaryDirectory() as work:
        for name in (MNG, HELPER):
            target = Path(work) / "smali" / (name + ".smali")
            target.parent.mkdir(parents=True, exist_ok=True)
            source = HERE / (name.split("/")[-1] + ".smali")
            if len(sys.argv) > 1:
                hits = list(Path(sys.argv[1]).glob("smali*/" + name + ".smali"))
                assert len(hits) == 1, name
                source = hits[0]
            shutil.copy(source, target)
        row = Path(work) / "smali" / (MNG + ".smali")
        if not os.environ.get("UNPATCHED"):
            script = re.search(r"<< 'PYEOF'[^\n]*\n(.*?)^PYEOF$", (HERE.parent / "customize.sh").read_text(), re.M | re.S)[1]
            patch = lambda: subprocess.run([sys.executable, "-", work], input=script, text=True, capture_output=True)
            first = patch()
            assert first.returncode == 0, first.stderr
            once = row.read_text()
            assert patch().returncode == 0 and row.read_text() == once, "second run changes the file"
            row.write_text(once.replace("const/high16 v2, 0x3f800000", "const/high16 v2, 0x3f000000").replace("k4_primitive", "x"))
            assert patch().returncode != 0, "changed code must stop the build"
            row.write_text(once)
        r, h = row.read_text(), (Path(work) / "smali" / (HELPER + ".smali")).read_text()
        tap = [("index", TAP, "TOUCH")]
        original = [("primitives", ((TICK, 0x3f800000),))]
        eq(swipe(r, h, True, 1, (), True), tap, "DC motor without primitives: One UI's tap, once")
        eq(swipe(r, h, True, 1, (), False), [], "DC motor, touch feedback off: silent")
        eq(swipe(r, h, True, 1, (TICK,), True), original, "a motor that plays the primitive keeps it")
        eq(swipe(r, h, True, 5, (TICK,), True), original, "S26 motor: unchanged")
        eq(swipe(r, h, True, 2, (), True), original, "other motor type: unchanged")
        eq(swipe(r, h, False, 1, (), True), original, "DC motor haptics not declared: unchanged")
        eq(swipe(r, h, True, 1, (), True, present=False), [], "no vibrator")
    if failures:
        sys.exit("%d failed" % len(failures))
    print("notification swipe tick: ok")


if __name__ == "__main__":
    main()
