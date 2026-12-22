#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT
javac -d "$d" app/src/org/ichthys/abyss/{ModJson,BatterySession,BatteryPeriod}.java test/entry/{BatterySessionTest,BatteryPeriodTest}.java
java -ea -cp "$d" org.ichthys.abyss.BatterySessionTest
java -ea -cp "$d" org.ichthys.abyss.BatteryPeriodTest
for c in BatteryActivity BatterySession BatteryPeriod BatteryProvider; do
    test -s "app/smali/org/ichthys/abyss/$c.smali"
done
grep -Fq 'android:name=".BatteryActivity"' app/AndroidManifest.xml
activity=app/smali/org/ichthys/abyss/BatteryActivity.smali
grep -Fq 'Enter;->state()Ljava/lang/String;' "$activity"
python3 - <<'PYTEST'
from pathlib import Path
import re
import xml.etree.ElementTree as ET

base = Path("app")
pkg = base / "smali/org/ichthys/abyss"
activity = (pkg / "BatteryActivity.smali").read_text()
ids = dict(re.findall(r"^\.field public static final (\w+):I = (0x[0-9a-f]+)$",
                      (pkg / "R$string.smali").read_text(), re.M))
code = (base / "src/org/ichthys/abyss/BatteryActivity.java").read_text()
keys = { "zzzz_energy_" + k for k in """
loading title partial skipped empty choose interrupted estimated measured charging no_discharge share
screen cpu mobile other radio_note no_split audio standby times unavailable
""".split() } | {"zzzzzz_energy_period", "zzzzzz_energy_zmixed", "zzzzzz_energy_zpartial", "zzzzzz_energy_zdesign", "zzzzzz_energy_zlimit", "zzzzzz_energy_prorated"}
def check(ok, msg):
    if not ok:
        raise SystemExit("Abyss battery: " + msg)
for name in sorted(keys | {"navigate_up"}):
    check("R.string." + name in code and name in ids, "missing binding " + name)
    check(re.search(r"^\s*const \w+, " + ids[name] + "$", activity, re.M),
          "compiled activity lost " + name)
for directory in ("values", "values-ar", "values-de", "values-es", "values-fr", "values-ja", "values-ru", "values-tr"):
    resource = base / "res" / directory / "strings_energy.xml"
    rows = ET.parse(resource).getroot()
    texts = {s.attrib["name"]: s.text or "" for s in rows}
    check(set(texts) == keys and len(rows) == len(keys), f"{resource} key mismatch {set(texts) ^ keys}")
    for name, value in texts.items():
        check(value.strip() and value.count("%") == (1 if name.endswith("_charging") else 0),
              f"{resource} bad text or format {name}")
    check("%1$s" in texts["zzzz_energy_charging"], f"{resource} missing charging time")
    if directory == "values":
        check("Interrupted session" in texts["zzzz_energy_interrupted"], "interrupted warning")
        check("Charging intervals are excluded from mAh only" in texts["zzzz_energy_charging"], "charging warning")
PYTEST
grep -Fq 'energy_live.json' app/smali/org/ichthys/abyss/BatterySession.smali
