#!/usr/bin/env bash
# The shipped abyss-btd's own machine code, run on two threads (btd/teardown_race.c, arm64 under QEMU): the teardown
# forced in between an AVRCP call's check and its use. The build of 2026-11-22 (same bytes with patch_btd.py undone)
# must die at 0x28.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
BTD="$HERE/prebuilt/system_ext/bin/abyss-btd"
CC="${NDK_CC:-$HOME/Android/Sdk/ndk/27.2.12479018/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android35-clang}"
command -v qemu-aarch64 >/dev/null && [ -x "$CC" ] || { echo "btd teardown: INCOMPLETE, needs qemu-aarch64 and the NDK ($CC)" >&2; exit 1; }
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
"$CC" -O1 -static -o "$TMP/race" "$HERE/btd/teardown_race.c"
# red: put the two original functions back
python3 -I - "$HERE/btd" "$BTD" "$TMP/old" <<'PY'
import hashlib, sys
sys.path.insert(0, sys.argv[1]); sys.dont_write_bytecode = True
import patch_btd
new = open(sys.argv[2], "rb").read()
old = bytearray(new)
for at, hexbytes in patch_btd.ORIGINAL.items():
    old[at:at + len(hexbytes) // 2] = bytes.fromhex(hexbytes)
assert hashlib.sha256(old).hexdigest() == patch_btd.OLD, "abyss-btd differs from the 2026-11-22 build elsewhere"
assert patch_btd.patch(bytes(old)) == new, "abyss-btd is not patch_btd.py's output"
open(sys.argv[3], "wb").write(old)
PY
# the same forced interleavings (btd/teardown_race.c) for both builds, then unforced timing for the shipped one
run() { rc=0; out=$(timeout 110 qemu-aarch64 "$TMP/race" "$@" 2>&1) || rc=$?; }
want() { # exit code, output, build, mode
  run "$3" "${@:4}"
  [ "$rc" = "$1" ] && [ "$out" = "$2" ] || { echo "btd teardown: ${3##*/} ${*:4}: rc $rc, not $1: $out" >&2; exit 1; }
}
# red: the teardown runs inside the old build's call
want 3 "SIGSEGV fault addr 0x28 after 1 calls" "$TMP/old" walk
want 0 "calls=1 walks=0 late=1 waited=0" "$TMP/old" log
# green: the teardown waits for the call that is under way, and a call after it never reaches the service
want 0 "calls=1 walks=1 late=0 waited=1" "$BTD" walk
want 0 "calls=1 walks=1 late=0 waited=1" "$BTD" log
want 0 "calls=0 walks=0 late=0 waited=0" "$BTD" after
want 0 "no call after the teardown" "$BTD" random 500
echo "btd teardown: old build crashes at 0x28, shipped build: the teardown waits for the call, none reaches the service after it"
