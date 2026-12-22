# EpdgService queries the MAPCON database by exact IMS operator name.
python3 - "$WORK_DIR/system/system/etc/mapconprovider.xml" <<'PY' || ABORT "mapcon_operator: unexpected carrier table"
from pathlib import Path
import sys
import xml.etree.ElementTree as ET

path = Path(sys.argv[1])
raw = path.read_bytes()
old = b'<operator mnoname="Almadar_LY ">'
new = b'<operator mnoname="Almadar_LY">'
if raw.count(old) != 1:
    raise SystemExit("Expected one padded Almadar operator")
updated = raw.replace(old, new)
names = [node.attrib["mnoname"] for node in ET.fromstring(updated).findall("./mapcon/operator")]
if names.count("Almadar_LY") != 1 or any(not n or n.strip() != n for n in names):
    raise SystemExit("Ambiguous Almadar or untrimmed MAPCON operator")
path.write_bytes(updated)
PY
