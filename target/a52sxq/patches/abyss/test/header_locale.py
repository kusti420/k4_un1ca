"""Exercise both production heading expressions with independent device and resource locales."""
import json
from pathlib import Path
import re
import subprocess
import tempfile
import sys
import xml.etree.ElementTree as ET

app = Path(__file__).resolve().parents[1] / "app"
src = app / "src/org/ichthys/abyss"
sources = "\n".join(p.read_text() for p in src.glob("*.java"))
keys = {
    "Page": set(re.findall(r"\.group\(R\.string\.(\w+)\)", sources))
            | set(re.findall(r"\.build\((?:p\.a\.)?getString\(R\.string\.(\w+)\)\)", sources)),
    "ModuleUi": set(re.findall(r"ModuleUi\.section\(\w+, getString\(R\.string\.(\w+)\)\)", sources)),
}
assert {"sec_quick", "sec_system", "adv_orphan_captures", "app_captures"} <= keys["Page"]
assert {"mod_sec_signed", "mod_sec_can_do"} <= keys["ModuleUi"]

def labels(folder):
    return {e.get("name"): e.text for path in (app / "res" / folder).glob("*.xml")
            for e in ET.parse(path).findall("string")}

english, turkish = labels("values"), labels("values-tr")
page = (src / "Page.java").read_text()
module = (src / "ModuleUi.java").read_text()
page_expr, = re.findall(r"TextView h = text\((.*?), 12, R.color.abyss_dim", page)
module_expr, = re.findall(r"text\(p, R.style.AbyssSection, (.*?), 28\)", module)
helper = re.findall(r"    static String heading\(Context c, CharSequence label\) \{.*?\n    \}", page, re.S)
checks = []
for cls, ids in keys.items():
    for key in sorted(ids):
        assert english[key] and turkish[key] and english[key] != turkish[key], key
        for config, texts in (("en-US", english), ("az-AZ", english), ("tr-TR", turkish)):
            label = texts[key]
            expected = (label.replace("i", "İ") if config == "tr-TR" else label).upper()
            checks.append(f'check("{cls}", "{config}", "{key}", {json.dumps(label)}, {json.dumps(expected)});')

with tempfile.TemporaryDirectory() as tmp:
    test = Path(tmp) / "Headers.java"
    test.write_text("""
import java.util.*;
class Headers {
    static final List<String> errors = new ArrayList<>();
    static class Context {
        Locale locale;
        Context getContext() { return this; }
        Context getResources() { return this; }
        Context getConfiguration() { return this; }
        List<Locale> getLocales() { return List.of(locale); }
    }
    static class Page {
""" + "".join(helper) + """
    }
    static void check(String cls, String config, String key, String label, String expected) {
        Context a = new Context(), p = a;
        a.locale = Locale.forLanguageTag(config);
        CharSequence title = label, s = label;
        String actual = cls.equals("Page") ? """ + page_expr + " : " + module_expr + """;
        if (!actual.equals(expected))
            errors.add(Locale.getDefault() + "/" + config + " " + cls + " " + key + " " + actual + " expected " + expected);
    }
    public static void main(String[] args) {
        for (String tag : List.of("en-US", "tr-TR", "az-AZ", "ja-JP")) {
            Locale.setDefault(Locale.forLanguageTag(tag));
""" + "\n".join(checks) + """
        }
        if (!errors.isEmpty()) throw new AssertionError(errors);
    }
}
""")
    subprocess.run(["java", str(test)], check=True)

for cls in keys:
    smali = (app / f"smali/org/ichthys/abyss/{cls}.smali").read_text()
    assert "->toUpperCase()" not in smali, cls
    if cls == "Page":
        assert "->toUpperCase(Ljava/util/Locale;)" in smali and "->getLocales()" in smali
    else:
        assert "Lorg/ichthys/abyss/Page;->heading(" in smali
print(f"Abyss headings: {len(checks) * 4} cases across Page and ModuleUi, including English fallback", file=sys.stderr)
