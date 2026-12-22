# The A528NKSS7GYI1 KOO SimConfig entry sets these three properties without
# reading factory.prop. The A528B service uses the file for both B variants.
# Keep the synchronous vendor service in its original fs action for B and
# unknown models. init reads a missing read-only selector as the empty string.
python3 - "$WORK_DIR" <<'PY' || ABORT "sim_model: unexpected SIM configuration or init layout"
from pathlib import Path
import sys

work = Path(sys.argv[1])
vendor = work / "vendor/etc/init/init.vendor.rilcommon.rc"
system = work / "system/system/etc/init/a52sxq_sim_model.rc"
text = vendor.read_text()
prefix = """on fs
    chown radio radio /mnt/vendor/efs/factory.prop
    chmod 0600 /mnt/vendor/efs/factory.prop
"""
start = "    exec_start sim_config\n"
if (text.count(prefix + start + "\non post-fs-data\n    exec_start network_config\n") != 1
        or text.count("exec_start sim_config") != 1
        or text.count("service sim_config /vendor/bin/secril_config_svc SimConfig\n") != 1):
    sys.exit("unexpected sim_config service or fs sequence")

with system.open("x") as rc:
    rc.write("""on init && property:ro.boot.em.model=SM-A528N
    setprop ro.vendor.multisim.a52s_ss 1

on fs && property:ro.vendor.multisim.a52s_ss=1
    setprop ro.multisim.simslotcount 1
    setprop ro.vendor.multisim.simslotcount 1
    setprop persist.radio.multisim.config ss

# Main init.rc loads stored properties after fs. Keep a previous dsds value
# from overriding the single-slot configuration before network_config.
on post-fs-data && property:ro.vendor.multisim.a52s_ss=1
    setprop persist.radio.multisim.config ss
""")
gate = 'on fs && property:ro.vendor.multisim.a52s_ss=""\n'
vendor.write_text(text.replace(prefix + start, prefix + "\n" + gate + start))
PY
SET_METADATA "system" "system/etc/init/a52sxq_sim_model.rc" 0 0 644 "u:object_r:system_file:s0" || ABORT "sim_model: init metadata"
