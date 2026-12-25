#!/usr/bin/env python3
"""clients.py on a small vendor tree: the shipped list passes, each planted fault is named."""
from pathlib import Path
import importlib.util
import sys
import tempfile

here = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("shim_clients", here.parent / "clients.py")
tool = importlib.util.module_from_spec(spec)
spec.loader.exec_module(tool)
RC = Path(sys.argv[1]) if len(sys.argv) > 1 else here.parent / "android.system.suspend-hidl-shim.rc"
CALL = "\0acquire_wake_lock\0"
HW = "vendor/bin/hw/"
FILES = {   # path: (64 bit, text)
    HW + "rild": (1, "libril_sem.so"), "vendor/lib64/libril_sem.so": (1, CALL),
    HW + "sensors": (1, CALL), HW + "drk": (1, "libdk.so"), "vendor/lib64/libdk.so": (1, "libsecril-client.so"),
    "vendor/lib64/libsecril-client.so": (1, CALL), "vendor/bin/emservice": (1, "libsecril-client.so"),
    "vendor/lib64/hw/com.qti.chi.override.so": (1, "libsecril-client.so"),
    "vendor/lib64/com.qti.feature2.gs.so": (1, "com.qti.chi.override.so"),
    "vendor/lib/hw/sound_trigger.primary.lahaina.so": (0, CALL),
    HW + "audio": (0, ""), HW + "camera": (1, ""), HW + "composer": (1, "libpower.so"),
    "vendor/lib/libwqe.so": (0, "libcne.so"), "vendor/lib/libcne.so": (0, CALL),
    "vendor/lib/libdsi_netctrl.so": (0, "libnetmgr.so"), "vendor/lib/libnetmgr_common.so": (0, "libnetmgr.so"),
    "vendor/lib/libnetmgr.so": (0, CALL), "vendor/bin/cass": (1, CALL), "vendor/bin/mutualex": (1, CALL),
    "vendor/bin/netmgrd": (1, CALL), "vendor/bin/ssgtzd": (1, CALL),
}
INIT = """service ril-daemon /vendor/bin/hw/rild
service vendor.ril-daemon2 /vendor/bin/hw/rild-dummy
    override
service vendor.sensors-hal-2-0-multihal /vendor/bin/hw/sensors
service drk_hal /system/vendor/bin/hw/drk
service emservice /vendor/bin/emservice
service vendor.audio-hal /vendor/bin/hw/audio
service sec-camera-provider-4-0 /vendor/bin/hw/camera
service composer /vendor/bin/hw/composer
service cass /vendor/bin/cass
"""
SECOND = "service vendor.ril-daemon2 /vendor/bin/hw/rild -c 2\n    disabled\n"


def run(files=(), init="", second="", rc=None, drop=()):
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        for name, (wide, text) in {**FILES, **dict(files)}.items():
            if name in drop:
                continue
            path = root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(b"\x7fELF" + bytes([1 + wide]) + b"\0" + text.encode() + b"\0")
        etc = root / "vendor/etc/init"
        (etc / "hw").mkdir(parents=True)
        (etc / "chip.rc").write_text(INIT + init)
        (etc / "hw/init.rc").write_text(SECOND + second)
        shim = root / "shim.rc"
        shim.write_text(RC.read_text() if rc is None else rc(RC.read_text()))
        return tool.check(root, shim)[0]


def block(name):
    return f"\non suspend-hidl-recover && property:init.svc.{name}=running\n    restart --only-if-running {name}\n"


cases = [
    ("the shipped list", {}, None),
    ("sensors not restarted", dict(rc=lambda s: s.replace(block("vendor.sensors-hal-2-0-multihal"), "")),
     "vendor.sensors-hal-2-0-multihal (/vendor/bin/hw/sensors) takes wake locks"),
    ("restart that acts on another service", dict(rc=lambda s: s.replace("running drk_hal\n", "running emservice\n")),
     "drk_hal (/vendor/bin/hw/drk) takes"),
    ("composer only links the library", dict(rc=lambda s: s + block("composer")), "composer takes no wake lock"),
    ("new client behind two libraries", dict(files={HW + "new": (1, "libdk.so")}, init="service new /vendor/bin/hw/new\n"),
     "new (/vendor/bin/hw/new) takes"),
    ("32-bit file of a 64-bit library", dict(files={HW + "other": (0, "libdk.so")}, init="service other /vendor/bin/hw/other\n"),
     None),
    ("client without a service", dict(files={"vendor/bin/tool": (1, CALL)}), "/vendor/bin/tool takes wake locks and no service"),
    ("library nobody names", dict(files={"vendor/lib64/hw/new.so": (1, CALL)}), "/vendor/lib64/hw/new.so takes wake locks and no file"),
    ("a second radio service that does start", dict(init="service radio2 /vendor/bin/hw/rild -c 2\n"), "radio2 (/vendor/bin/hw/rild) takes"),
    ("netmgrd gets a service", dict(init="service vendor.netmgrd /vendor/bin/netmgrd\n"), "the reason is wrong"),
    ("reason outlives its file", dict(drop=("vendor/bin/mutualex",)), "/vendor/bin/mutualex: a reason without"),
    ("no vendor files", dict(drop=tuple(FILES)), "vendor files are missing"),
]
failures = []
for label, change, want in cases:
    got = run(**change)
    if (got != []) if want is None else not any(want in g for g in got):
        failures.append(f"{label}: wanted {want}, got {got}")
print(f"shim clients {len(cases)-len(failures)}/{len(cases)}")
if failures:
    sys.exit("\n".join(failures))
