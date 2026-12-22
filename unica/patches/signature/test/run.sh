#!/usr/bin/env bash
# Host test of patches/signature (no build, no phone). Nothing here is shipped.
#   1. The patch applies to the donor's own services.jar and the result assembles.
#   2. The patched methods themselves (ScanPackageUtils, PackageManagerServiceUtils) run on the host in the order
#      scanPackageNew calls them: which paths, scan flags and certificates get the platform signing details.
#   3. sweep.py: every APK of a built ROM signed with our certificate still gets them by its path.
# Usage: [PATCH=<other version of the patch>] [WORK=<work_dir of a build>] run.sh [<out dir>]
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MOD="$(cd "$HERE/.." && pwd)"
SRC_DIR="$(cd "$MOD/../../.." && pwd)"
# A worktree has no out/ of its own: pass OUT there. Never guessed, another checkout may hold an older build.
OUT="${1:-${OUT:-$SRC_DIR/out}}"
PATCH="${PATCH:-$MOD/services.jar/0001-Allow-custom-platform-signature.patch}"
WORK="${WORK:-$OUT/target/a52sxq/work_dir}"
APKTOOL_JAR="$OUT/tools/bin/apktool.jar"
SERVICES="${SERVICES:-$OUT/fw/SM-S948B_EUX/system/system/framework/services.jar}"
CERT="$SRC_DIR/security/aosp_platform.x509.pem"
for need in "$APKTOOL_JAR" "$SERVICES" "$PATCH" "$CERT"; do
    [ -e "$need" ] || { echo "missing $need (set OUT / SERVICES)"; exit 2; }
done
command -v jadx > /dev/null || { echo "missing jadx"; exit 2; }
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT

PM="com/android/server/pm"
mkdir -p "$T/tree/smali_classes2"
java -cp "$APKTOOL_JAR" com.android.tools.smali.baksmali.Main d --debug-info false --accessor-comments false \
    --use-locals --sequential-labels -o "$T/tree/smali_classes2" \
    --classes "L$PM/ScanPackageUtils;,L$PM/PackageManagerServiceUtils;,L$PM/InstallPackageHelper;" "$SERVICES/classes.dex/2"
(cd "$T/tree" && git apply "$PATCH")
java -cp "$APKTOOL_JAR" com.android.tools.smali.smali.Main a -a 34 -o "$T/full.dex" "$T/tree/smali_classes2"
echo "ok   patch applies to the donor's services.jar and assembles"

# Only the methods under test, unchanged, in classes of the same name; the certificate as customize.sh inserts it
python3 - "$T" "$CERT" <<'PY'
import base64, pathlib, re, sys
t = pathlib.Path(sys.argv[1]); pm = "com/android/server/pm/"
cert = base64.b64decode("".join(l for l in open(sys.argv[2]) if "CERTIFICATE" not in l)).hex()
def take(name, methods, optional=()):
    s = (t / "tree/smali_classes2" / pm / (name + ".smali")).read_text()
    out = [".class public L%s%s;\n.super Ljava/lang/Object;\n" % (pm, name)]
    for m in (*methods, *optional):
        found = re.findall(r"^\.method public static %s\(.*?^\.end method\n" % re.escape(m), s, re.M | re.S)
        assert len(found) == 1 or (m in optional and not found), (name, m, len(found))
        out += found
    p = t / "mini" / pm; p.mkdir(parents=True, exist_ok=True)
    (p / (name + ".smali")).write_text("\n".join(out).replace("CONFIG_CUSTOM_PLATFORM_SIGNATURE", cert))
take("ScanPackageUtils", ["applyPolicy", "signedWithCustomSignature"], ["isOnSystemPartition", "restoreOwnSignature"])
take("PackageManagerServiceUtils", ["compareSignatureArrays", "compareSignatures", "compareSignaturesActual"])
PY
java -cp "$APKTOOL_JAR" com.android.tools.smali.smali.Main a -a 34 -o "$T/mini.dex" "$T/mini"
jadx -q --no-res --show-bad-code -d "$T/java" "$T/mini.dex"
mkdir -p "$T/src"
awk -v d="$T/src/" '/^\/\/\/\/ /{f=d $2; p=f; sub(/\/[^\/]*$/, "", p); system("mkdir -p " p); next} f{print > f}' "$HERE/stubs.txt"
# getCompressedFiles (stub APKs) is not under test: no compressed files
sed -i 's/^public class PackageManagerServiceUtils {$/&\n    public static java.io.File[] getCompressedFiles(String path) { return null; }/' \
    "$T/java/sources/$PM/PackageManagerServiceUtils.java"
mkdir -p "$T/classes"
javac -nowarn -d "$T/classes" $(find "$T/src" "$T/java/sources" -name '*.java') "$HERE/HostTest.java" 2> "$T/javac.log" \
    || { cat "$T/javac.log"; exit 1; }

RC=0
java -cp "$T/classes" HostTest "$CERT" "$T/root" || RC=1

# scanPackageNew hands the scan flags, the platform package and the existing setting to both methods, own signature first
python3 - "$T/tree/smali_classes2/$PM/InstallPackageHelper.smali" <<'PY' || RC=1
import re, sys
s = open(sys.argv[1]).read()
m = re.search(r"^\.method public final scanPackageNew\(.*?^\.end method", s, re.M | re.S)[0]
code = [l.strip() for l in m.splitlines() if l.strip()]
at = [i for i, l in enumerate(code) if "->applyPolicy(" in l]
assert len(at) == 1, at
a = re.match(r"invoke-static \{(\w+), (\w+), (\w+), \w+\}", code[at[0]])
r = re.match(r"invoke-static \{(\w+), (\w+), (\w+), (\w+)\}, L[\w/]+ScanPackageUtils;->restoreOwnSignature\(", code[at[0] - 1])
if not r or r.groups()[:3] != a.groups():
    sys.exit("FAIL scanPackageNew does not restore the own signature before applyPolicy")
ps = r[4]
writes = [l for l in code[:at[0]] if re.match(r"(iget|move|const|new|check|sget|aget|and|or|add)\S* %s," % ps, l)]
if "ScanRequest;->mPkgSetting:" not in writes[-1]:
    sys.exit("FAIL %s is not the existing package setting: %s" % (ps, writes[-1]))
print("ok   scanPackageNew: restoreOwnSignature, then applyPolicy, same package, flags and platform")
PY

if [ -d "$WORK/system/system" ]; then
    python3 "$HERE/sweep.py" "$WORK" "$CERT" "$T/paths" || RC=1
    java -cp "$T/classes" HostTest "$CERT" - "$T/paths" || RC=1
else
    echo "SKIPPED PART: no built ROM at $WORK, sweep not run"
fi
[ "$RC" = 0 ] && echo "PASS" || echo "FAILED"
exit "$RC"
