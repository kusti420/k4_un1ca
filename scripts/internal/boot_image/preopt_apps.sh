# SPDX-License-Identifier: GPL-3.0-or-later
# shellcheck shell=bash
#
# The app half of build_boot_image.sh (sourced by it): once the boot image and the system_server odex files are
# installed and validated, PREOPT_APPS preopts the apps (and the shared library/tool jars the source firmware preopts)
# against that boot image, into <app dir>/oat/<isa>/<name>.{odex,vdex[,art]} like the stock build.
#
# _debloat drops the source firmware's app odex files with the rest (they carry the boot classpath checksums of its
# unpatched jars), so without this step ART Service verifies/compiles every APK of the image on the first boot of
# every build (pm.dexopt.first-boot / boot-after-ota), while the setup wizard is on screen.
#
# Per file (plan: boot_image/app_contexts.py):
#  - class loader context: what PackageManager/ART Service derive on the device from the manifest and the ROM's shared
#    library definitions (the runtime rejects an odex whose stored context differs);
#  - compiler filter: the one ART Service wants on the first boot, so that it finds nothing to do:
#      dalvik.vm.systemuicompilerfilter for SystemUI (with or without a profile), else speed-profile where the ROM
#      ships <file>.prof (dex2oat falls back to verify when that profile is empty), pm.dexopt.shared for an APK that declares a shared library,
#      speed where the source firmware uses speed, verify for everything else;
#    target/<codename>/app-preopt.conf overrides it per file and can cap the total size.
# Every odex is then checked with the ART module's dexoptanalyzer (the runtime's OatFileAssistant) for that context
# and filter; one that is not reported as up to date is removed again and counted (the device then compiles that
# package as before). The build stops when the tools themselves do not work or most files fail.
#
# On the device these files are used until the package is updated from a store (its odex then lives in /data) or a
# boot classpath APEX is updated (every /system odex is then out of date, as on stock).
#
# SKIP_APP_PREOPT=true skips the step. APP_PREOPT_JOBS=<n> sets the number of parallel dex2oat runs.

# [
APP_CONF="$SRC_DIR/target/$TARGET_CODENAME/app-preopt.conf"
if [ -d "$WORK_DIR/system_ext" ] && [ ! -L "$WORK_DIR/system_ext" ]; then
    SYSTEM_EXT="$WORK_DIR/system_ext"
else
    SYSTEM_EXT="$SYSTEM/system_ext"
fi

# APP_LOCATION_INFO <dex location>
# Sets HOST_PATH (the file in the work dir), PARTITION and ENTRY (the path as fs_config names it) of a /system,
# /system_ext or /product path.
APP_LOCATION_INFO()
{
    case "$1" in
        "/system/"*)
            HOST_PATH="$SYSTEM${1#/system}"; PARTITION="system"; ENTRY="${1:1}"
            ;;
        "/system_ext/"*)
            HOST_PATH="$SYSTEM_EXT${1#/system_ext}"
            if [[ "$SYSTEM_EXT" == "$SYSTEM/"* ]]; then
                PARTITION="system"; ENTRY="system${1}"
            else
                PARTITION="system_ext"; ENTRY="${1:1}"
            fi
            ;;
        "/product/"*)
            HOST_PATH="$WORK_DIR${1}"; PARTITION="product"; ENTRY="${1:1}"
            ;;
        *)
            return 1
            ;;
    esac
}

# REMOVE_APP_ARTIFACTS
# Removes every app odex dir and the system_ext/product library ones (and their fs_config/file_context entries) from
# the work dir. /system/framework/oat is REMOVE_ARTIFACTS' own.
REMOVE_APP_ARTIFACTS()
{
    local DIR PART
    for DIR in "$SYSTEM/app" "$SYSTEM/priv-app" "$SYSTEM_EXT/app" "$SYSTEM_EXT/priv-app" \
            "$WORK_DIR/product/app" "$WORK_DIR/product/priv-app"; do
        [ -d "$DIR" ] && find "$DIR" -mindepth 2 -maxdepth 2 -type d -name "oat" -exec rm -rf {} +
    done
    rm -rf "$SYSTEM_EXT/framework/oat" "$WORK_DIR/product/framework/oat"
    for PART in "system" "system_ext" "product"; do
        [ -f "$WORK_DIR/configs/fs_config-$PART" ] || continue
        sed -i -E "\#^(system|system/system_ext|system_ext|product)/(app|priv-app)/[^/ ]+/oat[ /]#d; \#^(system/system_ext|system_ext|product)/framework/oat[ /]#d" \
            "$WORK_DIR/configs/fs_config-$PART"
        sed -i -E "\#^/(system|system/system_ext|system_ext|product)/(app|priv-app)/[^/ ]+/oat[ /]#d; \#^/(system/system_ext|system_ext|product)/framework/oat[ /]#d" \
            "$WORK_DIR/configs/file_context-$PART"
    done
}

# APP_FAIL <message>
APP_FAIL()
{
    REMOVE_APP_ARTIFACTS
    FAIL "$1"
}

# APP_CONF_VALUE <file name>
# Prints the app-preopt.conf setting of an APK/jar (nothing when it has none).
APP_CONF_VALUE()
{
    [ -f "$APP_CONF" ] || return 0
    sed -E "s/#.*//" "$APP_CONF" | NAME="$1" awk '$1 == ENVIRON["NAME"] && NF >= 2 { value = $2 } END { if (value) print value }'
}

# APP_CONF_RANK <file name>
# Prints the position of an APK/jar among the files app-preopt.conf names (1 = first), 0 when it is not named.
APP_CONF_RANK()
{
    local RANK=""
    [ -f "$APP_CONF" ] && RANK="$(sed -E "s/#.*//" "$APP_CONF" \
        | NAME="$1" awk '$1 == "budget-mb" || NF < 2 { next } { n++ } $1 == ENVIRON["NAME"] { print n; exit }')"
    echo "${RANK:-0}"
}

# APP_CONF_BUDGET
# Prints budget-mb of app-preopt.conf (nothing when it sets none).
APP_CONF_BUDGET()
{
    [ -f "$APP_CONF" ] || return 0
    sed -E "s/#.*//" "$APP_CONF" | awk '$1 == "budget-mb" { value = $2 } END { if (value != "") print value }'
}

# APP_SET_METADATA <partition> <entry> <mode>
APP_SET_METADATA()
{
    echo "$2 0 0 $3 capabilities=0x0" >> "$WORK_DIR/configs/fs_config-$1"
    echo "/$(_HANDLE_SPECIAL_CHARS "$2") u:object_r:system_file:s0" >> "$WORK_DIR/configs/file_context-$1"
}

# APP_DROP_METADATA <partition> <entry>
APP_DROP_METADATA()
{
    local FILE
    for FILE in "$WORK_DIR/configs/fs_config-$1" "$WORK_DIR/configs/file_context-$1"; do
        # (exact match on the first field: fs_config names the entry as is, file_context as an escaped /path)
        A="$2" B="/$(_HANDLE_SPECIAL_CHARS "$2")" awk '$1 != ENVIRON["A"] && $1 != ENVIRON["B"]' "$FILE" > "$FILE.tmp" \
            && mv -f "$FILE.tmp" "$FILE"
    done
}

# APP_FILTER <APK/jar in the work dir> <package> <shared library: 1|0> <source firmware's filter>
# The filter ART Service asks for on the first boot. SystemUI comes before the profile test: ART Service replaces the
# filter of SystemUI with dalvik.vm.systemuicompilerfilter whether or not a profile ships, so a speed-profile odex
# there is thrown away and SystemUI is compiled again on the phone.
APP_FILTER()
{
    if [[ "$2" == "com.android.systemui" && "$SYSTEMUI_FILTER" ]]; then
        echo "$SYSTEMUI_FILTER"
    elif [ -s "$1.prof" ]; then
        echo "speed-profile"
    elif [[ "$3" == "1" ]]; then
        echo "$SHARED_FILTER"
    elif [[ "$4" == "speed" ]]; then
        echo "speed"
    else
        echo "verify"
    fi
}

# APP_INSTALL_DIR <dex location>
# Creates the oat/<isa> dir next to an APK/jar (an app has its own, the jars of a framework dir share one).
APP_INSTALL_DIR()
{
    local HOST_PATH PARTITION ENTRY
    APP_LOCATION_INFO "$1" || return 1
    [ -d "$(dirname "$HOST_PATH")/oat/$ISA" ] && return 0
    if [ ! -d "$(dirname "$HOST_PATH")/oat" ]; then
        mkdir -p "$(dirname "$HOST_PATH")/oat" || return 1
        APP_SET_METADATA "$PARTITION" "$(dirname "$ENTRY")/oat" "755"
    fi
    mkdir "$(dirname "$HOST_PATH")/oat/$ISA" || return 1
    APP_SET_METADATA "$PARTITION" "$(dirname "$ENTRY")/oat/$ISA" "755"
}

# APP_UNINSTALL <dex location>
# Removes the odex/vdex/art of an APK/jar, and its oat dir once that is empty.
APP_UNINSTALL()
{
    local HOST_PATH PARTITION ENTRY OAT_ENTRY NAME FILE
    APP_LOCATION_INFO "$1" || return 1
    NAME="$(basename "$1")"
    NAME="${NAME%.*}"
    OAT_ENTRY="$(dirname "$ENTRY")/oat"
    for FILE in "$NAME.odex" "$NAME.vdex" "$NAME.art"; do
        rm -f "$(dirname "$HOST_PATH")/oat/$ISA/$FILE"
        APP_DROP_METADATA "$PARTITION" "$OAT_ENTRY/$ISA/$FILE"
    done
    if rmdir "$(dirname "$HOST_PATH")/oat/$ISA" 2> /dev/null; then
        rmdir "$(dirname "$HOST_PATH")/oat"
        APP_DROP_METADATA "$PARTITION" "$OAT_ENTRY/$ISA"
        APP_DROP_METADATA "$PARTITION" "$OAT_ENTRY"
    fi
}

# APP_WAIT_SLOT <max jobs>
APP_WAIT_SLOT()
{
    while [ "$(jobs -rp | wc -l)" -ge "$1" ]; do
        wait -n 2> /dev/null || true
    done
}
# ]

# APP_COMPILE <index> <location> <context> <filter> <threads>
# Compiles one APK/jar into $APP_TMP/<index>/ (status: ok/failed, filter: the filter dex2oat stored). A background job.
APP_COMPILE()
{
    local INDEX="$1" LOCATION="$2" CONTEXT="$3" FILTER="$4" THREADS="$5"
    local NAME DIR ARGS STORED
    NAME="$(basename "$LOCATION")"
    NAME="${NAME%.*}"
    DIR="$APP_TMP/$INDEX"
    mkdir -p "$DIR"
    ARGS=()
    if [[ "$FILTER" == "speed-profile" ]]; then
        ARGS+=("--profile-file=$LOCATION.prof" "--app-image-file=$DIR/$NAME.art" "--image-format=lz4")
    fi
    if RUN_TARGET "/apex/com.android.art/bin/dex2oat64" "${COMMON_ARGS[@]}" "${ARGS[@]}" \
            --dex-file="$LOCATION" --dex-location="$LOCATION" \
            --runtime-arg "-Xms$DEX2OAT_XMS" --runtime-arg "-Xmx$DEX2OAT_XMX" \
            --runtime-arg "-Xbootclasspath:$BOOTCLASSPATH" --runtime-arg "-Xbootclasspath-locations:$BOOTCLASSPATH" \
            --boot-image="/system/framework/boot.art:/system/framework/$EXTENSION.art" \
            --class-loader-context="$CONTEXT" --compiler-filter="$FILTER" \
            --compilation-reason=prebuilt --resolve-startup-const-strings=true -j"$THREADS" \
            --oat-file="$DIR/$NAME.odex" --oat-location="$(dirname "$LOCATION")/oat/$ISA/$NAME.odex" \
            &> "$DIR/dex2oat.log" && [ -s "$DIR/$NAME.odex" ] && [ -s "$DIR/$NAME.vdex" ]; then
        # dex2oat turns speed-profile into verify when the profile has nothing for this file (ART Service does the
        # same on the device): that is the filter to validate, and such an odex has no use for an app image
        STORED="$(python3 -I -B "$HELPERS/app_contexts.py" oat-header "$DIR/$NAME.odex" | sed -n "s/^compiler-filter=//p")"
        [[ "$STORED" == "speed-profile" ]] || rm -f "$DIR/$NAME.art"
        echo "${STORED:-$FILTER}" > "$DIR/filter"
        echo "ok" > "$DIR/status"
    else
        echo "failed" > "$DIR/status"
    fi
}

# APP_ANALYZE <index> <location> <context> <filter>
# Asks dexoptanalyzer whether the installed odex is up to date ($APP_TMP/<index>/analyzer: its status). A background job.
APP_ANALYZE()
{
    RUN_TARGET "/apex/com.android.art/bin/dexoptanalyzer" --dex-file="$2" --isa="$ISA" \
        --compiler-filter="$4" --class-loader-context="$3" \
        --image="/system/framework/boot.art:/system/framework/$EXTENSION.art" \
        --runtime-arg "-Xbootclasspath:$BOOTCLASSPATH" --runtime-arg "-Xbootclasspath-locations:$BOOTCLASSPATH" \
        --runtime-arg -Xgc:CC &> "$APP_TMP/$1/dexoptanalyzer.log"
    echo "$?" > "$APP_TMP/$1/analyzer"
}

# PREOPT_APPS
# Runs in build_boot_image.sh's environment: its sysroot, RUN_TARGET, COMMON_ARGS, classpaths and device props.
PREOPT_APPS()
{
    local APP_TMP="$TMP/apps"
    local APP_START SOURCE_DIR SYSTEMUI_FILTER SHARED_FILTER APP_JOBS PART FILE DIR INDEX NAME
    local KIND LOCATION CONTEXT SOURCE_FILTER DEX_SIZE PACKAGE SHARED FILTER VALUE WEIGHT THREADS RESULT SIZE RANK
    local HOST_PATH PARTITION ENTRY BUDGET_MB SUMMARY
    local PLANNED=0 SKIPPED=0 COMPILED=0 FAILED=0 VALID=0 REJECTED=0 DROPPED=0 TOTAL_SIZE=0

    if [[ "$SKIP_APP_PREOPT" == "true" ]]; then
        LOGW "SKIP_APP_PREOPT=true, ART Service will verify/compile every app on the first boot"
        return 0
    fi

    APP_START="$(date +%s)"
    mkdir -p "$APP_TMP"
    # The plan and the tools resolve /system_ext, /product, /vendor and /odm like the device
    ln -sfn "$SYSTEM_EXT" "$SYSROOT/system_ext"
    for PART in "product" "vendor" "odm"; do
        [ -d "$WORK_DIR/$PART" ] && ln -sfn "$WORK_DIR/$PART" "$SYSROOT/$PART"
    done

    SOURCE_DIR="$FW_DIR/$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")"
    [ -d "$SOURCE_DIR/system" ] || SOURCE_DIR=""
    python3 -I -B "$HELPERS/app_contexts.py" plan "$SYSROOT" "$SDK" "$BOOTCLASSPATH" \
        "$(JOIN ":" "${SSCP[@]}" "${STANDALONE[@]}")" "$SOURCE_DIR" > "$APP_TMP/plan.txt" \
        || APP_FAIL "Failed to plan the app preopt"

    SYSTEMUI_FILTER="$(GET_DEVICE_PROP "dalvik.vm.systemuicompilerfilter")"
    SHARED_FILTER="$(GET_DEVICE_PROP "pm.dexopt.shared" "speed")"
    APP_JOBS="${APP_PREOPT_JOBS:-$(( ($(nproc) + 1) / 2 ))}"
    [[ "$APP_JOBS" =~ ^[1-9][0-9]*$ ]] || APP_FAIL "APP_PREOPT_JOBS is not a number"

    # Compiler filter of every file; the compiled and the big ones go first (they take the longest)
    : > "$APP_TMP/jobs.txt"
    while IFS=$'\t' read -r KIND LOCATION CONTEXT SOURCE_FILTER DEX_SIZE PACKAGE SHARED; do
        if [[ "$KIND" == "skip" ]]; then
            LOG "- Not preopting $LOCATION: $CONTEXT"
            SKIPPED=$((SKIPPED + 1))
            continue
        fi
        APP_LOCATION_INFO "$LOCATION" || APP_FAIL "Unexpected dex location $LOCATION"
        [ -f "$HOST_PATH" ] || APP_FAIL "$LOCATION is not in the work dir"
        FILTER="$(APP_FILTER "$HOST_PATH" "$PACKAGE" "$SHARED" "$SOURCE_FILTER")"
        VALUE="$(APP_CONF_VALUE "$(basename "$LOCATION")")"
        case "$VALUE" in
            "" | "default")
                ;;
            "skip")
                LOG "- Not preopting $LOCATION: app-preopt.conf"
                SKIPPED=$((SKIPPED + 1))
                continue
                ;;
            "verify" | "speed" | "everything")
                FILTER="$VALUE"
                ;;
            "speed-profile")
                [ -s "$HOST_PATH.prof" ] || APP_FAIL "app-preopt.conf: speed-profile for $LOCATION, which has no .prof"
                FILTER="$VALUE"
                ;;
            *)
                APP_FAIL "app-preopt.conf: unknown setting \"$VALUE\" for $(basename "$LOCATION")"
                ;;
        esac
        WEIGHT="$DEX_SIZE"
        [[ "$FILTER" == "verify" ]] || WEIGHT=$((DEX_SIZE * 20))
        printf "%s\t%s\t%s\t%s\t%s\n" "$WEIGHT" "$LOCATION" "$CONTEXT" "$FILTER" "$DEX_SIZE" >> "$APP_TMP/jobs.txt"
        PLANNED=$((PLANNED + 1))
    done < "$APP_TMP/plan.txt"
    [ "$PLANNED" -gt 0 ] || APP_FAIL "The app preopt plan is empty"
    sort -t $'\t' -k 1,1nr -k 2,2 "$APP_TMP/jobs.txt" | cut -f 2- | nl -n ln -w 1 -s $'\t' > "$APP_TMP/sorted.txt"

    LOG "- Compiling $PLANNED apps and library jars ($APP_JOBS jobs)"
    while IFS=$'\t' read -r INDEX LOCATION CONTEXT FILTER DEX_SIZE; do
        APP_WAIT_SLOT "$APP_JOBS"
        # dex2oat's own threads: the few big/compiled files finish sooner, the many small ones run side by side
        THREADS=2
        [[ "$FILTER" != "verify" || "$DEX_SIZE" -gt 20000000 ]] && THREADS=8
        APP_COMPILE "$INDEX" "$LOCATION" "$CONTEXT" "$FILTER" "$THREADS" &
    done < "$APP_TMP/sorted.txt"
    wait

    # Install the ones that compiled
    while IFS=$'\t' read -r INDEX LOCATION CONTEXT FILTER DEX_SIZE; do
        if [[ "$(cat "$APP_TMP/$INDEX/status" 2> /dev/null)" != "ok" ]]; then
            LOGW "dex2oat failed for $LOCATION ($FILTER): $(grep -v "Unexpected register location" "$APP_TMP/$INDEX/dex2oat.log" 2> /dev/null | tail -n 1 | cut -c 1-300)"
            FAILED=$((FAILED + 1))
            continue
        fi
        APP_INSTALL_DIR "$LOCATION" || APP_FAIL "Failed to create the oat dir of $LOCATION"
        APP_LOCATION_INFO "$LOCATION"
        for FILE in "$APP_TMP/$INDEX/"*.odex "$APP_TMP/$INDEX/"*.vdex "$APP_TMP/$INDEX/"*.art; do
            [ -f "$FILE" ] || continue
            NAME="$(basename "$FILE")"
            cp "$FILE" "$(dirname "$HOST_PATH")/oat/$ISA/$NAME" || APP_FAIL "Failed to install $NAME"
            APP_SET_METADATA "$PARTITION" "$(dirname "$ENTRY")/oat/$ISA/$NAME" "644"
        done
        COMPILED=$((COMPILED + 1))
    done < "$APP_TMP/sorted.txt"
    [ "$COMPILED" -gt 0 ] || APP_FAIL "dex2oat failed for every app (BOOT_IMAGE_LOG_DIR keeps the logs)"

    # Validate: the runtime's own check, with the context and the filter the device asks for
    LOG "- Checking $COMPILED app odex files with the ART module's dexoptanalyzer"
    while IFS=$'\t' read -r INDEX LOCATION CONTEXT FILTER DEX_SIZE; do
        [[ "$(cat "$APP_TMP/$INDEX/status")" == "ok" ]] || continue
        APP_WAIT_SLOT "$(nproc)"
        APP_ANALYZE "$INDEX" "$LOCATION" "$CONTEXT" "$(cat "$APP_TMP/$INDEX/filter")" &
    done < "$APP_TMP/sorted.txt"
    wait

    : > "$APP_TMP/valid.txt"
    while IFS=$'\t' read -r INDEX LOCATION CONTEXT FILTER DEX_SIZE; do
        [[ "$(cat "$APP_TMP/$INDEX/status")" == "ok" ]] || continue
        RESULT="$(cat "$APP_TMP/$INDEX/analyzer" 2> /dev/null)"
        if [[ "$RESULT" != "0" ]]; then
            LOGW "dexoptanalyzer rejects the odex of $LOCATION (status ${RESULT:-none}), removing it"
            APP_UNINSTALL "$LOCATION"
            REJECTED=$((REJECTED + 1))
            continue
        fi
        SIZE="$(cat "$APP_TMP/$INDEX/"*.odex "$APP_TMP/$INDEX/"*.vdex "$APP_TMP/$INDEX/"*.art 2> /dev/null | wc -c)"
        printf "%s\t%s\t%s\n" "$SIZE" "$LOCATION" "$(cat "$APP_TMP/$INDEX/filter")" >> "$APP_TMP/valid.txt"
        TOTAL_SIZE=$((TOTAL_SIZE + SIZE))
        VALID=$((VALID + 1))
    done < "$APP_TMP/sorted.txt"
    # A few files that do not compile or validate are those files' problem; most of them is a broken setup
    [ "$((VALID * 2))" -ge "$PLANNED" ] \
        || APP_FAIL "Only $VALID of $PLANNED app odex files are valid ($FAILED failed to compile, $REJECTED rejected)"

    # Size budget: the biggest files app-preopt.conf does not name lose their odex first, then the named ones from
    # the bottom of the conf
    BUDGET_MB="$(APP_CONF_BUDGET)"
    if [ "$BUDGET_MB" ]; then
        [[ "$BUDGET_MB" =~ ^[0-9]+$ ]] || APP_FAIL "app-preopt.conf: budget-mb is not a number"
        if [ "$TOTAL_SIZE" -gt "$((BUDGET_MB * 1024 * 1024))" ]; then
            while IFS=$'\t' read -r SIZE LOCATION FILTER; do
                RANK="$(APP_CONF_RANK "$(basename "$LOCATION")")"
                # unnamed: biggest first; named: last one first
                if [[ "$RANK" == "0" ]]; then
                    printf "0\t%s\t%s\t%s\n" "$(( (1 << 40) - SIZE ))" "$SIZE" "$LOCATION"
                else
                    printf "1\t%s\t%s\t%s\n" "$((100000 - RANK))" "$SIZE" "$LOCATION"
                fi
            done < "$APP_TMP/valid.txt" | sort -t $'\t' -k 1,1n -k 2,2n -k 4,4 > "$APP_TMP/drop.txt"
            while IFS=$'\t' read -r KIND RANK SIZE LOCATION; do
                [ "$TOTAL_SIZE" -gt "$((BUDGET_MB * 1024 * 1024))" ] || break
                LOGW "Over the $BUDGET_MB MB app preopt budget, removing the odex of $LOCATION ($((SIZE / 1024)) KiB)"
                APP_UNINSTALL "$LOCATION"
                TOTAL_SIZE=$((TOTAL_SIZE - SIZE))
                VALID=$((VALID - 1))
                DROPPED=$((DROPPED + 1))
            done < "$APP_TMP/drop.txt"
        fi
    fi

    # (kept with BOOT_IMAGE_LOG_DIR: the plan, the jobs, what stayed, and the tool logs of what did not)
    cp "$APP_TMP/plan.txt" "$TMP/app-plan.log"
    cp "$APP_TMP/sorted.txt" "$TMP/app-jobs.log"
    cp "$APP_TMP/valid.txt" "$TMP/app-valid.log"
    for DIR in "$APP_TMP"/*/; do
        [[ "$(cat "$DIR/status" 2> /dev/null)" == "ok" && "$(cat "$DIR/analyzer" 2> /dev/null)" == "0" ]] && continue
        INDEX="$(basename "$DIR")"
        [ -f "$DIR/dex2oat.log" ] && cp "$DIR/dex2oat.log" "$TMP/app-$INDEX-dex2oat.log"
        [ -f "$DIR/dexoptanalyzer.log" ] && cp "$DIR/dexoptanalyzer.log" "$TMP/app-$INDEX-dexoptanalyzer.log"
    done

    SUMMARY="$VALID of $PLANNED odex files in place ($((TOTAL_SIZE / 1024 / 1024)) MiB, $(( $(date +%s) - APP_START )) s)"
    SUMMARY+=", $FAILED failed to compile, $REJECTED rejected by dexoptanalyzer, $DROPPED over budget, $SKIPPED not preopted"
    LOG "- App preopt: $SUMMARY"
}
