"""Repack with valid CRCs but inconsistent selector or rollback images."""
import hashlib
import io
from pathlib import Path
import sys
import tempfile
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parents[5] / "scripts/internal"))
from verify_ota_zip import verify


def digest(data):
    return hashlib.sha256(data).hexdigest()


def fixture(path, mode):
    images = {name + ".img": name.encode() for name in ("boot", "vendor_boot", "dtbo")}
    nested = io.BytesIO()
    with zipfile.ZipFile(nested, "w") as archive:
        for name, data in images.items():
            archive.writestr(name, b"wrong" if mode == "rollback" and name == "boot.img" else data)
    package = nested.getvalue()
    config = ["[5.4]", "default=1", "enabled=1", "package=kernel-5.4.zip",
              f"size={len(package)}", f"sha256={digest(package)}"]
    for name, data in images.items():
        config.append(f"{name[:-4]}_sha256={digest(data)}")
    if mode == "renamed":
        config[3] = "package=missing.zip"
    if mode in ("missing-restore", "missing-rootfree", "paired"):
        config.extend(["[5.4-rootfree]", "default=0", "enabled=1",
                       "package=kernel-5.4-rootfree.zip", *config[4:]])
    if mode == "duplicate":
        config.append("boot_sha256=" + digest(images["boot.img"]))
    if mode == "stale":
        package += b"stale"
    if mode in images:
        images[mode] += b"wrong"
    writes = [f'package_extract_file("{name}", "/dev/block/bootdevice/by-name/{name[:-4]}") || abort("failed");'
              for name in images]
    fallback = writes.copy()
    if mode == "wrong-device":
        fallback[0] = fallback[0].replace('/boot"', '/dtbo"')
    if mode == "unchecked":
        writes[0] = writes[0].split(" ||")[0] + ";"
    if mode == "incomplete":
        fallback.pop()
    if mode == "duplicate-write":
        fallback[1] = fallback[0]
    with zipfile.ZipFile(path, "w") as archive:
        for name in ("google/android/updater-script", "google/android/update-binary", "android/metadata"):
            data = "\n".join(writes + fallback) if name.endswith("updater-script") else "fixture"
            archive.writestr("META-INF/com/" + name, data)
        if mode != "orphan":
            archive.writestr("kernels/kernels.conf", "\n".join(config))
        if mode not in ("legacy", "missing-restore"):
            archive.writestr("kernels/kernel-5.4.zip", package)
        if mode in ("missing-restore", "paired"):
            archive.writestr("kernels/kernel-5.4-rootfree.zip", package)
        for name, data in images.items():
            archive.writestr(name, data)


with tempfile.TemporaryDirectory() as tmp:
    path = Path(tmp) / "ota.zip"
    failures = []
    for mode in ("valid", "legacy", "paired", "orphan", "renamed", "missing-restore", "missing-rootfree",
                 "wrong-device", "unchecked", "incomplete", "duplicate-write",
                 "boot.img", "vendor_boot.img", "dtbo.img", "rollback", "duplicate", "stale"):
        fixture(path, mode)
        try:
            verify(path)
            accepted = True
        except ValueError as exc:
            print(mode, exc)
            accepted = False
        print(mode, "accepted", accepted)
        if accepted != (mode in ("valid", "legacy", "paired")):
            failures.append(mode)
    assert not failures, failures
