#!/bin/bash
# Rebuild ../../tethering_trains/a52_bpfcheck (static arm64, runs on Android and in TWRP).
set -eu
cd "$(dirname "$0")"
NDK="${ANDROID_NDK:-$HOME/Android/Sdk/ndk/27.2.12479018}"
python3 -B gen_facts.py
"$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android30-clang" -static -Os -s -Wall -Werror \
    -Wno-unused-but-set-variable -o ../a52_bpfcheck a52_bpfcheck.c
sha256sum ../a52_bpfcheck a52_bpfcheck.c kernel_facts.h > SHA256SUMS
