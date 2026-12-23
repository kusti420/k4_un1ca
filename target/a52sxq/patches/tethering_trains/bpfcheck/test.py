#!/usr/bin/env python3
# Host test of a52_bpfcheck on the real module objects in ../known (and copies of them broken on purpose).
import glob, os, shutil, struct, subprocess, sys, tempfile
sys.dont_write_bytecode = True
here = os.path.dirname(os.path.abspath(__file__))
known, teth = here + "/../known", here + "/../../tethering"
sys.path[:0] = [here, teth]
from bpf_union import Elf
from gen_facts import facts
fails = 0
def eq(what, got, want):
    global fails
    ok = got == want
    fails += not ok
    print(("ok   " if ok else "FAIL ") + what + ("" if ok else f": got {got!r}, want {want!r}"))
eq("kernel_facts.h matches check_netd.py", open(here + "/kernel_facts.h").read(), facts())
tmp = tempfile.mkdtemp()
exe = tmp + "/bpfcheck"
subprocess.run(["clang", "-Wall", "-Werror", "-Wno-unused-but-set-variable", "-fsanitize=address,undefined",
                "-fno-sanitize-recover=all", "-o", exe, here + "/a52_bpfcheck.c"], check=True)
env = dict(os.environ, ASAN_OPTIONS="detect_leaks=0:exitcode=99")
OBJS = ("netd", "offload", "test", "clatd", "dscpPolicy")
def module(tag):
    d = tempfile.mkdtemp(dir=tmp)
    for o in OBJS:
        shutil.copy(f"{known}/{tag}_{o}.o", f"{d}/{o}.o")
    return d
def run(d, ours="netd_a52rb.o"):
    r = subprocess.run([exe, d, ours if "/" in ours else f"{teth}/{ours}"], capture_output=True, text=True, errors="replace", env=env)
    return r.returncode, r.stdout.strip()
# the object the frozen loader picks, as tethering/customize.sh installs it (ringbuf kernel)
DEFAULT = sys.argv[1] if len(sys.argv) > 1 else "netd_a52rb_train.o"
def ours_for(ver):
    f = f"netd_a52_{ver}.o"
    return f if os.path.exists(f"{teth}/{f}") else DEFAULT
DEFAULT = sys.argv[1] if len(sys.argv) > 1 else "netd_a52rb_train.o"
for tag in ("371021120_factory", "372038420_train", "373041100_train", "373511120_train"):
    ver = tag.split("_")[0]
    rc, out = run(module(tag), ours_for(ver))
    eq(f"real module {ver} with its loader object ({ours_for(ver)})", (rc, out if rc else ""), (0, ""))
# an update of the same interface under a version no list has: no list needed
rc, out = run(module("372038420_train"), DEFAULT)
eq("unlisted version with a compatible module", rc, 0)
# 26Q4 modules under a new version number get the default object: really incompatible
for tag in ("373041100_train", "373511120_train"):
    rc, out = run(module(tag), DEFAULT)
    eq(f"{tag} under an unknown version (default object): no", rc, 1)
    print("     " + out)
def patch(obj, section, offset, data, tag="372038420_train"):
    d = module(tag); p = f"{d}/{obj}.o"; raw = bytearray(open(p, "rb").read())
    e = Elf(bytes(raw)); i = e.idx(section)
    at = e.sh[i]["off"] + offset
    raw[at:at + len(data)] = data
    open(p, "wb").write(raw)
    return d
code = next(n for n in Elf(open(f"{known}/372038420_train_clatd.o", "rb").read()).names if "/" in n and not n.startswith("."))
rc, out = run(patch("clatd", code, 0, bytes([0x85, 0, 0, 0]) + struct.pack("<i", 900)), DEFAULT)
eq("a helper 5.4 lacks: no", (rc, "helper 900" in out), (1, True))
rc, out = run(patch("test", ".android_maps", 0, struct.pack("<I", 33)), DEFAULT)
eq("a map type 5.4 lacks: no", (rc, "type 33" in out), (1, True))
d = module("372038420_train"); os.unlink(d + "/clatd.o")
eq("a missing object: cannot tell", run(d, DEFAULT)[0], 2)
for n, blob in (("empty", b""), ("text", b"not an ELF file" * 20), ("cut", open(f"{known}/372038420_train_netd.o", "rb").read()[:5000])):
    d = module("372038420_train"); open(d + "/netd.o", "wb").write(blob)
    eq(f"{n} netd.o: cannot tell", run(d, DEFAULT)[0], 2)
# damaged input never crashes it (ASan/UBSan build)
import random
random.seed(1); bad = []
base = module("373511120_train")
for k in range(400):
    o = OBJS[k % 5]; p = f"{base}/{o}.o"; orig = open(p, "rb").read(); raw = bytearray(orig)
    for _ in range(random.choice((1, 4, 16))):
        raw[random.randrange(len(raw))] = random.randrange(256)
    open(p, "wb").write(raw)
    rc, out = run(base, "netd_a52_373511120.o")
    if rc not in (0, 1, 2): bad.append((k, o, rc))
    open(p, "wb").write(orig)
eq("400 damaged modules: always a verdict", bad, [])
shutil.rmtree(tmp)
sys.exit(1 if fails else 0)
