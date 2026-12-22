"""Check the Settings homepage after merging, or the source insertion in host tests."""
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

android = "{http://schemas.android.com/apk/res/android}"
settings = "{http://schemas.android.com/apk/res-auto}"
text = Path(sys.argv[1]).read_text()
if text.startswith("/TopLevelAdvancedFeatures/a\n"):
    text = ('<PreferenceScreen xmlns:android="http://schemas.android.com/apk/res/android" '
            'xmlns:settings="http://schemas.android.com/apk/res-auto">'
            + text.split("\n", 1)[1] + "</PreferenceScreen>")
root = ET.fromstring(text)
rows = root.findall("com.android.settings.widget.HomepagePreference")

# GoodSettingsTopLevelPreferenceParser reads controller with Gson getAsString().
# Missing becomes JsonNull and discards the entire XML list. Empty skips reflection.
for row in rows:
    if settings + "controller" not in row.attrib:
        sys.exit(f"{row.get(android + 'key')}: missing RegiStar controller attribute")

for key in ("top_level_extended", "top_level_k4_update"):
    matches = [r for r in rows if r.get(android + "key") == key]
    if len(matches) != 1:
        sys.exit(f"expected one {key}, found {len(matches)}")

update = matches[0]
intent = update.find("intent")
if (update.get(settings + "controller") != "com.samsung.android.settings.extended.OwnerOnlyPreferenceController" or intent is None
        or intent.get(android + "targetPackage") != "com.android.systemupdater"
        or intent.get(android + "targetClass") != "com.android.systemupdater.MainActivity"):
    sys.exit("Software update must remain an intent-only homepage row")
