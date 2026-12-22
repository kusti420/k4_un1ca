#!/usr/bin/env bash
# Host test (not shipped): the Shoal media dock lets go of its artwork once Quick Settings closes and the session ends.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
SRC="$(cd "$HERE/../.." && pwd)"
SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
JAR="$(ls -d "$SDK"/platforms/android-* | sort -V | tail -1)/android.jar"
ASM="${ASM_CLASSPATH:-/usr/share/java/gradle/lib/*}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP"/{stubs,after,agent,test}
javac -source 11 -target 11 -nowarn -cp "$JAR" -d "$TMP/stubs" $(find "$SRC/stubs" -name '*.java')
javac -source 11 -target 11 -nowarn -cp "$JAR:$TMP/stubs" -d "$TMP/after" $(find "$SRC/com" -name '*.java')
javac -nowarn -cp "$ASM" -d "$TMP/agent" "$HERE/StubAgent.java"
echo 'Premain-Class: StubAgent' > "$TMP/agent.mf"
jar cfm "$TMP/stubs-agent.jar" "$TMP/agent.mf" -C "$TMP/agent" .
javac -nowarn -cp "$TMP/after:$TMP/stubs:$JAR" -d "$TMP/test" "$HERE/ArtLifecycle.java"
java -Xmx128m -javaagent:"$TMP/stubs-agent.jar" -cp "$TMP/test:$TMP/after:$TMP/stubs:$JAR:$ASM" \
    com.android.systemui.samsung.quicksetting.shoal.ArtLifecycle after
