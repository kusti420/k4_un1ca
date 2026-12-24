#!/usr/bin/env python3
"""Does anything read what our own settings pages write?

    switch_readers.py APKTOOL_DIR WORK_DIR

Takes every Settings.{System,Secure,Global}.put* and SystemProperties.set in com/samsung/android/settings/extended of the
decoded Settings app and looks for the same name outside the Settings app: decoded apps and jars, init .rc files and
scripts. A switch nobody reads, or one read from another settings table than it is written to, is an error.
Names built at run time cannot be followed; those classes are listed, not passed in silence.
"""
import os
import re
import sys

EXT = "/com/samsung/android/settings/extended/"
CONST = re.compile(r'const-string(?:/jumbo)? ([vp]\d+), "([^"]*)"')
PUT = re.compile(r'invoke-static(?:/range)? \{([^}]*)\}, Landroid/provider/Settings\$(System|Secure|Global);->put\w+\(')
GET = re.compile(r'Landroid/provider/Settings\$(System|Secure|Global);->(?:get\w+)\(')
SET = re.compile(r'invoke-static(?:/range)? \{([^}]*)\}, Landroid/os/(?:Sem)?SystemProperties;->set\(')
NAME = re.compile(r'[A-Za-z][A-Za-z0-9_.]{3,}')
ROW = re.compile(r'<[^>]*android:key="([a-z0-9_]+)"[^>]*settings:controller="com\.samsung\.android\.settings\.extended\.([\w.]+)"')
# Names a class with run-time calls keeps in a table (quick panel options)
TABLE = re.compile(r'(?:k4|ichthys|auto_brightness|recent|recents|slim)_[a-z0-9_]+|persist\.[a-z0-9_.]+')
# Names that are meant for the Settings app alone, with the reason
OWN = {
    "k4_shoal_seed_pending": "marks an unfinished first setup of the quick panel tiles, read back by the page",
    "k4_shoal_seeded": "marks the finished first setup of the quick panel tiles, read back by the page",
    "sys.k4.kbhealth.result": "answer of the keybox helper; the page clears it before it asks",
}


def files(root, ends):
    for d, _, names in os.walk(root):
        for n in names:
            if n.endswith(ends):
                yield os.path.join(d, n)


def read(path):
    with open(path, errors="replace") as f:
        return f.read()


def writes(apk):
    """({name: {table}}, {class with a name we cannot follow})"""
    found, blind, consts = {}, set(), {}
    for path in files(apk, ".smali"):
        if EXT not in path or "/K4" in path:
            continue
        regs = {}
        for line in read(path).splitlines():
            line = line.strip()
            # past a label the register can hold a name from another branch
            if line.startswith(".method") or (line.startswith(":") and not line.startswith(":try_")):
                regs = {}
            m = CONST.match(line)
            if m:
                regs[m.group(1)] = m.group(2)
                consts.setdefault(os.path.basename(path)[:-6], set()).add(m.group(2))
                continue
            for rx, pos in ((PUT, 1), (SET, 0)):
                m = rx.match(line)
                if not m:
                    continue
                args = [a.strip() for a in m.group(1).split(",")]
                key = regs.get(args[pos]) if len(args) > pos else None
                if key is None:
                    blind.add(os.path.basename(path)[:-6])
                else:
                    found.setdefault(key, set()).add(m.group(2) if rx is PUT else "property")
    for cls in blind:
        for name in consts.get(cls, ()):
            if TABLE.fullmatch(name):
                found.setdefault(name, {"row"})
    # Rows whose key is the setting's name (their controller builds the call at run time)
    xml = os.path.join(apk, "res/xml")
    for path in files(xml, ".xml") if os.path.isdir(xml) else ():
        for key, cls in ROW.findall(read(path)):
            if not key.startswith("sec_ext_") and cls.split(".")[-1] in blind:
                found.setdefault(key, {"row"})
    return found, blind


def readers(names, apktool, work):
    """{name: {file: {table it is read from}}}"""
    out = {n: {} for n in names}
    for path in files(apktool, ".smali"):
        if "/SecSettings.apk/" in path:
            continue
        text = read(path)
        lines = None
        for name in set(NAME.findall(text)) & names if '"' in text else ():
            if '"%s"' % name not in text:
                continue
            lines = lines or [x for x in text.splitlines() if x.strip()]
            tables = set()
            for i, line in enumerate(lines):
                if '"%s"' % name in line:
                    for near in lines[i + 1:i + 8]:
                        m = GET.search(near)
                        if m:
                            tables.add(m.group(1))
                            break
            out[name][path] = tables
    for path in files(work, (".rc", ".sh")):
        text = "\n".join(x for x in read(path).splitlines() if not x.lstrip().startswith("#"))
        for name in names:
            if name in text and not path.endswith("prop_migration.sh"):
                out[name][path] = set()
    return out


def check(apktool, work):
    apk = os.path.join(apktool, "system/priv-app/SecSettings/SecSettings.apk")
    found, blind = writes(apk)
    if not found:
        return ["no switch found under %s: the check looked at nothing" % apk], [], 0
    seen, bad = readers(set(found), apktool, work), []
    for name in sorted(found):
        if not seen[name] and name in OWN:
            continue
        if not seen[name]:
            bad.append("%s: nothing outside Settings reads it" % name)
            continue
        tables = set().union(*seen[name].values())
        if not found[name] & {"property", "row"} and tables and not tables & found[name]:
            bad.append("%s: written to %s, read from %s" % (name, "/".join(sorted(found[name])), "/".join(sorted(tables))))
    return bad, sorted(blind), len(found)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    problems, unknown, count = check(sys.argv[1], sys.argv[2])
    for p in problems:
        print("GHOST " + p)
    print("%d names checked, %d ghosts; names built at run time, not followed: %s"
          % (count, len(problems), ", ".join(unknown) or "none"))
    sys.exit(1 if problems else 0)
