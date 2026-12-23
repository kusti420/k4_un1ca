"""Exercise the actual recovery helpers against temporary regular-file partitions."""
import configparser
import hashlib
import os
from pathlib import Path
import shutil
import struct
import subprocess
import zlib
import sys
import zipfile

stock, pkg, k, temp = map(Path, sys.argv[1:])
manifest = pkg / "kernels.conf"
conf = configparser.ConfigParser(interpolation=None)
conf.read(manifest)
parts = ("vendor_boot", "dtbo", "boot")
devices = ["/dev/block/by-name/" + part for part in parts]
r = temp / "recovery"
for d in ("tmp", "cache/recovery", "dev/block/by-name", "data/ota_package"):
    (r/d).mkdir(parents=True)
env = dict(os.environ, K4_KEEP_TESTMODE="1", K4_KEEP_TEST_ROOT=str(r))
state = r/"data/ota_package/kernel-switch.state"
journal = r/"cache/recovery/k4-rootfree-ota.pending"
tmp = r/"tmp"
files = [r/d.lstrip("/") for d in devices]
(r/"dev/block/by-name/param").write_bytes(bytes([1]))


def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def hashes():
    return [digest(f) for f in files]


def reset():
    for part, file in zip(parts, files):
        shutil.copyfile(stock/(part+".img"), file)


def run(script, args, expected=0, **extra):
    result = subprocess.run(["sh", str(k/"twrp"/script), *args], env=dict(env, **extra),
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    assert (result.returncode == 0) == (expected == 0), (args, result.returncode, result.stdout)
    return result.stdout


def mode(expected):
    run("keep-kernel.sh", ["preflight", manifest, devices[2], devices[0]])
    assert (tmp/"k4-kernel-mode.prop").read_text().strip() == "mode="+expected


def unreadable_intent():
    """A damaged record never stops the ROM (owner 2026-12-19). It is named, not taken for a root-free choice, and
    nothing is written by the check itself."""
    before = hashes()
    (tmp/"k4-kernel-mode.prop").unlink(missing_ok=True)
    output = run("keep-kernel.sh", ["preflight", manifest, devices[2], devices[0]])
    assert "Cannot verify the pending kernel choice on /cache" in output, output
    assert (tmp/"k4-kernel-mode.prop").read_text().strip() == "mode=legacy"
    assert hashes() == before


def transaction(action, expected=0, **extra):
    run("rootfree-ota.sh", [action, manifest, *devices], expected, **extra)


def signed(name):
    cert = (k.parents[3]/"security/aosp_testkey.x509.pem").read_bytes()
    with zipfile.ZipFile(pkg/name) as z:
        assert z.read("META-INF/com/android/otacert").strip() == cert.strip()
    data = (pkg/name).read_bytes()
    start = int.from_bytes(data[-6:-4], "little")
    comment = int.from_bytes(data[-2:], "little")
    assert data[-4:-2] == b"\xff\xff" and 6 < start <= comment
    sig, content = temp/"signature", temp/"signed-content"
    sig.write_bytes(data[-start:-6])
    content.write_bytes(data[:-comment-2])
    subprocess.run(["openssl", "cms", "-verify", "-binary", "-inform", "DER", "-in", str(sig),
                    "-content", str(content), "-certfile", str(k.parents[3]/"security/aosp_testkey.x509.pem"),
                    "-nointern", "-noverify", "-out", os.devnull], check=True)


for name in ("kernel-5.4.zip", "kernel-5.4-rootfree.zip"):
    signed(name)
candidate = pkg/"kernel-5.4-rootfree.zip"
rollback = pkg/"kernel-5.4.zip"
with zipfile.ZipFile(candidate) as z:
    script = z.read("META-INF/com/google/android/updater-script").decode()
    assert script.index("Root-free package failed verification") < script.index('"remember-rootfree"') < script.index('ui_print("Writing boot')
    assert script.index('ui_print("boot, vendor_boot and dtbo written and verified.")') < script.index('"clear-intent"') < script.index('"normal-boot"')
    assert all(conf["5.4-rootfree"][p+"_sha256"] == hashlib.sha256(z.read(p+".img")).hexdigest() for p in parts)
    assert "5.4 without KernelSU" in script
    boot = z.read("boot.img")
    original = (stock/"boot.img").read_bytes()
    def header(blob):
        ks, rs = struct.unpack_from("<II", blob, 8)
        offset = 4096 + (ks+4095)//4096*4096
        return blob[4096:4096+ks], blob[offset:offset+rs]
    kernel, ramdisk = header(boot)
    assert ramdisk == header(original)[1] and boot[:8] + boot[12:4096] == original[:8] + original[12:4096]
    assert hashlib.sha256(kernel).hexdigest() == "9406540465f78cd79e4cf8c55fd7c576ed6c9aa8632cb8ad04d958841c4d92b9"
    assert b"# CONFIG_KSU is not set" in zlib.decompress(kernel[kernel.index(b"IKCFG_ST")+8:], 31).splitlines()
    vendor = z.read("vendor_boot.img")
    original = (stock/"vendor_boot.img").read_bytes()
    size = int.from_bytes(original[-52:-44], "big")
    assert vendor[:28] == original[:28] and vendor[2076:size] == original[2076:size]
    assert vendor[28:2076].split(b"\0")[0].split() == original[28:2076].split(b"\0")[0].split() + [b"androidboot.a52sxq.rootfree=1"]
    assert z.read("dtbo.img") == (stock/"dtbo.img").read_bytes()
with zipfile.ZipFile(rollback) as z:
    assert all(z.read(p+".img") == (stock/(p+".img")).read_bytes() for p in parts)
print("PASS signed full-size packages, standalone fresh-install preflight and byte-identical rooted rollback")

shutil.copyfile(candidate, tmp/"k4-rootfree.zip")
shutil.copyfile(rollback, tmp/"k4-rooted-restore.zip")
reset()
old = hashes()
mode("legacy")
# An interrupted stand-alone fresh install has no Settings choice. Its durable intent still protects the next OTA.
run("verify.sh", ["remember-rootfree"], K4_KSEL_TESTMODE="1")
mode("rootfree")
run("verify.sh", ["clear-intent"], K4_KSEL_TESTMODE="1")
assert not journal.exists()
for invalid in (b"", b"5.4-rootfree\nextra", b"6.12\n"):
    journal.write_bytes(invalid)
    unreadable_intent()
    assert journal.read_bytes() == invalid
journal.unlink()
journal.symlink_to(tmp/"missing")
unreadable_intent()
assert journal.is_symlink() and not (tmp/"missing").exists()
journal.unlink()
assert hashes() == old
state.write_text("selected=6.12\n")
mode("legacy")
state.write_text("pending=5.4-rootfree\nselected=6.12\n")
mode("rootfree")
state.write_text("selected=5.4-rootfree\n")
mode("rootfree")
(tmp/"k4-rootfree.zip").write_bytes(b"damaged")
transaction("prepare", 1)
assert hashes() == old and not journal.exists()
shutil.copyfile(candidate, tmp/"k4-rootfree.zip")
(tmp/"k4-rooted-restore.zip").write_bytes(b"damaged")
transaction("prepare", 1)
assert hashes() == old and not journal.exists()
shutil.copyfile(rollback, tmp/"k4-rooted-restore.zip")
files[1].write_bytes(b"wrong geometry")
bad = hashes()
transaction("prepare", 1)
assert hashes() == bad and not journal.exists()
reset()
stale = r/"data/ota_package/kernel-5.4-restore.zip"
stale.write_bytes(b"old ROM")
transaction("prepare")
assert hashes() == old and journal.exists()
assert digest(r/"cache/recovery/k4-rootfree-next-restore.zip") == digest(rollback) and stale.read_bytes() == b"old ROM"
(tmp/"k4-rootfree/boot.img").write_bytes(b"staged damage")
transaction("write", 1)
assert hashes() == old and journal.exists()
transaction("prepare")
next_restore = r/"cache/recovery/k4-rootfree-next-restore.zip"
# Simulate a cache with no space left for another full-size rollback ZIP.
full = temp/"full-bin"
full.mkdir()
(full/"cp").write_text("#!/bin/sh\nexit 1\n")
(full/"cp").chmod(0o755)
inode = next_restore.stat().st_ino
transaction("prepare", PATH=str(full)+":"+env["PATH"])
assert next_restore.stat().st_ino == inode and digest(next_restore) == digest(rollback)
assert hashes() == old and journal.exists()
next_restore.write_bytes(b"damaged after preparation")
transaction("prepare", 1, PATH=str(full)+":"+env["PATH"])
assert hashes() == old and journal.exists()
print("PASS full-cache retry reused exact rollback and rejected damaged copy")
transaction("write", 1)
assert hashes() == old and journal.exists(), "partition changed after loss of the staged rollback"
transaction("prepare")
fake = temp/"fail-bin"
fake.mkdir()
dd = fake/"dd"
dd.write_text('#!/bin/sh\ncase " $* " in *"/boot "*) exit 7;; esac\nexec /usr/bin/dd "$@"\n')
dd.chmod(0o755)
transaction("write", 1, PATH=str(fake)+":"+env["PATH"])
assert digest(files[0]) == conf["5.4-rootfree"]["vendor_boot_sha256"] and digest(files[2]) == old[2]
assert journal.exists()
state.unlink()
# Simulate a torn vendor header as well as missing preferences. Recovery still remembers the transaction.
with files[0].open("r+b") as f:
    f.write(b"BADHDR!!")
mode("rootfree")
transaction("prepare")
transaction("write")
assert digest(r/"cache/kernel-5.4-restore.zip") == digest(rollback) == digest(stale)
assert hashes() == [conf["5.4-rootfree"][p+"_sha256"] for p in parts] and not journal.exists()
mode("rootfree")
state.write_text("selected=6.12\n")
state.chmod(0)
try:
    mode("rootfree")
finally:
    state.chmod(0o600)
state.unlink()
print("PASS default and 6.12 choices, root-free preference/marker, unreadable preferences, damage, geometry, interruption and recovery")
with zipfile.ZipFile(r/"cache/kernel-5.4-restore.zip") as z:
    for p,f in zip(parts,files):
        with z.open(p+".img") as src, f.open("wb") as target:
            shutil.copyfileobj(src, target)
assert hashes() == old
mode("legacy")
print("PASS deliberate return using saved signed default package")
