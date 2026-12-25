#!/usr/bin/env bash
# run.sh DECODED_SECSETTINGS: the hooks in the real class, then the memo against stand-ins for the platform.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
APK="$1" WORK="$(mktemp -d)"
trap 'rm -r -- "$WORK"' EXIT
SRC="$HERE/../src/com/samsung/android/settings/applications/cachedb/K4AppLabels.java"
mkdir -p "$WORK/cls" "$WORK/data"
# UNPATCHED=1 checks the folder as it is. Otherwise a copy gets patch.py, twice: the build may run it on its own output.
if [ -z "${UNPATCHED:-}" ]; then
	C=com/samsung/android/settings/applications/cachedb
	for d in "$APK"/smali*/; do
		n="$WORK/apk/$(basename "$d")"; mkdir -p "$n"
		if [ -d "$d$C" ]; then mkdir -p "$n/$C"; cp "$d$C"/*.smali "$n/$C/"; fi
	done
	APK="$WORK/apk"
	python3 "$HERE/../patch.py" "$APK"
	sums() { find "$APK" -type f -exec sha256sum {} + | sort; }
	once="$(sums)"; python3 "$HERE/../patch.py" "$APK"
	[ "$once" = "$(sums)" ] || { echo "FAIL: a second run changes the class"; exit 1; }
fi
python3 - "$APK" <<'PY'
import glob, sys
f, = glob.glob(sys.argv[1] + "/smali*/com/samsung/android/settings/applications/cachedb/AppListCacheIndexingManager$1.smali")
s = open(f).read()
if "->loadLabel(" in s:
    sys.exit("FAIL: every app name is read from its APK on every run")
k = "cachedb/K4AppLabels;->"
i = [s.index(x) for x in (k + "begin(", "->getPackageManager(", "->isCancelled(", k + "label(", k + "end(", '"loadAppListFromPackageManager : build count = "')]
assert i == sorted(i), i
assert len(glob.glob(sys.argv[1] + "/smali*/com/samsung/android/settings/applications/cachedb/K4AppLabels.smali")) == 1
print("ok   hooks")
PY
find "$HERE/stubs" -name '*.java' -print0 | xargs -0 javac -nowarn -d "$WORK/cls" "$HERE/T.java" "$SRC"
java -cp "$WORK/cls" T "$WORK/data"
