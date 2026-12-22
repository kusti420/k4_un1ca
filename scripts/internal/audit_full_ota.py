"""Offline byte comparison of a full OTA and its matching sparse target-files ZIP."""
import argparse
import bisect
import mmap
import re
import struct
import subprocess
import zipfile
from pathlib import Path

from verify_ota_zip import check_boot_images, check_routes, partition_layout
from sparse_layout import BLOCK, parse_sparse


def sparse_index(data, item):
    if item.compress_type != zipfile.ZIP_STORED:
        raise ValueError("use the original stored target-files archive")
    start = item.header_offset
    name, extra = struct.unpack_from("<HH", data, start + 26)
    pos = start + 30 + name + extra
    end = pos + item.file_size
    return parse_sparse(data, pos, end, item.filename)


def compare(data, index, listing, stream):
    starts, records = index
    seen = bytearray(starts[-1])
    defined = 0
    for line in listing.splitlines()[4:]:
        op, ranges = line.split()
        if op not in (b"new", b"erase", b"zero"):
            raise ValueError("expected full transfer list")
        count, *bounds = map(int, ranges.split(b","))
        if count != len(bounds) or not count or count % 2:
            raise ValueError("invalid range count")
        for first, last in zip(bounds[::2], bounds[1::2]):
            if not 0 <= first < last <= len(seen) or any(seen[first:last]):
                raise ValueError(f"invalid or repeated range at {first}")
            seen[first:last] = bytes([1]) * (last - first)
            while first < last:
                i = bisect.bisect_right(starts, first) - 1
                kind, offset = records[i]
                stop = min(last, starts[i+1], first + 512)
                size = (stop - first) * BLOCK
                actual = stream.read(size) if op == b"new" else bytes(size)
                if len(actual) != size:
                    raise ValueError("short new data")
                if kind != 0xcac3:
                    if kind == 0xcac1:
                        offset += (first - starts[i]) * BLOCK
                        expected = data[offset:offset+size]
                    else:
                        expected = data[offset:offset+4] * (size // 4)
                    if op == b"erase" or actual != expected:
                        raise ValueError(f"target mismatch in blocks [{first}, {stop})")
                    defined += stop - first
                first = stop
    if not all(seen) or stream.read(1):
        raise ValueError("incomplete coverage or excess data")
    return defined, len(seen) - defined


def audit(target, ota):
    with zipfile.ZipFile(target) as images, zipfile.ZipFile(ota) as package, \
            target.open("rb") as f, mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ) as data:
        check_boot_images(package, images)
        script = package.read("META-INF/com/google/android/updater-script").decode()
        layout = partition_layout(package)
        if not layout[2]:
            raise ValueError("expected full OTA layout")
        routes = check_routes(package, re.sub(r"(?m)^[ \t]*#.*$", "", script), *layout)
        parts = ("odm", "product", "vendor", "system")
        if set(routes) != set(parts):
            raise ValueError("unexpected A52s partition set")
        bad = images.testzip()
        if bad is not None:
            raise ValueError(f"target CRC failure: {bad}")
        for part in parts:
            index = sparse_index(data, images.getinfo(part + ".img"))
            listing = package.read(part + ".transfer.list")
            if layout[0][part] != index[0][-1]:
                raise ValueError(f"{part} recovery layout differs from target")
            stream = routes[part]
            if stream.endswith(".br"):
                with subprocess.Popen(["unzip", "-p", str(ota), stream],
                                      stdout=subprocess.PIPE) as source, \
                        subprocess.Popen(["brotli", "-dc"], stdin=source.stdout,
                                         stdout=subprocess.PIPE) as decoder:
                    source.stdout.close()
                    with decoder.stdout:
                        defined, holes = compare(data, index, listing, decoder.stdout)
                    if decoder.wait() or source.wait():
                        raise ValueError(f"{part} decode failed")
            else:
                with package.open(stream) as source:
                    defined, holes = compare(data, index, listing, source)
            print(f"{part} PASS defined={defined} sparse_holes={holes}", flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target", type=Path)
    parser.add_argument("ota", type=Path)
    args = parser.parse_args()
    audit(args.target, args.ota)
