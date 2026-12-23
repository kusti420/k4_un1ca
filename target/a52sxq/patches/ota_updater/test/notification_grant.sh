#!/usr/bin/env bash
# Run the patch on a clean system tree, before SystemUpdater has ever launched.
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
MODPATH="$tmp/module"
WORK_DIR="$tmp/work"
APKTOOL_DIR="$tmp/apktool"
etc="$WORK_DIR/system/system/etc"
mkdir -p "$MODPATH/smali/com/android/systemupdater" "$MODPATH/res/layout" \
    "$etc"/{default-permissions,permissions,sysconfig,selinux}
cp -a "$(dirname "$0")/../res/." "$MODPATH/res/"
printf '<config>\n</config>\n' > "$etc/sysconfig/allowed-system-preload-apps.xml"
printf '(type %s)\n' platform_app platform_app_36 priv_app ota_package_file cache_recovery_file cache_file \
    > "$etc/selinux/plat_sepolicy.cil"
printf '%s type=app_data_file levelFrom=user\n' "user=_app minTargetSdkVersion=37 seinfo=platform domain=platform_app" \
    "user=_app seinfo=platform domain=platform_app_36" > "$etc/selinux/plat_seapp_contexts"
ABORT() { echo "$*" >&2; exit 1; }
GET_PROP() { echo 36; }
DECODE_APK() { :; }
LOG() { :; }
EVAL() { eval "$1"; }
SET_METADATA() { echo "$*" >> "$tmp/metadata"; }

source "$(dirname "$0")/../customize.sh"
! grep -qE '^\(allow (priv_app|platform_app) ' "$etc/selinux/plat_sepolicy.cil" ||
    ABORT "rules for a domain the updater never runs in"
[ "$(grep -c '^(allow platform_app_36 ' "$etc/selinux/plat_sepolicy.cil")" = 5 ] || ABORT "updater rules missing"
python3 - "$tmp" <<'PY'
from pathlib import Path
import copy
import re
import sys
import xml.etree.ElementTree as ET

root = Path(sys.argv[1])
system = root / "work/system"
manifest = ET.parse(root / "apktool/system/priv-app/SystemUpdater/SystemUpdater.apk/AndroidManifest.xml")
package = manifest.getroot().attrib["package"]
permission = "android.permission.POST_NOTIFICATIONS"
assert manifest.find(f"uses-permission[@android:name='{permission}']",
                     {"android": "http://schemas.android.com/apk/res/android"}) is not None
files = list((system / "system/etc/default-permissions").glob("*.xml"))
assert len(files) == 1, f"Expected a default notification grant for {package}, got {files}"
config = ET.parse(files[0]).getroot()
assert config.tag == "exceptions" and len(config) == 1
assert config[0].tag == "exception" and config[0].attrib == {"package": package}
assert len(config[0]) == 1 and config[0][0].tag == "permission"
assert config[0][0].attrib == {"name": permission, "fixed": "false"}, "Grant must remain revocable"
metadata = (root / "metadata").read_text().splitlines()
assert f"system {files[0].relative_to(system)} 0 0 644 u:object_r:system_file:s0" in metadata
# Check the actual patch output, including languages that Android could silently
# replace with English. Numbered arguments can move. A literal %% can move too.
res = root / "apktool/system/priv-app/SystemUpdater/SystemUpdater.apk/res"

def contract(text):
    if not text.strip():
        raise ValueError("empty translation")
    tokens = re.findall(r"%(?:[1-9][0-9]*[$])?[sd]|%%", text)
    if sum(t.count("%") for t in tokens) != text.count("%"):
        raise ValueError("malformed format string")
    args = [t for t in tokens if t != "%%"]
    if len(args) > 1 and not all("$" in t for t in args):
        raise ValueError("multiple arguments must be numbered")
    return sorted(args), tokens.count("%%")

def catalog(doc):
    values = {}
    for node in doc.findall("string"):
        key = node.attrib["name"]
        if key in values:
            raise ValueError("duplicate " + key)
        values[key] = contract("".join(node.itertext()).strip('"'))
    return values

def compare(doc, expected):
    got = catalog(doc)
    diff = [k for k in expected.keys() | got.keys() if expected.get(k) != got.get(k)]
    if diff:
        raise ValueError("missing, extra or incompatible: " + str(sorted(diff)))

for file, count in (("strings.xml", 57), ("alerts.xml", 21)):
    base = ET.parse(res / "values" / file)
    expected = catalog(base)
    assert len(expected) == count, file
    for lang in ("ar", "de", "es", "fr", "ja", "ru", "tr"):
        path = res / ("values-" + lang) / file
        try:
            compare(ET.parse(path), expected)
        except ValueError as exc:
            raise AssertionError(f"{path}: {exc}") from exc

    for mutation in ("omit", "duplicate", "empty", "wrong type", "lost percent", "bad token"):
        doc = copy.deepcopy(base.getroot())
        key = "ota_alert_progress" if file == "alerts.xml" else "STR_COMMON_PERCENT"
        node = doc.find(f"string[@name='{key}']")
        if mutation == "omit":
            doc.remove(node)
        elif mutation == "duplicate":
            doc.append(copy.deepcopy(node))
        elif mutation == "empty":
            node.text = ""
        elif mutation == "wrong type":
            node.text = node.text.replace("d", "s", 1)
        elif mutation == "lost percent":
            node.text = node.text.replace("%%", "")
        else:
            node.text += "%"
        try:
            compare(doc, expected)
        except ValueError:
            continue
        raise AssertionError(f"{file}: missed {mutation}")
assert contract("%2$d %1$s") == contract("%1$s %2$d")
assert contract("%%%d") == contract("%d%%")

print(f"PASS {package} requests and receives a non-fixed default notification grant in patch output")
PY
