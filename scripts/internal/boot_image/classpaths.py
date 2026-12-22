#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Derives BOOTCLASSPATH, DEX2OATBOOTCLASSPATH, SYSTEMSERVERCLASSPATH and STANDALONE_SYSTEMSERVER_JARS the way
# derive_classpath does on the device (packages/modules/SdkExtensions/derive_classpath): fragments from the ART
# module first, then /system/etc/classpaths, then every other /apex/*/etc/classpaths sorted by module name; jars
# outside the [min_sdk_version, max_sdk_version] range of the device are skipped.
#
# Usage: classpaths.py <sysroot> <sdk int> <codename>
#        classpaths.py --apex-name <apex_manifest.pb>
#   <sysroot>/system      = the system partition root (work dir system/system)
#   <sysroot>/apex/<name> = extracted payload of the APEX whose apex_manifest.pb names <name>
# Prints NAME=jar1:jar2:... lines.

import os
import sys

CLASSPATHS = {1: "BOOTCLASSPATH", 2: "SYSTEMSERVERCLASSPATH", 3: "DEX2OATBOOTCLASSPATH", 4: "STANDALONE_SYSTEMSERVER_JARS"}


def varint(buf, pos):
    shift = result = 0
    while True:
        b = buf[pos]
        pos += 1
        result |= (b & 0x7F) << shift
        if not b & 0x80:
            return result, pos
        shift += 7


def fields(buf):
    """Yields (field number, wire type, value) of a protobuf message."""
    pos = 0
    while pos < len(buf):
        key, pos = varint(buf, pos)
        num, wt = key >> 3, key & 7
        if wt == 0:
            val, pos = varint(buf, pos)
        elif wt == 2:
            length, pos = varint(buf, pos)
            val = buf[pos:pos + length]
            pos += length
        elif wt == 1:
            val = buf[pos:pos + 8]
            pos += 8
        elif wt == 5:
            val = buf[pos:pos + 4]
            pos += 4
        else:
            raise ValueError("unsupported wire type %d" % wt)
        yield num, wt, val


def is_codename(v):
    return v[:1].isupper()


def at_least(sdk, codename, v):
    if codename == "REL":
        return False if is_codename(v) else sdk >= int(v)
    return codename == v if is_codename(v) else sdk >= int(v)


def at_most(sdk, codename, v):
    if codename == "REL":
        return True if is_codename(v) else sdk <= int(v)
    return codename == v if is_codename(v) else sdk < int(v)


def parse_fragment(path, sdk, codename, out, boot):
    data = open(path, "rb").read()
    allowed = ""
    parts = path.split(os.sep)
    if "apex" in parts:
        allowed = "/apex/" + parts[parts.index("apex") + 1] + "/"
    for num, _, jar in fields(data):
        if num != 1:
            continue
        jpath, cp, min_sdk, max_sdk = "", 0, "", ""
        for n, _, v in fields(jar):
            if n == 1:
                jpath = v.decode()
            elif n == 2:
                cp = v
            elif n == 3:
                min_sdk = v.decode()
            elif n == 4:
                max_sdk = v.decode()
        if not jpath.startswith(allowed):
            sys.exit("%s exports %s from outside of its APEX" % (path, jpath))
        if boot == (cp in (2, 4)) or cp not in CLASSPATHS:
            sys.exit("%s exports %s for an unexpected classpath %d" % (path, jpath, cp))
        if min_sdk and not at_least(sdk, codename, min_sdk):
            continue
        if max_sdk and not at_most(sdk, codename, max_sdk):
            continue
        out[CLASSPATHS[cp]].append(jpath)


def main():
    if sys.argv[1] == "--apex-name":
        # apex_manifest.pb: field 1 = module name
        for num, _, v in fields(open(sys.argv[2], "rb").read()):
            if num == 1:
                print(v.decode())
                return
        sys.exit("no name in " + sys.argv[2])
    root, sdk, codename = sys.argv[1], int(sys.argv[2]), sys.argv[3]
    # glob(3) sorts the matched fragment paths, i.e. by "<name>/": com.x.foo.bar comes before com.x.foo
    apexes = sorted((d for d in os.listdir(os.path.join(root, "apex")) if "@" not in d), key=lambda d: d + "/")
    out = {name: [] for name in CLASSPATHS.values()}
    for boot, pb in ((True, "bootclasspath.pb"), (False, "systemserverclasspath.pb")):
        frags = [os.path.join(root, "apex", "com.android.art", "etc", "classpaths", pb)] if boot else []
        frags.append(os.path.join(root, "system", "etc", "classpaths", pb))
        frags += [os.path.join(root, "apex", a, "etc", "classpaths", pb) for a in apexes]
        seen = []
        for f in frags:
            if f in seen or not os.path.isfile(f):
                continue
            seen.append(f)
            parse_fragment(f, sdk, codename, out, boot)
    for name in ("BOOTCLASSPATH", "DEX2OATBOOTCLASSPATH", "SYSTEMSERVERCLASSPATH", "STANDALONE_SYSTEMSERVER_JARS"):
        print("%s=%s" % (name, ":".join(out[name])))


if __name__ == "__main__":
    main()
