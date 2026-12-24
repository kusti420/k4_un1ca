#!/usr/bin/env python3
"""Boots the property areas of a phone on this PC and checks that none is lost.

prop_migration.sh runs with the ROM's own init_props (arm64, under qemu-aarch64) on real area files and a real
/data/property/persistent_properties. This file plays init and libc: it creates the areas, loads the stored names, adds
and updates properties exactly like bionic's prop_area.cpp / system_properties.cpp. Then a root module packs the areas
(resetprop -c: the ksud inside the ROM's KernelSU manager when WORK_DIR has the libraries for it, else the same steps in
rebuild() below), as PlayIntegrityFix does at every post-fs-data, and the boot goes on.

What it saw on a phone (2026-12-23): persist.sys.k4.ksu_restored was the only name of its area and was deleted live. ksud
takes an area that is empty but was used for one without the 92 bytes libc keeps for the old value of an update, so the
next names started at offset 20 and the first update overwrote them.

PM_SCRIPT=FILE PM_SINGLE=1 runs an older prop_migration.sh, which had one run after load_persist_props."""
import os, pathlib, shutil, struct, subprocess, sys, tempfile, zipfile

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[4]
D, NODE, SLOT, INFO = 128, 20, 92, 96
SIZE = 128 * 1024
CONTEXTS = [("persist.sys.", "system_prop", "prefix"), ("sys.k4.ksu_uapi", "hma_config_prop", "exact"),
            ("sys.k4.ksu_manager", "hma_config_prop", "exact"), ("persist.sys.k4.ksu_restored", "hma_config_prop", "exact")]


def label(name):
    for n, c, k in CONTEXTS:
        if k == "exact" and n == name:
            return f"u:object_r:{c}:s0"
    for n, c, k in CONTEXTS:
        if k == "prefix" and name.startswith(n):
            return f"u:object_r:{c}:s0"
    return "u:object_r:default_prop:s0"


def property_info():
    """/dev/__properties__/property_info (libpropertyinfoserializer, version 1) for CONTEXTS"""
    none, b = 0xffffffff, bytearray(24)
    contexts = sorted({f"u:object_r:{c}:s0" for _, c, _ in CONTEXTS} | {"u:object_r:default_prop:s0"})

    def u(v=0):
        b.extend(struct.pack("<I", v)); return len(b) - 4

    def put(o, v): struct.pack_into("<I", b, o, v)

    def text(t):
        o = len(b); b.extend(t.encode() + b"\0"); b.extend(b"\0" * (-len(b) % 4)); return o

    def table(items):
        o = u(len(items)); at = [u() for _ in items]
        for a, t in zip(at, items):
            put(a, text(t))
        return o

    def entry(name, context):
        o = u(); u(len(name)); u(contexts.index(context) if context else none); u(0 if context else none)
        put(o, text(name)); return o

    root = {"kids": {}, "prefix": [], "exact": []}
    for name, c, kind in CONTEXTS:
        *parts, last = name.split(".")
        at = root
        for p in parts:
            at = at["kids"].setdefault(p, {"kids": {}, "prefix": [], "exact": []})
        if last:
            at[kind].append((last, f"u:object_r:{c}:s0"))
        else:
            at["context"] = f"u:object_r:{c}:s0"
    root["context"] = "u:object_r:default_prop:s0"

    def node(name, t):
        o = len(b); f = [u() for _ in range(7)]
        put(f[0], entry(name, t.get("context")))
        for k, key in enumerate(("kids", "prefix", "exact")):
            items = sorted(t[key].items()) if key == "kids" else sorted(t[key], key=lambda x: (-len(x[0]), x) if key == "prefix" else x)
            put(f[1 + 2 * k], len(items)); put(f[2 + 2 * k], len(b)); at = [u() for _ in items]
            for a, (n, x) in zip(at, items):
                put(a, node(n, x) if key == "kids" else entry(n, x))
        return o
    c, t = table(contexts), table(["string"])
    r = node("", root)
    struct.pack_into("<6I", b, 0, 1, 1, len(b), c, t, r)
    return bytes(b), contexts


class Area:
    """One area file, written the way bionic writes it"""
    def __init__(self, path):
        self.path = path; self.b = bytearray(open(path, "rb").read()) if os.path.exists(path) else self.new()

    @staticmethod
    def new(slot=True):
        b = bytearray(SIZE); struct.pack_into("<4I", b, 0, NODE + (SLOT if slot else 0), 0, 0x504f5250, 0xfc6ed0ab); return b

    def save(self):
        with open(self.path, "r+b" if os.path.exists(self.path) else "w+b") as f:
            f.write(self.b)

    def u(self, o): return struct.unpack_from("<I", self.b, D + o)[0]
    def put(self, o, v): struct.pack_into("<I", self.b, D + o, v)
    def used(self): return struct.unpack_from("<I", self.b, 0)[0]

    def alloc(self, n):
        o = self.used(); struct.pack_into("<I", self.b, 0, o + (n + 3 & ~3)); return o

    def cstr(self, o): return bytes(self.b[D + o:self.b.index(0, D + o)])

    def node(self, name):
        o = self.alloc(NODE + len(name) + 1); self.put(o, len(name)); self.b[D + o + NODE:D + o + NODE + len(name) + 1] = name + b"\0"; return o

    def find(self, name, make=False):
        """offset of the trie node of a name, None when it is not there"""
        at = 0
        for part in name.encode().split(b"."):
            link = at + 16
            while True:
                o = self.u(link)
                if not o:
                    if not make:
                        return None
                    o = self.node(part); self.put(link, o)
                if o >= SIZE - D - NODE or self.u(o) >= 256:
                    return None
                n = bytes(self.b[D + o + NODE:D + o + NODE + self.u(o)])
                if n == part:
                    break
                link = o + (8 if (len(part), part) < (len(n), n) else 12)
            at = o
        return at

    def get(self, name):
        n = self.find(name); p = self.u(n + 4) if n is not None else 0
        return self.cstr(p + 4).decode(errors="replace") if p else None

    def set(self, name, value):
        v = value.encode(); n = self.find(name, True)
        if n is None:
            return False
        p = self.u(n + 4)
        if not p:
            p = self.alloc(INFO + len(name) + 1); self.put(p, len(v) << 24); self.b[D + p + INFO:D + p + INFO + len(name) + 1] = name.encode() + b"\0"
            self.b[D + p + 4:D + p + 5 + len(v)] = v + b"\0"; self.put(n + 4, p); return True
        old = self.cstr(p + 4) + b"\0"
        self.b[D + NODE:D + NODE + len(old)] = old  # SystemProperties::Update: the dirty backup area
        self.b[D + p + 4:D + p + 5 + len(v)] = v + b"\0"; self.put(p, len(v) << 24 | (self.u(p) + 2 & 0xffffff)); return True

    def names(self):
        """{name: offset of its prop_info}; ValueError when a node lies in the backup slot or is damaged"""
        out = {}

        def walk(o, pre):
            if o and not NODE + SLOT <= o < self.used():
                raise ValueError(f"node at offset {o} lies in the backup slot or outside")
            n = self.u(o)
            if n >= 256:
                raise ValueError(f"name length {n} at offset {o}")
            me = pre + [self.b[D + o + NODE:D + o + NODE + n].decode()] if n else pre
            if self.u(o + 4):
                out[".".join(me)] = self.u(o + 4)
            for link, q in ((8, pre), (12, pre), (16, me)):
                if self.u(o + link):
                    walk(self.u(o + link), q)
        walk(0, [])
        return out


def rebuild(area):
    """ksu_props f5c0e73 sys_prop::rebuild(check) + mmap_prop_area::new_anon_from / fill_prop_from / replace_with_area"""
    names = area.names(); need = NODE + SLOT
    live = sum((INFO + len(n) + 1 + 3 & ~3) for n in names) + sum((NODE + len(p) + 1 + 3 & ~3) for p in
        {tuple(n.split(".")[:i + 1]) for n in names for i in range(n.count(".") + 1)} for p in [p[-1]])
    if area.used() == need + live:
        return  # no hole: left alone
    slot = area.u(16) != NODE if area.u(16) else area.used() == need
    new = Area.__new__(Area); new.path = area.path; new.b = Area.new(slot)
    for n, o in sorted(names.items(), key=lambda x: x[1]):
        new.set(n, area.get(n)); new.put(new.u(new.find(n) + 4), area.u(o))
    new.save()


def pack(kv):
    def field(t, v): return bytes([t]) + varint(len(v)) + v

    def varint(n): return bytes([n]) if n < 128 else bytes([n & 127 | 128, n >> 7])
    return b"".join(field(10, field(10, k.encode()) + field(18, v.encode())) for k, v in kv.items())


def unpack(b):
    out, i = {}, 0

    def field(b, i):
        n, i = b[i + 1], i + 2
        if n > 127:
            n, i = n & 127 | b[i] << 7, i + 1
        return b[i:i + n], i + n
    while i < len(b):
        r, i = field(b, i); k, j = field(r, 0); v = field(r, j)[0] if j < len(r) else b""
        out[k.decode()] = v.decode()
    return out


class Phone:
    def __init__(self, top):
        self.top = pathlib.Path(top); self.props = self.top / "props"; self.data = self.top / "data"; self.sys = self.top / "system"
        self.store_file = self.data / "property/persistent_properties"

    def area(self, name): return Area(self.props / label(name))
    def store(self): return unpack(self.store_file.read_bytes()) if self.store_file.exists() else {}
    def save(self, kv): self.store_file.write_bytes(pack(kv))

    def set(self, name, value, load=False):  # init's property service
        a = self.area(name); ok = a.set(name, value); a.save()
        if ok and name.startswith("persist.") and not load:
            self.save({**self.store(), name: value})
        return ok

    def tool(self, *cmd):
        return subprocess.run(["bwrap", "--die-with-parent", "--unshare-net", "--unshare-user", "--uid", "0", "--gid", "0",
            "--cap-add", "CAP_DAC_OVERRIDE", "--ro-bind", "/usr", "/usr", "--symlink", "usr/lib", "/lib", "--symlink", "usr/lib64", "/lib64",
            "--ro-bind", self.sys, "/system", "--bind", self.data, "/data", "--dev", "/dev", "--proc", "/proc",
            "--bind", self.props, "/dev/__properties__", QEMU, "/system/bin/linker64", *cmd],
            stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=60)

    def start(self):  # init: new areas at every boot
        shutil.rmtree(self.props, ignore_errors=True); self.props.mkdir()
        info, contexts = property_info(); (self.props / "property_info").write_bytes(info)
        for c in contexts + ["properties_serial"]:
            Area(self.props / c).save()

    def migrate(self, *args):
        rp = self.top / "rp"
        rp.write_text(f"#!/bin/sh\nexec {sys.executable} -B {pathlib.Path(__file__).resolve()} --rp {self.top} \"$@\"\n"); rp.chmod(0o755)
        r = subprocess.run(["sh", SCRIPT, *args], env={**os.environ, "PM_RESETPROP": str(rp), "PM_KMSG": str(self.top / "kmsg"),
            "PM_ABYSS_DIR": str(self.top / "abyss"), "PM_CACHE": str(self.top / "cache")}, timeout=300)
        assert r.returncode == 0

    def boot(self, module):
        self.start()
        for n, v in (("persist.sys.usb.config", "mtp"), ("ro.build.version.rom", "9.3.247"), ("persist.sys.force_sw_gles", "0")):
            self.set(n, v, True)  # build.prop
        if not SINGLE:
            self.migrate("stored")
        for n, v in self.store().items():
            self.set(n, v, True)
        self.migrate()
        self.before = {c.name: Area(c).names() for c in self.props.iterdir() if ":" in c.name}
        module()
        return [f"{c}: {n} moved from {o} to {now.get(n)}" for c, names in self.before.items()
                for now in [self.try_names(c)] for n, o in names.items() if now.get(n) != o]

    def try_names(self, c):
        try:
            return Area(self.props / c).names()
        except ValueError:
            return {}


def rp(top, *a):
    """the prop tool of prop_migration.sh: writes go to init (above), all else to the real init_props"""
    p = Phone(top)
    if len(a) == 2 and not a[0].startswith("-"):
        return 0 if p.set(*a) else 1
    r = p.tool("/system/bin/init_props", *a); sys.stdout.write(r.stdout); return r.returncode


QEMU = shutil.which("qemu-aarch64")
SCRIPT = os.environ.get("PM_SCRIPT", str(HERE.parent / "prop_migration.sh"))
SINGLE = os.environ.get("PM_SINGLE") == "1"


def main():
    if not QEMU or not shutil.which("bwrap"):
        print("SKIPPED PART: property areas with the real prop tool (needs qemu-aarch64 and bwrap)"); return 0
    bad = []; passed = 0

    def want(what, got, need):
        nonlocal passed
        if got == need: passed += 1
        else: bad.append(what); print(f"FAIL [area] {what}: got {got!r} want {need!r}")
    with tempfile.TemporaryDirectory() as t:
        p = Phone(t); (p.sys / "bin").mkdir(parents=True); (p.sys / "lib64").mkdir(); (p.data / "property").mkdir(parents=True)
        run = ROOT / "prebuilts/ichthys32/runtime"
        shutil.copy(run / "bin/linker64", p.sys / "bin"); shutil.copy(ROOT / "unica/mods/prophide/system/bin/init_props", p.sys / "bin")
        for f in ("libc.so", "libm.so", "libdl.so", "libdl_android.so"):
            shutil.copy(run / "lib64/bionic" / f, p.sys / "lib64")
        for f in (p.sys / "bin").iterdir():
            f.chmod(0o755)
        modules = [("steps of ksud", lambda: [rebuild(Area(c)) for c in p.props.iterdir() if ":" in c.name])]
        libs = [pathlib.Path(os.environ.get("WORK_DIR") or "/nonexistent") / "system/system/lib64" / f for f in ("liblog.so", "libc++.so")]
        apk = sorted((ROOT / "prebuilts/kernel/bone-machine").glob("ReSukiSU_*.apk"))
        if apk and all(f.is_file() for f in libs):
            for f in libs:
                shutil.copy(f, p.sys / "lib64")
            (p.sys / "bin/resetprop").write_bytes(zipfile.ZipFile(apk[-1]).read("lib/arm64-v8a/libksud.so")); (p.sys / "bin/resetprop").chmod(0o755)

            def real():
                r = p.tool("/system/bin/resetprop", "-c"); assert r.returncode == 0, r.stderr
            modules.append(("ksud of the ROM's manager", real))
        else:
            print("SKIPPED PART: the ROM manager's own ksud (needs WORK_DIR with liblog.so and libc++.so); its steps are used instead")
        for who, module in modules:
            # an updating phone: a name to carry over, one without a reader, one alone in its area
            p.save({"persist.sys.k4.wifiwatch": "0", "persist.sys.gphotos_props": "false", "persist.sys.k4.ksu_restored": "35341@179805782641",
                    "persist.unica.logcat_cache": "1", "persist.sys.timezone": "Europe/Tallinn"})
            for n in (1, 2):
                at = f"{who}, boot {n}"
                want(f"{at}: the module moves no live property", p.boot(module), [])
                want(f"{at}: kernel interface", p.set("sys.k4.ksu_uapi", "5"), True)
                for v in ("1798057826415", "1798058361522"):
                    want(f"{at}: manager {v}", p.set("sys.k4.ksu_manager", v), True)
                want(f"{at}: zone", p.set("persist.sys.timezone", f"Etc/GMT+{n}"), True)
                for c in sorted(p.props.iterdir()):
                    if ":" in c.name:
                        try: Area(c).names(); why = None
                        except (ValueError, UnicodeDecodeError) as e: why = str(e)
                        want(f"{at}: area {c.name} is whole", why, None)
                for name, v in (("sys.k4.ksu_uapi", "5"), ("sys.k4.ksu_manager", "1798058361522"), ("persist.sys.timezone", f"Etc/GMT+{n}"),
                                ("persist.sys.wifi_dp_watchdog", "0"), ("persist.logcat_cache", "1"), ("persist.sys.usb.config", "mtp"), ("ro.build.version.rom", "9.3.247")):
                    want(f"{at}: {name}", p.area(name).get(name), v)
            want(f"{who}: stored names after two boots", p.store(), {"persist.sys.timezone": "Etc/GMT+2", "persist.sys.wifi_dp_watchdog": "0", "persist.logcat_cache": "1"})
    print(f"area: {passed} passed, {len(bad)} failed ({', '.join(w for w, _ in modules)})")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(rp(*sys.argv[2:]) if sys.argv[1:2] == ["--rp"] else main())
