#!/usr/bin/env bash
# Host test of the Hide-my-applist list store (HideAppListStore, unica/mods/hma) and of the one-time move out of
# Settings.Secure + the keybox key sweep (SecHmaMigration, target/a52sxq/patches/first_boot_defaults): bash test/run.sh
# Both are compiled against fakes of the few android classes they touch (test/android); nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$(cd "$HERE/../../../.." && pwd)"
# Owner resolution can re-enter package filtering with the same isolated caller.
python3 - "$HERE/../smali/system/framework/services.jar/0001-Introduce-HideAppListUtils.patch" <<'PYTEST'
from pathlib import Path
import sys

lines = [line[1:].strip() for line in Path(sys.argv[1]).read_text().splitlines()
         if line.startswith("+") and line[1:].strip()]
calls = [i for i, line in enumerate(lines) if "ActivityStarter;->canHideApp(" in line]
assert len(calls) == 1, calls
i = calls[0]
# Source identity and FORWARD_RESULT can both overwrite v13. v0 is the result scratch.
assert lines[i-1] == "move/from16 v0, v20" and lines[i].startswith("invoke-virtual {v3, v0, v7}, "), lines[i]
assert lines[i+1] == "move-result v0"
# executeRequest still reads v6 (the ")" of the start log) after this hook; only v0 and v7 are free here.
hook = lines[i-3:lines.index(":hma_activity_missing", i)]
written = {line.split()[1].rstrip(",") for line in hook
           if line.startswith(("move", "iget", "sget", "const", "new-"))}
if written != {"v0", "v7"}:
    sys.exit(f"executeRequest hook writes {sorted(written)}, only v0 and v7 are free")
start = lines.index(".method public final canHideApp(ILjava/lang/String;)Z")
body = lines[start:lines.index(".end method", start)]
guard = body.index("invoke-static {p1}, Landroid/os/Process;->isIsolated(I)Z")
lookup = body.index("invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;")
if guard >= lookup:
    sys.exit("isolated caller reaches recursive getNameForUid before guard")
if (body[guard+1:guard+3] != ["move-result v0", "if-nez v0, :cond_6"]
        or "const/4 v1, 0x0" not in body[:guard]
        or body[-3:] != [":cond_6", ":goto_0", "return v1"]):
    sys.exit("isolated caller must return false without a package lookup")
PYTEST
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
javac -nowarn -source 11 -target 11 -d "$TMP" \
    $(find "$HERE/test" -name '*.java') \
    "$HERE/com/samsung/android/core/compat/HideAppListStore.java" \
    "$SRC/target/a52sxq/patches/first_boot_defaults/src/com/samsung/android/server/util/SecHmaMigration.java"
java -cp "$TMP" com.samsung.android.server.util.HmaStoreTest
java -cp "$TMP" com.samsung.android.server.util.HmaCacheTest
# visibility answers and their cost, run from the smali in the patches
PYTHONDONTWRITEBYTECODE=1 python3 "$HERE/test/hma_filter.py" "$HERE/.."
PYTHONDONTWRITEBYTECODE=1 python3 "$HERE/test/home.py" "$HERE/.."
# Who tells SecHmaHome: before a user starts, and after its services (so the role service's first grants) have started.
python3 - "$HERE/../smali/system/framework/services.jar/0001-Introduce-HideAppListUtils.patch" <<'PYTEST'
import re, sys
text = open(sys.argv[1]).read()
CALL = "SecHmaHome;->follow(Landroid/content/Context;I)V"
for name, before in (("am/UserController$Injector.smali", "SystemServiceManager;->onUser("), ("pm/UserManagerService.smali", "TimingsTraceLog;->traceEnd()V")):
    parts = [p for p in re.split(r"(?m)^diff --git ", text) if p.split("\n", 1)[0].endswith(name)]
    assert len(parts) == 1, name
    calls = [l[1:].strip() for l in parts[0].split("\n") if l[:1] in "+ " and "invoke" in l]
    at = [i for i, l in enumerate(calls) if CALL in l]
    assert len(at) == 1 and before in calls[at[0] - 1], "%s: %s" % (name, calls)
assert not re.search(r"(?m)^\+.*DefaultAppProvider;->", text), "the filter asks the role service"
PYTEST
