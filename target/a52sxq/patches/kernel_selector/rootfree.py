"""Derive the private root-free package from this ROM build's finished signed default package."""
import argparse
import hashlib
from pathlib import Path
import re
import shutil
import struct
import subprocess
import tempfile
import zipfile
import zlib

CONTROL = "626e3220b656bc464a98dc49f70f83874516f100f0a73af0cf87866bda9bfb62"
DONOR = "e68c3020f78535bde615adcbb1f0c59b9651f86e6da0093e184c399b03a65a89"
MARKER = b"androidboot.a52sxq.rootfree=1"
PARTS = ("boot", "vendor_boot", "dtbo")


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def avb(*args):
    return subprocess.check_output(["avbtool", *args], text=True)


def original(path, key):
    avb("verify_image", "--image", path, "--key", key)
    data = path.read_bytes()
    require(data[-64:-60] == b"AVBf", f"missing AVB footer: {path.name}")
    size = struct.unpack_from(">Q", data, len(data) - 52)[0]
    info = avb("info_image", "--image", path)
    for field, value in (("Algorithm", "SHA256_RSA4096"), ("Rollback Index", "0"),
                         ("Rollback Index Location", "0"), ("Partition Name", path.stem),
                         ("Hash Algorithm", "sha256")):
        require(re.search(rf"^\s*{field}:\s*{value}$", info, re.M), f"unexpected AVB {field}")
    require(re.findall(r"^\s*Flags:\s*(\d+)$", info, re.M) == ["0", "0"], "unexpected AVB flags")
    require(info.count("Hash descriptor:") == 1 and info.count("descriptor:") == 1, "unexpected AVB descriptors")
    salt = re.findall(r"^\s*Salt:\s*([0-9a-f]+)$", info, re.M)
    require(len(salt) == 1 and 0 < size < len(data), "invalid image metadata")
    return bytearray(data[:size]), len(data), salt[0]


def sign_image(path, body, size, salt, key):
    path.write_bytes(body)
    avb("add_hash_footer", "--image", path, "--partition_size", str(size), "--partition_name",
        path.stem, "--algorithm", "SHA256_RSA4096", "--key", key, "--hash_algorithm", "sha256", "--salt", salt)
    avb("verify_image", "--image", path, "--key", key)
    require(path.stat().st_size == size, "partition size changed")


def rebuild(images, image, key):
    require(digest(image) == CONTROL, "unqualified root-free kernel payload")
    pos = image.index(b"IKCFG_ST") + 8
    config = zlib.decompress(image[pos:], 31).splitlines()
    require(b"# CONFIG_KSU is not set" in config and b"CONFIG_KSU=y" not in config, "expected CONFIG_KSU disabled")
    boot = images / "boot.img"
    body, size, salt = original(boot, key)
    require(body[:8] == b"ANDROID!" and struct.unpack_from("<I", body, 40)[0] == 3, "expected boot v3")
    old_len, ramdisk = struct.unpack_from("<II", body, 8)
    require(digest(body[4096:4096+old_len]) == DONOR, "unqualified original kernel; review its matched control")
    page = lambda length: (length + 4095) // 4096 * 4096
    tail = 4096 + page(old_len)
    require(tail + ramdisk <= len(body) and not any(body[tail+ramdisk:]), "unexpected boot payload after ramdisk")
    header = body[:4096]
    struct.pack_into("<I", header, 8, len(image))
    sign_image(boot, header + image + bytes(page(len(image))-len(image)) + body[tail:], size, salt, key)
    vendor = images / "vendor_boot.img"
    body, size, salt = original(vendor, key)
    require(body[:8] == b"VNDRBOOT" and struct.unpack_from("<I", body, 8)[0] in (3, 4), "expected vendor_boot v3/v4")
    cmd, sep, padding = body[28:2076].partition(b"\0")
    require(sep and not any(padding) and b"androidboot.a52sxq.rootfree" not in cmd, "ambiguous vendor command line")
    cmd = (cmd.rstrip() + b" " + MARKER).lstrip()
    require(len(cmd) < 2048, "vendor command line full")
    body[28:2076] = cmd.ljust(2048, b"\0")
    sign_image(vendor, body, size, salt, key)
    original(images / "dtbo.img", key)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("default_zip", "image", "key", "output", "manifest"):
        parser.add_argument(name, type=Path)
    opt = parser.parse_args()
    require(not opt.output.exists(), "output exists")
    with tempfile.TemporaryDirectory(dir=opt.output.parent) as temp, zipfile.ZipFile(opt.default_zip) as stock:
        folder = Path(temp)
        for part in PARTS:
            stock.extract(part + ".img", folder)
        rebuild(folder, opt.image.read_bytes(), opt.key)
        records = []
        props = stock.read("kernel.prop").decode()
        require("id=5.4\n" in props and "device=a52sxq\n" in props, "wrong default package")
        release, = re.findall(r"^kernel=(5\.4\.[\w.+-]+)$", props, re.M)
        binary = "META-INF/com/google/android/update-binary"
        files = {binary: stock.read(binary), "verify.sh": (Path(__file__).parent/"twrp/verify.sh").read_bytes()}
        script = stock.read("META-INF/com/google/android/updater-script").decode()
        for part in PARTS:
            path = folder / (part + ".img")
            sha = digest(path.read_bytes())
            old = digest(stock.read(path.name))
            require(old in script, "default package verifier lacks " + part)
            script = script.replace(old, sha)
            records.extend((f"{part}_sha256={sha}", f"{part}_size={path.stat().st_size}"))
        # Manual TWRP installs verify all three image contents before the first partition write as well.
        insertion = 'ui_print("Writing boot...");'
        require(script.count(insertion) == 1, "unexpected standalone installer")
        extract = []
        argv = []
        for part in PARTS:
            temp = f"/tmp/k4-selector-{part}.img"
            path = folder / (part + ".img")
            extract.append(f'assert(package_extract_file("{path.name}", "{temp}"));')
            argv.extend([temp, str(path.stat().st_size), digest(path.read_bytes())])
        args = ", ".join(f'"{item}"' for item in argv)
        extract.append(f'run_program("/system/bin/sh", "/tmp/k4-kernel-verify.sh", "check", {args}) == "0" || abort("Root-free package failed verification. Nothing was written.");')
        extract.append('run_program("/system/bin/sh", "/tmp/k4-kernel-verify.sh", "remember-rootfree") == "0" || abort("Cannot save root-free recovery intent. Nothing was written.");')
        # Require checked cleanup in the matching default package. A stale
        # marker would otherwise force the next OTA into root-free mode.
        require(script.count('"check-intent"') == 1 and script.count('"clear-intent"') == 1
                and script.index('"check-intent"') < script.index(insertion)
                < script.index('ui_print("boot, vendor_boot and dtbo written and verified.");')
                < script.index('"clear-intent"') < script.index('"normal-boot"'),
                "rebuild the default kernel package with checked recovery markers")
        script = script.replace(insertion, "\n".join(extract) + "\n" + insertion)
        script = re.sub(r'^ui_print\("K4_UN1CA kernel package: [^"\n]*"\);$', 'ui_print("K4_UN1CA kernel package: 5.4 without KernelSU");', script, flags=re.M)
        files["META-INF/com/google/android/updater-script"] = script.encode()
        files["kernel.prop"] = props.replace("id=5.4\n", "id=5.4-rootfree\n").encode()
        files["README.txt"] = ("5.4 without KernelSU. Use this package only with the ROM build in kernel.prop. "
                               "To restore the ROM's default rooted 5.4, use Settings > Change kernel or that "
                               "build's kernel-5.4-restore.zip in TWRP.\n").encode()
        members = [p + ".img" for p in PARTS] + ["verify.sh", "kernel.prop"]
        files["SHA256SUMS"] = "".join(f"{digest(files[n] if n in files else (folder/n).read_bytes())}  {n}\n"
                                       for n in members).encode()
        with zipfile.ZipFile(opt.output, "x", zipfile.ZIP_DEFLATED) as out:
            for name in members[:3] + list(files):
                info = zipfile.ZipInfo(name, (2009, 1, 1, 0, 0, 0))
                info.compress_type = zipfile.ZIP_DEFLATED
                info.external_attr = (0o100755 if name.endswith("update-binary") else 0o100644) << 16
                with out.open(info, "w") as member:
                    if name in files:
                        member.write(files[name])
                    else:
                        with (folder / name).open("rb") as src:
                            shutil.copyfileobj(src, member)
        opt.manifest.write_text("\n[5.4-rootfree]\nlabel=5.4 without KernelSU\ndefault=0\nenabled=1\nexperimental=1\n"
                                f"uname={re.escape(release)}\nmarker=ro.boot.a52sxq.rootfree=1\nkernel={release}\n"
                                "package=kernel-5.4-rootfree.zip\n" + "\n".join(records) + "\n"
                                "notes=KernelSU is disabled. Change kernel to return to the default 5.4 kernel.\n")


if __name__ == "__main__":
    main()
