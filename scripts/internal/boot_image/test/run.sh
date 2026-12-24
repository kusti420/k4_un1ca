#!/bin/bash
# Host tests for build_boot_image.sh's helpers (classpath derivation, artifact cleanup, odex names, build props) and
# the app preopt's (class loader contexts from manifests, odex install/removal metadata, app-preopt.conf):
# bash scripts/internal/boot_image/test/run.sh
# The compile/validate steps themselves need the work dir, qemu and the ART module: they run in every build.
H="$(cd "$(dirname "$0")/.." && pwd)"
REPO="$(cd "$H/../../.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
pass=0; failn=0
ok() { pass=$((pass + 1)); }
bad() { failn=$((failn + 1)); echo "FAIL [$CASE] $*"; }
eq() { [ "$2" = "$3" ] && ok || bad "$1: got '$2' want '$3'"; }

# PB <out file> <path>:<classpath>[:<min sdk>[:<max sdk>]]...  (ExportedClasspathsJars, see classpaths.py)
PB() {
    python3 -I - "$@" << 'PY'
import sys
def varint(n):
    out = b""
    while True:
        b = n & 0x7F
        n >>= 7
        out += bytes([b | (0x80 if n else 0)])
        if not n:
            return out
def field(num, wt, payload):
    key = varint(num << 3 | wt)
    return key + (varint(payload) if wt == 0 else varint(len(payload)) + payload)
msg = b""
for spec in sys.argv[2:]:
    parts = spec.split(":")
    jar = field(1, 2, parts[0].encode()) + field(2, 0, int(parts[1]))
    if len(parts) > 2 and parts[2]:
        jar += field(3, 2, parts[2].encode())
    if len(parts) > 3 and parts[3]:
        jar += field(4, 2, parts[3].encode())
    msg += field(1, 2, jar)
open(sys.argv[1], "wb").write(msg)
PY
}
MANIFEST() { python3 -I -c 'import sys; n=sys.argv[2].encode(); open(sys.argv[1],"wb").write(b"\x0a"+bytes([len(n)])+n+b"\x10\x01")' "$1" "$2"; }

CASE="classpaths order and sdk filter"
R="$T/root"
mkdir -p "$R/system/etc/classpaths" "$R/apex/com.android.art/etc/classpaths" "$R/apex/com.b.mod/etc/classpaths" \
    "$R/apex/com.a.mod/etc/classpaths" "$R/apex/com.a.mod@2/etc/classpaths" "$R/apex/com.c.empty"
PB "$R/apex/com.android.art/etc/classpaths/bootclasspath.pb" \
    /apex/com.android.art/javalib/core-oj.jar:1 /apex/com.android.art/javalib/core-oj.jar:3 \
    /apex/com.android.art/javalib/core-libart.jar:1 /apex/com.android.art/javalib/core-libart.jar:3
PB "$R/system/etc/classpaths/bootclasspath.pb" /system/framework/framework.jar:1 /system/framework/framework.jar:3 \
    /system/framework/future.jar:1:38 /system/framework/old.jar:1::36 /system/framework/codename.jar:1:Baklava \
    /system/framework/ranged.jar:1:30:40
PB "$R/apex/com.b.mod/etc/classpaths/bootclasspath.pb" /apex/com.b.mod/javalib/b.jar:1
PB "$R/apex/com.a.mod/etc/classpaths/bootclasspath.pb" /apex/com.a.mod/javalib/a.jar:1
PB "$R/apex/com.a.mod@2/etc/classpaths/bootclasspath.pb" /apex/com.a.mod@2/javalib/dup.jar:1
PB "$R/system/etc/classpaths/systemserverclasspath.pb" /system/framework/services.jar:2 /system/framework/extra.jar:4
PB "$R/apex/com.b.mod/etc/classpaths/systemserverclasspath.pb" /apex/com.b.mod/javalib/service-b.jar:2 \
    /apex/com.b.mod/javalib/standalone-b.jar:4
PB "$R/apex/com.android.art/etc/classpaths/systemserverclasspath.pb" /apex/com.android.art/javalib/service-art.jar:2
OUT="$(python3 -I "$H/classpaths.py" "$R" 37 REL)" || bad "classpaths.py failed"
eq BCP "$(sed -n 's/^BOOTCLASSPATH=//p' <<< "$OUT")" \
    "/apex/com.android.art/javalib/core-oj.jar:/apex/com.android.art/javalib/core-libart.jar:/system/framework/framework.jar:/system/framework/ranged.jar:/apex/com.a.mod/javalib/a.jar:/apex/com.b.mod/javalib/b.jar"
eq DEX2OAT "$(sed -n 's/^DEX2OATBOOTCLASSPATH=//p' <<< "$OUT")" \
    "/apex/com.android.art/javalib/core-oj.jar:/apex/com.android.art/javalib/core-libart.jar:/system/framework/framework.jar"
# system_server: /system first, then every APEX by name (the ART module is not special here)
eq SSCP "$(sed -n 's/^SYSTEMSERVERCLASSPATH=//p' <<< "$OUT")" \
    "/system/framework/services.jar:/apex/com.android.art/javalib/service-art.jar:/apex/com.b.mod/javalib/service-b.jar"
eq STANDALONE "$(sed -n 's/^STANDALONE_SYSTEMSERVER_JARS=//p' <<< "$OUT")" \
    "/system/framework/extra.jar:/apex/com.b.mod/javalib/standalone-b.jar"
CASE="classpaths on a preview sdk"
eq BCP "$(python3 -I "$H/classpaths.py" "$R" 37 Baklava | sed -n 's/^BOOTCLASSPATH=//p' | tr ':' '\n' | grep -c codename.jar)" "1"

CASE="classpaths sorts fragments by path"
mkdir -p "$R/apex/com.b.mod.sub/etc/classpaths"
PB "$R/apex/com.b.mod.sub/etc/classpaths/bootclasspath.pb" /apex/com.b.mod.sub/javalib/sub.jar:1
eq BCP "$(python3 -I "$H/classpaths.py" "$R" 37 REL | sed -n 's/^BOOTCLASSPATH=//p' | tr ':' '\n' | tail -n 3 | tr '\n' ' ')" \
    "/apex/com.a.mod/javalib/a.jar /apex/com.b.mod.sub/javalib/sub.jar /apex/com.b.mod/javalib/b.jar "
rm -rf "$R/apex/com.b.mod.sub"

CASE="classpaths rejects a jar outside its APEX"
PB "$R/apex/com.b.mod/etc/classpaths/bootclasspath.pb" /apex/com.a.mod/javalib/a.jar:1
python3 -I "$H/classpaths.py" "$R" 37 REL &> /dev/null && bad "accepted a foreign jar" || ok
PB "$R/apex/com.b.mod/etc/classpaths/bootclasspath.pb" /apex/com.b.mod/javalib/b.jar:2
python3 -I "$H/classpaths.py" "$R" 37 REL &> /dev/null && bad "accepted a system_server jar in bootclasspath.pb" || ok

CASE="apex name"
MANIFEST "$T/apex_manifest.pb" "com.android.art"
eq name "$(python3 -I "$H/classpaths.py" --apex-name "$T/apex_manifest.pb")" "com.android.art"

# The script's helpers (its "# [" ... "# ]" block) with a stub build_utils.sh
mkdir -p "$T/src/scripts/utils" "$T/src/scripts/internal"
ln -s "$REPO/scripts/utils/common_utils.sh" "$REPO/scripts/utils/log_utils.sh" "$T/src/scripts/utils/"
echo 'source "$SRC_DIR/scripts/utils/common_utils.sh"' > "$T/src/scripts/utils/build_utils.sh"
sed -n '/^# \[$/,/^# \]$/p' "$H/../build_boot_image.sh" > "$T/helpers.sh"
W="$T/wd"
mkdir -p "$W/configs" "$W/system/system/framework/arm64" "$W/system/system/framework/oat/arm64" "$W/vendor" "$W/product/etc"
touch "$W/system/system/framework/boot-ext.vdex" "$W/system/system/framework/boot-ext.vdex.fsv_meta" \
    "$W/system/system/framework/boot.jar" "$W/system/system/framework/ext.jar"
cat > "$W/configs/fs_config-system" << 'C'
system/framework/arm64 0 0 755 capabilities=0x0
system/framework/arm64/boot.art 0 0 644 capabilities=0x0
system/framework/arm64x 0 0 755 capabilities=0x0
system/framework/oat/arm64/services.odex 0 0 644 capabilities=0x0
system/framework/boot-ext.vdex 0 0 644 capabilities=0x0
system/framework/boot-ext.vdex.fsv_meta 0 0 644 capabilities=0x0
system/framework/boot.jar 0 0 644 capabilities=0x0
system/framework/ext.jar 0 0 644 capabilities=0x0
C
cat > "$W/configs/file_context-system" << 'C'
/system/framework/arm64 u:object_r:system_file:s0
/system/framework/arm64/boot-com\.samsung\.android\.uwb_extras\.oat u:object_r:system_file:s0
/system/framework/oat/arm64/apex@com\.android\.art@javalib@service-art\.jar@classes\.odex u:object_r:system_file:s0
/system/framework/boot-com\.samsung\.android\.uwb_extras\.vdex u:object_r:system_file:s0
/system/framework/boot-ext\.vdex\.fsv_meta u:object_r:system_file:s0
/system/framework/boot\.jar u:object_r:system_file:s0
/system/framework/ext\.jar u:object_r:system_file:s0
C
printf 'dalvik.vm.isa.arm64.variant=generic\nro.x=system\n' > "$W/system/system/build.prop"
printf 'dalvik.vm.isa.arm64.variant=kryo300\nro.x=vendor\n' > "$W/vendor/default.prop"
printf 'ro.x=product\n' > "$W/product/etc/build.prop"
(
    pass=0; failn=0
    export SRC_DIR="$T/src" WORK_DIR="$W"
    source "$T/helpers.sh" || exit 1
    CASE="cleanup"
    REMOVE_ARTIFACTS
    eq fs_config "$(cat "$W/configs/fs_config-system")" "$(printf '%s\n' \
        "system/framework/arm64x 0 0 755 capabilities=0x0" "system/framework/boot.jar 0 0 644 capabilities=0x0" \
        "system/framework/ext.jar 0 0 644 capabilities=0x0")"
    eq file_contexts "$(cat "$W/configs/file_context-system")" "$(printf '%s\n' \
        '/system/framework/boot\.jar u:object_r:system_file:s0' '/system/framework/ext\.jar u:object_r:system_file:s0')"
    eq files "$(cd "$W/system/system/framework" && ls)" "$(printf '%s\n' boot.jar ext.jar)"
    CASE="metadata"
    mkdir -p "$W/system/system/framework/arm64"
    touch "$W/system/system/framework/arm64/boot-com.x.art"
    SET_ARTIFACT_METADATA "framework/arm64"
    SET_ARTIFACT_METADATA "framework/arm64/boot-com.x.art"
    eq fs "$(tail -n 2 "$W/configs/fs_config-system")" "$(printf '%s\n' \
        "system/framework/arm64 0 0 755 capabilities=0x0" "system/framework/arm64/boot-com.x.art 0 0 644 capabilities=0x0")"
    eq fc "$(tail -n 1 "$W/configs/file_context-system")" '/system/framework/arm64/boot-com\.x\.art u:object_r:system_file:s0'
    CASE="odex names"
    eq system "$(ODEX_NAME /system/framework/services.jar)" "services"
    eq apex "$(ODEX_NAME /apex/com.android.art/javalib/service-art.jar)" "apex@com.android.art@javalib@service-art.jar@classes"
    CASE="build props"
    eq override "$(GET_DEVICE_PROP dalvik.vm.isa.arm64.variant)" "kryo300"
    eq last "$(GET_DEVICE_PROP ro.x)" "product"
    eq default "$(GET_DEVICE_PROP ro.missing fallback)" "fallback"
    CASE="join"
    eq join "$(JOIN ":" a b c)" "a:b:c"
    eq empty "$(JOIN ":")" ""
    echo "$pass $failn" > "$T/sub"
)
read -r p f < "$T/sub" 2> /dev/null || { p=0; f=1; echo "FAIL helper subshell did not finish"; }
pass=$((pass + p)); failn=$((failn + f))

# App preopt plan: a ROM with shared libraries and APKs whose manifests exercise PackageManager's library rules
# APK <out file> <package> <target sdk> <has code: 1|0> <dex: 1|0> [<tag>:<name>[:optional]]...
#   (tags: uses-library, library, uses-static-library)
APK() {
    python3 -I - "$@" << 'PY'
import struct, sys, zipfile
out, package, target, has_code, dex = sys.argv[1:6]
strings = ["name", "required", "targetSdkVersion", "hasCode", "manifest", "package", "uses-sdk", "application", package]
res_ids = [0x01010003, 0x0101028E, 0x01010270, 0x0101000C]
def sid(s):
    if s not in strings:
        strings.append(s)
    return strings.index(s)
def chunk(ctype, header, body):
    return struct.pack("<HHI", ctype, 8 + len(header), 8 + len(header) + len(body)) + header + body
def start(tag, attrs):
    body = struct.pack("<IIHHHHHH", 0xFFFFFFFF, sid(tag), 20, 20, len(attrs), 0, 0, 0)
    for name, vtype, value in attrs:
        body += struct.pack("<IIIHBBI", 0xFFFFFFFF, name, value if vtype == 3 else 0xFFFFFFFF, 8, 0, vtype, value)
    return chunk(0x0102, struct.pack("<II", 1, 0xFFFFFFFF), body)
def end(tag):
    return chunk(0x0103, struct.pack("<II", 1, 0xFFFFFFFF), struct.pack("<II", 0xFFFFFFFF, sid(tag)))
xml = start("manifest", [(sid("package"), 3, sid(package))])
xml += start("uses-sdk", [(2, 0x10, int(target))]) + end("uses-sdk")
xml += start("application", [(3, 0x12, 0xFFFFFFFF if has_code == "1" else 0)])
for spec in sys.argv[6:]:
    parts = spec.split(":")
    attrs = [(0, 3, sid(parts[1]))]
    if len(parts) > 2:
        attrs.append((1, 0x12, 0))
    xml += start(parts[0], attrs) + end(parts[0])
xml += end("application") + end("manifest")
data = b""
offsets = []
for s in strings:
    offsets.append(len(data))
    data += struct.pack("<H", len(s)) + s.encode("utf-16-le") + b"\0\0"
data += b"\0" * (-len(data) % 4)
header = struct.pack("<IIIII", len(strings), 0, 0, 28 + 4 * len(strings), 0)
pool = chunk(0x0001, header, struct.pack("<%dI" % len(offsets), *offsets) + data)
resmap = chunk(0x0180, b"", struct.pack("<%dI" % len(res_ids), *res_ids))
body = pool + resmap + xml
with zipfile.ZipFile(out, "w") as z:
    z.writestr("AndroidManifest.xml", struct.pack("<HHI", 3, 8, 8 + len(body)) + body)
    if dex == "1":
        z.writestr("classes.dex", b"dex\n" + b"\0" * 96)
PY
}
# ODEX <out file> <compiler filter> <class loader context>
ODEX() {
    mkdir -p "$(dirname "$1")"
    printf 'ELF.oat\n275\0xxxxapex-versions\0//\0\0\0classpath\0%s\0compilation-reason\0prebuilt\0compiler-filter\0%s\0' "$3" "$2" > "$1"
}
A="$T/approot"
mkdir -p "$A/system/etc/permissions" "$A/system/framework" "$A/system_ext/etc/permissions" "$A/system_ext/framework" \
    "$A/apex/com.x.mod/etc/permissions" "$A/apex/com.x.mod/javalib"
printf 'dex\n' > "$T/classes.dex"
for JAR in org.apache.http.legacy android.hidl.base-V1.0-java android.hidl.manager-V1.0-java android.test.base \
        android.test.mock android.test.runner liba libb tool onbcp future; do
    (cd "$T" && zip -q "$A/system/framework/$JAR.jar" classes.dex)
done
cp "$A/system/framework/liba.jar" "$A/system_ext/framework/ext.jar"
cp "$A/system/framework/liba.jar" "$A/apex/com.x.mod/javalib/mod.jar"
cat > "$A/system/etc/permissions/platform.xml" << 'X'
<permissions>
    <library name="org.apache.http.legacy" file="/system/framework/org.apache.http.legacy.jar" />
    <library name="android.hidl.base-V1.0-java" file="/system/framework/android.hidl.base-V1.0-java.jar" />
    <library name="android.hidl.manager-V1.0-java" file="/system/framework/android.hidl.manager-V1.0-java.jar"
            dependency="android.hidl.base-V1.0-java" />
    <library name="android.test.base" file="/system/framework/android.test.base.jar" />
    <library name="android.test.mock" file="/system/framework/android.test.mock.jar" />
    <library name="android.test.runner" file="/system/framework/android.test.runner.jar"
            dependency="android.test.base:android.test.mock" />
    <library name="liba" file="/system/framework/liba.jar" />
    <library name="libb" file="/system/framework/libb.jar" dependency="liba:nowhere" />
    <library name="gone" file="/system/framework/gone.jar" />
    <library name="onbcp" file="/system/framework/onbcp.jar" on-bootclasspath-since="35" />
    <library name="future" file="/system/framework/future.jar" min-device-sdk="38" />
</permissions>
X
echo '<permissions><library name="ext" file="/system_ext/framework/ext.jar" /></permissions>' > "$A/system_ext/etc/permissions/ext.xml"
echo '<permissions><apex-library name="mod" file="/apex/com.x.mod/javalib/mod.jar" /></permissions>' > "$A/apex/com.x.mod/etc/permissions/mod.xml"
APPDIR() { mkdir -p "$A$1/$2"; echo "$A$1/$2/$2.apk"; }
APK "$(APPDIR /system/app Plain)" com.t.plain 36 1 1
APK "$(APPDIR /system/app Order)" com.t.order 36 1 1 uses-library:ext:optional uses-library:libb uses-library:gone:optional \
    uses-library:liba:optional uses-library:mod
APK "$(APPDIR /system/priv-app Old)" com.t.old 27 1 1 uses-library:liba
APK "$(APPDIR /system/priv-app Q)" com.t.q 29 1 1
APK "$(APPDIR /system_ext/priv-app Runner)" com.t.runner 36 1 1 uses-library:liba uses-library:android.test.runner
APK "$(APPDIR /product/app Removed)" com.t.removed 36 1 1 uses-library:onbcp uses-library:com.google.android.maps \
    uses-library:android.hidl.base-V1.0-java uses-library:future:optional
APK "$(APPDIR /product/app Missing)" com.t.missing 36 1 1 uses-library:gone
APK "$(APPDIR /product/app Static)" com.t.static 36 1 1 uses-static-library:some.static
APK "$(APPDIR /system/app NoCode)" com.t.nocode 36 0 1
APK "$(APPDIR /system/app NoDex)" com.t.nodex 36 1 0
APK "$(APPDIR /system/app LibApk)" com.t.libapk 36 1 1 library:apklib
APK "$(APPDIR /system/app UsesApk)" com.t.usesapk 36 1 1 uses-library:apklib
echo "not a zip" > "$(APPDIR /system/app Broken)"
# the source firmware: its filters, and the jars it preopts
SRC="$T/appsrc"
ODEX "$SRC/system/system/app/Plain/oat/arm64/Plain.odex" speed "PCL[]"
ODEX "$SRC/system/system/framework/oat/arm64/tool.odex" verify "PCL[]"
ODEX "$SRC/system/system/framework/oat/arm64/libb.odex" speed-profile "PCL[]{PCL[/system/framework/liba.jar*123]}"
ODEX "$SRC/system/system/framework/oat/arm64/liba.odex" verify "PCL[]{PCL[/system/framework/nothere.jar*1:/system/framework/x.jar*22]}"
ODEX "$SRC/system/system/framework/oat/arm64/onbcp.odex" verify "PCL[]"
ODEX "$SRC/system_ext/framework/oat/arm64/ext.odex" verify "PCL[]"
PLAN="$(python3 -I -B "$H/app_contexts.py" plan "$A" 37 "/system/framework/onbcp.jar" "/system/framework/services.jar" "$SRC")" \
    || bad "app_contexts.py plan failed"
# LINE <dex location>: its plan line without the first two fields
LINE() { awk -F '\t' -v l="$1" '$2 == l { sub(/^[^\t]*\t[^\t]*\t/, ""); print }' <<< "$PLAN" | tr '\t' ' '; }
FW="PCL[/system/framework"
CASE="app contexts"
eq plain "$(LINE /system/app/Plain/Plain.apk)" "PCL[] speed 100 com.t.plain 0"
eq "required first, missing optional dropped, dependencies nested" "$(LINE /system/app/Order/Order.apk)" \
    "PCL[]{$FW/libb.jar]{$FW/liba.jar]}#PCL[/apex/com.x.mod/javalib/mod.jar]#PCL[/system_ext/framework/ext.jar]#$FW/liba.jar]} - 100 com.t.order 0"
eq "target 27: test.base, hidl, apache" "$(LINE /system/priv-app/Old/Old.apk)" \
    "PCL[]{$FW/android.test.base.jar]#$FW/android.hidl.manager-V1.0-java.jar]{$FW/android.hidl.base-V1.0-java.jar]}#$FW/android.hidl.base-V1.0-java.jar]#$FW/org.apache.http.legacy.jar]#$FW/liba.jar]} - 100 com.t.old 0"
eq "target 29: test.base" "$(LINE /system/priv-app/Q/Q.apk)" "PCL[]{$FW/android.test.base.jar]} - 100 com.t.q 0"
eq "test.runner brings base and mock" "$(LINE /system_ext/priv-app/Runner/Runner.apk)" \
    "PCL[]{$FW/android.test.base.jar]#$FW/android.test.mock.jar]#$FW/liba.jar]#$FW/android.test.runner.jar]{$FW/android.test.base.jar]#$FW/android.test.mock.jar]}} - 100 com.t.runner 0"
eq "removed libraries" "$(LINE /product/app/Removed/Removed.apk)" "PCL[] - 100 com.t.removed 0"
eq "library APK" "$(LINE /system/app/LibApk/LibApk.apk)" "PCL[] - 100 com.t.libapk 1"
eq "uses a library APK" "$(LINE /system/app/UsesApk/UsesApk.apk)" "PCL[]{PCL[/system/app/LibApk/LibApk.apk]} - 100 com.t.usesapk 0"
eq "no code" "$(LINE /system/app/NoCode/NoCode.apk)$(LINE /system/app/NoDex/NoDex.apk)" ""
eq skips "$(grep -c "^skip" <<< "$PLAN")" "4"
grep -q -P "^skip\t/product/app/Missing/Missing.apk\trequired library gone is not in the ROM$" <<< "$PLAN" && ok || bad "missing required library"
grep -q -P "^skip\t/product/app/Static/Static.apk\tuses-static-library$" <<< "$PLAN" && ok || bad "static library"
grep -q -P "^skip\t/system/app/Broken/Broken.apk\tunreadable APK" <<< "$PLAN" && ok || bad "broken APK"
CASE="library jars"
eq "tool jar" "$(LINE /system/framework/tool.jar)" "PCL[] verify 4 - 0"
eq "context without checksums" "$(LINE /system/framework/libb.jar)" "PCL[]{$FW/liba.jar]} speed-profile 4 - 0"
eq "system_ext jar" "$(LINE /system_ext/framework/ext.jar)" "PCL[] verify 4 - 0"
grep -q -P "^skip\t/system/framework/liba.jar\tcontext jar /system/framework/nothere.jar is not in the ROM$" <<< "$PLAN" && ok || bad "context jar"
eq "boot classpath jar left out" "$(grep -c "onbcp.jar" <<< "$PLAN")" "0"
eq "jar the source does not preopt" "$(grep -c -P "^jar\t/system/framework/android.test.base.jar" <<< "$PLAN")" "0"
CASE="system_ext inside system"
A2="$T/approot2"
mkdir -p "$A2/system/system_ext/priv-app/Ui" "$A2/system/system_ext/framework" "$A2/system/etc/permissions" "$A2/product"
ln -s "system/system_ext" "$A2/system_ext"
ln -s "/product" "$A2/system/product"
APK "$A2/system/system_ext/priv-app/Ui/Ui.apk" com.t.ui 36 1 1 uses-library:ext library:uilib
cp "$A/system_ext/framework/ext.jar" "$A2/system/system_ext/framework/ext.jar"
echo '<permissions><library name="ext" file="/system_ext/framework/ext.jar" /></permissions>' > "$A2/system/etc/permissions/ext.xml"
ODEX "$SRC/system_ext/priv-app/Ui/oat/arm64/Ui.odex" speed "PCL[]"
PLAN="$(python3 -I -B "$H/app_contexts.py" plan "$A2" 37 "" "" "$SRC")" || bad "app_contexts.py plan failed"
eq "canonical app location, library path as defined, source filter" "$(tr '\t' ' ' <<< "$PLAN")" \
    "$(printf '%s\n' "apk /system/system_ext/priv-app/Ui/Ui.apk PCL[]{PCL[/system_ext/framework/ext.jar]} speed 100 com.t.ui 1" \
        "jar /system_ext/framework/ext.jar PCL[] verify 4 - 0")"
CASE="oat header"
eq keys "$(python3 -I -B "$H/app_contexts.py" oat-header "$SRC/system/system/framework/oat/arm64/libb.odex" | grep -E "^(version|classpath|compiler-filter)=" | tr '\n' ' ')" \
    "version=275 classpath=PCL[]{$FW/liba.jar*123]} compiler-filter=speed-profile "

# The app preopt helpers of preopt_apps.sh (its "# [" ... "# ]" block)
sed -n '/^# \[$/,/^# \]$/p' "$H/preopt_apps.sh" > "$T/app_helpers.sh"
W="$T/wd2"
mkdir -p "$W/configs" "$W/system/system/app/A/oat/arm64" "$W/system/system/priv-app/B+c/oat" "$W/system/system/framework/oat/arm64" \
    "$W/system/system/system_ext/priv-app/S/oat/arm64" "$W/system/system/system_ext/framework/oat" \
    "$W/product/app/P/oat/arm64" "$W/product/app/oat" "$W/product/framework/oat"
touch "$W/system/system/app/A/A.apk" "$W/system/system/app/A/oat/arm64/A.odex" "$W/system/system/framework/oat/arm64/services.odex"
cat > "$W/configs/fs_config-system" << 'C'
system/app/A 0 0 755 capabilities=0x0
system/app/A/A.apk 0 0 644 capabilities=0x0
system/app/A/oat 0 0 755 capabilities=0x0
system/app/A/oat/arm64/A.odex 0 0 644 capabilities=0x0
system/app/oat 0 0 755 capabilities=0x0
system/priv-app/B+c/oat/arm64 0 0 755 capabilities=0x0
system/framework/oat/arm64/services.odex 0 0 644 capabilities=0x0
system/system_ext/priv-app/S/oat/arm64/S.vdex 0 0 644 capabilities=0x0
system/system_ext/framework/oat/arm64/ext.odex 0 0 644 capabilities=0x0
system/system_ext/framework/ext.jar 0 0 644 capabilities=0x0
C
cat > "$W/configs/file_context-system" << 'C'
/system/app/A/A\.apk u:object_r:system_file:s0
/system/app/A/oat u:object_r:system_file:s0
/system/app/A/oat/arm64/A\.odex u:object_r:system_file:s0
/system/priv-app/B\+c/oat u:object_r:system_file:s0
/system/framework/oat/arm64/services\.odex u:object_r:system_file:s0
/system/system_ext/priv-app/S/oat/arm64/S\.vdex u:object_r:system_file:s0
/system/system_ext/framework/oat u:object_r:system_file:s0
C
printf '%s\n' "product/app/P/P.apk 0 0 644 capabilities=0x0" "product/app/P/oat/arm64/P.art 0 0 644 capabilities=0x0" \
    "product/app/oat 0 0 755 capabilities=0x0" "product/framework/oat 0 0 755 capabilities=0x0" > "$W/configs/fs_config-product"
printf '%s\n' '/product/app/P/P\.apk u:object_r:system_file:s0' '/product/app/P/oat/arm64/P\.art u:object_r:system_file:s0' \
    > "$W/configs/file_context-product"
(
    pass=0; failn=0
    export SRC_DIR="$T/src" WORK_DIR="$W" TARGET_CODENAME="x"
    source "$SRC_DIR/scripts/utils/build_utils.sh"
    SYSTEM="$W/system/system"; ISA="arm64"
    source "$T/app_helpers.sh" || exit 1
    CASE="app cleanup"
    REMOVE_APP_ARTIFACTS
    eq fs_config "$(cat "$W/configs/fs_config-system")" "$(printf '%s\n' "system/app/A 0 0 755 capabilities=0x0" \
        "system/app/A/A.apk 0 0 644 capabilities=0x0" "system/app/oat 0 0 755 capabilities=0x0" \
        "system/framework/oat/arm64/services.odex 0 0 644 capabilities=0x0" "system/system_ext/framework/ext.jar 0 0 644 capabilities=0x0")"
    eq file_contexts "$(cat "$W/configs/file_context-system")" "$(printf '%s\n' '/system/app/A/A\.apk u:object_r:system_file:s0' \
        '/system/framework/oat/arm64/services\.odex u:object_r:system_file:s0')"
    eq product "$(cat "$W/configs/fs_config-product" "$W/configs/file_context-product")" "$(printf '%s\n' \
        "product/app/P/P.apk 0 0 644 capabilities=0x0" "product/app/oat 0 0 755 capabilities=0x0" '/product/app/P/P\.apk u:object_r:system_file:s0')"
    eq dirs "$(cd "$W" && find . -name oat | sort | tr '\n' ' ')" "./product/app/oat ./system/system/framework/oat "
    eq "system_server odex kept" "$(ls "$W/system/system/framework/oat/arm64")" "services.odex"
    CASE="app locations"
    APP_LOCATION_INFO "/system/app/A/A.apk"
    eq system "$HOST_PATH $PARTITION $ENTRY" "$W/system/system/app/A/A.apk system system/app/A/A.apk"
    APP_LOCATION_INFO "/system_ext/priv-app/S/S.apk"
    eq "system_ext in system" "$HOST_PATH $PARTITION $ENTRY" "$W/system/system/system_ext/priv-app/S/S.apk system system/system_ext/priv-app/S/S.apk"
    APP_LOCATION_INFO "/product/app/P/P.apk"
    eq product "$HOST_PATH $PARTITION $ENTRY" "$W/product/app/P/P.apk product product/app/P/P.apk"
    APP_LOCATION_INFO "/vendor/app/V/V.apk" && bad "accepted a vendor path" || ok
    CASE="app install and removal"
    APP_INSTALL_DIR "/system/app/A/A.apk"
    APP_INSTALL_DIR "/system/framework/tool.jar"
    APP_INSTALL_DIR "/system/framework/tool2.jar"
    for F in "app/A/oat/arm64/A.odex" "app/A/oat/arm64/A.vdex" "framework/oat/arm64/tool.odex" "framework/oat/arm64/tool.vdex" \
            "framework/oat/arm64/tool2.odex"; do
        touch "$W/system/system/$F"
        APP_SET_METADATA "system" "system/$F" "644"
    done
    eq "entries (the framework oat dir exists: no second entry)" \
        "$(grep "oat" "$W/configs/fs_config-system" | cut -d " " -f 1 | tr '\n' ' ')" \
        "system/app/oat system/framework/oat/arm64/services.odex system/app/A/oat system/app/A/oat/arm64 system/app/A/oat/arm64/A.odex system/app/A/oat/arm64/A.vdex system/framework/oat/arm64/tool.odex system/framework/oat/arm64/tool.vdex system/framework/oat/arm64/tool2.odex "
    eq "modes" "$(grep -c "^system/app/A/oat\(/arm64\)\? 0 0 755 " "$W/configs/fs_config-system") $(grep -c "\.[a-z]*dex 0 0 644 " "$W/configs/fs_config-system")" "2 6"
    eq "escaped" "$(grep -c -F '/system/app/A/oat/arm64/A\.odex u:object_r:system_file:s0' "$W/configs/file_context-system")" "1"
    APP_UNINSTALL "/system/app/A/A.apk"
    APP_UNINSTALL "/system/framework/tool.jar"
    eq "fs_config after removal" "$(grep "oat" "$W/configs/fs_config-system" | cut -d " " -f 1 | tr '\n' ' ')" \
        "system/app/oat system/framework/oat/arm64/services.odex system/framework/oat/arm64/tool2.odex "
    eq "file_contexts after removal" "$(grep "oat" "$W/configs/file_context-system" | cut -d " " -f 1 | tr '\n' ' ')" \
        '/system/framework/oat/arm64/services\.odex /system/framework/oat/arm64/tool2\.odex '
    eq "files after removal" "$(cd "$W/system/system" && find app/A framework -type f | sort | tr '\n' ' ')" \
        "app/A/A.apk framework/oat/arm64/services.odex framework/oat/arm64/tool2.odex "
    [ -d "$W/system/system/app/A/oat" ] && bad "empty app oat dir left" || ok
    CASE="app filter"
    SYSTEMUI_FILTER="speed"; SHARED_FILTER="speed"
    echo p > "$T/has.apk.prof"
    eq "SystemUI with a profile" "$(APP_FILTER "$T/has.apk" com.android.systemui 0 verify)" "speed"
    eq "other app with a profile" "$(APP_FILTER "$T/has.apk" com.example 0 speed)" "speed-profile"
    eq "shared library" "$(APP_FILTER "$T/no.apk" com.example 1 verify)" "speed"
    eq "nothing known" "$(APP_FILTER "$T/no.apk" com.example 0 "")" "verify"
    SYSTEMUI_FILTER=""
    eq "SystemUI, no prop" "$(APP_FILTER "$T/has.apk" com.android.systemui 0 verify)" "speed-profile"
    CASE="app-preopt.conf"
    APP_CONF="$T/app-preopt.conf"
    eq "no conf" "$(APP_CONF_VALUE A.apk)$(APP_CONF_BUDGET)$(APP_CONF_RANK A.apk)" "0"
    printf '%s\n' "# comment" "budget-mb 12 # MiB" "A.apk speed" "B.apk default  # why" "#C.apk skip" "A.apk.prof skip" > "$APP_CONF"
    eq value "$(APP_CONF_VALUE A.apk)" "speed"
    eq "comment after the value" "$(APP_CONF_VALUE B.apk)" "default"
    eq "commented out" "$(APP_CONF_VALUE C.apk)" ""
    eq budget "$(APP_CONF_BUDGET)" "12"
    eq rank "$(APP_CONF_RANK A.apk) $(APP_CONF_RANK B.apk) $(APP_CONF_RANK Z.apk)" "1 2 0"
    echo "$pass $failn" > "$T/sub2"
)
read -r p f < "$T/sub2" 2> /dev/null || { p=0; f=1; echo "FAIL app helper subshell did not finish"; }
pass=$((pass + p)); failn=$((failn + f))

echo "boot_image tests: $pass passed, $failn failed"
[ "$failn" -eq 0 ]
