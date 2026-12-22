#!/usr/bin/env bash
# apex_check.sh <com.android.bt.apex>: BtHeadSar calls BluetoothAdapter.setBtSarBackOff, a Samsung method of the
# framework-bluetooth.jar inside the APEX. Fails unless that jar has it and the Bluetooth library its native end.
set -euo pipefail
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
unzip -q "$1" apex_payload.img -d "$T"
for f in /javalib/framework-bluetooth.jar /lib64/libbluetooth_jni.so; do
    # debugfs exits 0 when the file is missing, so look at what it wrote
    debugfs -R "dump $f $T/${f##*/}" "$T/apex_payload.img" > "$T/log" 2>&1 || { cat "$T/log"; exit 1; }
    [ -s "$T/${f##*/}" ] || { cat "$T/log"; echo "$f not found in $1"; exit 1; }
done
unzip -p "$T/framework-bluetooth.jar" 'classes*.dex' > "$T/fb.dex"
grep -qaF setBtSarBackOff "$T/fb.dex" || { echo "framework-bluetooth.jar has no setBtSarBackOff"; exit 1; }
grep -qaF setBtSarBackoffNative "$T/libbluetooth_jni.so" || { echo "libbluetooth_jni.so has no setBtSarBackoffNative"; exit 1; }
