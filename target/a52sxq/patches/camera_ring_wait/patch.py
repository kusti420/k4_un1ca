#!/usr/bin/env python3
"""patch.py LIB : no wait for a photo while SecUsecaseSingleAuto holds its result lock (see customize.sh).
Every changed byte is checked first. Another build of the library, or a file already changed there, is refused."""
import struct
import sys

BUILD_ID = "6be28fc18bab88d21525013872cc16ff"
CAVE = 0x535D00  # end of the code segment; zero padding up to the next page (file offset = address)
PAD_END = 0x536000
CODE = 0x10F000  # start of the code segment
# assembled from cave.S (test/run.py compares)
CAVE_CODE = bytes.fromhex("""
    fd7bbba9 fd030091 f35301a9 f55b02a9 f76303a9 f96b04a9 f30300aa d40240b9 89f74191 2af545b9 aa070034 8b0aca1a
    75d10a1b bf320071 22070054 f7031f2a f8031f2a cc1240b9 cd0e40f9 8ebf4291 ce212291 cf4141a9 d11d40f9 4c010034
    ab0540f9 7f010feb 641150fa f7169f1a 7f0111eb 18179f1a adc10191 8c050051 f7ffff17 bb020035 cb2a40f9 6b0200b4
    8c1e0012 8dff4291 ad213a91 ae596cb8 df050071 80010054 8d034391 ad513b91 ad4d2c8b ae3d4029 df050071 e419417a
    a0000054 0e068052 ad26ae9b ae7141f9 4e0000b5 37008052 57010034 0e068052 b926ae9b 39630b91 3a830091 97034291
    f7021891 3551358b 10000094 02000014 3551358b d8000034 b9a21491 3a130091 97034291 f7a21891 08000094 e00313aa
    f35341a9 f55b42a9 f76343a9 f96b44a9 fd7bc5a8 abf1ff17 fd7bbea9 fd030091 f40b00f9 e00240f9 a6f1ff97 540340b9
    290340b9 9f0a0071 41000054 e91200f9 e00240f9 341d0012 a6f1ff97 490340b9 3f090071 01020054 89334691 29112a91
    295974b8 89010035 e00a40f9 95f1ff97 490340b9 3f090071 a1000054 e10241a9 02778152 c3f5ff97 40ffff34 e00a40f9
    94f1ff97 f40b40f9 fd7bc2a8 c0035fd6
""")
# address, old instruction, new instruction (little endian, as in the file)
EDITS = (
    # CommonProcessResult: pthread_mutex_lock(m_resultLock) -> cave, which waits first and then takes the lock
    (0x3B6B68, "5eee0594", "66fc0594"),
    # The waits below run with that lock held. The cave has already waited: go straight to Samsung's own
    # "still in use" path, which is now only reached after its 3 s limit or when a photo takes the slot in between.
    (0x3BA2BC, "65010035", "0b000014"),  # CopyResultMetadata, 3 s wait
    (0x3BA3DC, "36f9ffb4", "c9ffff17"),  # CopyResultMetadata, 100 x 5 ms with the slot lock held
    (0x3BAE1C, "90010035", "0c000014"),  # CopyResultOutputBuffer, raw frame, 3 s wait
    (0x3BAF94, "98f6ffb4", "b4ffff17"),  # CopyResultOutputBuffer, raw frame, 100 x 5 ms
    (0x3BB1FC, "83010035", "0c000014"),  # CopyResultOutputBuffer, face detection frame, 3 s wait
)


def build_id(d):
    off, num = struct.unpack_from("<Q", d, 32)[0], struct.unpack_from("<H", d, 56)[0]
    for i in range(num):
        kind, _, o, _, _, size = struct.unpack_from("<IIQQQQ", d, off + i * 56)
        end = o + size
        while kind == 4 and o + 12 <= end:
            n, m, t = struct.unpack_from("<III", d, o)
            if t == 3 and d[o + 12:o + 12 + n] == b"GNU\0":
                return d[o + 12 + n:o + 12 + n + m].hex()
            o += 12 + (n + 3 & ~3) + (m + 3 & ~3)
    return None


def patched(data, code=CAVE_CODE, edits=EDITS):
    d = bytearray(data)
    if d[:6] != b"\x7fELF\x02\x01" or build_id(d) != BUILD_ID:
        raise ValueError("not the reviewed library (BuildId %s)" % (build_id(d) if d[:4] == b"\x7fELF" else None))
    off, num = struct.unpack_from("<Q", d, 32)[0], struct.unpack_from("<H", d, 56)[0]
    text = [p for p in (off + i * 56 for i in range(num))
            if struct.unpack_from("<IIQQQQQ", d, p)[:6] == (1, 5, CODE, CODE, CODE, CAVE - CODE)
            and struct.unpack_from("<Q", d, p + 40)[0] == CAVE - CODE]
    if len(text) != 1:
        raise ValueError("code segment is not where it was reviewed")
    if any(d[CAVE:PAD_END]) or CAVE + len(code) > PAD_END:
        raise ValueError("no room after the code segment")
    for at, old, new in edits:
        if d[at:at + 4].hex() != old:
            raise ValueError("%#x is %s, not %s" % (at, d[at:at + 4].hex(), old))
        d[at:at + 4] = bytes.fromhex(new)
    d[CAVE:CAVE + len(code)] = code
    struct.pack_into("<QQ", d, text[0] + 32, *[CAVE - CODE + len(code)] * 2)
    return bytes(d)


if __name__ == "__main__":
    with open(sys.argv[1], "rb") as f:
        data = f.read()
    try:
        new = patched(data)
    except ValueError as e:
        sys.exit("camera_ring_wait: %s" % e)
    with open(sys.argv[1], "r+b") as f:
        f.write(new)
