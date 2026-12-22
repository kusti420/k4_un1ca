#!/usr/bin/env bash
set -euo pipefail
app="$(cd "$(dirname "$0")/../app" && pwd)"
# FileChannel locking must remain available for independent user processes.
grep -Fqx '(allow @DOMAIN@ abyss_data_file (file (read write create getattr setattr unlink rename open lock)))' "$app/../sepolicy/abyss_entry.cil"
# A new manifest process would also need a review of the activity lifetimes.
if grep -q "android:process=" "$app/AndroidManifest.xml"; then
    echo "Recheck ModuleStore writer coordination for multiple processes" >&2
    exit 1
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
javac -J-XX:ActiveProcessorCount=1 --release 17 -d "$tmp" \
    "$app/src/com/android/internal/ichthys/config/"*.java \
    "$app/src/org/ichthys/abyss/"{ModuleStore,ModuleSpec,ModulePackage,SshSig,ModJson}.java \
    "$app/../test/ModuleStoreRace.java" "$app/../test/ModuleChoices.java"
java -XX:ActiveProcessorCount=1 -cp "$tmp" org.ichthys.abyss.ModuleChoices
java -XX:ActiveProcessorCount=1 -cp "$tmp" org.ichthys.abyss.ModuleStoreRace "$tmp/root"
python3 -B "$app/../test/module_details.py" "$tmp"
