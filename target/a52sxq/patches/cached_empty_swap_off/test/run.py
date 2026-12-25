#!/usr/bin/env python3
"""Runs the decoded PerProcessNandswap.tryNandswapNonActivityApp with the property customize.sh sets and looks which
RAM Plus action each process gets. Usage: run.py [decoded services.jar]. UNPATCHED=1 leaves the property out (must fail)."""
import importlib.util, os, pathlib, re, sys
HERE = pathlib.Path(__file__).resolve().parent.parent
spec = importlib.util.spec_from_file_location("smali_vm", HERE.parent / "hfr/test/smali_vm.py")
vm = importlib.util.module_from_spec(spec)
spec.loader.exec_module(vm)
Obj = vm.Obj
JAR = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path.home() / \
    "agents/claude-handoff/oneui9-205-private/out/target/a52sxq/apktool/system/framework/services.jar"
D = "com/android/server/chimera/ppn/PerProcessNandswap.smali"
src = list(JAR.glob("smali*/" + D))
if len(src) != 1:
    print("NOT TESTED: no decoded %s in %s" % (D, JAR))
    sys.exit(77)
P = "L" + D[:-6] + ";"
sh = (HERE / "customize.sh").read_text()
name = re.search(r'^CES_PROP="(\S+)"', sh, re.M)[1]
value = re.search(r'^SET_PROP "vendor" "\$CES_PROP" "(\S+)"', sh, re.M)[1]
props = {} if os.environ.get("UNPATCHED") else {name: value}
state = {}


def ext(cls, m, proto, a):
    if m == "<sget>":
        return None
    if m == "getDramTier":
        return state["tier"]
    if m == "getPolicyVersion":
        return state["policy"]
    if m == "isDebugEnabled":
        return 0
    if m == "getBoolean":
        return {"true": 1, "false": 0}.get(props.get(a[0]), a[1])
    if m == "equals":
        return int(a[0] == a[1])
    if m in ("booleanValue", "intValue", "valueOf"):
        return a[0]
    if m == "get":
        return state["record"]
    if m == "size":
        return 0
    if m == "obtainMessage":
        state["action"] = a[3] & 255
        return Obj("msg")
    if m in ("putIfAbsent", "add", "sendMessage"):
        return 1
    raise NotImplementedError(cls + "->" + m)


STUB = ("getDramTier()I", "getPolicyVersion()I", "isDebugEnabled()Z")
v = vm.VM(ext, skip=lambda cls, sig: sig in STUB)
v.load(src[0].read_text())


def action(tier, policy, adj, proc):
    state.update(tier=tier, policy=policy, action=0, record=Obj("record", lastNandswapTime=1, adj=adj))
    me = Obj(P, __PageoutCachedEmptyEnable=None, mNandswapMap=Obj("map"), mPendingNandswapNonActivityApp=Obj("list"),
             mNandswapHandler=Obj("handler"))
    now = 10_000_000
    sig = "tryNandswapNonActivityApp(IIIJLjava/lang/String;Z)V"
    v.invoke("virtual", P + "->" + sig, [me, 1234, adj, proc, now, "app", 0])
    return state["action"]


bad, n = [], 0
KEPT = {(-800, 0): 7, (-700, 0): 7, (100, 6): 6, (200, 6): 5, (225, 10): 4, (250, 10): 3, (500, 10): 2, (800, 10): 1,
        (250, 5): 8, (0, 2): 0, (700, 14): 0}
for policy in (1, 3):          # 1: kernel without "prefetch", 3: our 6.12 and 5.4
    for tier in (6, 8):
        for proc in (16, 17, 18, 19):
            for adj in (900, 935, 999):
                n += 1
                got = action(tier, policy, adj, proc)
                if got:
                    bad.append("%d GB policy %d cached adj %d state %d: action %d" % (tier, policy, adj, proc, got))
        for (adj, proc), want in KEPT.items():
            n += 1
            got = action(tier, policy, adj, proc)
            if got != want:
                bad.append("%d GB policy %d adj %d state %d: action %d, stock %d" % (tier, policy, adj, proc, got, want))
n += 1
if action(12, 3, 900, 19) != 14:
    bad.append("12 GB no longer keeps Samsung's own choice")
print("\n".join("FAIL " + b for b in bad[:6]) or "ok, %d cases" % n)
if bad:
    print("%d of %d cases failed" % (len(bad), n))
sys.exit(bool(bad))
