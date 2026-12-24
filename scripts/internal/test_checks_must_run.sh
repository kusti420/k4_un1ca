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

# A file added from prebuilts/ and then rebuilt takes that prebuilt's profile, not the source firmware's.
# The fake APK is its method list; a fake profile is that list's checksum and methods, so it only reads against its APK.
cat > "$T/fakeprofman" << 'PROFMAN'
#!/usr/bin/env bash
for A in "$@"; do
    case "$A" in
        --profile-file=*) P="${A#*=}" ;;
        --apk=*) APK="${A#*=}" ;;
        --create-profile-from=*) TXT="${A#*=}" ;;
        --reference-profile-file=*) OUT="${A#*=}" ;;
    esac
done
SUM="$(sha256sum < "$APK")"
if [ "$TXT" ]; then
    { echo "$SUM"; grep -x -F -f "$APK" "$TXT" || true; } > "$OUT"
else
    [ "$(head -n 1 "$P")" = "$SUM" ] || { echo "checksum mismatch" >&2; exit 1; }
    tail -n +2 "$P"
fi
PROFMAN
chmod +x "$T/fakeprofman"
FAKEPROF() { sha256sum < "$1" > "$1.prof"; cat "$1" >> "$1.prof"; } # <apk>

# ORIGIN <case>: the real ADD_TO_WORK_DIR and regen_app_profiles.sh; prints the resulting profiles' methods
ORIGIN()
{
    local CASE="$1" W="$T/origin" A="system/system/app/A/A.apk" B="system/system/app/B/B.apk"
    local P="$T/origin/src/prebuilts/samsung/p/system/app/A" F="$T/origin/fw/S_R"
    rm -rf "$W"; mkdir -p "$P" "$F/system/system/app/A" "$F/system/system/app/B" "$W/work/configs"
    cp -r "$T/src/scripts" "$W/src/"
    printf 'La;->source()V\n' > "$F/$A"; FAKEPROF "$F/$A"
    printf 'Lb;->source()V\n' > "$F/$B"; FAKEPROF "$F/$B"
    printf 'La;->prebuilt()V\nLa;->more()V\n' > "$P/A.apk"; FAKEPROF "$P/A.apk"
    case "$CASE" in
        missing) rm "$P/A.apk.prof" ;;
        empty) : > "$P/A.apk.prof" ;;
        nomethods) sha256sum < "$P/A.apk" > "$P/A.apk.prof" ;;
        nosource) rm "$F/$A.prof" ;;
        split) head -n 1 "$P/A.apk" > "$P/A.apk.00"; tail -n +2 "$P/A.apk" > "$P/A.apk.01"; rm "$P/A.apk" ;;
    esac
    (
        set -e
        LOG() { :; }; LOGW() { :; }; LOGE() { echo "$*"; }
        _CHECK_NON_EMPTY_PARAM() { :; }; IS_VALID_PARTITION_NAME() { [ "$1" = system ]; }; _HANDLE_SPECIAL_CHARS() { echo "$1"; }; _GET_SELINUX_LABEL() { echo x; }; EVAL() { eval "$1"; }
        SRC_DIR="$W/src" FW_DIR="$W/fw" WORK_DIR="$W/work"
        eval "$(sed -n '/^_RECORD_PREBUILT_ORIGIN()/,/^}/p; /^ADD_TO_WORK_DIR()/,/^}/p' "${D%/internal}/utils/common_utils.sh")"
        if [ "$CASE" = directory ]; then
            ADD_TO_WORK_DIR p system system/app/A 0 0 755 x
        else
            ADD_TO_WORK_DIR p system system/app/A/A.apk 0 0 644 x
        fi
        mkdir -p "$W/work/system/system/app/B"
        cp "$F/$B" "$W/work/$B"
        # "readded": a later add from the source firmware takes the record back
        [ "$CASE" != readded ] || ADD_TO_WORK_DIR S/R system system/app/A/A.apk 0 0 644 x
        echo 'Lnew;->patch()V' >> "$W/work/$A"; rm -f "$W/work/$A.prof"
        echo 'Lnew;->patch()V' >> "$W/work/$B"
    ) > /dev/null || { echo "setup failed"; return 1; }
    (
        SET_METADATA() { :; }; export -f SET_METADATA
        env SRC_DIR="$W/src" FW_DIR="$W/fw" WORK_DIR="$W/work" SOURCE_FIRMWARE=S/R/x TARGET_FIRMWARE=T/R/x \
            TARGET_CODENAME=none PROFMAN="$T/fakeprofman" bash "$D/regen_app_profiles.sh"
    ) || return 1
    for APK in "$A" "$B"; do tail -n +2 "$W/work/$APK.prof" | tr '\n' ' '; done
}
FROM_PREBUILT="La;->prebuilt()V La;->more()V Lb;->source()V"
for CASE in file split directory nosource; do
    OK "profile of a rebuilt prebuilt ($CASE)" "$FROM_PREBUILT" ORIGIN $CASE
done
OK "source profile once the source firmware's file is back" "La;->source()V Lb;->source()V" ORIGIN readded
RED "prebuilt without a profile" "Missing or empty A.apk.prof" ORIGIN missing
RED "prebuilt with an empty profile" "Missing or empty A.apk.prof" ORIGIN empty
RED "prebuilt profile without methods" "No methods in A.apk.prof" ORIGIN nomethods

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
