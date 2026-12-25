"""Interprets SystemUI's CA certificate check and KeyChain.bindAsUser as decoded, with the main thread busy for 5 s.
Usage: check.py <decoded SystemUI.apk> <decoded framework.jar> <patch.py>.  UNPATCHED=1 must fail."""
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

ui, fw, patch = sys.argv[1:4]
MAIN_FREE, SERVICE_UP = 5000, 700   # ms: SystemUI's main thread is free again / KeyChain is connected


class Thrown(Exception):
    pass


class Box:
    """Integer and Boolean: an object, so never null"""
    def __init__(self, value): self.value = value


class Vm:
    def __init__(self, check, keychain, aliases=(), bound=True, unlocked=True):
        self.src = {"check": check, "keychain": keychain}
        self.aliases, self.bound, self.unlocked = list(aliases), bound, unlocked
        self.now, self.connected_at, self.answers, self.fired, self.closed = 0, None, {}, 0, 0

    def invoke(self, sig, a):
        cls, m = sig.split("->"); n = m.split("(")[0]
        if m.startswith("bindAsUser("): return self.run("keychain", m, a)
        if n == "getHandler" and "BackgroundThread" in cls: return "android.bg"
        if n == "bindServiceAsUser":
            handler = a[4] if "Landroid/os/Handler;" in m else None
            assert handler in (None, "android.bg"), handler
            up = self.now + SERVICE_UP
            self.connected_at = max(up, MAIN_FREE) if handler is None else up
            return self.bound
        if n == "await":
            limit = a[1]
            if self.connected_at - self.now > limit: self.now += limit; return False
            self.now = self.connected_at; return True
        if n == "isUserUnlocked": return self.unlocked
        if n == "getList": return self.aliases
        if n == "isEmpty": return not a[0]
        if n == "close": self.closed += 1; return None
        if n == "put": self.answers[a[1].value] = bool(a[2].value); return None
        if n == "fireCallbacks": self.fired += 1; return None
        if n == "<init>" and cls.endswith("Pair;"): a[0]["first"], a[0]["second"] = a[1], a[2]; return None
        if re.fullmatch(r"m(\$\d+)?", n): raise Thrown("Ljava/lang/IllegalStateException;" if n == "m$5" else "Ljava/lang/AssertionError;")
        if n == "of": return a[0]
        if n == "valueOf": return Box(a[0])
        if n in ("getService", "getUserCaAliases", "resolveSystemService", "get", "getName", "getPackageManager"): return "x"
        return None

    def run(self, src, sig, args):
        m = re.findall(r"^\.method [^\n]*\b" + re.escape(sig) + r"\n(.*?)^\.end method", self.src[src], re.M | re.S)
        assert len(m) == 1, "%s: %d" % (sig, len(m))
        code = [l.strip() for l in re.sub(r"\.annotation.*?\.end annotation", "", m[0], flags=re.S).split("\n") if l.strip()]
        label = {l: i for i, l in enumerate(code) if l.startswith(":")}
        catches = [re.match(r"\.catch(?:all)? ?(L\S+;)? ?\{(\S+) \.\. (\S+)\} (\S+)", l).groups() for l in code if l.startswith(".catch")]
        r = {"p%d" % i: a for i, a in enumerate(args)}
        pc = 0; res = exc = None
        for _ in range(5000):
            at = pc; l = code[pc]; pc += 1
            w = re.sub(r"[,{}]", "", l).split(); op = w[0]
            try:
                if op[0] in ":.": pass
                elif op == "return-void": return None
                elif op == "return-object": return r[w[1]]
                elif op.startswith("goto"): pc = label[w[1]]
                elif op == "if-eqz": pc = label[w[2]] if not r[w[1]] else pc
                elif op == "if-nez": pc = label[w[2]] if r[w[1]] else pc
                elif op.startswith("const"): r[w[1]] = int(w[2], 16) if w[2].lstrip("-").startswith("0x") else w[2]
                elif op == "move-exception": r[w[1]] = exc
                elif op.startswith("move-result"): r[w[1]] = res
                elif op.startswith("move"): r[w[1]] = r[w[2]]
                elif op == "new-instance": r[w[1]] = {"class": w[2]}
                elif op == "check-cast": pass
                elif op == "xor-int/lit8": r[w[1]] = r[w[2]] ^ int(w[3], 16)
                elif op == "sget-boolean": r[w[1]] = False
                elif op.startswith("sget"): r[w[1]] = "static"
                elif op.startswith("iget"):
                    f = w[3].split("->")[1].split(":")[0]
                    r[w[1]] = r[w[2]][f] if isinstance(r[w[2]], dict) else f
                elif op == "throw": raise Thrown(r[w[1]]["class"]) if isinstance(r[w[1]], dict) else r[w[1]]
                elif op.startswith("invoke"):
                    regs = w[1:-1]
                    if op.endswith("/range"):
                        a0, z = int(regs[0][1:]), int(regs[-1][1:]); regs = ["%s%d" % (regs[0][0], i) for i in range(a0, z + 1)]
                    res = self.invoke(w[-1], [r.get(x) for x in regs])
                else: raise AssertionError("not interpreted: " + l)
            except Thrown as e:
                for kind, lo, hi, to in catches:
                    if label[lo] <= at < label[hi] and kind in (None, e.args[0]): exc = e; pc = label[to]; break
                else: raise
        raise AssertionError("endless")


keychain = open(glob.glob(fw + "/smali*/android/security/KeyChain.smali")[0]).read()
NAME = "SecurityControllerImpl*.smali"
src = [f for f in glob.glob(ui + "/smali*/com/android/systemui/statusbar/policy/" + NAME) if "KeyChain;->bindAsUser(" in open(f).read()]
assert len(src) == 1, "certificate check: %d" % len(src)


def check(text, **k):
    vm = Vm(text, keychain, **k)
    vm.run("check", "run()V", [{"f$0": {"mContext": "context", "mHasCACerts": "map"}, "f$1": 10}])
    return vm


def shipped(text):
    """A finished build holds our patch already: Samsung's code again, so that every check below runs on it too."""
    new = (r"    invoke-static \{\}, Lcom/android/internal/os/BackgroundThread;->getHandler\(\)Landroid/os/Handler;\n\n"
           r"    move-result-object (v\d+)\n\n    invoke-static \{(v\d+), \1, (v\d+)\}, (Landroid/security/KeyChain;->bindAsUser"
           r"\(Landroid/content/Context;)Landroid/os/Handler;(Landroid/os/UserHandle;\)[^\n]+\n)")
    text, n = re.subn(new, r"    invoke-static {\2, \3}, \4\5", text)
    left = "Landroid/os/Handler;Landroid/os/UserHandle;)" in text or "BackgroundThread;->getHandler()" in text
    assert n < 2 and not left, "the build holds an unknown form of the patch"
    return text


with tempfile.TemporaryDirectory() as tmp:
    d = os.path.join(tmp, "smali_classes3/com/android/systemui/statusbar/policy"); os.makedirs(d)
    f = shutil.copy(src[0], d)
    before = shipped(open(f).read())
    open(f, "w").write(before)
    apply = lambda: subprocess.run([sys.executable, patch, tmp, fw], capture_output=True, text=True)
    if not os.environ.get("UNPATCHED"):
        p = apply(); assert p.returncode == 0, p.stderr
    done = open(f).read()
    # the answer still decides, and no answer is never taken for "no certificate"
    for text in (before, done):
        vm = check(text, aliases=["user:1"]); assert (vm.answers, vm.fired, vm.closed) == ({10: True}, 1, 1), vm.answers
        vm = check(text); assert (vm.answers, vm.fired, vm.closed) == ({10: False}, 1, 1), vm.answers
        for bad in ({"bound": False}, {"unlocked": False}):
            vm = check(text, aliases=["user:1"], **bad); assert (vm.answers, vm.fired) == ({}, 0), bad
    t = check(done).now
    assert t == SERVICE_UP, "main thread busy for %d ms, KeyChain up after %d ms: the background thread was blocked for %d ms" % (MAIN_FREE, SERVICE_UP, t)
    p = apply(); assert p.returncode == 0 and open(f).read() == done, "second run changes the file"
    changed = before.replace("->bindAsUser(", "->bindSomehow("); assert changed != before
    open(f, "w").write(changed); assert apply().returncode, "a changed check must stop the build"
print("ca_check_own_thread: the check waits for KeyChain only; same answers, a failed check stores nothing")
