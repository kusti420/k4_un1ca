#!/bin/bash
# Builds prebuilt/mppfrcserver (arm64, vendor, plain C) from this directory with NDK 27.2.12479018 (clang r522817c),
# API 30. Put the printed sha256 into ../customize.sh. NDK=<ndk dir> OUT=<file> ./build.sh
set -e
cd "$(dirname "$0")"
NDK=${NDK:-$HOME/Android/Sdk/ndk/27.2.12479018}
CLANG=$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android30-clang
OUT=${OUT:-../prebuilt/mppfrcserver}
[ -x "$CLANG" ] || { echo "missing: $CLANG" >&2; exit 1; }
"$CLANG" -O2 -fPIE -pie -Wall -Wno-unused-function -ffp-contract=fast \
    -Wl,--export-dynamic-symbol=remote_handle64_control \
    -Wl,--export-dynamic-symbol=ioctl mppfrcserver.c mfrc_engine.c quiet-sync.c -o "$OUT" -lbinder_ndk -llog -lm -ldl
ls -la "$OUT"; sha256sum "$OUT"
