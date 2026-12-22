"""Validate the sparse format used by the A52s OTA tools without expanding images."""
import mmap
import struct
import sys

BLOCK = 4096


def parse_sparse(data, pos, end, label):
    if end > len(data) or pos + 28 > end:
        raise ValueError(f"truncated sparse header in {label}")
    magic, major, _, fh, ch, size, count, chunks, _ = struct.unpack_from("<I4H4I", data, pos)
    if (magic, major, fh, ch, size) != (0xed26ff3a, 1, 28, 12, BLOCK):
        raise ValueError(f"unsupported sparse header in {label}")
    if not count or not chunks:
        raise ValueError(f"empty sparse image in {label}")
    pos += fh
    starts, records = [], []
    block = 0
    for _ in range(chunks):
        if pos + ch > end:
            raise ValueError(f"truncated chunk at block {block}")
        kind, _, length, total = struct.unpack_from("<2H2I", data, pos)
        payload = {0xcac1: length * BLOCK, 0xcac2: 4, 0xcac3: 0}.get(kind)
        if payload is None or total != ch + payload or not length or pos + total > end:
            raise ValueError(f"bad sparse chunk at block {block}")
        starts.append(block)
        records.append((kind, pos + ch))
        pos += total
        block += length
    if block != count or pos != end:
        raise ValueError("sparse image length mismatch")
    return starts + [count], records


if __name__ == "__main__":
    for name in sys.argv[1:]:
        try:
            with open(name, "rb") as f:
                if f.read(4) != struct.pack("<I", 0xed26ff3a):
                    continue  # raw image
                with mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ) as data:
                    parse_sparse(data, 0, len(data), name)
        except (OSError, ValueError) as exc:
            sys.exit(f"Invalid image {name}: {exc}")
