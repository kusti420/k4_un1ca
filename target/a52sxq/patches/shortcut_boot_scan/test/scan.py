"""Interprets ShortcutService's scan of installed apps as decoded. Usage: scan.py <decoded services.jar> <patch.py>
UNPATCHED=1 keeps the decoded code: the test must then fail."""
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

REL = "com/android/server/pm/ShortcutService.smali"
src = glob.glob(sys.argv[1] + "/smali*/" + REL)
assert len(src) == 1, "ShortcutService: %d" % len(src)
NOW = 9000


def method(text, name):
    m = re.findall(r"^\.method [^\n]*\b" + re.escape(name) + r"\n(.*?)^\.end method", text, re.M | re.S)
    assert len(m) == 1, "%s: %d" % (name, len(m))
    return [l.strip() for l in m[0].split("\n") if l.strip() and not l.strip().startswith((".line", ".locals"))]


class Phone:
    """apps: name -> lastUpdateTime. user: what the last scan stored."""
    def __init__(self, text, apps, time, fp, digest="build2"):
        self.text, self.apps, self.scanned, self.restored, self.saved = text, apps, [], [], 0
        self.user = {"mLastAppScanTime": time, "mLastAppScanOsFingerprint": fp}
        self.digest = digest

    def call(self, name, *args):
        """args as registers: a long takes two"""
        code = method(self.text, name)
        label = {l: i for i, l in enumerate(code) if l.startswith(":")}
        r = {"p%d" % i: a for i, a in enumerate(args)}
        pc, res = 0, None
        for _ in range(100000):
            l = code[pc]; pc += 1
            w = l.replace(",", "").replace("{", "").replace("}", "").split()
            op = w[0]
            if op.startswith(":"): pass
            elif op == "return-void": return
            elif op == "goto": pc = label[w[1]]
            elif op == "if-ltz": pc = label[w[2]] if r[w[1]] < 0 else pc
            elif op == "if-eqz": pc = label[w[2]] if not r[w[1]] else pc
            elif op in ("const/4", "const-wide/16"): r[w[1]] = int(w[2], 16)
            elif op.startswith("move-result"): r[w[1]] = res
            elif op == "check-cast": pass
            elif op == "sub-int/2addr": r[w[1]] -= r[w[2]]
            elif op == "add-int/lit8": r[w[1]] = r[w[2]] + int(w[3], 16)
            elif op == "cmp-long": r[w[1]] = (r[w[2]] > r[w[3]]) - (r[w[2]] < r[w[3]])
            elif op == "sget-object":
                # the same in every build / different in every build
                r[w[1]] = {"Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;": "samsung",
                           "Landroid/content/pm/PackagePartitions;->FINGERPRINT:Ljava/lang/String;": self.digest}[w[2]]
            elif op.startswith("iget"): r[w[1]] = r[w[2]][w[3].split("->")[1].split(":")[0]]
            elif op.startswith("iput"): r[w[2]][w[3].split("->")[1].split(":")[0]] = r[w[1]]
            elif op.startswith("invoke"):
                a, t = [r.get(x) for x in w[1:-1]], w[-1].split("->")[1]
                if t.startswith("rescanUpdatedPackagesLocked(") or t.startswith("rescanChangedPackagesLocked("):
                    self.call(t, *a)
                elif t.startswith("getUserShortcutsLocked("): res = self.user
                elif t.startswith("injectCurrentTimeMillis("): res = NOW
                elif t.startswith("equals("): res = a[0] == a[1]
                elif t.startswith("getInstalledPackages("):
                    res = [{"lastUpdateTime": u, "applicationInfo": {"packageName": n}} for n, u in self.apps.items()]
                elif t.startswith("size("): res = len(a[0])
                elif t.startswith("get(I)"): res = a[0][a[1]]
                elif t.startswith("attemptToRestoreIfNeededAndSave("): self.restored.append(a[2])
                elif t.startswith("rescanPackageIfNeeded("):
                    assert a[2] == 1, "the scan must be forced"
                    self.scanned.append(a[1])
                elif t.startswith("scheduleSaveInner("): self.saved += 1
                else: raise AssertionError("not understood: " + l)
            else: raise AssertionError("not understood: " + l)
        raise AssertionError("no return")


def scan(text, caller, apps, time, fp, digest="build2"):
    """run the scan that `caller` starts"""
    calls = [l for l in method(text, caller) if re.search(r"->rescan(Updated|Changed)PackagesLocked\(", l)]
    assert len(calls) == 1, "%s: %s" % (caller, calls)
    p = Phone(text, apps, time, fp, digest)
    p.call(calls[0].split("->")[1], "service", 0)
    assert p.restored == p.scanned and p.saved == 1
    assert p.user["mLastAppScanTime"] == NOW
    return sorted(p.scanned), p.user["mLastAppScanOsFingerprint"]


APPS = {"old": 100, "same": 5000, "new": 6000, "system": 1}
ALL = sorted(APPS)
START = "checkPackageChanges(I)V"


def apply(root):
    return subprocess.run([sys.executable, sys.argv[2], root], capture_output=True, text=True)


with tempfile.TemporaryDirectory() as tmp:
    f = os.path.join(tmp, "smali_classes2", REL)
    os.makedirs(os.path.dirname(f))
    shutil.copy(src[0], f)
    before = open(f).read()
    if not os.environ.get("UNPATCHED"):
        r = apply(tmp)
        assert r.returncode == 0, r.stderr
    done = open(f).read()
    got = scan(done, START, APPS, 5000, "build2")
    assert got == (["new", "same"], "build2"), "start, nothing flashed: apps read %s" % got[0]
    assert scan(done, START, {"old": 100}, 5000, "build2")[0] == [], "start, no app changed"
    assert scan(done, START, APPS, 0, None) == (ALL, "build2"), "first start, or a clock that went back"
    assert scan(done, START, APPS, 5000, "build1") == (ALL, "build2"), "start after a flash"
    assert scan(done, START, APPS, 5000, "samsung") == (ALL, "build2"), "first start with this patch"
    # an app updated later is found by the time this scan stored
    assert scan(done, START, {"old": 100, "late": NOW + 1}, NOW, "build2")[0] == ["late"]
    for restore in ("applyRestore([BI)V", "applyRestoreSmartSwitch(Landroid/os/ParcelFileDescriptor;I)I"):
        assert scan(done, restore, APPS, 5000, "build2")[0] == ALL, restore
    assert apply(tmp).returncode == 0 and open(f).read() == done, "second run changes the file"
    if "rescanUpdatedPackagesLocked(IJ)V" not in before:
        open(f, "w").write(before.replace("PackageInfo;->lastUpdateTime:J", "PackageInfo;->firstInstallTime:J"))
        assert apply(tmp).returncode != 0, "a changed method must stop the build"
print("shortcut_boot_scan: start reads changed apps only; flash, first start and restore read all")
