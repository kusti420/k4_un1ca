"""loop.py patch.py HELPER DECODED_SERVICES_JAR XML MAPS_CLASSES: runs the decoded mlockAllFiles(true) before and after the patch.
Which files reach PinnerService.pinFileInternal? The helper's answers come from the real Java class (MAPS_CLASSES)."""
import glob, os, re, shutil, subprocess, sys, tempfile

patch, helper, src, xml, classes = sys.argv[1:6]
FILES = re.findall(r"<boot_file>(.*?)</boot_file>", open(xml).read())
EXIST = [f for f in FILES if "mali" not in f and "vndk-sp" not in f and "/arm/" not in f and "libart" not in f and "wifi-service" not in f]
ODEX, OAT = "/system/framework/oat/arm64/services.odex", "/system/framework/arm64/boot-framework.oat"
DC = "/data/misc/apexdata/com.android.art/dalvik-cache/arm64/"
row = "7a00000000-7a01000000 r-xp 00000000 fd:05 77                         "
CASES = {  # mapped by system_server -> not pinned
    "CC, /system code in use": ([ODEX, OAT], []),
    "CMC, copies in /data in use": ([DC + "system@framework@services.jar@classes.odex", DC + "boot-framework.oat"], [ODEX, OAT]),
    "only services rebuilt": ([DC + "system@framework@services.jar@classes.odex", OAT], [ODEX]),
    "no compiled code listed": (["/system/lib64/libhwui.so"], []),
    "maps unreadable": (None, []),
}


def run(smali, in_use):
    body = re.search(r"\.method public final mlockAllFiles\(Z\)V\n(.*?)\.end method", smali, re.S).group(1)
    ins = [l.strip() for l in body.splitlines() if l.strip() and not re.match(r"\s*\.", l)]
    lab = {l: i for i, l in enumerate(ins) if l.startswith(":")}
    reg, res, pins, i, it, steps = {"p1": 1, "p0": "this"}, None, [], 0, iter(EXIST + ["/gone"]), 0
    nxt = next(it, None)
    while True:
        steps += 1
        assert steps < 5000, "endless loop"
        l = ins[i]; i += 1
        if l.startswith(":"): continue
        op, _, a = l.partition(" ")
        if op == "return-void": return pins
        if op.startswith("goto"): i = lab[a]
        elif op == "if-eqz" or op == "if-nez":
            r, t = a.split(", ")
            if (not reg[r]) == (op == "if-eqz"): i = lab[t]
        elif op.startswith("const"):
            r, v = a.split(", ", 1); reg[r] = 0 if v == "0x0" else v
        elif op.startswith("move-result"): reg[a] = res
        elif op == "iget-object": reg[a.split(", ")[0]] = "obj"
        elif op == "check-cast" or op == "new-instance": pass
        elif op.startswith("invoke"):
            args = re.search(r"\{(.*?)\}", a).group(1).split(", "); m = a.split("}, ")[1]
            if "hasPinnedFile" in m: res = 0
            elif "Iterator;->hasNext" in m: res = nxt is not None
            elif "Iterator;->next" in m: res, nxt = nxt, next(it, None)
            elif "ExternalSyntheticOutline0;->m(Ljava/lang/String;)Z" in m: res = reg[args[0]] != "/gone"
            elif "SecPinInUse;->inUse" in m: res = in_use(reg[args[0]])
            elif "pinFileInternal" in m: pins.append(reg[args[0]]); res = "pinned"
            elif "String;->equals" in m: res = 0
            else: res = "x"
        else: raise SystemExit("opcode not known here: " + l)


bad = 0
with tempfile.TemporaryDirectory() as t:
    f = glob.glob(src + "/smali*/com/android/server/am/VramdiskMlockManager.smali")[0]
    d = t + "/j/smali/com/android/server/am"; os.makedirs(d); shutil.copy(f, d)
    before = open(d + "/VramdiskMlockManager.smali").read()
    for _ in 1, 2:  # a second run must change nothing
        subprocess.run([sys.executable, patch, "jar", t + "/j", helper], check=True)
        after = open(d + "/VramdiskMlockManager.smali").read()
        assert after.count("SecPinInUse;->inUse") == 1
    for name, (mapped, dead) in CASES.items():
        maps = t + "/maps"
        if mapped is None: maps = t + "/none"
        else: open(maps, "w").write("".join(row + p + "\n" for p in mapped) + "7f0-7f1 rw-p 0 00:00 0 \n")
        ask = lambda p: subprocess.run(["java", "-cp", classes, "com.samsung.android.server.util.Ask", p, maps],
                                       check=True, capture_output=True, text=True).stdout.strip() == "true"
        want = [p for p in EXIST if p not in dead]
        old, new = run(before, ask), run(after, ask)
        assert old == EXIST, old
        ok = new == want; bad += not ok
        print("%s %s: before pins %d, after %d%s" % ("ok  " if ok else "FAIL", name, len(old), len(new),
              "  (RED before: %s)" % " ".join(dead) if dead else ""))
sys.exit(bad)
