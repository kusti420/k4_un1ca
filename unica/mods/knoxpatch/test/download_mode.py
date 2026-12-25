#!/usr/bin/env python3
"""Auto Blocker never locks download mode: its writer and the service, run from their smali against a fake vault.

Usage: download_mode.py [--unpatched] [decoded system directory of a ROM]
The bootloader blocks Odin when the first byte of the vault RAMPART is 1 (abl of the A52s, 0x24044-0x24060).
"""
import re
import sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE / "../../hma/src/test"), str(HERE / "..")]
from smali_vm import VM, Obj, methods  # noqa: E402
from vault_guard import patch  # noqa: E402

args = sys.argv[1:]
unpatched = "--unpatched" in args
rom = Path([a for a in args if a != "--unpatched"][0]) if args != ["--unpatched"] and args else None
SVC = "Lcom/android/server/VaultKeeperService;"
MGR = "Lcom/samsung/android/service/vaultkeeper/VaultKeeperManager;"
IFACE = "Lcom/samsung/android/service/vaultkeeper/IVaultKeeperService;"
failures = []


def check(name, got, want):
    print("ok  " if got == want else "FAIL", name, "" if got == want else "got %r, want %r" % (got, want))
    if got != want:
        failures.append(name)


def text(name, path):
    if rom is None:
        return (HERE / name).read_text()
    found = list(rom.glob(path))
    assert len(found) == 1, (path, found)
    return found[0].read_text()


APP = "app/Rampart/Rampart.apk/smali"
service = text("VaultKeeperService.smali", "framework/services.jar/smali*/com/android/server/VaultKeeperService.smali")
if not unpatched and rom is None:
    service = patch(service)
code = {k: v for k, v in methods(text("Rampart_l9_d.smali", APP + "/l9/d.smali"), "Ll9/d;").items() if k.endswith("->r(I)V")}
code.update({k: v for k, v in methods(text("Rampart_h5_e.smali", APP + "/h5/e.smali"), "Lh5/e;").items()
             if re.search(r"->[bc]\(", k)})
code.update({k: v for k, v in methods(text("VaultKeeperManager.smali",
             "framework/framework.jar/smali*/com/samsung/android/service/vaultkeeper/VaultKeeperManager.smali"), MGR).items()
             if re.search(r"->(write|initialize)\(", k)})
assert len(code) == 7 or rom, sorted(code)
code.update({k: v for k, v in methods(service, SVC).items()
             if re.search(r"->(write|initialize|autoBlockerDataAllowed)\(", k)})


def phone(first, vault="RAMPART", size=4):
    """A phone whose vault starts with this byte: the VM, the vaults and the manager of the app."""
    vaults = {vault: [first] + [7] * (size - 1)}
    vm = None

    def write(service, client, name, kind, data, *signed):
        vaults[name] = list(data)
        return 0

    def initialize(service, client, name, key, data, signed):
        vaults[name] = list(data)
        return 0

    def binder(call):
        return lambda svc, *rest: vm.call(SVC + call, svc, *rest)

    mocks = {
        MGR + "->read": lambda m, kind: list(vaults[m.mVaultName]) if m.mVaultName in vaults else None,
        IFACE + "->write": binder("->write(Ljava/lang/String;I[B[B[B)I"),
        IFACE + "->initialize": binder("->initialize(Ljava/lang/String;[B[B[B[B)I"),
        SVC + "->getPackageName": lambda s, name: "com.samsung.android.rampart",
        SVC + "->nativeWrite": write,
        SVC + "->nativeInitialize": initialize,
        "Ljava/lang/String;->startsWith": lambda s, p: s.startswith(p),
        "Ljava/lang/Integer;->valueOf": lambda v: v,
        "Ljava/lang/Integer;->intValue": lambda v: v,
        "Ljava/lang/StringBuilder;-><init>": lambda b, s: b.append(s),
        "Ljava/lang/StringBuilder;->append": lambda b, v: b.append(str(v)) or b,
        "Ljava/lang/StringBuilder;->toString": "".join,
        "Lk7/j;->f": lambda v, n: None,
        "Landroid/util/Log;->println": lambda *a: 0,
        "Landroid/util/Slog;->i": lambda *a: 0,
        "Landroid/util/Slog;->w": lambda *a: 0,
        "Landroid/util/Slog;->e": lambda *a: 0,
        "Landroid/os/Handler;->obtainMessage": lambda h, what: what,
        "Landroid/os/Handler;->sendMessage": lambda h, m: 1,
        "Ljava/util/concurrent/locks/ReentrantLock;->tryLock": lambda *a: 1,
        "Ljava/util/concurrent/locks/ReentrantLock;->unlock": lambda *a: None,
        "Ljava/lang/System;->arraycopy": lambda src, i, dst, j, n: dst.__setitem__(slice(j, j + n), src[i:i + n]),
    }
    svc = Obj(SVC, mServiceSupport=1, mLock=Obj("lock"), mHandler=Obj("handler"), mWakeLock=Obj("wakelock"))
    manager = Obj(MGR, mVaultName=vault, mService=svc)
    vm = VM(code, mocks, {"Lh5/e;->a:" + MGR: manager,
                          "Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;": "s"})
    return vm, vaults, manager, svc


for before in (0, 1):
    vm, vaults, _, _ = phone(before)
    vm.call("Ll9/d;->r(I)V", 1)
    check("the app switches the block on, vault was %d: nothing written" % before, vaults["RAMPART"], [before, 7, 7, 7])
    vm, vaults, _, _ = phone(before)
    vm.call("Ll9/d;->r(I)V", 0)
    check("the app switches the block off, vault was %d: cleared" % before, vaults["RAMPART"], [0, 7, 7, 7])

WRITE = SVC + "->write(Ljava/lang/String;I[B[B[B)I"
INIT = SVC + "->initialize(Ljava/lang/String;[B[B[B[B)I"
for kind in (1, 2):
    for data in ([1], [1, 0, 0, 0], [2], [-1, 0]):
        vm, vaults, _, svc = phone(0)
        check("any client, type %d, %s: refused" % (kind, data), (vm.call(WRITE, svc, "RAMPART", kind, data, None, None), vaults["RAMPART"]),
              (-0x6a, [0, 7, 7, 7]))
    vm, vaults, _, svc = phone(1)
    check("any client, type %d, [0]: cleared" % kind, (vm.call(WRITE, svc, "RAMPART", kind, [0], None, None), vaults["RAMPART"]), (0, [0]))
vm, vaults, _, svc = phone(0)
check("a signed write is refused as well", (vm.call(WRITE, svc, "RAMPART", 1, [1], [5], [6]), vaults["RAMPART"]), (-0x6a, [0, 7, 7, 7]))
vm, vaults, _, svc = phone(0)
check("initialize cannot bring the block either", (vm.call(INIT, svc, "RAMPART", [3] * 32, [1], [5], [6]), vaults["RAMPART"]),
      (-0x6a, [0, 7, 7, 7]))
for name in ("WIFI", "FMM", "AASA"):
    vm, vaults, _, svc = phone(0, name)
    check("vault %s is written as before" % name, (vm.call(WRITE, svc, name, 1, [1, 2], None, None), vaults[name]), (0, [1, 2]))
    vm, vaults, _, svc = phone(0, name)
    check("vault %s is initialized as before" % name, (vm.call(INIT, svc, name, [3] * 32, [1, 2], [5], [6]), vaults[name]), (0, [1, 2]))

if rom is not None:
    hits = {}
    for f in (rom / APP).rglob("*.smali"):
        body = f.read_text(errors="replace")
        for what in ("Lh5/e;->c([B)", MGR + "->write(", MGR + "->initialize(", MGR + "->destroy("):
            if what in body:
                hits.setdefault(what, []).append(str(f.relative_to(rom / APP)))
    check("the app has one writer", hits, {"Lh5/e;->c([B)": ["l9/d.smali"], MGR + "->write(": ["h5/e.smali"]})
sys.exit("%d failed" % len(failures) if failures else 0)
