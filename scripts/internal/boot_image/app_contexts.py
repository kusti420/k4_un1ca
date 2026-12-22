#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Plans the app dexpreopt of build_boot_image.sh (boot_image/preopt_apps.sh): lists every APK of the ROM that has
# code with the class loader context PackageManager/ART Service give it on the device, and the shared library/tool
# jars the source firmware preopts.
#
# The runtime only uses an odex whose stored class loader context equals the one the app is loaded with:
# PCL[]{PCL[<lib 1>]{<its dependencies>}#PCL[<lib 2>]...}, the shared libraries of the package in the order
# PackageManager resolves them. That list is rebuilt here from the APK's manifest and the ROM's shared library
# definitions (<library> in etc/permissions and etc/sysconfig of every partition and APEX), following services.jar:
#  - PackageBackwardCompatibility: implicit org.apache.http.legacy (target < 28), android.hidl.* (target <= 28),
#    android.test.base (target <= 29) and android.test.mock/base next to android.test.runner; removed libraries;
#  - SharedLibrariesImpl.collectSharedLibraryInfos: required libraries, then optional ones (missing ones dropped);
#  - ART Service: PCL[<file>] per library, its <library dependency="..."> ones nested in {}.
# The source firmware's own odex files are no reference for this: its build takes the lists from the build files, not
# from the manifests, and 53 of its 381 app odex files carry a context that the manifest contradicts (`compare`).
#
# Usage: app_contexts.py plan <sysroot> <sdk int> <bootclasspath> <system_server jars> <source firmware dir or "">
#        app_contexts.py compare <firmware dir> <sdk int>
#        app_contexts.py oat-header <odex>
#   <sysroot>/{system,system_ext,product,vendor,odm} and <sysroot>/apex/<name> as on the device.
# plan prints tab separated lines (an app's dex location is the canonical path PackageManager scans it at:
# /system/system_ext/... where system_ext is a directory of the system partition):
#   apk <dex location> <context> <source filter or -> <dex bytes> <package> <shared: 1 if it declares a library>
#   jar <dex location> <context> <source filter>      <dex bytes> -         0
#   skip <dex location> <reason>
# compare derives the context of every APK of an extracted firmware and prints how it relates to its odex.

import os
import struct
import sys
import xml.etree.ElementTree as ET
import zipfile

# android.R.attr ids
ATTR_NAME = 0x01010003
ATTR_HAS_CODE = 0x0101000C
ATTR_MIN_SDK = 0x0101020C
ATTR_TARGET_SDK = 0x01010270
ATTR_REQUIRED = 0x0101028E

APP_DIRS = ("/system/app", "/system/priv-app", "/system_ext/app", "/system_ext/priv-app", "/product/app",
            "/product/priv-app")
JAR_DIRS = ("/system/framework", "/system_ext/framework", "/product/framework")
CONFIG_ROOTS = ("/system", "/system_ext", "/product", "/vendor", "/odm")
OAT_KEYS = ("apex-versions", "bootclasspath", "bootclasspath-checksums", "classpath", "compilation-reason",
            "compiler-filter", "concurrent-copying", "debuggable", "native-debuggable", "requires-image")
CUR_DEVELOPMENT = 10000


class Unsupported(Exception):
    pass


def parse_axml(data):
    """Start tags of a binary AndroidManifest.xml: [(depth, tag, {attr resource id or name: value})]."""
    if len(data) < 8 or struct.unpack_from("<H", data, 0)[0] != 0x0003:
        raise Unsupported("not a binary manifest")
    strings = []
    res_ids = []
    out = []
    depth = 0
    pos = 8
    while pos + 8 <= len(data):
        ctype, hsize, size = struct.unpack_from("<HHI", data, pos)
        if size < 8:
            break
        if ctype == 0x0001:
            count, _, flags, strings_start = struct.unpack_from("<IIII", data, pos + 8)
            for i in range(count):
                off = pos + strings_start + struct.unpack_from("<I", data, pos + hsize + 4 * i)[0]
                try:
                    if flags & 0x100:
                        # UTF-8: character count, then byte count (1 or 2 bytes each)
                        off += 2 if data[off] & 0x80 else 1
                        n = data[off]
                        off += 1
                        if n & 0x80:
                            n = ((n & 0x7F) << 8) | data[off]
                            off += 1
                        strings.append(data[off:off + n].decode("utf-8", "replace"))
                    else:
                        n = struct.unpack_from("<H", data, off)[0]
                        off += 2
                        if n & 0x8000:
                            n = ((n & 0x7FFF) << 16) | struct.unpack_from("<H", data, off)[0]
                            off += 2
                        strings.append(data[off:off + 2 * n].decode("utf-16-le", "replace"))
                except (IndexError, struct.error):
                    strings.append("")
        elif ctype == 0x0180:
            res_ids = list(struct.unpack_from("<%dI" % ((size - hsize) // 4), data, pos + hsize))
        elif ctype == 0x0102:
            name, attr_start, attr_size, attr_count = struct.unpack_from("<IHHH", data, pos + 20)
            attrs = {}
            for i in range(attr_count):
                _, aname, raw, _, _, vtype, vdata = struct.unpack_from("<IIIHBBI", data,
                                                                       pos + 16 + attr_start + i * attr_size)
                if vtype == 0x03:
                    value = strings[vdata] if vdata < len(strings) else ""
                elif vtype == 0x12:
                    value = vdata != 0
                elif vtype in (0x10, 0x11):
                    value = vdata
                else:
                    value = strings[raw] if raw < len(strings) else vdata
                key = res_ids[aname] if aname < len(res_ids) and res_ids[aname] else strings[aname]
                attrs[key] = value
            depth += 1
            out.append((depth, strings[name], attrs))
        elif ctype == 0x0103:
            depth -= 1
        pos += size
    return out


def dex_size(path):
    with zipfile.ZipFile(path) as z:
        return sum(i.file_size for i in z.infolist()
                   if i.filename.startswith("classes") and i.filename.endswith(".dex") and "/" not in i.filename)


class Manifest:
    def __init__(self, apk):
        with zipfile.ZipFile(apk) as z:
            self.has_dex = "classes.dex" in z.namelist()
            tags = parse_axml(z.read("AndroidManifest.xml"))
        self.dex_size = dex_size(apk)
        self.package = ""
        self.target_sdk = 0
        self.has_code = True
        self.required = []
        self.optional = []
        self.libraries = []
        self.unsupported = None
        for depth, tag, attrs in tags:
            name = attrs.get(ATTR_NAME, attrs.get("name"))
            if depth == 1 and tag == "manifest":
                self.package = attrs.get("package", "")
            elif depth == 2 and tag == "uses-sdk":
                sdk = attrs.get(ATTR_TARGET_SDK, attrs.get("targetSdkVersion", attrs.get(ATTR_MIN_SDK, 0)))
                # a codename targets the platform in development
                self.target_sdk = sdk if isinstance(sdk, int) else CUR_DEVELOPMENT
            elif depth == 2 and tag == "application":
                self.has_code = attrs.get(ATTR_HAS_CODE, attrs.get("hasCode", True)) is not False
            elif depth == 3 and tag == "uses-library" and isinstance(name, str):
                # ParsingPackageUtils: a required entry wins over an optional one of the same name
                if attrs.get(ATTR_REQUIRED, attrs.get("required", True)) is not False:
                    if name in self.optional:
                        self.optional.remove(name)
                    if name not in self.required:
                        self.required.append(name)
                elif name not in self.required and name not in self.optional:
                    self.optional.append(name)
            elif depth == 3 and tag in ("uses-static-library", "uses-sdk-library"):
                # (versioned APK libraries, resolved by certificate: none in a system image so far)
                self.unsupported = tag
            elif depth == 3 and tag in ("library", "static-library", "sdk-library") and isinstance(name, str):
                self.libraries.append(name)


def sdk_level(value, default):
    if value is None:
        return default
    return int(value) if value.isdigit() else CUR_DEVELOPMENT


class Libraries:
    """The ROM's shared libraries, as SystemConfig reads them. `real` maps a device path to a host path."""

    def __init__(self, real, sdk, apexes):
        self.real = real
        self.sdk = sdk
        self.libs = {}       # name -> (file, [dependency names])
        self.on_bcp = {}     # name -> (on-bootclasspath-since, on-bootclasspath-before)
        for root in list(CONFIG_ROOTS) + ["/apex/" + n for n in apexes]:
            for sub in ("etc/sysconfig", "etc/permissions"):
                d = real("%s/%s" % (root, sub))
                if not os.path.isdir(d):
                    continue
                for f in sorted(os.listdir(d)):
                    if f.endswith(".xml"):
                        self._read(os.path.join(d, f))

    def _read(self, path):
        try:
            root = ET.parse(path).getroot()
        except (ET.ParseError, OSError):
            return
        for e in root:
            if e.tag not in ("library", "updatable-library", "apex-library"):
                continue
            name, file = e.get("name"), e.get("file")
            if not name or not file:
                continue
            if self.sdk < sdk_level(e.get("min-device-sdk"), 0) \
                    or self.sdk > sdk_level(e.get("max-device-sdk"), CUR_DEVELOPMENT):
                continue
            if not os.path.isfile(self.real(file)):
                continue
            self.libs[name] = (file, [d for d in (e.get("dependency") or "").split(":") if d])
            self.on_bcp[name] = (e.get("on-bootclasspath-since"), e.get("on-bootclasspath-before"))

    def add_apk_library(self, name, location):
        self.libs.setdefault(name, (location, []))

    def encode(self, name, seen=()):
        file, deps = self.libs[name]
        deps = [self.encode(d, seen + (name,)) for d in deps if d in self.libs and d not in seen]
        return "PCL[%s]" % file + ("{%s}" % "#".join(deps) if deps else "")


def app_context(manifest, libs):
    """Class loader context of a system app's base APK."""
    if manifest.unsupported:
        raise Unsupported(manifest.unsupported)
    required = list(manifest.required)
    optional = list(manifest.optional)
    target = manifest.target_sdk

    def remove(name):
        for lst in (required, optional):
            if name in lst:
                lst.remove(name)

    def prefix_required(name):
        if name not in required and name not in optional:
            required.insert(0, name)

    def prefix_implicit(existing, implicit):
        if implicit in required or implicit in optional:
            return
        if existing in required:
            required.insert(0, implicit)
        elif existing in optional:
            optional.insert(0, implicit)

    # PackageBackwardCompatibility, in the order of its updaters (system app variants)
    remove("wear-sdk")
    remove("android.net.ipsec.ike")
    remove("com.google.android.maps")
    if target < 28:
        prefix_required("org.apache.http.legacy")
    if target <= 28:
        prefix_required("android.hidl.base-V1.0-java")
        prefix_required("android.hidl.manager-V1.0-java")
    else:
        remove("android.hidl.base-V1.0-java")
        remove("android.hidl.manager-V1.0-java")
    prefix_implicit("android.test.runner", "android.test.mock")
    if target <= 29:
        prefix_required("android.test.base")
    else:
        prefix_implicit("android.test.runner", "android.test.base")
    for name, (since, before) in libs.on_bcp.items():
        if before is not None and target < sdk_level(before, 0) and libs.sdk >= sdk_level(before, 0):
            prefix_required(name)
        if since is not None and libs.sdk >= sdk_level(since, 0):
            remove(name)

    names = []
    for name in required:
        if name not in libs.libs:
            raise Unsupported("required library %s is not in the ROM" % name)
        names.append(name)
    names += [n for n in optional if n in libs.libs]
    parts = [libs.encode(n) for n in names]
    return "PCL[]" + ("{%s}" % "#".join(parts) if parts else "")


def oat_header(path):
    """The key/value store of an oat file's header (keys of OAT_KEYS only)."""
    with open(path, "rb") as f:
        data = f.read(1 << 18)
    start = data.find(b"oat\n")
    if start < 0:
        return {}
    out = {"version": data[start + 4:start + 7].decode("ascii", "replace")}
    for key in OAT_KEYS:
        k = key.encode() + b"\0"
        pos = data.find(b"\0" + k, start)
        if pos >= 0:
            pos += 1
        elif key == "apex-versions":
            # the first key directly follows the binary header
            pos = data.find(k, start)
        if pos < 0:
            continue
        value = data[pos + len(k):]
        out[key] = value[:value.find(b"\0")].decode("utf-8", "replace")
    return out


def strip_checksums(context):
    out = []
    i = 0
    while i < len(context):
        if context[i] == "*":
            i += 1
            while i < len(context) and context[i].isdigit():
                i += 1
            continue
        out.append(context[i])
        i += 1
    return "".join(out)


def context_files(context):
    files = []
    for chunk in context.replace("{", "]").replace("}", "]").replace("#", "]").replace(";", "]").split("]"):
        if "[" in chunk:
            files += [f for f in chunk.split("[", 1)[1].split(":") if f]
    return files


def firmware_resolver(firmware):
    """Device path -> path in an extracted firmware dir (system/system, product, system_ext in or next to system)."""
    layout = {"/system": firmware + "/system/system", "/product": firmware + "/product",
              "/system_ext": firmware + "/system_ext"}
    if not os.path.isdir(layout["/system_ext"]):
        layout["/system_ext"] = firmware + "/system/system/system_ext"

    def real(path):
        for prefix, target in layout.items():
            if path == prefix or path.startswith(prefix + "/"):
                return target + path[len(prefix):]
        return firmware + "/.missing" + path
    return real


def odex_of(real, location):
    d, f = os.path.split(location)
    for isa in ("arm64", "arm"):
        path = "%s/oat/%s/%s.odex" % (real(d), isa, os.path.splitext(f)[0])
        if os.path.isfile(path):
            return path
    return None


def load_manifests(real, libs, canonical=None):
    """{dex location: Manifest or the exception that made it unreadable}; registers the libraries APKs declare.
    A Manifest's `location` is the APK's path below the partition's own mount point (APP_DIRS)."""
    manifests = {}
    for d in APP_DIRS:
        base = real(d)
        if not os.path.isdir(base):
            continue
        for name in sorted(os.listdir(base)):
            if not os.path.isdir(os.path.join(base, name)):
                continue
            for f in sorted(os.listdir(os.path.join(base, name))):
                if not f.endswith(".apk"):
                    continue
                location = "%s/%s/%s" % (d, name, f)
                key = canonical(location) if canonical else location
                try:
                    manifests[key] = m = Manifest(real(location))
                except (Unsupported, zipfile.BadZipFile, KeyError, OSError, struct.error, IndexError) as e:
                    manifests[key] = e
                    continue
                m.location = location
                for lib in m.libraries:
                    libs.add_apk_library(lib, key)
    return manifests


def plan(sysroot, sdk, bootclasspath, system_server, source):
    def real(path):
        return sysroot + path

    def canonical(location):
        # PackageManager scans the canonical path of a partition: with /system_ext (or /product) a link into
        # /system, an app's code path, and so its dex location, is /system/system_ext/...
        part = "/" + location.split("/")[1]
        inner = real("/system" + part)
        if part != "/system" and os.path.isdir(inner) and os.path.realpath(inner) == os.path.realpath(real(part)):
            return "/system" + location
        return location

    apexes = sorted(os.listdir(real("/apex"))) if os.path.isdir(real("/apex")) else []
    libs = Libraries(real, sdk, apexes)
    source_real = firmware_resolver(source) if source else None
    for location, m in load_manifests(real, libs, canonical).items():
        if not isinstance(m, Manifest):
            print("skip\t%s\tunreadable APK (%s)" % (location, m))
            continue
        if not m.has_code or not m.has_dex:
            continue
        try:
            context = app_context(m, libs)
        except Unsupported as e:
            print("skip\t%s\t%s" % (location, e))
            continue
        odex = odex_of(source_real, m.location) if source else None
        source_filter = oat_header(odex).get("compiler-filter", "-") if odex else "-"
        print("apk\t%s\t%s\t%s\t%d\t%s\t%d" % (location, context, source_filter, m.dex_size, m.package or "-",
                                               1 if m.libraries else 0))

    # Shared library and tool jars the source firmware preopts (the boot classpath and system_server jars are
    # build_boot_image.sh's own): the context of its odex, which for a library is PCL[] plus its dependencies
    if not source:
        return
    done = set(bootclasspath.split(":")) | set(system_server.split(":"))
    for d in JAR_DIRS:
        if not os.path.isdir(real(d)):
            continue
        for f in sorted(os.listdir(real(d))):
            location = "%s/%s" % (d, f)
            if not f.endswith(".jar") or location in done:
                continue
            odex = odex_of(source_real, location)
            if not odex:
                continue
            try:
                size = dex_size(real(location))
            except (zipfile.BadZipFile, OSError):
                print("skip\t%s\tunreadable jar" % location)
                continue
            if not size:
                continue
            header = oat_header(odex)
            context = strip_checksums(header.get("classpath", ""))
            if not context.startswith("PCL["):
                print("skip\t%s\tno class loader context in the source odex" % location)
                continue
            missing = [p for p in context_files(context) if not os.path.isfile(real(p))]
            if missing:
                print("skip\t%s\tcontext jar %s is not in the ROM" % (location, missing[0]))
                continue
            print("jar\t%s\t%s\t%s\t%d\t-\t0" % (location, context, header.get("compiler-filter", "verify"), size))


def compare(firmware, sdk):
    real = firmware_resolver(firmware)
    libs = Libraries(real, sdk, [])
    same = different = unsupported = 0
    for location, m in load_manifests(real, libs).items():
        odex = odex_of(real, location)
        if not odex or not isinstance(m, Manifest):
            continue
        expected = strip_checksums(oat_header(odex).get("classpath", ""))
        try:
            derived = app_context(m, libs)
        except Unsupported as e:
            unsupported += 1
            print("unsupported %s: %s" % (location, e))
            continue
        if derived == expected:
            same += 1
        else:
            different += 1
            print("different %s (target sdk %d)\n  odex:     %s\n  manifest: %s" % (location, m.target_sdk, expected,
                                                                                derived))
    print("same=%d different=%d unsupported=%d" % (same, different, unsupported))


if __name__ == "__main__":
    if len(sys.argv) == 7 and sys.argv[1] == "plan":
        plan(sys.argv[2], int(sys.argv[3]), sys.argv[4], sys.argv[5], sys.argv[6])
    elif len(sys.argv) == 4 and sys.argv[1] == "compare":
        compare(sys.argv[2], int(sys.argv[3]))
    elif len(sys.argv) == 3 and sys.argv[1] == "oat-header":
        for key, value in oat_header(sys.argv[2]).items():
            print("%s=%s" % (key, value))
    else:
        sys.exit("usage: app_contexts.py plan|compare|oat-header ... (see the header)")
