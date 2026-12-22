"""Use the same application label and icon as Samsung's other app rows."""
from pathlib import Path
import xml.etree.ElementTree as ET

app = Path("../abyss/app")
android = "{http://schemas.android.com/apk/res/android}"
manifest = ET.parse(app / "AndroidManifest.xml")
application = manifest.find("application")
assert application.get(android + "label") == "@string/app_name"
assert application.get(android + "icon") == "@drawable/ic_abyss"
activity, = [a for a in manifest.iter("activity")
             if a.get(android + "name") == ".BatteryActivity"]
title = activity.get(android + "label").removeprefix("@string/")
for suffix in ("", "-ar", "-de", "-es", "-ja", "-ru", "-tr"):
    folder = app / "res" / ("values" + suffix)
    assert ET.parse(folder / "strings.xml").findtext("string[@name='app_name']") == "Abyss"
    text = ET.parse(folder / "strings_energy.xml").findtext(f"string[@name='{title}']")
    assert text and "Abyss" in text, folder
    if not suffix:
        default = text
    else:
        assert text != default, folder
