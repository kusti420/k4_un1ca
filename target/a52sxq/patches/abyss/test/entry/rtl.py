"""The app ships Arabic, so it must be mirrored: without supportsRtl Android lays every page out left to right."""
from pathlib import Path
import xml.etree.ElementTree as ET

app = Path(__file__).resolve().parents[2] / "app"
assert (app / "res/values-ar").is_dir()
rtl = ET.parse(app / "AndroidManifest.xml").find("application").get("{http://schemas.android.com/apk/res/android}supportsRtl")
assert rtl == "true", "application lacks supportsRtl: Arabic pages are not mirrored"
print("OK   right-to-left layouts are on")
