"""Preserve real sparse headers and chunk boundaries without copying payloads."""
from pathlib import Path
import struct
import sys
import zipfile

with zipfile.ZipFile(sys.argv[1]) as archive:
    for name in ('system.img', 'product.img', 'vendor.img', 'odm.img'):
        item = archive.getinfo(name)
        assert item.compress_type == zipfile.ZIP_STORED
        with archive.open(item) as stream:
            header = stream.read(28)
        magic, major, minor, fh, ch, block, count, chunks, crc = struct.unpack('<I4H4I', header)
        assert magic == 0xed26ff3a and block == 4096 and count > 0
        f = archive.fp
        f.seek(item.header_offset + 26)
        start = item.header_offset + 30 + sum(struct.unpack('<HH', f.read(4)))
        with (Path(sys.argv[2]) / name).open('wb') as out:
            out.write(header)
            pos = fh
            for _ in range(chunks):
                f.seek(start + pos)
                record = f.read(ch)
                out.seek(pos)
                out.write(record)
                pos += struct.unpack_from('<I', record, 8)[0]
            assert pos == item.file_size
            out.truncate(pos)
