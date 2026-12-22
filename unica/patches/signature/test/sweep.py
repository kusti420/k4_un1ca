#!/usr/bin/env python3
"""List the device path of every package in a built ROM that is signed with our certificate.

sweep.py <work_dir> <certificate.pem> <output file>. APKs inside an APEX are listed as /apex/<name>/...
"""
import base64, io, pathlib, re, struct, subprocess, sys, tempfile, zipfile

work, cert, out = map(pathlib.Path, sys.argv[1:4])
der = base64.b64decode("".join(l for l in cert.read_text().splitlines() if "CERTIFICATE" not in l))


def signing_block(data):
    """v2/v3 signing block: directly before the central directory."""
    end = data.rfind(b"PK\5\6")
    if end < 0:
        return b""
    cd = struct.unpack("<I", data[end + 16:end + 20])[0]
    if data[cd - 16:cd] != b"APK Sig Block 42":
        return b""
    size = struct.unpack("<Q", data[cd - 24:cd - 16])[0]
    return data[cd - size - 8:cd]


def ours(data):
    if der in signing_block(data):
        return True
    with zipfile.ZipFile(io.BytesIO(data)) as z:
        return any(der in z.read(n) for n in z.namelist() if re.fullmatch(r"META-INF/[^/]+\.(RSA|DSA|EC)", n))


def device(path):
    rel = path.relative_to(work).as_posix()
    return "/" + (rel[len("system/"):] if rel.startswith("system/") else rel)


found, total, apex_total, unread = [], 0, 0, []
for p in sorted(work.rglob("*.apk")):
    if p.is_symlink() or not p.is_file():
        continue
    total += 1
    if ours(p.read_bytes()):
        found.append(device(p.parent))
for p in sorted([*work.rglob("*.apex"), *work.rglob("*.capex")]):
    apex_total += 1
    z = zipfile.ZipFile(p)
    if "original_apex" in z.namelist():
        z = zipfile.ZipFile(io.BytesIO(z.read("original_apex")))
    image = z.read("apex_payload.img")
    if der not in image:
        continue
    with tempfile.TemporaryDirectory() as tmp:
        (pathlib.Path(tmp) / "img").write_bytes(image)
        (pathlib.Path(tmp) / "d").mkdir()
        subprocess.run(["debugfs", "-R", "rdump / %s/d" % tmp, tmp + "/img"], capture_output=True)
        inner = [a for a in pathlib.Path(tmp, "d").rglob("*.apk") if ours(a.read_bytes())]
        if not inner:
            unread.append(p.name)
        for a in inner:
            found.append("/apex/%s/%s" % (p.name.split(".apex")[0].split(".capex")[0],
                                          a.parent.relative_to(pathlib.Path(tmp, "d")).as_posix()))
by = {}
for f in found:
    top = "/system/system_ext" if f.startswith("/system/system_ext/") else "/" + f.split("/")[1]
    key = top + (" overlay" if "/overlay" in f else "")
    by[key] = by.get(key, 0) + 1
prop = (work / "system/system/build.prop").read_text(errors="replace")
commit = re.search(r"^ro\.build\.version\.rom_commit=(.*)$", prop, re.M)
print("sweep of build %s: %d APKs and %d APEXes read, %d packages signed with our certificate: %s"
      % (commit[1] if commit else "unknown", total, apex_total, len(found), ", ".join("%s %d" % i for i in sorted(by.items()))))
out.write_text("".join(f + "\n" for f in found))
if unread:
    sys.exit("certificate in an APEX image, but no such APK could be read: " + ", ".join(unread))
