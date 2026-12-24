#!/usr/bin/env bash
# Regenerates save_smali/ (SlowMoCapture, SlowMoExport, TimeStretch) from the Java sources here: the recipe at the top of
# SlowMoRouter.java, but dexed with desugaring (SlowMoExport.java says why). SlowMoRouter.smali is not touched.
# OUT_SMALI=DIR writes somewhere else.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC_DIR="${SRC_DIR:-$(cd "$HERE/../../../.." && pwd)}"
OUT_SMALI="${OUT_SMALI:-$HERE/save_smali}"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$(ls -d "$SDK"/build-tools/* | sort -V | tail -1)"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/cls" "$TMP/dex" "$TMP/stub/com/samsung/android/media" "$TMP/stub/android/app" "$TMP/stub/android/os" "$TMP/ref" "$OUT_SMALI"
# what SlowMoRouter.java needs to compile; the framework has the real ones, nothing of this is packaged
echo 'package com.samsung.android.media; public class SemMediaPlayer { public native android.media.PlaybackParams getPlaybackParams(); public native void setPlaybackParams(android.media.PlaybackParams p); public native void setVideoFrcDirect(int a, float b, boolean c); }' > "$TMP/stub/com/samsung/android/media/SemMediaPlayer.java"
echo 'package android.app; public class ActivityThread { public static native String currentPackageName(); public static native Application currentApplication(); }' > "$TMP/stub/android/app/ActivityThread.java"
echo 'package android.os; public class SystemProperties { public static native int getInt(String k, int d); }' > "$TMP/stub/android/os/SystemProperties.java"
echo 'package android.os; public class ServiceManager { public static native IBinder checkService(String n); }' > "$TMP/stub/android/os/ServiceManager.java"
javac -nowarn -source 11 -target 11 -cp "$JAR" -d "$TMP/ref" $(find "$TMP/stub" -name '*.java') "$HERE"/SlowMo*.java "$HERE/TimeStretch.java" 2> "$TMP/javac.log" || { cat "$TMP/javac.log"; exit 1; }
javac -nowarn -g:none -XDstringConcat=inline -source 11 -target 11 -implicit:none -cp "$JAR:$TMP/ref" -d "$TMP/cls" \
    "$HERE/SlowMoCapture.java" "$HERE/SlowMoExport.java" "$HERE/TimeStretch.java"
"$BT/d8" --release --min-api 34 --lib "$JAR" --classpath "$TMP/ref" --output "$TMP/dex" $(find "$TMP/cls" -name '*.class')
java -cp "$SRC_DIR/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main d -o "$TMP/smali" "$TMP/dex/classes.dex"
python3 -I - "$TMP/smali/com/samsung/android/media/slowmo" "$OUT_SMALI" <<'PY'
import pathlib, re, sys
src, dst = map(pathlib.Path, sys.argv[1:])
new = {f.name for f in src.glob("*.smali")}
assert new and all(n.startswith(("SlowMoCapture", "SlowMoExport", "TimeStretch")) for n in new), new
for f in dst.glob("*.smali"):
    if f.name not in new:
        f.unlink()
flags = r"(?:(?:public|private|protected|static|final|synchronized|bridge|varargs|native|abstract|strictfp|synthetic|constructor|volatile|transient|enum|declared-synchronized) )*"
for f in src.glob("*.smali"):
    text = re.sub(r"^(\.(?:method|field) " + flags + r")(?=\S)", r"\1blacklist ", f.read_text(), flags=re.M)
    (dst / f.name).write_text(text)
PY
