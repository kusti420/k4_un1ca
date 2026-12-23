"""Replay the SetupWizard overlay without a staged product or a device."""
from pathlib import Path
import re
import subprocess
import tempfile
import xml.etree.ElementTree as ET

MODULE = Path(__file__).resolve().parents[1]
APK = Path("SecSetupWizard_Global.apk")
KEY = "disclaimer_sec_ext_description"
QUALIFIERS = """ar az-rAZ b+sr+Latn be-rBY bg bs de el es-rES es-rUS fa fr hi hu
id in it ja pl pt-rBR ro ru sq-rAL sr sr-v34 tr uk uz-rUZ vi zh-rCN zh-rTW
ca cs da fi hr ko nb nl pt-rPT sk sv""".split()

# Each digit is one run of Android newline escapes. Existing translations
# sometimes group sentences differently from the English and Japanese versions.
BREAKS = {
    "bg": "121212", "de": "11211212", "fa": "2222222", "hu": "211212",
    "id": "222", "in": "222", "ru": "211212", "sr-v34": "1212", "tr": "1222",
    "uk": "12212", "uz-rUZ": "121122", "vi": "2122", "zh-rCN": "121212",
    "zh-rTW": "222222",
}


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read(path):
    entries = ET.parse(path).findall(f"string[@name='{KEY}']")
    require(len(entries) == 1 and not len(entries[0]), f"{path}: expected one plain disclaimer")
    return entries[0].text or ""


def validate(locale, text, default):
    require(text.strip() and (not locale or text != default), f"{locale}: blank or English fallback")
    require(not re.search(r'[%$\x60\n]|\\(?!n|")', text), f"{locale}: unexpected substitution or escape")
    breaks = "".join(str(run.count("n")) for run in re.findall(r"(?:\\n)+", text))
    require(breaks == BREAKS.get(locale, "1211212"), f"{locale}: paragraph breaks")
    brands = ["K4_UN1CA"] * (1 if locale in ("bs", "it") else 2)
    brands.append("K4_UN1CA" if locale in ("el", "hu", "pt-rBR") else "UN1CA")
    require(re.findall("K4_UN1CA|UN1CA", text) == brands, f"{locale}: project names")
    integrity = {"ro": "Integritatea Google Play", "uk": "цілісності відтворення",
                 "zh-rTW": "Play 完整性驗證"}.get(locale, "Play Integrity")
    anchors = [integrity, "Github" if locale == "de" else "GitHub", "Telegram"]
    for token in anchors:
        require(text.count(token) == 1, f"{locale}: missing or duplicate {token}")
    # Keep the new warning's principal disclosures in the same sections as the default.
    if locale in ("", "ja"):
        phrases = (("without any guarantee", "data loss", "not liable"),
                   ("Play Integrity", "cannot be fixed"), ("free", "money back"), ("GitHub", "Telegram"))
        if locale == "ja":
            phrases = (("一切保証しません", "データの消失", "責任を負いません"),
                       ("Play Integrity", "修正することはできません"), ("無料", "返金"), ("GitHub", "Telegram"))
        for section, words in zip(text.split(r"\n\n"), phrases, strict=True):
            require(all(word in section for word in words), f"{locale}: missing disclosure {words}")


def replay(root, files):
    script = (MODULE / "customize.sh").read_text()
    start = "while IFS= read -r f; do"
    end = 'done < <(find "$MODPATH/SecSetupWizard_Global.apk" -type f)'
    require(script.count(end) == 1, "overlay loop changed")
    finish = script.index(end) + len(end)
    loop = script[script.rindex(start, 0, finish):finish]
    require(f'_SETUPWIZARD_PUBLIC_ID "string" "{KEY}"' in script, "wrong activity text resource")
    dest = root / "system/priv-app" / APK.stem / APK
    # First insert into missing files. Then replace stale values without
    # disturbing unrelated stock entries or accumulating duplicate rows.
    for replace in (False, True):
        if replace:
            for path in files:
                (dest / path).write_text(
                    '<resources>\n    <string name="stock">Keep</string>\n'
                    f'    <string name="{KEY}">Old</string>\n</resources>\n')
        subprocess.run(["bash", "-ec", 'MODPATH="$1"; APKTOOL_DIR="$2"; '
                        'LOG() { :; }; EVAL() { eval "$1"; };\n' + loop,
                        "_", MODULE, root], check=True, timeout=30)
        for path, text in files.items():
            require(read(dest / path) == text, f"{path}: overlay changed text")
            if replace:
                stock = ET.parse(dest / path).findtext("string[@name='stock']")
                require(stock == "Keep", f"{path}: damaged stock entry")


def main():
    res = MODULE / APK / "res"
    expected = {"values"} | {"values-" + loc for loc in QUALIFIERS}
    actual = {p.parent.name for p in res.glob("values*/strings.xml")}
    require(actual == expected, f"changed disclaimer coverage: {sorted(expected ^ actual)}")
    files = {}
    default = read(res / "values/strings.xml")
    for folder in sorted(expected):
        path = Path("res") / folder / "strings.xml"
        text = read(MODULE / APK / path)
        validate(folder.partition("-")[2], text, default)
        files[path] = text
    with tempfile.TemporaryDirectory() as tmp:
        replay(Path(tmp), files)
    print(f"SetupWizard disclaimer passed: default + {len(QUALIFIERS)} translations, overlay replay and substitutions")


if __name__ == "__main__":
    main()
