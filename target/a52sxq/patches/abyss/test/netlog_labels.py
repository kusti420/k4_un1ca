"""Host contract for the visible network log opt-in, status, notification and tile."""
from pathlib import Path
import re
import xml.etree.ElementTree as ET

app = Path(__file__).resolve().parents[1] / "app"
package = "org/ichthys/abyss"
manifest = ET.parse(app / "AndroidManifest.xml")
ns = "{http://schemas.android.com/apk/res/android}"
assert manifest.getroot().get(ns + "sharedUserId") == "android.uid.system"
assert "android.permission.READ_LOGS" not in {p.get(ns + "name") for p in manifest.findall("uses-permission")}, "redundant privileged request on system UID"
for cls, key in (("MarkTile", "mark"), ("NetLogActivity", "title")):
    component, = [c for c in manifest.find("application") if c.get(ns + "name") == "." + cls]
    assert component.get(ns + "label") == "@string/zzz_net_" + key, cls + " label must follow the app language"

classes = ("NetLogActivity", "NetLogService", "MarkTile")
source = "\n".join((app / "src" / package / (cls + ".java")).read_text() for cls in classes)
later = {"zzzzzz_net_mark_failed", "zzzzzzzz_net_unmasked"}  # names that sort last keep the older ids
assert all("R.string." + name in source for name in later)
used = set(re.findall(r"R\.string\.zzz_net_(\w+)", source)) | {"mark", "title"} | later
formats = {"about": ["%1$s"], "status": ["%1$s", "%2$s", "%3$d", "%4$d", "%5$d"],
           "chooser": ["%1$s"], "failed": ["%1$s"], "zzzzzzzz_net_unmasked": ["%1$s"]}
for lang in ("", "-ar", "-de", "-es", "-fr", "-ja", "-ru", "-tr"):
    path = app / "res" / ("values" + lang) / "strings_net.xml"
    nodes = ET.parse(path).findall("string")
    strings = {n.attrib["name"].removeprefix("zzz_net_"): n.text for n in nodes}
    assert used == strings.keys() and len(nodes) == len(used), (path, used ^ strings.keys())
    for key, value in strings.items():
        assert value.strip() and sorted(re.findall(r"%[0-9]+[$][ds]", value)) == formats.get(key, []), (lang, key)
    about = strings["about"]
    for token in ("Wi-Fi", "IMEI", "SIM", "MAC", "IP", "ROM", "100", "3"):
        assert token in about, (lang, "missing opt-in detail", token)
    paragraphs = about.split(r"\n\n")
    assert len(paragraphs) == 4 and "%1$s" in paragraphs[2], lang
    assert all(value in paragraphs[3] for value in ("IMEI", "SIM", "Wi-Fi", "MAC", "IP", "ROM")), lang

# Constants in the shipped classes must match the generated resource table.
ids = (app / "smali" / package / "R$string.smali").read_text()
smali = "\n".join((app / "smali" / package / (cls + ".smali")).read_text() for cls in classes)
for key in used:
    name = key if key in later else "zzz_net_" + key
    matches = re.findall(r"\.field public static final " + name + r":I = (0x[0-9a-f]+)", ids)
    assert len(matches) == 1 and matches[0] in smali, (key, matches)
print("Network log labels and opt-in checked in eight resource sets")
