"""Cross-check ZIP record handling with a parse-only recovery script."""
import io
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

root = Path(__file__).resolve().parents[5]
sys.path.insert(0, str(root / "scripts/internal"))
from verify_ota_zip import check_descriptors, verify


class Stream(io.BytesIO):
    def seek(self, *args):
        raise io.UnsupportedOperation()


with tempfile.TemporaryDirectory() as work:
    path = Path(work) / "ota.zip"
    for broken in (None, "descriptor", "local-crc", "local-size"):
        data = io.BytesIO() if broken and broken.startswith("local") else Stream()
        with zipfile.ZipFile(data, "w", zipfile.ZIP_DEFLATED) as z:
            z.writestr("META-INF/com/google/android/updater-script", 'abort("PARSE_ONLY");')
            z.writestr("META-INF/com/google/android/update-binary", "fixture")
            z.writestr("META-INF/com/android/metadata", "fixture")
        raw = bytearray(data.getvalue())
        if broken == "local-crc":
            raw[14] ^= 1
        elif broken == "local-size":
            raw[22] ^= 1
        elif broken:
            raw[raw.index(b"PK\x07\x08") + 4] ^= 1
        path.write_bytes(raw)
        run = subprocess.run(["qemu-aarch64", root / "prebuilts/bootable/deprecated-ota/updater",
                              "3", "1", path], cwd=work, stdout=subprocess.PIPE,
                             stderr=subprocess.STDOUT, timeout=10)
        parsed = b"PARSE_ONLY" in run.stdout
        try:
            verify(path)
            accepted = True
        except ValueError:
            accepted = False
        print("broken", broken, "parsed", parsed, "accepted", accepted, run.stdout[-220:])
        assert parsed == accepted == (not broken)

# Force wide sizes without materializing a multi-gigabyte fixture.
data = Stream()
with zipfile.ZipFile(data, "w") as z:
    with z.open("test.img", "w", force_zip64=True) as image:
        image.write(b"small payload")
raw = bytearray(data.getvalue())
with zipfile.ZipFile(io.BytesIO(raw)) as z:
    check_descriptors(z)
raw[raw.index(b"PK\x07\x08") + 16] ^= 1
with zipfile.ZipFile(io.BytesIO(raw)) as z:
    try:
        check_descriptors(z)
    except ValueError:
        print("PASS ZIP64 descriptor size mismatch rejected")
    else:
        raise AssertionError("incorrect ZIP64 size accepted")

# A seekable writer fills in ZIP64 sizes in the local extra field.
data = io.BytesIO()
with zipfile.ZipFile(data, "w") as z:
    with z.open("test.img", "w", force_zip64=True) as image:
        image.write(b"small payload")
raw = bytearray(data.getvalue())
with zipfile.ZipFile(io.BytesIO(raw)) as z:
    check_descriptors(z)
for offset in (30 + len("test.img") + 4, 30 + len("test.img") + 12):
    bad = raw.copy()
    bad[offset] ^= 1
    with zipfile.ZipFile(io.BytesIO(bad)) as z:
        try:
            check_descriptors(z)
        except ValueError as exc:
            assert "ZIP64 sizes" in str(exc)
        else:
            raise AssertionError("incorrect local ZIP64 size accepted")
print("PASS both ZIP64 local sizes checked")
