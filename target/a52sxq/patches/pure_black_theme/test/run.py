"""Exercise the production overlay generator and Settings installer on a small decoded fixture."""
import os
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET
import zipfile

MODULE = Path(__file__).resolve().parents[1]
PACKAGE = "com.android.theme.surface.pureblack"
LABEL = "a52sxq_pure_black_overlay_label"
CONTROLLER = "com.samsung.android.settings.display.controller.PureBlackPreferenceController"
ANDROID = "{http://schemas.android.com/apk/res/android}"
SETTINGS = "{http://schemas.android.com/apk/res-auto}"
# The highest container is the text-selection popup. It must remain distinct from the page.
COLORS = {
    "system_background_dark", "system_surface_dark", "system_surface_dim_dark",
    "system_surface_bright_dark", "system_surface_variant_dark",
    "system_surface_container_lowest_dark", "system_surface_container_low_dark",
    "system_surface_container_dark", "system_surface_container_high_dark",
    "background_material_dark", "background_floating_material_dark",
} | {f"system_neutral{group}_{tone}_dark" for group in (1, 2) for tone in (700, 800, 900, 1000)}
TITLES = {
    "": "Pure black dark mode",
    "-ar": "الأسود الخالص في الوضع الداكن",
    "-de": "Tiefschwarz im Dunkelmodus",
    "-es": "Negro puro en modo oscuro",
    "-ja": "ダークモードの背景を漆黒にする",
    "-ru": "Чёрный фон в тёмном режиме",
    "-tr": "Tam siyah karanlık mod",
}

# Only the outer ROM pipeline is stubbed. Both embedded Python blocks, the preload
# allowlist update and all resource name checks run directly from customize.sh.
HARNESS = r"""
set -eu
MODPATH=$1
WORK_DIR=$PWD/work
APKTOOL_DIR=$PWD/decoded
ABORT() { echo "$*" >&2; exit 1; }
DECODE_APK() { test "$*" = "system system/priv-app/SecSettings/SecSettings.apk"; }
LOG() { :; }
SET_METADATA() { echo "$*" >> metadata; }
EVAL() { eval "$1"; }
GET_PROP() {
    case "$2" in
        ro.build.version.incremental) echo test-framework ;;
        ro.build.version.sdk) echo 37 ;;
        ro.build.version.release) echo 17 ;;
        *) exit 1 ;;
    esac
}
source "$MODPATH/customize.sh"
"""


def write(path, text):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def framework(path, names, extra=b""):
    # Simulate the short UTF-8 keys searched by customize.sh, not a linkable APK.
    pool = b"".join(bytes([len(c), len(c)]) + c.encode() + b"\0" for c in sorted(names))
    with zipfile.ZipFile(path, "w") as archive:
        archive.writestr("resources.arsc", pool + extra)


def settings_fixture(root):
    base = root / "smali/com/android"
    write(base / "settings/display/HdrBrightnessPreferenceController.smali", """.class public Lcom/android/settings/display/HdrBrightnessPreferenceController;
.super Lcom/android/settings/core/TogglePreferenceController;
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
.method public getAvailabilityStatus()I
.method public isChecked()Z
.method public setChecked(Z)Z
""")
    write(base / "settings/core/TogglePreferenceController.smali", ".class public Lcom/android/settings/core/TogglePreferenceController;\n")
    write(base / "settingslib/core/AbstractPreferenceController.smali", ".field protected final mContext:Landroid/content/Context;\n")
    for dex in (2, 10):
        (root / f"smali_classes{dex}").mkdir()
    write(root / "res/values/strings.xml", '<resources><string name="existing">Keep</string></resources>\n')
    write(root / "res/xml/sec_display_settings.xml", """<PreferenceScreen xmlns:android="http://schemas.android.com/apk/res/android" xmlns:settings="http://schemas.android.com/apk/res-auto">
    <SecSwitchPreference android:key="dark_mode" />
    <Preference android:key="dark_mode_settings" />
    <Preference android:key="inset" />
</PreferenceScreen>
""")


def install(root, error=None):
    run = subprocess.run(["bash", "-c", HARNESS, "test", str(MODULE)], cwd=root,
                         env={"PATH": os.environ["PATH"], "LC_ALL": "C.UTF-8"},
                         text=True, capture_output=True, timeout=15)
    if error is None:
        if run.returncode:
            raise AssertionError(run.stdout + run.stderr)
    elif not run.returncode or error not in run.stderr:
        raise AssertionError(f"expected rejection containing {error!r}, got {run.returncode}: {run.stderr}")


def snapshot(root):
    return {f.relative_to(root): f.read_bytes() for f in root.rglob("*") if f.is_file() and f.name != "metadata"}


def exercise(root):
    checks = 0

    def check(ok, reason):
        nonlocal checks
        if not ok:
            raise AssertionError(reason)
        checks += 1

    system = root / "work/system/system"
    apk = system / "framework/framework-res.apk"
    apk.parent.mkdir(parents=True)
    names = COLORS | {"system_surface_container_highest_dark", "system_surface_light"}
    framework(apk, names)
    preload = system / "etc/sysconfig/allowed-system-preload-apps.xml"
    write(preload, '<config>\n    <allowed-system-preload package="existing"/>\n</config>\n')
    settings = root / "decoded/system/priv-app/SecSettings/SecSettings.apk"
    settings_fixture(settings)
    overlay = root / "decoded/product/overlay/PureBlackSurface/PureBlackSurface.apk"
    install(root)
    check((root / "metadata").read_text().splitlines() == [
        "product overlay/PureBlackSurface 0 0 755 u:object_r:system_file:s0",
        "product overlay/PureBlackSurface/PureBlackSurface.apk 0 0 644 u:object_r:system_file:s0",
    ], "overlay install metadata")
    manifest = ET.parse(overlay / "AndroidManifest.xml").getroot()
    check(manifest.get("package") == PACKAGE, "overlay package changed")
    check([e.attrib for e in manifest.findall("overlay")] == [{ANDROID + "targetPackage": "android"}],
          "expected mutable framework overlay")
    check([e.attrib for e in manifest.findall("application")] == [{
        ANDROID + "hasCode": "false", ANDROID + "label": "@string/" + LABEL}],
        "overlay must use a localized, package-specific label")
    res = overlay / "res"
    files = {"values/colors.xml"} | {f"values{x}/strings.xml" for x in TITLES}
    check({f.relative_to(res).as_posix() for f in res.rglob("*") if f.is_file()} == files, "resource inventory")
    for locale, title in TITLES.items():
        doc = ET.parse(res / f"values{locale}/strings.xml").getroot()
        check([(e.tag, e.get("name"), e.text) for e in doc] == [("string", LABEL, title)], f"label {locale}")
    colors = ET.parse(res / "values/colors.xml").getroot()
    check(len(colors) == len(COLORS) and {e.get("name") for e in colors} == COLORS,
          "dark surface inventory must preserve light mode and popup contrast")
    for e in colors:
        check(e.tag == "color" and e.text == "#ff000000", f"wrong colour {e.get('name')}")
    check([e.get("package") for e in ET.parse(preload).findall("allowed-system-preload")] == ["existing", PACKAGE],
          "overlay missing from system preload allowlist")
    rows = ET.parse(settings / "res/xml/sec_display_settings.xml").getroot()
    check([row.get(ANDROID + "key") for row in rows] == ["dark_mode", "dark_mode_settings", "sec_ext_pure_black", "inset"],
          "wrong Display row order")
    check(rows[2].tag == "SecSwitchPreference" and rows[2].get(SETTINGS + "controller") == CONTROLLER, "toggle binding")
    strings = ET.parse(settings / "res/values/strings.xml").getroot()
    check(strings.find("string[@name='existing']").text == "Keep", "lost unrelated Settings resource")
    for field in ("title", "summary"):
        key = "sec_ext_pure_black_" + field
        matches = strings.findall(f"string[@name='{key}']")
        check(rows[2].get(ANDROID + field) == "@string/" + key and len(matches) == 1 and matches[0].text, field)
    dest = settings / "smali_classes10" / (CONTROLLER.replace(".", "/") + ".smali")
    check(list(settings.rglob("PureBlackPreferenceController.smali")) == [dest], "controller placement")
    check(dest.read_bytes() == (MODULE / dest.name).read_bytes() and dest.read_text().count('"' + PACKAGE + '"') == 2,
          "controller and overlay package disagree")
    before = snapshot(root)
    install(root)
    check(snapshot(root) == before, "second install changed generated files")
    for encoding in ("utf-8", "utf-16le"):
        framework(apk, names, LABEL.encode(encoding))
        install(root, "overlay label collides with a target resource")
        checks += 1
    framework(apk, names - {"system_surface_dark"})
    install(root, "android:color/system_surface_dark no longer exists")
    checks += 1
    framework(apk, names)
    for folder in ("values", "values-ar", "values-fr"):
        stray = res / folder / "extra.xml"
        write(stray, "<resources/>")
        install(root, "unexpected files in the overlay sources")
        stray.unlink()
        checks += 1
    return checks


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as directory:
        count = exercise(Path(directory))
    print(f"Pure black overlay: {count} checks passed")
