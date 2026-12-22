#!/usr/bin/env bash
# A build check that could not check anything must fail the build, not warn and pass.
D="$(cd "$(dirname "$0")" && pwd)"
export SRC_DIR="${D%/scripts/internal}"
T="$(mktemp -d)"
trap 'rm -rf "$T"' EXIT
mkdir -p "$T/empty" "$T/src/scripts/utils"
# the checks only take the log functions from here; the real file wants a configured build
printf 'LOG() { echo "$*"; }\nLOGW() { echo "$*"; }\nLOGE() { echo "$*"; }\n' > "$T/src/scripts/utils/build_utils.sh"
FAILS=0
RED() # <name> <text> <command>...
{
    local NAME="$1" TEXT="$2" OUT RC=0
    shift 2
    OUT="$("$@" 2>&1)" || RC=$?
    if [ "$RC" = 1 ] && [[ "$OUT" == *"$TEXT"* ]]; then
        echo "PASS $NAME"
    else
        echo "FAIL $NAME (rc $RC): $OUT"
        FAILS=$((FAILS + 1))
    fi
}
RED "SELinux check without secilc" "secilc not found" env SRC_DIR="$T/src" SECILC="$T/none" bash "$D/check_sepolicy.sh"
RED "dex check without dex2oat" "dex2oat not found" env SRC_DIR="$T/src" DEX2OAT="$T/none" bash "$D/check_dex_verify.sh"
RED "dex check with no rebuilt file" "nothing was verified" \
    python3 "$D/verify_dex.py" --dex2oat /bin/true --rom "$T/empty" --apktool-dir "$T/empty" --cache "$T/cache"
RED "dex check with a ROM without ART" "not verified" \
    python3 "$D/verify_dex.py" --dex2oat /bin/true --rom "$T/empty" --target "$T/x.jar=/system/framework/x.jar" --cache "$T/cache"
RED "invoke check with no smali" "nothing was checked" python3 "$D/check_smali_invokes.py" "$T/empty"
echo "$([ "$FAILS" = 0 ] && echo PASS || echo FAIL) checks_must_run: $FAILS failed"
[ "$FAILS" = 0 ]
