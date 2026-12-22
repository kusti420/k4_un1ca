"""Host contract for localized package refusals and their diagnostic arguments."""
from pathlib import Path
import re
import xml.etree.ElementTree as ET

app = Path(__file__).resolve().parents[1] / "app"
package = "org/ichthys/abyss"
src = app / "src" / package
reader = (src / "ModulePackage.java").read_text()
sheet = (src / "ModuleInstallActivity.java").read_text()
assert "refusal = e.getMessage();" not in sheet, "Install sheet shows raw English refusal"
refused = reader.split("class Refused extends Exception {")[1].split("final String template;")[0]
reasons = dict(re.findall(r'static final String (\w+) =\s*"(.+)";', refused))
assert len(reasons) == 14
assert set(re.findall(r"new Refused\(Refused\.(\w+)", reader)) == reasons.keys()
smali = app / "smali" / package
table = (smali / "R$string.smali").read_text()
activity = (smali / "ModuleInstallActivity.smali").read_text()
for lang in ("", "-ar", "-de", "-es", "-fr", "-ja", "-ru", "-tr"):
    path = app / "res" / ("values" + lang) / "strings_refusal.xml"
    nodes = ET.parse(path).findall("string")
    strings = {n.attrib["name"]: n.text for n in nodes}
    assert len(strings) == len(nodes) == len(reasons)
    for reason, template in reasons.items():
        key = "zzzzz_refusal_" + reason.lower()
        value = strings[key]
        assert value.strip() and value.count("%1$s") == template.count("%1$s"), (lang, key)
        assert "%" not in value.replace("%1$s", ""), (lang, key)
        if not lang:
            assert value == template, key
        for token in ("SIGNATURE", "#abyss-tree v1", "4 MiB", "1 MiB"):
            assert (token in template) == (token in value), (lang, key, token)
        case = rf"case ModulePackage\.Refused\.{reason}:\s+return getString\(R\.string\.{key}, e\.args\);"
        assert re.search(case, sheet), key
        ids = re.findall(r"\.field public static final " + key + r":I = (0x[0-9a-f]+)", table)
        assert len(ids) == 1 and ids[0] in activity, key
print("14 package refusal reasons in seven sets and compiled resource IDs checked")
