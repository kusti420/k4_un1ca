#!/usr/bin/env bash
# Every audio binary that runs must use the plain device connection keys. Fixture ELFs always; pass a firmware's
# system/system directory (default: the S26 Ultra source in out/fw, if extracted) to check the real binaries as well.
set -eu
MODPATH="$(cd "$(dirname "$0")/.." && pwd)"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
LOG() { :; }
ABORT() { echo "ABORT: $*" >&2; exit 1; }
cat > "$T/elf.py" <<'PY'
"""elf.py make FILE LOADS KEY...: ELF64 with one ADRP+ADD per key. elf.py keys FILE: strings its ADRP+ADD pairs name."""
import struct, sys
def make(path, loads, keys):
    data = b"\0" + (b"libaudioflinger.so\0" if loads == "1" else b"")
    code = b""
    for k in keys:
        at = 0x1000 + len(data); data += k.encode() + b"\0"
        code += struct.pack("<2I", 0xB0000000, 0x91000000 | (at & 0xFFF) << 10)
    d = bytearray(0x1000)
    d[:4] = b"\x7fELF"; d[4] = 2
    struct.pack_into("<Q", d, 0x20, 64); struct.pack_into("<HH", d, 0x36, 56, 1)
    struct.pack_into("<IIQQQQQQ", d, 64, 1, 5, 0, 0, 0, 0x1000 + len(data), 0x1000 + len(data), 0x1000)
    d[0x200:0x200 + len(code)] = code
    open(path, "wb").write(bytes(d) + data)
def keys(path):
    d = open(path, "rb").read(); segs = []
    off = struct.unpack_from("<Q", d, 0x20)[0]
    for i in range(struct.unpack_from("<H", d, 0x38)[0]):
        t, f, o, v, _, n = struct.unpack_from("<IIQQQQ", d, off + 56 * i)
        if t == 1: segs.append((f, o, v, n))
    want = {}
    for s in (b"connect", b"disconnect", b"format"):
        for full in (b"l_device_" + s, b"l_a2dp_" + s):
            at = d.find(b"\0" + full + b"\0")
            if at >= 0:
                for f, o, v, n in segs:
                    if o <= at + 1 < o + n:
                        va = at + 1 - o + v
                        want[va] = full.decode(); want[va + len(full) - len(s)] = s.decode()
    out = []
    pages = {v >> 12 for v in want}
    for f, o, v, n in segs:
        if not f & 1: continue
        w = memoryview(d)[o:o + n // 4 * 4].cast("I")
        for i, x in enumerate(w):
            if x & 0x9F000000 != 0x90000000: continue
            imm = (x >> 29 & 3) | (x >> 5 & 0x7FFFF) << 2
            page = ((v + 4 * i) >> 12) + (imm - (1 << 21) if imm >> 20 else imm)
            if page not in pages: continue
            for y in w[i + 1:i + 64]:
                if y & 0xFFC00000 == 0x91000000 and y >> 5 & 31 == x & 31:
                    hit = want.get((page << 12) + (y >> 10 & 0xFFF))
                    if hit: out.append(hit)
                if y & 0x9F00001F == 0x90000000 | x & 31: break
    print(" ".join(sorted(set(out))))
make(sys.argv[2], sys.argv[3], sys.argv[4:]) if sys.argv[1] == "make" else keys(sys.argv[2])
PY
elf() { python3 -I "$T/elf.py" "$@"; }
eq() { [ "$2" = "$3" ] || { echo "FAIL $1: got '$2', want '$3'"; exit 1; }; echo "ok   $1"; }
tree() { WORK_DIR="$T/$1"; mkdir -p "$WORK_DIR/system/system/lib64" "$WORK_DIR/system/system/bin"; S="$WORK_DIR/system/system"; }
run() { ( source "$MODPATH/customize.sh" ) > /dev/null; }
libs() {
    elf make "$S/lib64/libaudiopolicymanagerdefault.so" 0 l_device_disconnect l_device_connect l_a2dp_format
    elf make "$S/lib64/libaudioflinger.so" 0 l_device_connect
}
tree linked; libs; elf make "$S/bin/audioserver" 0 l_device_connect; run
eq "policy keys" "$(elf keys "$S/lib64/libaudiopolicymanagerdefault.so")" "connect disconnect format"
eq "AudioFlinger linked into audioserver" "$(elf keys "$S/bin/audioserver")" "connect"
tree loaded; libs; elf make "$S/bin/audioserver" 1; cp "$S/bin/audioserver" "$T/before"; run
eq "libaudioflinger.so loaded by audioserver" "$(elf keys "$S/lib64/libaudioflinger.so")" "connect"
cmp "$S/bin/audioserver" "$T/before"; echo "ok   that audioserver is left alone"
tree unknown; libs; elf make "$S/bin/audioserver" 0
if run 2> /dev/null; then echo "FAIL unknown audioserver accepted"; exit 1; fi; echo "ok   unknown audioserver stops the build"
FW="${1:-${OUT_DIR:-$MODPATH/../../../../out}/fw/SM-S948B_EUX/system/system}"
if [ -f "$FW/bin/audioserver" ]; then
    tree real; cp "$FW/lib64/libaudiopolicymanagerdefault.so" "$FW/lib64/libaudioflinger.so" "$S/lib64/"; cp "$FW/bin/audioserver" "$S/bin/"
    eq "source audioserver before" "$(elf keys "$S/bin/audioserver")" "l_device_connect"; run
    eq "source policy after" "$(elf keys "$S/lib64/libaudiopolicymanagerdefault.so")" "connect disconnect format"
    eq "source audioserver after" "$(elf keys "$S/bin/audioserver")" "connect"
else
    echo "SKIPPED PART: no source firmware at $FW"
fi
