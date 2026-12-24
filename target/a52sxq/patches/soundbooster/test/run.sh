#!/usr/bin/env bash
# 1. The patch takes SoundBoosterEQ, and nothing else, out of the stage policy. 2. That EQ really is flat with the A52s tuning
# (runs the ROM's own library under qemu-aarch64 on computed tones, no sound). Real files: SB_OUT, default <repo>/out.
set -eu
MODPATH="$(cd "$(dirname "$0")/.." && pwd)"; REPO="$(cd "$MODPATH/../../../.." && pwd)"
OUT="${SB_OUT:-$REPO/out}"; DONOR="$OUT/fw/SM-S948B_EUX"; STOCK="$OUT/fw/SM-A528B_BTU"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
LOG() { :; }; ABORT() { echo "ABORT: $*" >&2; exit 1; }; ADD_TO_WORK_DIR() { :; }
WORK_DIR="$T/w"; TARGET_FIRMWARE=x; P="$WORK_DIR/system/system/etc/stage_policy.conf"; mkdir -p "$(dirname "$P")"
printf '%s\n' 'postfx STAGE_EFFECT_SOUNDBOOSTER|STAGE_EFFECT_SOUNDBOOSTER_EQ' 'integ-post STAGE_EFFECT_SOUNDBOOSTER_EQ' \
    'postfx STAGE_EFFECT_SOUNDBOOSTER:lazy|STAGE_EFFECT_SOUNDBOOSTER_EQ:lazy' 'integ-post STAGE_EFFECT_ADAPTSOUND|STAGE_EFFECT_SOUNDBOOSTER_EQ' \
    'prefx STAGE_EFFECT_SOUNDBOOSTER_EQ|STAGE_EFFECT_DOLBY' 'integ-pre STAGE_EFFECT_SOUNDBOOSTER|STAGE_EFFECT_SOUNDALIVE_PLUS' \
    'integ-pre STAGE_EFFECT_SOUNDBOOSTER' > "$P"
( . "$MODPATH/customize.sh" )
printf '%s\n' 'postfx STAGE_EFFECT_SOUNDBOOSTER' 'integ-post STAGE_EFFECT_SOUNDBOOSTER' 'postfx STAGE_EFFECT_SOUNDBOOSTER:lazy' \
    'integ-post STAGE_EFFECT_ADAPTSOUND|STAGE_EFFECT_SOUNDBOOSTER' 'prefx STAGE_EFFECT_DOLBY' \
    'integ-pre STAGE_EFFECT_SOUNDALIVE_PLUS' 'integ-pre STAGE_EFFECT_NONE' | diff - "$P"
if ( . "$MODPATH/customize.sh" ) 2>/dev/null; then echo "FAIL: a policy without the stage must stop the build"; exit 1; fi
if [ ! -f "$DONOR/system/system/etc/stage_policy.conf" ]; then echo "SKIPPED PART: no extracted firmware in $OUT"; exit 0; fi
R="$DONOR/system/system/etc/stage_policy.conf"; cp "$R" "$P"; ( . "$MODPATH/customize.sh" )
norm() { sed -E -e '/integ-(pre|post)/d' -e 's/\|?STAGE_EFFECT_(SOUNDBOOSTER_EQ|NONE)(:lazy)?//g' "$1"; }
diff <(norm "$R") <(norm "$P"); [ "$(wc -l < "$R")" = "$(wc -l < "$P")" ]
if grep -q SOUNDBOOSTER_EQ "$STOCK/system/system/etc/stage_policy.conf"; then echo "FAIL: stock has the stage"; exit 1; fi
if ! { command -v qemu-aarch64 && command -v clang && command -v ld.lld; } >/dev/null; then echo "SKIPPED PART: qemu-aarch64, clang or lld missing"; exit 0; fi
response() { # VENDOR_DIR: gain in dB per tone at three volumes
    mkdir -p "$T/$2"; ln -sfn "$DONOR/system/system" "$T/$2/system"; ln -sfn "$1" "$T/$2/vendor"
    local b="$DONOR/system/system/lib64/bootstrap"
    clang --target=aarch64-linux-android30 -w -O1 -fno-builtin -fno-stack-protector -fPIE -pie -nostdlib -fuse-ld=lld \
        -Wl,--export-dynamic -Wl,-dynamic-linker,/system/bin/bootstrap/linker64 -DROOT="\"$T/$2\"" \
        "$MODPATH/test/effect_response.c" "$b/libc.so" "$b/libm.so" "$b/libdl.so" -o "$T/$2/h"
    for v in 1.0 0.05 0.005; do
        timeout 100 qemu-aarch64 -L "$T/$2" -E LD_LIBRARY_PATH=/system/lib64/bootstrap:/system/lib64 "$T/$2/h" 1 $v -10 -2108 2>&1 | grep -aE '^ 100:'
    done
}
peak() { grep -oE ':[+-][0-9.]+' | tr -d ':+-' | sort -g | tail -1; }
A=$(response "$STOCK/vendor" a52s | tee "$T/a" | peak); D=$(response "$DONOR/vendor" s26 | peak)
[ "$(wc -l < "$T/a")" = 3 ] || { echo "FAIL: no response measured"; exit 1; }
awk -v a="$A" -v d="$D" 'BEGIN{ if (a > 0.1) { print "FAIL: the EQ is not flat with the A52s tuning: " a " dB"; exit 1 }
    if (d < 3) { print "FAIL: control: the EQ does nothing with the S26 tuning either"; exit 1 } }'
echo "PASS: SoundBoosterEQ removed; it changes the A52s sound by at most $A dB (S26 tuning: $D dB)"
