#!/usr/bin/env bash
# Runs the patched instructions of the KillProcessGroup loop body and counts the signals each kind of caller sends.
# Optional argument: a real stock-source libprocessgroup.so (default: the bytes of the S948B one at their offsets).
set -eu
cd "$(dirname "$0")/.."
ROOT=$(realpath ../../../..)
WORK_DIR=$(mktemp -d)
trap 'rm -r "$WORK_DIR"' EXIT
LOG() { :; }
LOGE() { echo "$*" >&2; }
ABORT() { echo "$*" >&2; exit 1; }
_CHECK_NON_EMPTY_PARAM() { [ -n "$2" ]; }
# shellcheck disable=SC1090
source <(sed -n '/^HEX_PATCH()$/,/^}$/p;/^HEX_PATCH_ONCE()$/,/^}$/p' "$ROOT/scripts/utils/module_utils.sh")
lib=$WORK_DIR/system/system/lib64/libprocessgroup.so
mkdir -p "$(dirname "$lib")"
if [[ $# == 1 ]]; then
    cp "$1" "$lib"
else
    python3 -I - "$lib" <<'PY'
import sys
body = bytes.fromhex("e003182ae103132ae203172afaa50094f5100037")
open(sys.argv[1], "wb").write(bytes(0x2b27c) + body + bytes(64))
PY
fi
( source ./customize.sh )
python3 -I - "$lib" <<'PY'
import struct, sys
data = open(sys.argv[1], "rb").read()
START, AFTER, OUT, SEND = 0x2b27c, 0x2b290, 0x2b4a8, 0x54a70
def signed(value, bits):
    return value - (1 << bits) if value >> (bits - 1) else value
def run(once):
    reg = {21: int(once), 24: "uid", 19: "signal", 23: "pid"}
    pc, sends = START, []
    while START <= pc < AFTER:
        word = struct.unpack_from("<I", data, pc)[0]
        if word & 0xffe0ffe0 == 0x2a0003e0:          # mov Wd, Wm
            reg[word & 31] = reg.get(word >> 16 & 31)
        elif word >> 26 == 0b100101:                 # bl
            assert pc + 4 * signed(word & 0x3ffffff, 26) == SEND, "bl leaves sendSignalToProcessGroup"
            sends.append((reg.get(0), reg.get(1), reg.get(2)))
            for r in range(18):
                reg.pop(r, None)
        elif word & 0xfff8001f == 0x37000015:        # tbnz w21, #0
            if reg[21] & 1:
                assert pc + 4 * signed(word >> 5 & 0x3fff, 14) == OUT, "once exit moved"
                return sends
        else:
            raise AssertionError("unexpected instruction %08x at %x" % (word, pc))
        pc += 4
    assert pc == AFTER
    return sends
assert run(True) == [], "once: the loop sends again after the first signal: %r" % run(True)
assert run(False) == [("uid", "signal", "pid")], "waiting callers must still resend: %r" % run(False)
PY
# a second application, or a library without the pattern, must stop the build
if ( source ./customize.sh ) 2>/dev/null; then echo "patched twice" >&2; exit 1; fi
echo "once sends one signal, waiting callers unchanged, unknown library refused"
