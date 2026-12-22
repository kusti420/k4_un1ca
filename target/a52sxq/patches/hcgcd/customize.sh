# The donor supplies this helper. The A52s vendor image does not.
python3 - "$WORK_DIR" <<'PY' || ABORT "hcgcd: unexpected hcgcd vendor layout or init commands"
from pathlib import Path
import sys

work = Path(sys.argv[1])
helper = work / "vendor/bin/hcgcd"
if not (work / "vendor/bin").is_dir():
    sys.exit("missing vendor/bin")
if helper.exists() or helper.is_symlink():
    sys.exit(0)

rc = work / "system/system/etc/init/hw/init.rc"
text = rc.read_bytes()
trigger = b"on property:sys.boot_completed=1\n"
start = b"    start hcgcd\n"
service = b"""# HCGC Daemon
service hcgcd /vendor/bin/hcgcd
    user root
    group root
    class main
    oneshot
    disabled

"""
if text.count(trigger + start) != 1 or text.count(service) != 1:
    sys.exit("HCGC trigger or service changed")
updated = text.replace(trigger + start, trigger).replace(service, b"")
if b"hcgcd" in updated:
    sys.exit("additional HCGC reference")
rc.write_bytes(updated)
PY
