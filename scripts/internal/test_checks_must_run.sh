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

OK() # <name> <text> <command>...
{
    local NAME="$1" TEXT="$2" OUT RC=0
    shift 2
    OUT="$("$@" 2>&1)" || RC=$?
    if [ "$RC" = 0 ] && [[ "$OUT" == *"$TEXT"* ]]; then
        echo "PASS $NAME"
    else
        echo "FAIL $NAME (rc $RC): $OUT"
        FAILS=$((FAILS + 1))
    fi
}
# recorded skips: deferred ones pass, anything else stops the build
echo "/system/a.jar x (deferred)" > "$T/deferred"
{ cat "$T/deferred"; echo "saiv: model missing"; } > "$T/skipped"
SKIPS() { env SRC_DIR="$T/src" bash "$D/check_skipped_patches.sh" "$1"; }
OK "deferred change" "1 change(s) deferred" SKIPS "$T/deferred"
OK "nothing skipped" "" SKIPS "$T/none"
RED "skipped change" "saiv: model missing" SKIPS "$T/skipped"

# a patch that does not fit its file, for an app as for the framework
PATCHED() # <file text>
{
    rm -rf "$T/apk"; mkdir -p "$T/apk/system/app/A.apk/smali"
    echo "$1" > "$T/apk/system/app/A.apk/smali/A.smali"
    printf 'diff --git a/smali/A.smali b/smali/A.smali\n--- a/smali/A.smali\n+++ b/smali/A.smali\n@@ -1 +1 @@\n-old\n+new\n' > "$T/a.patch"
    (
        LOG() { echo "$*"; }; LOGW() { echo "$*"; }; LOGE() { echo "$*"; }; EVAL() { eval "$1"; }
        _CHECK_NON_EMPTY_PARAM() { [ -n "$2" ]; }
        APKTOOL_DIR="$T/apk"; OUT_DIR="$T"; WORK_DIR="$T/apk"
        source "$SRC_DIR/scripts/utils/module_utils.sh"
        DECODE_APK() { return 0; }
        cd "$T" && APPLY_PATCH "system" "system/app/A.apk" "$T/a.patch" && cat "$T/apk/system/app/A.apk/smali/A.smali"
    )
}
OK "app patch that fits" "new" PATCHED old
RED "app patch that does not fit" "Patch does not apply" PATCHED other

# app profiles: profman fails on the source profile, then on the new one
PROFILES() # <failing profman option>
{
    local W="$T/prof"
    rm -rf "$W"; mkdir -p "$W/fw/S_R/system/system/app/A" "$W/work/system/system/app/A"
    echo 1 > "$W/fw/S_R/system/system/app/A/A.apk"; echo 2 > "$W/work/system/system/app/A/A.apk"
    echo p > "$W/fw/S_R/system/system/app/A/A.apk.prof"
    printf '%s\n' '#!/bin/bash' "[[ \"\$*\" == *$1* ]] && { echo broken >&2; exit 1; }" \
        'for a in "$@"; do case $a in --reference-profile-file=*) echo n > "${a#*=}";; esac; done' \
        'echo "HLa/B;->c()V"' > "$W/profman"
    chmod +x "$W/profman"
    env SRC_DIR="$T/src" FW_DIR="$W/fw" WORK_DIR="$W/work" SOURCE_FIRMWARE=S/R/x TARGET_FIRMWARE=T/R/x \
        TARGET_CODENAME=none PROFMAN="$W/profman" bash "$D/regen_app_profiles.sh"
}
RED "source profile that cannot be read" "Failed to dump the source A.apk.prof" PROFILES --dump-classes
RED "app profile that cannot be made" "Failed to create A.apk.prof" PROFILES --create-profile

# Google APEXes: one the source has and the ROM does not
APEXES() # <apex missing from the ROM or empty>
{
    local W="$T/apex"
    rm -rf "$W"; mkdir -p "$W/fw/s/system/system/apex" "$W/work/system/system/apex"
    for N in a b; do echo $N > "$W/fw/s/system/system/apex/com.google.$N.apex"; done
    cp "$W/fw/s/system/system/apex/"* "$W/work/system/system/apex/"
    [ -z "$1" ] || rm "$W/work/system/system/apex/$1"
    (
        LOG() { echo "$*"; }; LOGW() { echo "$*"; }; ABORT() { echo "$*"; exit 1; }
        FW_DIR="$W/fw"; SOURCE_FIRMWARE_PATH=s; WORK_DIR="$W/work"
        source "$SRC_DIR/target/a52sxq/patches/play_system_updates/google_apex_guard.sh"
    )
}
OK "all Google APEXes" "2 Google APEXes are byte-identical" APEXES ""
RED "missing Google APEX" "missing from the ROM" APEXES com.google.b.apex
echo "$([ "$FAILS" = 0 ] && echo PASS || echo FAIL) checks_must_run: $FAILS failed"
[ "$FAILS" = 0 ]
