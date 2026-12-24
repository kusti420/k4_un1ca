#!/usr/bin/env bash
# customize.sh's NAVBAR block on the decoded LightBarControllerImpl: the hook lands before the answer is stored, the
# patched class assembles, a second pass changes nothing, and the editor calls the method that was added.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(cd "$HERE/../../.." && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$ROOT/../../../.." && pwd)}"
OUT="${OUT_DIR:-$SRC_DIR/out}"
APK="$OUT/target/a52sxq/apktool/system_ext/priv-app/SystemUI/SystemUI.apk"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
python3 -I - "$ROOT" "$APK" "$TMP" <<'PY'
import glob, os, re, shutil, sys
root, apk, tmp = sys.argv[1:]
script = open(root + "/customize.sh").read()
block = script[script.index("# == NAVBAR ==\n"):script.index("# == /NAVBAR ==\n")]
names = ["com/android/systemui/statusbar/phone/LightBarControllerImpl.smali",
         "com/android/systemui/navigationbar/store/NavBarStateManagerImpl.smali"]
for name in names:
    found, = glob.glob(apk + "/smali*/" + name)
    os.makedirs(os.path.dirname(tmp + "/smali/" + name))
    shutil.copyfile(found, tmp + "/smali/" + name)
def one(path):
    hit, = glob.glob(tmp + "/smali*/" + path)
    return hit
def has(path, *needles):
    text = open(one("com/android/systemui/" + path.removeprefix("com/android/systemui/"))).read()
    for n in needles:
        assert n in text, (path, n)
    return text
def method(s, sig):
    m = re.search(r"^\.method [^\n]*" + re.escape(sig) + r"\n", s, re.M)
    assert m, sig
    return m.end(), s.index("\n.end method", m.end())
env = dict(one=one, has=has, method=method, re=re, MARK="# qs_ichthys_style", SUI="com/android/systemui/",
           PKG="com/android/systemui/samsung/quicksetting/shoal")
exec(block, env)
patched = open(one(names[0])).read()
assert re.search(r"->k4NavigationLight\(Z\)Z\n\n    move-result v5\n\n    iput-boolean v5, v0, \S+->mNavigationLight:Z", patched)
exec(block, env)
assert open(one(names[0])).read() == patched, "second pass changed the class"
editor = open(root + "/smali/com/android/systemui/samsung/quicksetting/shoal/ShoalEditView.smali").read()
assert '"k4SetPanelSurface"' in editor and "->surface(ZII)I" in editor, "the editor does not report its surface"
PY
java -cp "$OUT/tools/bin/apktool.jar" com.android.tools.smali.smali.Main a -a 34 -o "$TMP/lightbar.dex" \
    "$TMP/smali/com/android/systemui/statusbar/phone/LightBarControllerImpl.smali"
test -s "$TMP/lightbar.dex"
echo "Navigation bar patch passed"
