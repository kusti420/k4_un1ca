"""A module's permissions and refused settings are worded in the phone's language."""
from pathlib import Path
import re
import xml.etree.ElementTree as ET

app = Path(__file__).resolve().parents[1] / "app"
src = app / "src/org/ichthys/abyss"
spec = (src / "ModuleSpec.java").read_text()
ui = (src / "ModuleUi.java").read_text()
body = spec.split("String check(Object v")[-1].split("Object parse(String text)")[0]
assert not re.search(r"return label \+|label \+ \"", body), "a refused setting has fixed English text"
assert not re.search(r"new Permission\(\s*(\"|isLan)", spec), "a permission has fixed English text"
used = set(re.findall(r"words\.say\((?:isLan\(o\) \? )?([A-Z_]+)", spec)) | {"NET"}
assert len(used) == 21, sorted(used)


def table(lang):
    path = app / ("res/values" + lang) / "strings_reasons.xml"
    return {n.get("name"): n.text.replace("\\", "") for n in ET.parse(path).getroot()}


default = table("")
assert len(default) == len(used)
for const in used:
    key = re.search(rf"case ModuleSpec\.{const}:\s+return c\.getString\(R\.string\.(\w+), args\);", ui)
    assert key, ("not worded", const)
    english = re.search(rf'static final String {const} = "(.+)";', spec)[1].replace("\\", "")
    assert default[key[1]] == english, (const, "default differs from the template")
for lang in ("-ar", "-de", "-es", "-fr", "-ja", "-ru", "-tr"):
    own = table(lang)
    assert own.keys() == default.keys(), lang
    for key, value in own.items():
        assert value != default[key], (lang, "English", key)
        assert sorted(re.findall(r"%\d\$s", value)) == sorted(re.findall(r"%\d\$s", default[key])), (lang, key)
for name in ("ModuleInstallActivity", "ModuleSettingsActivity"):
    assert "permissions(vals, ModuleUi.words(this))" in (src / (name + ".java")).read_text(), name
print("Module permissions and setting reasons are translated")
