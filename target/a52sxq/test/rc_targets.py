#!/usr/bin/env python3
"""Entries in init, VINTF and permission files of a built ROM that point at something the phone does not have.

usage: rc_targets.py WORK_DIR [--apex DIR] [--compare LABEL=DIR]... [--names LABEL=FILE]... [--scan] [--tsv FILE]
       rc_targets.py --selftest

WORK_DIR   unpacked partitions (system, vendor, product, odm)
--apex     unpacked APEX payloads, DIR/<apex name>/...; without it /apex paths count as unknown, never as missing
--compare  the same check on stock and donor firmware; hits they share are marked
--names    words found in a kernel (image and modules), one per line: lists /sys, /proc and /dev names none of them has
--scan     also search every program and dex file for property writers and HAL providers (slow, about 4 GB read)

Exit 0: ran, hits are a list to judge and not a verdict. Exit 2: could not look.
"""
import argparse
import collections
import io
import os
import re
import struct
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

RUNTIME = ("/data", "/cache", "/mnt", "/efs", "/dev", "/sys", "/proc", "/config", "/metadata", "/storage", "/omr",
           "/prism", "/optics", "/carrier", "/spu", "/linkerconfig", "/acct", "/tmp", "/sdcard", "/keyrefuge", "/postinstall")
START = {"start", "stop", "restart", "enable", "exec_start"}


class Tree:
    """The phone's file tree over the unpacked partitions."""

    def __init__(self, work, apex=None):
        self.work, self.apex = Path(work), Path(apex) if apex else None
        if not (self.work / "system/system").is_dir():
            sys.exit(f"cannot look: no system/system in {work}")
        self.props = {"ro.hardware": "qcom", "ro.zygote": "zygote64"}
        for f in sorted(self.work.glob("**/build.prop")) + sorted(self.work.glob("vendor/*.prop")):
            for line in f.read_text(errors="replace").splitlines():
                k, eq, v = line.partition("=")
                if eq and not k.startswith("#"):
                    self.props.setdefault(k.strip(), v.strip())

    def real(self, path):
        for top in ("vendor", "product", "odm"):
            for alias in (f"/{top}/", f"/system/{top}/"):
                if (path + "/").startswith(alias):
                    return self.work / top / path[len(alias):]
        if (path + "/").startswith("/system_ext/"):
            return self.work / "system/system/system_ext" / path[12:]
        return self.work / "system" / path.lstrip("/")

    def exists(self, path, depth=0):
        """True, False, or None when the image alone cannot tell."""
        if "$" in path or depth > 8:
            return None
        if path.startswith("/apex/"):
            if not self.apex:
                return None
            return (self.apex / path[6:]).exists()
        if any((path + "/").startswith(r + "/") for r in RUNTIME):
            return None
        parts, cur = path.strip("/").split("/"), ""
        for i, part in enumerate(parts):
            cur += "/" + part
            at = self.real(cur)
            if at.is_symlink():
                to = os.readlink(at)
                to = to if to.startswith("/") else os.path.normpath(os.path.dirname(cur) + "/" + to)
                return self.exists("/".join([to] + parts[i + 1:]), depth + 1)
            if not at.exists():
                return False
        return True

    def expand(self, text):
        def one(m):
            name, _, default = m.group(1).partition(":-")
            return self.props.get(name, default or m.group(0))
        return re.sub(r"\$\{([^}]+)\}", one, text)

    def rc_files(self):
        """(phone path, file) for all files init reads, following imports; missing imports as (importer, path)."""
        todo, seen, missing = ["/system/etc/init/hw/init.rc"], [], []
        for d in ("system/system/etc/init", "system/system/system_ext/etc/init", "vendor/etc/init", "odm/etc/init",
                  "product/etc/init"):
            phone = "/" + d.replace("system/system/system_ext", "system_ext").replace("system/system", "system")
            todo += [f"{phone}/{f.name}" for f in sorted((self.work / d).glob("*")) if f.is_file()]
        if self.apex:
            todo += ["/apex/" + str(f.relative_to(self.apex)) for f in sorted(self.apex.glob("*/etc/*rc"))]
        while todo:
            phone = todo.pop(0)
            if phone in [p for p, _ in seen]:
                continue
            real = self.apex / phone[6:] if phone.startswith("/apex/") else self.real(phone)
            seen.append((phone, real))
            for line in real.read_text(errors="replace").splitlines():
                w = line.split()
                if len(w) == 2 and w[0] == "import":
                    to = self.expand(w[1])
                    if self.exists(to) is False:
                        missing.append((phone, w[1]))
                    elif self.exists(to) and self.real(to).is_file():
                        todo.append(to)
        return seen, missing


class Service:
    def __init__(self, name, args, where):
        self.name, self.args, self.where = name, args, where
        self.classes, self.disabled, self.oneshot, self.interfaces = ["default"], False, False, []


def parse(files):
    services, actions, hits, cur = {}, [], [], None
    for phone, real in files:
        text = real.read_text(errors="replace").replace("\\\n", " ")
        kind = None
        for n, line in enumerate(text.splitlines(), 1):
            w = line.split()
            if not w or w[0].startswith("#"):
                continue
            where = f"{phone}:{n}"
            if w[0] == "service" and len(w) > 2:
                kind, cur = "service", Service(w[1], w[2:], where)
                old = services.get(cur.name)
                cur.old = old
                if old is None:
                    services[cur.name] = cur
            elif w[0] == "on":
                kind, cur = "on", (" ".join(w[1:]), where, [])
                actions.append(cur)
            elif w[0] == "import":
                kind = None
            elif kind == "service":
                if w[0] == "class":
                    cur.classes = w[1:]
                elif w[0] == "disabled":
                    cur.disabled = True
                elif w[0] == "oneshot":
                    cur.oneshot = True
                elif w[0] == "interface":
                    cur.interfaces.append("/".join(w[1:]))
                elif w[0] == "override":
                    services[cur.name] = cur
                elif w[0] == "onrestart":
                    actions.append((f"restart of {cur.name}", where, [(where, w[1:])]))
            elif kind == "on":
                cur[2].append((where, w))
    for s in list(services.values()):
        if s.old is not None and s.old is not services[s.name]:
            continue
    return services, actions


def init_hits(tree):
    files, missing = tree.rc_files()
    services, actions = parse(files)
    for importer, path in missing:
        yield "import", path, importer, ""
    started, classes = set(), set()
    for _, _, commands in actions:
        for _, w in commands:
            if w[0] in ("start", "enable", "restart", "exec_start") and len(w) > 1:
                started.add(w[1])
            if w[0] in ("class_start", "class_restart") and len(w) > 1:
                classes.add(w[-1])
    for s in services.values():
        exe = tree.expand(s.args[0])
        if tree.exists(exe) is False:
            how = "class " + ",".join(s.classes) if not s.disabled else \
                "started by rc" if s.name in started else "disabled, no start in any rc"
            yield "service-binary", f"{s.name} {exe}", s.where, how
        if not s.disabled and s.name not in started and not set(s.classes) & classes:
            yield "service-class", s.name, s.where, "class " + ",".join(s.classes) + " is never started"
    for trigger, _, commands in actions:
        for where, w in commands:
            if w[0] in START and len(w) > 1 and "$" not in w[1] and w[1] not in services:
                yield "service-name", f"{w[0]} {w[1]}", where, "on " + trigger
            elif w[0] in ("exec", "exec_background") and "--" in w:
                exe = tree.expand(w[w.index("--") + 1])
                if tree.exists(exe) is False:
                    yield "exec-binary", exe, where, "on " + trigger
            elif w[0] in ("chmod", "chown", "copy", "insmod", "load_system_props", "restorecon", "mount_all", "swapon_all"):
                for p in w[1:]:
                    p = tree.expand(p)
                    if p.startswith("/") and tree.exists(p) is False:
                        yield "file", f"{w[0]} {p}", where, "on " + trigger
                        break
                    if w[0] in ("chmod", "chown") and p.startswith(("/system/", "/vendor/", "/product/", "/odm/")) \
                            and tree.exists(p):
                        yield "read-only", f"{w[0]} {p}", where, "on " + trigger


def nodes(tree):
    _, actions = parse(tree.rc_files()[0])
    for trigger, _, commands in actions:
        for where, w in commands:
            if w[0] in ("write", "chown", "chmod", "wait", "copy", "restorecon", "restorecon_recursive"):
                for p in w[1:]:
                    if re.match(r"/(sys|proc|dev)/", p):
                        yield w[0], p, where, trigger
                        break


def node_hits(tree, names):
    for cmd, path, where, trigger in nodes(tree):
        last = [x for x in path.split("/") if x][-1]
        if re.search(r"[$*]", last) or path.startswith(("/dev/cpu", "/dev/socket", "/dev/block", "/dev/stune", "/dev/blkio")):
            continue
        lacking = [k for k, words in names.items() if last not in words]
        if lacking:
            yield "node", f"{cmd} {path}", where, "not in " + ",".join(lacking)


def package_name(data):
    """package= of a binary AndroidManifest.xml."""
    try:
        size, count, _, flags, start = struct.unpack_from("<IIIII", data, 12)
        base, texts = 8 + start, []
        for i in range(count):
            p = base + struct.unpack_from("<I", data, 36 + 4 * i)[0]
            if flags & 256:
                p += 2 if data[p] & 128 else 1
                n = data[p]
                p += 1
                if n & 128:
                    n = (n & 127) << 8 | data[p]
                    p += 1
                texts.append(data[p:p + n].decode("utf8", "replace"))
            else:
                n = struct.unpack_from("<H", data, p)[0]
                texts.append(data[p + 2:p + 2 + 2 * n].decode("utf-16le", "replace"))
        at = 8 + size
        while at < len(data):
            kind, _, length = struct.unpack_from("<HHI", data, at)
            if kind == 0x102:
                name, = struct.unpack_from("<I", data, at + 20)
                attrs, = struct.unpack_from("<H", data, at + 28)
                if texts[name] == "manifest":
                    for i in range(attrs):
                        _, key, value = struct.unpack_from("<III", data, at + 36 + 20 * i)
                        if texts[key] == "package":
                            return texts[value]
                return None
            at += length
    except (struct.error, IndexError):
        return None


def packages(tree):
    found, unread = set(), []
    for base in filter(None, (tree.work, tree.apex)):
        for f in base.rglob("*.apk"):
            try:
                with zipfile.ZipFile(f) as z:
                    name = package_name(z.read("AndroidManifest.xml"))
            except (zipfile.BadZipFile, KeyError, OSError):
                name = None
            found.add(name) if name else unread.append(f)
    return found, unread


def xml_dirs(tree, sub):
    for d in ("system/system/etc", "system/system/system_ext/etc", "vendor/etc", "odm/etc", "product/etc"):
        yield from sorted((tree.work / d / sub).rglob("*.xml"))


def permission_hits(tree, installed):
    for sub in ("permissions", "sysconfig", "default-permissions"):
        for f in xml_dirs(tree, sub):
            where = "/" + str(f.relative_to(tree.work))
            try:
                root = ET.parse(f).getroot()
            except ET.ParseError as e:
                yield "xml", "not well-formed", where, str(e)
                continue
            for e in root.iter():
                if e.tag in ("library", "apex-library", "updatable-library") and e.get("file"):
                    for p in e.get("file").split(":"):
                        if tree.exists(p) is False:
                            yield "library", f"{e.get('name')} {p}", where, ""
                pkg = e.get("package")
                if pkg and installed is not None and pkg not in installed:
                    yield "package", pkg, where, e.tag


def hals(tree):
    """Declared HALs. A manifest entry with override and no interface takes that HAL out again (libvintf)."""
    found, off = [], set()
    for name, versions, where, side, hal in manifest_entries(tree):
        if hal is not None and hal.get("override") == "true" and hal.find("fqname") is None \
                and hal.find("interface") is None:
            off |= {name} if not hal.findall("version") else {f"{name}@{v}" for v in versions}
        else:
            found.append((name, versions, where, side))
    done = set()
    for name, versions, where, side in found:
        versions = [v for v in dict.fromkeys(versions) if f"{name}@{v}" not in off]
        key = (name, tuple(versions), side)
        if name not in off and key not in done:
            done.add(key)
            yield name, versions, where, side


def manifest_entries(tree):
    for f in xml_dirs(tree, "vintf"):
        where = "/" + str(f.relative_to(tree.work))
        try:
            root = ET.parse(f).getroot()
        except ET.ParseError as e:
            yield None, [], where, str(e), None
            continue
        if root.tag != "manifest":
            continue
        for hal in root.iter("hal"):
            name = hal.findtext("name").strip()
            if hal.get("format") == "native":
                continue
            versions = [v.text.strip() for v in hal.findall("version")]
            versions += [m.group(1) for q in hal.findall("fqname") for m in [re.match(r"@([\d.]+)::", q.text.strip())] if m]
            yield name, versions if hal.get("format") == "hidl" else [], where, root.get("type"), hal


def grep(words, path_or_bytes):
    """Which of the words (a file with one per line) occur."""
    if isinstance(path_or_bytes, bytes):
        r = subprocess.run(["rg", "-a", "-o", "-F", "--no-filename", "-N", "-f", words, "-"], input=path_or_bytes,
                           capture_output=True)
    else:
        r = subprocess.run(["rg", "-a", "-o", "-F", "--no-filename", "-N", "-f", words, str(path_or_bytes)],
                           capture_output=True)
    if r.returncode > 1:
        sys.exit("cannot look: rg " + r.stderr.decode()[:200])
    return set(r.stdout.decode("utf8", "replace").split("\n")) - {""}


def scan(tree, words):
    """word -> files that contain it. rc and xml files are left out, they are the question."""
    # longest first and no overlaps: rg reports the leftmost longest pattern only when it is listed first
    where = collections.defaultdict(set)
    with tempfile.NamedTemporaryFile("w", suffix=".txt") as f:
        f.write("\n".join(sorted(words, key=len, reverse=True)) + "\n")
        f.flush()
        for base in filter(None, (tree.work, tree.apex)):
            for p in base.rglob("*"):
                if p.is_symlink() or not p.is_file():
                    continue
                name = str(p.relative_to(base))
                if p.suffix in (".apk", ".jar"):
                    try:
                        with zipfile.ZipFile(p) as z:
                            blob = b"\n".join(z.read(n) for n in z.namelist() if re.search(r"\.(dex|so)$", n))
                    except (zipfile.BadZipFile, OSError):
                        continue
                    found = grep(f.name, blob) if blob else ()
                elif p.suffix == ".prop" or p.read_bytes()[:4] == b"\x7fELF" or p.read_bytes()[:2] == b"#!":
                    found = grep(f.name, p)
                else:
                    continue
                for w in found:
                    where[w].add(name)
    return where


def trigger_props(tree):
    _, actions = parse(tree.rc_files()[0])
    wanted, written = collections.defaultdict(list), set(tree.props)
    for trigger, where, commands in actions:
        for name, value in re.findall(r"property:([^= ]+)=(\S*)", trigger):
            wanted[name].append((where, value))
        for at, w in commands:
            if w[0] == "setprop" and len(w) > 1:
                written.add(w[1])
            if w[0] == "wait_for_prop" and len(w) > 1:
                wanted[w[1]].append((at, "WAIT " + w[2]))
    return wanted, written


def scan_hits(tree):
    wanted, written = trigger_props(tree)
    skip = ("init.svc.", "ro.boot.", "ro.persistent_properties", "sys.usb.ffs")
    props = {p for p in wanted if p not in written and not p.startswith(skip)}
    declared = list(hals(tree))
    tokens = {f"{n}@{v}" for n, vs, _, _ in declared if n for v in vs} | {n for n, vs, _, _ in declared if n and not vs}
    seen = scan(tree, props | tokens)
    for p in sorted(props):
        if not seen.get(p):
            at, value = wanted[p][0]
            yield "property-writer", p, at, ("init waits here" if value.startswith("WAIT") else f"wants {value or 'empty'}")
    for name, versions, where, side in declared:
        if name is None:
            yield "xml", "not well-formed", where, side
            continue
        for token in [f"{name}@{v}" for v in versions] or [name]:
            own = [f for f in seen.get(token, ()) if not re.search(r"/lib(64)?/(hw/)?" + re.escape(name), "/" + f)]
            if side == "device":
                own = [f for f in own if f.startswith(("vendor/", "odm/", "com."))]
            if not own:
                yield "hal-provider", token, where, f"{side} manifest"


def collect(tree, names, deep):
    installed, unread = packages(tree)
    for f in unread:
        yield "unread-apk", f.name, str(f), "its package name is unknown"
    yield from init_hits(tree)
    yield from permission_hits(tree, installed)
    if names:
        yield from node_hits(tree, names)
    if deep:
        yield from scan_hits(tree)


def selftest():
    with tempfile.TemporaryDirectory() as tmp:
        w = Path(tmp)
        def put(path, text="x"):
            (w / path).parent.mkdir(parents=True, exist_ok=True)
            (w / path).write_text(text)
        put("system/system/build.prop", "ro.known=1\n")
        put("system/system/bin/good", "#!/bin/sh\nsetprop sys.good.writer 1\n")
        put("vendor/bin/hw/halgood", "#!/bin/sh\n# vendor.good.hal@1.0\n")
        put("vendor/lib64/vendor.bad.hal@1.0.so", "#!vendor.bad.hal@1.0")
        os.symlink("/system/bin/good", w / "system/system/bin/link")
        os.symlink("/system/bin/gone", w / "system/system/bin/deadlink")
        put("system/system/etc/init/hw/init.rc", """import /vendor/etc/init/hw/init.${ro.hardware}.rc
import /vendor/etc/init/hw/planted.rc
on boot
    class_start core
    start planted_name
    exec - system -- /system/bin/planted_exec
    exec - system -- /apex/some.apex/bin/unknown
    chmod 0644 /system/bin/good
    write /sys/class/x/goodnode 1
    write /sys/class/x/plantednode 1
    start good
on property:sys.good.writer=1
    start good
on property:sys.planted.writer=1
    start good
service good /system/bin/link
    class core
service planted_bin /system/bin/deadlink
    class core
service planted_class /system/bin/good
    class nobody
""")
        put("vendor/etc/init/hw/init.qcom.rc", "on boot\n    start planted_vendor\n")
        hal = '<hal format="hidl"><name>vendor.{0}.hal</name><fqname>@1.0::IX/default</fqname></hal>'
        put("vendor/etc/vintf/manifest.xml", '<manifest version="1.0" type="device">' + hal.format("good")
            + hal.format("bad") + hal.format("off") + '<hal override="true" format="hidl"><name>vendor.off.hal</name></hal>'
            + "</manifest>")
        put("system/system/framework/good.jar")
        put("system/system/etc/permissions/a.xml", """<permissions><library name="g" file="/system/framework/good.jar"/>
<library name="planted" file="/system/framework/gone.jar"/><privapp-permissions package="planted.pkg"/></permissions>""")
        got = {(k, what) for k, what, _, _ in collect(Tree(w), {"k": {"goodnode"}}, True)}
        want = {("import", "/vendor/etc/init/hw/planted.rc"), ("service-name", "start planted_name"),
                ("exec-binary", "/system/bin/planted_exec"), ("read-only", "chmod /system/bin/good"),
                ("node", "write /sys/class/x/plantednode"), ("property-writer", "sys.planted.writer"),
                ("service-binary", "planted_bin /system/bin/deadlink"), ("service-class", "planted_class"),
                ("service-name", "start planted_vendor"), ("hal-provider", "vendor.bad.hal@1.0"),
                ("library", "planted /system/framework/gone.jar"), ("package", "planted.pkg")}
        for x in sorted(want - got):
            print("FAIL: planted and not found:", *x)
        for x in sorted(got - want):
            print("FAIL: reported without cause:", *x)
        if got == want:
            print(f"ok: {len(want)} planted entries found, nothing else")
        return got != want


def main():
    ap = argparse.ArgumentParser(usage=__doc__, add_help=True)
    ap.add_argument("work", nargs="?")
    ap.add_argument("--apex")
    ap.add_argument("--compare", action="append", default=[])
    ap.add_argument("--names", action="append", default=[])
    ap.add_argument("--scan", action="store_true")
    ap.add_argument("--tsv")
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if a.selftest:
        sys.exit(selftest())
    if not a.work:
        ap.error("WORK_DIR is missing")
    # a build writes this file last; a tree that is being rebuilt gives false hits
    done = Path(a.work) / ".completed"
    state = done.stat().st_mtime if done.exists() else None
    if state is None:
        print("cannot look: .completed is missing, the build is not finished", file=sys.stderr)
        sys.exit(2)
    names = {}
    for x in a.names:
        label, _, path = x.partition("=")
        names[label] = set(Path(path).read_text(errors="replace").split("\n"))
    shared = collections.defaultdict(list)
    for x in a.compare:
        label, _, path = x.partition("=")
        for kind, what, _, _ in collect(Tree(path), {}, False):
            if label not in shared[kind, what]:
                shared[kind, what].append(label)
    rows = [(k, what, where, note, ",".join(shared[k, what])) for k, what, where, note in
            collect(Tree(a.work, a.apex), names, a.scan)]
    if not done.exists() or done.stat().st_mtime != state:
        print("cannot look: the tree was rebuilt during the run", file=sys.stderr)
        sys.exit(2)
    out = open(a.tsv, "w") if a.tsv else sys.stdout
    for r in rows:
        print(*r, sep="\t", file=out)
    count = collections.Counter(r[0] for r in rows)
    print("hits:", ", ".join(f"{k} {n}" for k, n in sorted(count.items())) or "none", file=sys.stderr)


if __name__ == "__main__":
    main()
