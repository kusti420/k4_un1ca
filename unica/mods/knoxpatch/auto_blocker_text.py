#!/usr/bin/env python3
"""Auto Blocker's page tells the truth about download mode, without touching the signed app: a static resource overlay.

Android takes an overlay's text only when no text of the app fits the phone's language better, so the overlay carries
every language and region the app has (9.3.248 had seven: "en-US" in the app beat our plain English).

Usage: auto_blocker_text.py RAMPART_APK OVERLAY_SOURCE_DIR INCREMENTAL SDK RELEASE APKTOOL_JAR
"""
import os
import re
import subprocess
import sys
import tempfile
import zipfile

PACKAGE = "com.samsung.android.rampart"
TITLE = "feature_instruction_block_download_mode_title"
SUMMARIES = ["feature_instruction_block_download_mode_phone_summary",
             "feature_instruction_block_download_mode_tablet_summary"]
# The app's other languages show the English text, its regional ones (es-rUS) the text of their language.
TEXTS = {
    "": ("Doesn't block download mode",
         "This ROM keeps download mode open even while Auto Blocker is on, so that you can always repair your device from a computer."),
    "-ar": ("لا يحظر وضع التنزيل",
            "يُبقي هذا النظام وضع التنزيل مفتوحًا حتى أثناء تشغيل الحظر التلقائي، حتى تتمكن دائمًا من إصلاح جهازك من خلال الكمبيوتر."),
    "-de": ("Blockiert den Download-Modus nicht",
            "Dieses ROM lässt den Download-Modus auch bei eingeschaltetem Auto Blocker offen, damit Sie Ihr Gerät immer vom Computer aus reparieren können."),
    "-es": ("No bloquea el modo de descarga",
            "Esta ROM mantiene abierto el modo de descarga aunque Auto Blocker esté activado, para que siempre pueda reparar el dispositivo desde un ordenador."),
    "-ja": ("ダウンロードモードはブロックしません",
            "このROMでは、自動ブロックがONでもダウンロードモードは開いたままです。いつでもパソコンから端末を修復できます。"),
    "-ru": ("Не блокирует режим загрузки",
            "В этой прошивке режим загрузки остаётся открытым, даже когда автоблокировка включена, чтобы устройство всегда можно было восстановить с компьютера."),
    "-tr": ("İndirme modunu engellemez",
            "Bu ROM, Otomatik Engelleyici açıkken bile indirme modunu açık tutar; böylece cihazınızı her zaman bilgisayardan onarabilirsiniz."),
}


def languages(apk, apktool):
    """The resource folder suffixes in which the app has these texts: "" (default), "-de", "-en-rUS", "-b+sr+Latn", ..."""
    with tempfile.TemporaryDirectory() as tmp:
        aapt2 = os.path.join(tmp, "aapt2")
        with open(aapt2, "wb") as out:
            out.write(zipfile.ZipFile(apktool).read("prebuilt/linux/aapt2"))
        os.chmod(aapt2, 0o700)
        dump = subprocess.run([aapt2, "dump", "resources", apk], stdout=subprocess.PIPE, check=True).stdout.decode()
    found, name = {}, None
    for line in dump.splitlines():
        if line.startswith("    resource "):
            name = line.split()[2].partition("/")[2]
            name = name if name in [TITLE] + SUMMARIES else None
        elif name:
            config = re.match(r" +\(([A-Za-z0-9+-]*)\) \"", line)
            if config:
                found.setdefault(name, set()).add("-" + config[1] if config[1] else "")
            elif re.match(r" +\(", line):
                sys.exit("auto_blocker_text: unexpected entry of %s: %s" % (name, line[:80]))
    if len(found) != 3 or any("" not in suffixes for suffixes in found.values()):
        sys.exit("auto_blocker_text: the app's texts were not read: %s" % sorted(found))
    return set.union(*found.values())


def text(suffix):
    language = re.match(r"-(?:b\+)?([a-z]*)|", suffix)[1]
    return TEXTS.get("-" + language if language else "", TEXTS[""])


def files(apk, tag, sdk, release, suffixes):
    assert tag and sdk.isdigit() and release, (tag, sdk, release)
    out = {
        "apktool.yml": """\
version: v3.0.3-8-c0886b27-SNAPSHOT
apkFileName: %s
usesFramework:
  ids:
  - 1
  tag: %s
sdkInfo:
  minSdkVersion: %s
  targetSdkVersion: %s
versionInfo:
  versionCode: 1
  versionName: 1.0
resourcesInfo:
  packageId: 127
  compactEntries: false
  keepRawValues: false
doNotCompress:
- arsc
""" % (apk, tag, sdk, sdk),
        "AndroidManifest.xml": """\
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" android:compileSdkVersion="%s" android:compileSdkVersionCodename="%s" package="%s.downloadmodetext" platformBuildVersionCode="%s" platformBuildVersionName="%s">
    <application android:hasCode="false"/>
    <overlay android:isStatic="true" android:priority="1" android:targetPackage="%s"/>
</manifest>
""" % (sdk, release, PACKAGE, sdk, release, PACKAGE)}
    for suffix in sorted(suffixes | set(TEXTS)):
        title, summary = text(suffix)
        rows = [(TITLE, title)] + [(name, summary) for name in SUMMARIES]
        out["res/values%s/strings.xml" % suffix] = '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n' + "".join(
            '    <string name="%s">"%s"</string>\n' % row for row in rows) + "</resources>\n"
    return out


def main(target, out, tag, sdk, release, apktool):
    # The overlay entries match by name: a renamed string would silently keep the wrong promise on the page.
    arsc = zipfile.ZipFile(target).read("resources.arsc")
    for name in [TITLE] + SUMMARIES:
        b = name.encode()
        if bytes([len(b), len(b)]) + b + b"\0" not in arsc:
            sys.exit("auto_blocker_text: %s is not in %s any more" % (name, os.path.basename(target)))
    for rel, content in files(os.path.basename(out), tag, sdk, release, languages(target, apktool)).items():
        path = os.path.join(out, rel)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        open(path, "w").write(content)
    # scripts/apktool.sh copies original/META-INF into the build; a new package has none
    os.makedirs(os.path.join(out, "original", "META-INF"), exist_ok=True)


if __name__ == "__main__":
    main(*sys.argv[1:])
