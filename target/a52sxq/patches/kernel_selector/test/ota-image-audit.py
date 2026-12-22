"""Regression for a valid ZIP containing a correctly sized but misrouted stream."""
import io
from pathlib import Path
import struct
import subprocess
import sys
import tempfile
import zipfile

sys.path.insert(0, str(Path(__file__).resolve().parents[5] / "scripts/internal"))
from audit_full_ota import BLOCK, audit, compare, sparse_index
from verify_ota_zip import verify

raw = b"A" * BLOCK
fill = b"B" * BLOCK
header = struct.pack("<I4H4I", 0xed26ff3a, 1, 0, 28, 12, BLOCK, 3, 3, 0)
image = (header + struct.pack("<2H2I", 0xcac1, 0, 1, BLOCK + 12) + raw +
         struct.pack("<2H2I", 0xcac2, 0, 1, 16) + fill[:4] +
         struct.pack("<2H2I", 0xcac3, 0, 1, 12))
listing = b"4\n2\n0\n0\nnew 2,1,2\nnew 2,0,1\nerase 2,2,3\n"
with tempfile.TemporaryDirectory() as work:
    target = Path(work) / "target.zip"
    ota = Path(work) / "ota.zip"
    with zipfile.ZipFile(target, "w") as archive:
        archive.writestr("vendor.img", image)
    data = target.read_bytes()
    with zipfile.ZipFile(target) as archive:
        index = sparse_index(data, archive.getinfo("vendor.img"))
    for name, payload in (("ordered", fill + raw), ("swapped", raw + fill)):
        with zipfile.ZipFile(ota, "w") as archive:
            archive.writestr("META-INF/com/google/android/updater-script",
                'update_dynamic_partitions(package_extract_file("dynamic_partitions_op_list"));'
                'block_image_update(map_partition("vendor"), package_extract_file("vendor.transfer.list"),'
                ' "vendor.new.dat", "vendor.patch.dat");')
            archive.writestr("META-INF/com/google/android/update-binary", "fixture")
            archive.writestr("META-INF/com/android/metadata", "fixture")
            archive.writestr("dynamic_partitions_op_list", "remove_all_groups\nadd_group group 65536\nadd vendor group\nresize vendor 12288\n")
            archive.writestr("vendor.transfer.list", listing)
            archive.writestr("vendor.new.dat", payload)
            archive.writestr("vendor.patch.dat", b"")
        verify(ota)
        try:
            assert compare(data, index, listing, io.BytesIO(payload)) == (2, 1)
        except ValueError as exc:
            assert name == "swapped" and "target mismatch" in str(exc)
            print(name, "ZIP checks passed, byte audit rejected", exc)
        else:
            assert name == "ordered"
            print(name, "ZIP checks and byte audit passed")

    # A stale compressed copy can coexist with a raw stream selected by recovery.
    parts = ("odm", "product", "vendor", "system")
    with zipfile.ZipFile(target, "w") as archive:
        for part in parts:
            archive.writestr(part + ".img", image)
    compressed = subprocess.check_output(["brotli", "-c"], input=fill + raw)
    for mode in ("swapped", "wrong-size", "valid"):
        script = 'update_dynamic_partitions(package_extract_file("dynamic_partitions_op_list"));'
        layout = "remove_all_groups\nadd_group group 65536\n"
        with zipfile.ZipFile(ota, "w") as archive:
            for part in parts:
                size = 16384 if part == "vendor" and mode == "wrong-size" else 12288
                layout += f"add {part} group\nresize {part} {size}\n"
                stream = part + (".new.dat" if part == "vendor" else ".new.dat.br")
                script += (f'block_image_update(map_partition("{part}"), '
                           f'package_extract_file("{part}.transfer.list"), "{stream}", "{part}.patch.dat");')
                archive.writestr(part + ".transfer.list", listing if size == 12288 else
                                 listing.replace(b"erase 2,2,3", b"erase 2,2,4"))
                archive.writestr(part + ".new.dat.br", compressed)
                archive.writestr(part + ".patch.dat", b"")
            archive.writestr("vendor.new.dat", raw + fill if mode == "swapped" else fill + raw)
            archive.writestr("dynamic_partitions_op_list", layout)
            archive.writestr("META-INF/com/google/android/updater-script", script)
            archive.writestr("META-INF/com/google/android/update-binary", "fixture")
            archive.writestr("META-INF/com/android/metadata", "fixture")
        verify(ota)
        try:
            audit(target, ota)
        except ValueError as exc:
            expected = {"swapped": "target mismatch", "wrong-size": "layout differs"}
            assert mode in expected and expected[mode] in str(exc), exc
            print("PASS", mode, "rejected", exc)
        else:
            assert mode == "valid", mode
