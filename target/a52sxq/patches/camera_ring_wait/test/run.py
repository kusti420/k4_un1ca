#!/usr/bin/env python3
"""The camera library patch: exact bytes on a stand-in with the real layout, refusal of anything else, and that
CAVE_CODE is cave.S. With the stock library at hand (FW_DIR or the main checkout) the same on the real file."""
import os
import re
import shutil
import struct
import subprocess
import sys
import tempfile
from pathlib import Path

sys.dont_write_bytecode = True
MOD = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(MOD))
import patch as P  # noqa: E402


def standin():
    d = bytearray(P.PAD_END + 0x1000)
    d[:6] = b"\x7fELF\x02\x01"
    struct.pack_into("<Q", d, 32, 64)
    struct.pack_into("<H", d, 56, 2)
    size = P.CAVE - P.CODE
    struct.pack_into("<IIQQQQQQ", d, 64, 1, 5, P.CODE, P.CODE, P.CODE, size, size, 0x1000)
    struct.pack_into("<IIQQQQQQ", d, 120, 4, 4, 0x200, 0x200, 0x200, 36, 36, 4)
    d[0x200:0x224] = struct.pack("<III", 4, 20 - 4, 3) + b"GNU\0" + bytes.fromhex(P.BUILD_ID)
    for at, old, _ in P.EDITS:
        d[at:at + 4] = bytes.fromhex(old)
    return bytes(d)


def refused(d, why):
    try:
        P.patched(d)
    except ValueError as e:
        assert why in str(e), e
        return
    raise AssertionError("accepted: " + why)


def target(at, insn):
    v = struct.unpack("<I", bytes.fromhex(insn))[0]
    kind, off = v >> 26, v & 0x3FFFFFF
    if v >> 24 in (0x34, 0x35, 0xB4, 0xB5):
        kind, off = "cb", v >> 5 & 0x7FFFF
        return kind, at + 4 * (off - (1 << 19) if off >> 18 else off)
    return kind, at + 4 * (off - (1 << 26) if off >> 25 else off)


def check(d):
    n = P.patched(d)
    changed = {i for i in range(0, len(d), 4) if d[i:i + 4] != n[i:i + 4]}
    allowed = {at for at, _, _ in P.EDITS} | set(range(P.CAVE, P.CAVE + len(P.CAVE_CODE), 4))
    ph = struct.unpack_from("<Q", d, 32)[0]
    allowed |= set(range(ph, ph + 56 * struct.unpack_from("<H", d, 56)[0], 4))
    assert len(n) == len(d) and changed <= allowed, sorted(changed - allowed)[:4]
    refused(n, "code segment")
    refused(d.replace(bytes.fromhex(P.BUILD_ID), bytes(16)), "BuildId")
    for at, _, _ in P.EDITS:
        refused(d[:at] + b"\0\0\0\0" + d[at + 4:], hex(at))
    refused(d[:P.CAVE] + b"\1" + d[P.CAVE + 1:], "no room")
    return n


stand = standin()
check(stand)
print("ok: only the reviewed bytes change; another build, changed code and a second run are refused")

assert target(*P.EDITS[0][::2]) == (0x25, P.CAVE), "bl cave"
assert target(*P.EDITS[0][:2]) == (0x25, 0x5324E0), "bl pthread_mutex_lock"
for i, (at, old, new) in enumerate(P.EDITS[1:]):
    # each wait is skipped with the very branch Samsung takes itself; the polls (backward cbz) leave the loop instead
    kind, to = target(at, new)
    assert kind == 5 and to != at, hex(at)
    if to > at:
        assert target(at, old) == ("cb", to), hex(at)
print("ok: every wait under the lock takes the library's own branch past it")

mc, objcopy = shutil.which("llvm-mc"), shutil.which("llvm-objcopy")
assert mc and objcopy, "llvm-mc and llvm-objcopy are needed to compare cave.S"
with tempfile.TemporaryDirectory() as t:
    subprocess.run([mc, "-triple=aarch64", "-filetype=obj", MOD / "cave.S", "-o", t + "/o"], check=True)
    subprocess.run([objcopy, "-O", "binary", "--only-section=.text", t + "/o", t + "/b"], check=True)
    assert Path(t, "b").read_bytes() == P.CAVE_CODE, "CAVE_CODE is not cave.S"
    lib = Path(t, "lib.so")
    lib.write_bytes(bytes(4) + stand[4:])
    r = subprocess.run([sys.executable, MOD / "patch.py", lib], capture_output=True, text=True)
    assert r.returncode == 1 and lib.read_bytes()[:4] == bytes(4), r
print("ok: CAVE_CODE is cave.S, and the build stops on a file that does not match")


class Cpu:
    """Runs cave.S (just compared with CAVE_CODE) on sparse memory; library calls go to the case."""
    CC = {"eq": lambda n, z, c: z, "ne": lambda n, z, c: not z, "hs": lambda n, z, c: c}

    def __init__(self, text, lib):
        self.lib, self.mem, self.r, self.code, self.labels = lib, {}, [0] * 32, [], []
        for line in text.split(".endm")[1].splitlines():
            line = line.split("//")[0].strip()
            if line.startswith(".") or not line:
                continue
            if ":" in line:
                name, line = line.split(":", 1)
                self.labels.append((name, len(self.code)))
            if line.strip():
                op, _, rest = line.strip().partition(" ")
                self.code.append((op, [a.strip() for a in re.split(r",(?![^\[]*\])", rest)]))

    def ld(self, a, n):
        assert a % 4 == 0 and a > 0xFFF, "bad address %#x" % a
        return sum(self.mem.get(a + i, 0) << 8 * i for i in range(0, n, 4))

    def st(self, a, v, n):
        for i in range(0, n, 4):
            self.mem[a + i] = v >> 8 * i & 0xFFFFFFFF

    def get(self, x):
        if x[0] == "#":
            return int(x[1:], 0)
        v = 0 if x[1:] == "zr" else self.r[31 if x == "sp" else int(x[1:])]
        return v & 0xFFFFFFFF if x[0] == "w" else v

    def put(self, x, v):
        if x[1:] != "zr":
            self.r[31 if x == "sp" else int(x[1:])] = v & (0xFFFFFFFF if x[0] == "w" else (1 << 64) - 1)

    def where(self, name, pc):
        if name[:-1].isdigit():
            hits = [at for n, at in self.labels if n == name[:-1]]
            return min(a for a in hits if a > pc) if name[-1] == "f" else max(a for a in hits if a <= pc)
        return dict(self.labels)[name]

    def addr(self, a):
        """[base, offset]{!} or [base], #post: address, and the base's new value"""
        inner, tail = re.match(r"\[(.*?)\](.*)", ", ".join(a)).groups()
        base, *off = [p.strip() for p in inner.split(",")]
        at = self.get(base)
        if off:
            at += self.get(off[0]) << (int(off[1].split("#")[1]) if len(off) > 1 else 0)
        if tail.startswith("!"):
            self.put(base, at)
        elif tail:
            self.put(base, at + self.get(tail.strip(", ")))
        return at

    def run(self):
        pc, z, c = 0, False, False
        for _ in range(5000):
            op, a = self.code[pc]
            pc += 1
            g = self.get
            if op == "callto":
                kind, name = op and a[0].split()[0], a[-1]
                self.lib(self, name)
                if kind == "b":
                    return
                self.r[1:19] = [0xBAD0BAD0BAD1] * 18  # a call may change these
                self.r[30] = pc
            elif op in ("stp", "ldp"):
                n = 4 if a[0][0] == "w" else 8
                at = self.addr(a[2:])
                for i in (0, 1):
                    self.st(at + n * i, g(a[i]), n) if op == "stp" else self.put(a[i], self.ld(at + n * i, n))
            elif op in ("str", "ldr"):
                n = 4 if a[0][0] == "w" else 8
                at = self.addr(a[1:])
                self.st(at, g(a[0]), n) if op == "str" else self.put(a[0], self.ld(at, n))
            elif op == "mov":
                self.put(a[0], g(a[1]))
            elif op in ("add", "sub", "and"):
                v = g(a[2]) << (int(a[3].split("#")[1]) if len(a) > 3 else 0)
                self.put(a[0], {"add": g(a[1]) + v, "sub": g(a[1]) - v, "and": g(a[1]) & v}[op])
            elif op == "udiv":
                self.put(a[0], g(a[1]) // g(a[2]))
            elif op == "msub":
                self.put(a[0], g(a[3]) - g(a[1]) * g(a[2]))
            elif op == "umaddl":
                self.put(a[0], g(a[3]) + g(a[1]) * g(a[2]))
            elif op == "cmp":
                z, c = g(a[0]) == g(a[1]), g(a[0]) >= g(a[1])
            elif op == "ccmp":
                assert a[2] == "#4"
                z, c = (g(a[0]) == g(a[1]), g(a[0]) >= g(a[1])) if self.CC[a[3]](0, z, c) else (True, False)
            elif op == "csinc":
                self.put(a[0], g(a[1]) if self.CC[a[3]](0, z, c) else g(a[2]) + 1)
            elif op in ("cbz", "cbnz"):
                pc = self.where(a[1], pc) if (g(a[0]) == 0) == (op == "cbz") else pc
            elif op == "bl":
                self.r[30], pc = pc, self.where(a[0], pc)
            elif op == "ret":
                pc = self.r[30]
            elif op == "b" or self.CC[op[2:]](0, z, c):
                pc = self.where(a[0], pc)
        raise AssertionError("the cave does not end")


THIS, RESULT, OUT, SP = 0x10000000, 0x20000000, 0x20001000, 0x30000000
RDI, FD = (0x7D2D8, 0x30, 0x20, 0x80600), (0x7D528, 0x10, 4, 0x80628)  # frames, stride, state, lock block


def case(streams=(), session=0, meta=0, frame=94, hr=0, busy=(), after=1, sent=0, size=12):
    """One result; the photo lets go of the slots in `busy` after so many waits (0 = never). Returns waits made."""
    held, waits = [], []

    def lib(cpu, name):
        x0 = cpu.r[0]
        if name == "LOCK":
            assert x0 not in held
            held.append(x0)
        elif name == "UNLOCK":
            held.remove(x0)
        else:
            block = next(b for b in (RDI, FD) if x0 == 0xC000 + b[3] % 0x100 * 16 + 8)
            assert held == [x0 - 8 + 4] and cpu.r[1] == x0 - 8 + 4, "waits with another lock held"
            assert cpu.r[2] == 3000
            assert cpu.ld(THIS + block[3] + 0x20, 4) == frame - 12, "the release would not signal"
            waits.append(block)
            done = after and waits.count(block) >= after
            if done:
                cpu.st(THIS + block[0] + frame % 12 * block[1] + block[2], 0, 4)
            cpu.r[0] = 0 if done or after else 9

    cpu = Cpu((MOD / "cave.S").read_text(), lib)
    cpu.st(THIS + 0x7D5F4, size, 4)
    for i, s in enumerate((0x51000, 0x52000)):
        cpu.st(THIS + 0xAF898 + 8 * i, s, 8)
    cpu.st(THIS + 0xAF8C0, 0x53000, 8)
    for b in (RDI, FD):
        for i, v in ((0, 0), (0x10, 4), (0x18, 8)):
            cpu.st(THIS + b[3] + i, 0xC000 + b[3] % 0x100 * 16 + v, 8)
        for slot in range(12):
            cpu.st(THIS + b[0] + slot * b[1], frame - 12 if slot == frame % 12 else 1, 4)
            cpu.st(THIS + b[0] + slot * b[1] + b[2], 2 if slot == frame % 12 and b in busy else 1, 4)
            if b is RDI:
                cpu.st(THIS + 0x7D2E0 + slot * 0x30, 0x77000, 8)
    cpu.st(THIS + 0x18CA84 + (frame - 12 & 255) * 4, hr, 4)
    cpu.st(THIS + 0xBFE88 + (frame & 255) * 4, sent, 4)
    cpu.st(RESULT, frame, 4)
    cpu.st(RESULT + 0x10, len(streams), 4)
    cpu.st(RESULT + 0x18, OUT, 8)
    cpu.st(RESULT + 0x50, meta, 8)
    for i, s in enumerate(streams):
        cpu.st(OUT + 0x70 * i + 8, s, 8)
    cpu.r[:] = [0x1111 * i for i in range(32)]
    cpu.r[0], cpu.r[22], cpu.r[27], cpu.r[28], cpu.r[31] = 0xD000, RESULT, session, THIS, SP
    before = cpu.r[19:32]
    cpu.run()
    assert held == [0xD000], "must end holding the result lock and nothing else"
    assert cpu.r[19:32] == before, "a register of the caller changed"
    return waits


RAW, RAW2, FACE, OTHER = 0x51000, 0x52000, 0x53000, 0x54000
both = (RDI, FD)
for want, args in (
        ([], dict(streams=(RAW, FACE), meta=1)),                      # slot free: nothing to wait for
        ([RDI], dict(streams=(RAW,), busy=both)),
        ([RDI], dict(streams=(OTHER, RAW2), busy=both)),
        ([FD], dict(streams=(FACE,), busy=both)),
        ([RDI, FD], dict(streams=(RAW, FACE), meta=1, busy=both)),    # the ordinary preview result
        ([RDI, RDI], dict(streams=(RAW,), busy=both, after=2)),       # woken early: waits on
        ([RDI], dict(streams=(RAW,), busy=both, after=0)),            # never freed: one time limit, then on
        ([], dict(streams=(OTHER,), busy=both)),
        ([], dict(meta=1, busy=both)),
        ([RDI], dict(meta=1, sent=1, busy=both)),                     # metadata that goes into the slot
        ([], dict(meta=1, sent=1, session=1, busy=both)),             # the photo's own result never waits
        ([], dict(streams=(RAW, FACE), hr=1, busy=both)),
        ([], dict(streams=(RAW,), size=0, busy=both))):
    assert case(**args) == want, (args, want)
print("ok: the added code, executed: waits only for a slot in use, holding no result lock, and ends with it held")

main = subprocess.run(["git", "-C", MOD, "rev-parse", "--path-format=absolute", "--git-common-dir"],
                      capture_output=True, text=True).stdout.strip()
fw = Path(os.environ.get("FW_DIR") or Path(main).parent / "out/fw")
real = fw / "SM-A528B_BTU/vendor/lib64/hw/com.qti.chi.override.so"
if real.is_file():
    check(real.read_bytes())
    print("ok: the stock library takes the patch")
else:
    print("note: no unpacked stock firmware here, the real file is checked by the build itself")
