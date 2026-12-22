#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Preopts the boot classpath and the system_server jars into /system, with the layout the stock build uses:
#  - /system/framework/arm64/boot*.{art,oat} + /system/framework/boot*.vdex (arm64/*.vdex link to them): the primary
#    boot image (ART module, framework and i18n jars, one component per jar) and its mainline extension
#    boot-framework-adservices.* (the boot jars of all other APEXes);
#  - /system/framework/oat/arm64/*.{odex,vdex,art}: every SYSTEMSERVERCLASSPATH and STANDALONE_SYSTEMSERVER_JARS jar.
#
# _debloat drops the source device's files: they were compiled from the unpatched jars, for its CPU and for the
# userfaultfd GC that the 5.4 kernel lacks. Without any, odrefresh compiles all of it into
# /data/misc/apexdata/com.android.art/dalvik-cache on the first boot of every build, and on a phone with the factory
# ART module every app then maps its boot image from /data where stock maps /system.
#
# How: the dex2oat64 of the ART module this ROM ships runs under qemu-aarch64 (user mode) with that module's own
# libraries, on the final jars of this build, with the device's dalvik.vm.* props and the odrefresh/stock options, so
# oat version, read barrier (CC) config, APEX versions and dex checksums are exactly what the device's runtime checks.
# Every stage is then validated with the same module: its dalvikvm64 must map every boot image component (the runtime
# drops any component whose checksums, oat version, APEX versions or GC config do not match) and its dexoptanalyzer
# must report every system_server odex as up to date. If anything fails, all artifacts are removed and the build stops.
#
# On the device, odrefresh only uses /system artifacts while the ART module is the factory one (the mainline extension
# and the system_server odex only while every APEX is): after a Play update it compiles into /data exactly as before,
# which is also what stock does. A /system image that does not match is rejected by the runtime, never run.
#
# With the boot image in place, boot_image/preopt_apps.sh preopts the apps against it (see there).
#
# Needs qemu-aarch64. SKIP_BOOT_IMAGE=true builds without it (odrefresh then compiles everything on the device, and
# ART Service every app); SKIP_APP_PREOPT=true only leaves out the apps.

# [
source "$SRC_DIR/scripts/utils/build_utils.sh" || exit 1

SYSTEM="$WORK_DIR/system/system"
HELPERS="$SRC_DIR/scripts/internal/boot_image"
ISA="arm64"

# REMOVE_ARTIFACTS
# Removes every preopted boot classpath/system_server file (and its fs_config/file_contexts entries) from the work dir.
REMOVE_ARTIFACTS()
{
    # (the source firmware's boot*.vdex.fsv_meta fs-verity metadata go too: they describe its vdex files)
    rm -rf "$SYSTEM/framework/$ISA" "$SYSTEM/framework/oat"
    find "$SYSTEM/framework" -maxdepth 1 \( -name "boot*.vdex" -o -name "boot*.vdex.fsv_meta" \) -delete
    sed -i -E "\#^system/framework/($ISA|oat)[ /]#d; \#^system/framework/boot[^ /]*\.vdex(\.fsv_meta)? #d" \
        "$WORK_DIR/configs/fs_config-system"
    sed -i -E "\#^/system/framework/($ISA|oat)[ /]#d; \#^/system/framework/boot[^ /]*\\\\\.vdex(\\\\\.fsv_meta)? #d" \
        "$WORK_DIR/configs/file_context-system"
}

# FAIL <message>
FAIL()
{
    LOGE "$1"
    REMOVE_ARTIFACTS
    exit 1
}

# The build prop files in the order init loads them (a later definition overrides an earlier one)
PROP_FILES=(
    "$SYSTEM/etc/prop.default" "$SYSTEM/build.prop" "$SYSTEM/system_ext/etc/build.prop"
    "$WORK_DIR/system_ext/etc/build.prop" "$WORK_DIR/vendor/default.prop" "$WORK_DIR/vendor/build.prop"
    "$WORK_DIR/odm/etc/build.prop" "$WORK_DIR/product/etc/build.prop"
)

# GET_DEVICE_PROP <prop> [default]
# Value of a build prop as init sets it.
GET_DEVICE_PROP()
{
    local VALUE
    VALUE="$(cat "${PROP_FILES[@]}" 2> /dev/null | sed -n "s/^$1=//p" | tail -n 1)"
    echo "${VALUE:-$2}"
}

# EXTRACT_APEX <apex> <output dir>
# Extracts the payload of an APEX into <output dir>: everything for the modules whose tools/libraries are run here,
# the manifest, etc and javalib for all others. Prints the module name.
EXTRACT_APEX()
{
    local APEX="$1"
    local OUT="$2"
    local PAYLOAD="$OUT.tmp/payload.img"
    local NAME ITEM

    mkdir -p "$OUT" "$OUT.tmp"
    if unzip -l "$APEX" "original_apex" &> /dev/null; then
        unzip -p "$APEX" "original_apex" > "$OUT.tmp/original_apex" || return 1
        unzip -p "$OUT.tmp/original_apex" "apex_payload.img" > "$PAYLOAD" || return 1
        rm -f "$OUT.tmp/original_apex"
    else
        unzip -p "$APEX" "apex_payload.img" > "$PAYLOAD" || return 1
    fi

    _EXTRACT()
    {
        if [[ "$(xxd -p -s 1024 -l 4 "$PAYLOAD")" == "e2e1f5e0" ]]; then
            # extract.erofs writes into <outdir>/<image name up to the first dot>/, next to a config dir
            if [[ "$1" == "/" ]]; then
                extract.erofs -i "$PAYLOAD" -x -s -o "$OUT.tmp/erofs" &> /dev/null
            else
                extract.erofs -i "$PAYLOAD" -X "$1" -s -o "$OUT.tmp/erofs" &> /dev/null
            fi
            [ -d "$OUT.tmp/erofs/payload" ] && cp -a "$OUT.tmp/erofs/payload/." "$OUT"
            rm -rf "$OUT.tmp/erofs"
        else
            debugfs -R "rdump $1 $OUT" "$PAYLOAD" &> /dev/null
        fi
    }

    _EXTRACT "/apex_manifest.pb"
    if [ -f "$OUT/apex_manifest.pb" ]; then
        NAME="$(python3 -I "$HELPERS/classpaths.py" --apex-name "$OUT/apex_manifest.pb")"
    fi
    if [ "$NAME" ]; then
        case "$NAME" in
            "com.android.art" | "com.android.runtime" | "com.android.os.statsd" | "com.android.i18n")
                _EXTRACT "/"
                ;;
            *)
                for ITEM in "/etc" "/javalib"; do
                    _EXTRACT "$ITEM"
                done
                ;;
        esac
    fi
    rm -rf "$OUT.tmp"
    [ "$NAME" ] && echo "$NAME"
}

# RUN_TARGET <binary> <arg>...
# Runs an arm64 binary of the sysroot (a path as seen on the device) under qemu with the ART module's linker
# config. Device paths (/system, /apex/<name>) resolve to the work dir and the extracted APEXes.
RUN_TARGET()
{
    local BIN="$1"
    shift
    "$QEMU" -L "$SYSROOT" -E LD_LIBRARY_PATH="$TARGET_LIBS" -E LD_PRELOAD="$TMP/art_host_shim.so" \
        -E ART_HOST_PROPS="$TMP/build.prop" \
        -E ANDROID_LOG_TAGS="*:w" -E ANDROID_ROOT="${TARGET_ANDROID_ROOT:-/system}" \
        -E ANDROID_ART_ROOT="/apex/com.android.art" -E ANDROID_I18N_ROOT="/apex/com.android.i18n" \
        -E ANDROID_TZDATA_ROOT="/apex/com.android.tzdata" -E ANDROID_DATA="$TMP/data" \
        "$SYSROOT/apex/com.android.runtime/bin/linker64" "$BIN" "$@"
}

# JOIN <separator> <item>...
JOIN()
{
    local IFS="$1"
    shift
    echo "$*"
}

# ODEX_NAME <jar location>
# Stock/odrefresh file name of a system_server jar's odex in /system/framework/oat/<isa> (without extension).
ODEX_NAME()
{
    if [[ "$1" == "/apex/"* ]]; then
        local NAME="${1:1}"
        echo "${NAME//\//@}@classes"
    else
        basename "$1" ".jar"
    fi
}

# SET_ARTIFACT_METADATA <path relative to the system partition root>
SET_ARTIFACT_METADATA()
{
    local MODE="644"
    [ -d "$SYSTEM/$1" ] && MODE="755"
    echo "system/$1 0 0 $MODE capabilities=0x0" >> "$WORK_DIR/configs/fs_config-system"
    echo "/system/$(_HANDLE_SPECIAL_CHARS "$1") u:object_r:system_file:s0" >> "$WORK_DIR/configs/file_context-system"
}
# ]

# REMOVE_APP_ARTIFACTS, PREOPT_APPS
source "$HELPERS/preopt_apps.sh" || exit 1

REMOVE_ARTIFACTS
REMOVE_APP_ARTIFACTS

if [[ "$SKIP_BOOT_IMAGE" == "true" ]]; then
    LOGW "SKIP_BOOT_IMAGE=true, odrefresh will compile the boot classpath and system_server on the device"
    exit 0
fi

QEMU="${QEMU_AARCH64:-$(command -v qemu-aarch64)}"
[ -x "$QEMU" ] || FAIL "qemu-aarch64 not found (install qemu-user, set QEMU_AARCH64, or SKIP_BOOT_IMAGE=true)"

# On this kernel the runtime always uses the CC collector. odrefresh ignores /system artifacts when the build claims
# the userfaultfd GC (CheckBuildUserfaultFdGc), so with that prop set they would never be used.
if [[ "$(GET_DEVICE_PROP "ro.dalvik.vm.enable_uffd_gc" "false")" != "false" ]]; then
    LOGW "ro.dalvik.vm.enable_uffd_gc is not false, odrefresh would not use preopted files: skipping them"
    exit 0
fi

ISA_VARIANT="$(GET_DEVICE_PROP "dalvik.vm.isa.$ISA.variant" "generic")"
ISA_FEATURES="$(GET_DEVICE_PROP "dalvik.vm.isa.$ISA.features" "default")"
IMAGE_XMS="$(GET_DEVICE_PROP "dalvik.vm.image-dex2oat-Xms" "64m")"
IMAGE_XMX="$(GET_DEVICE_PROP "dalvik.vm.image-dex2oat-Xmx" "512m")"
DEX2OAT_XMS="$(GET_DEVICE_PROP "dalvik.vm.dex2oat-Xms" "64m")"
DEX2OAT_XMX="$(GET_DEVICE_PROP "dalvik.vm.dex2oat-Xmx" "512m")"
SYSTEM_SERVER_FILTER="$(GET_DEVICE_PROP "dalvik.vm.systemservercompilerfilter")"
SDK="$(GET_DEVICE_PROP "ro.build.version.sdk")"
CODENAME="$(GET_DEVICE_PROP "ro.build.version.codename" "REL")"
PROFILE_CODE="--no-allow-profile-code"
[[ "$(GET_DEVICE_PROP "dalvik.vm.allow_profile_code" "false")" == "true" ]] && PROFILE_CODE="--allow-profile-code"
[[ "$SDK" =~ ^[0-9]+$ ]] || FAIL "Could not read ro.build.version.sdk"

TMP="$(mktemp -d)"
# BOOT_IMAGE_LOG_DIR=<dir> keeps the tool logs
trap '[ "$BOOT_IMAGE_LOG_DIR" ] && mkdir -p "$BOOT_IMAGE_LOG_DIR" && cp "$TMP/"*.log "$BOOT_IMAGE_LOG_DIR/" && ls -lR "$TMP/out" > "$BOOT_IMAGE_LOG_DIR/out.txt"; [ "$BOOT_IMAGE_KEEP_TMP" ] && echo "kept $TMP" || rm -rf "$TMP"' EXIT
SYSROOT="$TMP/sysroot"
OUT="$TMP/out"
mkdir -p "$SYSROOT/apex" "$SYSROOT/linkerconfig" "$SYSROOT/hostroot/etc" "$OUT" "$TMP/data/dalvik-cache/$ISA" "$TMP/empty"
ln -s "$SYSTEM" "$SYSROOT/system"

# Every APEX the device activates from the build, by module name (apexd mounts each at /apex/<name>)
for APEX in "$SYSTEM/apex/"*.*apex "$SYSTEM/system_ext/apex/"*.*apex "$WORK_DIR/system_ext/apex/"*.*apex \
        "$WORK_DIR/vendor/apex/"*.*apex "$WORK_DIR/product/apex/"*.*apex "$WORK_DIR/odm/apex/"*.*apex; do
    [ -f "$APEX" ] || continue
    DIR="$TMP/apexes/$(basename "$APEX")"
    NAME="$(EXTRACT_APEX "$APEX" "$DIR")" || FAIL "Failed to extract ${APEX//$WORK_DIR/}"
    [ -e "$SYSROOT/apex/$NAME" ] && FAIL "Two APEXes provide $NAME"
    ln -s "$DIR" "$SYSROOT/apex/$NAME"
done
for NAME in "com.android.art" "com.android.runtime" "com.android.os.statsd" "com.android.i18n"; do
    [ -d "$SYSROOT/apex/$NAME/lib64" ] || FAIL "$NAME APEX not found or not extracted"
done
[ -x "$SYSROOT/apex/com.android.art/bin/dex2oat64" ] || FAIL "dex2oat64 not found in the ART module"

TARGET_LIBS="/apex/com.android.art/lib64:/apex/com.android.runtime/lib64/bionic:/apex/com.android.runtime/lib64"
TARGET_LIBS+=":/apex/com.android.os.statsd/lib64:/apex/com.android.i18n/lib64:/system/lib64"
# A minimal linker config: dalvikvm64 needs an exported namespace for oat files and the ART/i18n namespaces the
# native loader asks for, all sharing the default namespace's libraries.
{
    for DIR in "/apex" "/system" "$TMP" "$SYSROOT"; do
        echo "dir.system = $DIR"
    done
    echo "[system]"
    echo "additional.namespaces = com_android_art,com_android_i18n"
    echo "namespace.default.isolated = false"
    echo "namespace.default.visible = true"
    echo "namespace.default.search.paths = $TARGET_LIBS"
    for NS in "com_android_art" "com_android_i18n"; do
        echo "namespace.$NS.isolated = false"
        echo "namespace.$NS.visible = true"
        echo "namespace.$NS.search.paths = /nonexistent"
        echo "namespace.$NS.links = default"
        echo "namespace.$NS.link.default.allow_all_shared_libs = true"
    done
} > "$SYSROOT/linkerconfig/ld.config.txt"
# dalvikvm64 runs with this as ANDROID_ROOT: the real public.libraries.txt makes it preload libandroid.so & co.
printf "%s\n" "libc.so" "libdl.so" "libm.so" "liblog.so" "libz.so" > "$SYSROOT/hostroot/etc/public.libraries.txt"

# The tools run with the ROM's build props (and log to stderr) through a small LD_PRELOAD shim
command -v clang &> /dev/null && command -v ld.lld &> /dev/null \
    || FAIL "clang and ld.lld are needed to build boot_image/art_host_shim.c (or SKIP_BOOT_IMAGE=true)"
clang --target=aarch64-linux-android30 -fuse-ld=lld -O2 -shared -fPIC -nostdlib -fno-stack-protector \
    "$HELPERS/art_host_shim.c" -L"$SYSROOT/apex/com.android.runtime/lib64/bionic" -lc -o "$TMP/art_host_shim.so" \
    &> "$TMP/shim.log" || { cat "$TMP/shim.log" >&2; FAIL "Failed to build art_host_shim.c"; }
cat "${PROP_FILES[@]}" 2> /dev/null > "$TMP/build.prop"

python3 -I "$HELPERS/classpaths.py" "$SYSROOT" "$SDK" "$CODENAME" > "$TMP/classpaths.txt" \
    || FAIL "Failed to derive the classpaths"
while IFS="=" read -r KEY VALUE; do
    case "$KEY" in
        "BOOTCLASSPATH" | "DEX2OATBOOTCLASSPATH" | "SYSTEMSERVERCLASSPATH" | "STANDALONE_SYSTEMSERVER_JARS")
            printf -v "$KEY" "%s" "$VALUE"
            ;;
    esac
done < "$TMP/classpaths.txt"
IFS=":" read -r -a BCP <<< "$BOOTCLASSPATH"
IFS=":" read -r -a DEX2OAT_BCP <<< "$DEX2OATBOOTCLASSPATH"
IFS=":" read -r -a SSCP <<< "$SYSTEMSERVERCLASSPATH"
IFS=":" read -r -a STANDALONE <<< "$STANDALONE_SYSTEMSERVER_JARS"
[[ "${#DEX2OAT_BCP[@]}" -gt 0 && "$BOOTCLASSPATH" == "$DEX2OATBOOTCLASSPATH:"* ]] \
    || FAIL "DEX2OATBOOTCLASSPATH is not a prefix of BOOTCLASSPATH"
MAINLINE_BCP=("${BCP[@]:${#DEX2OAT_BCP[@]}}")
for JAR in "${BCP[@]}" "${SSCP[@]}" "${STANDALONE[@]}"; do
    [ -f "$SYSROOT$JAR" ] || FAIL "Classpath jar $JAR not found"
done
LOG "- ${#DEX2OAT_BCP[@]} boot image jars, ${#MAINLINE_BCP[@]} mainline boot jars, $((${#SSCP[@]} + ${#STANDALONE[@]})) system_server jars"

COMMON_ARGS=(
    "--android-root=$TMP/empty"
    "--instruction-set=$ISA" "--instruction-set-variant=$ISA_VARIANT" "--instruction-set-features=$ISA_FEATURES"
    "--runtime-arg" "-Xgc:CC"
    "--force-determinism" "--avoid-storing-invocation" "$PROFILE_CODE"
    "--generate-mini-debug-info" "--strip"
    "--no-abort-on-hard-verifier-error" "--no-abort-on-soft-verifier-error"
    "--assume-value=Landroid/os/Build\$VERSION;->SDK_INT:$SDK"
)

# DEX2OAT <log name> <arg>...
DEX2OAT()
{
    local NAME="$1"
    shift
    if ! RUN_TARGET "/apex/com.android.art/bin/dex2oat64" "${COMMON_ARGS[@]}" "$@" &> "$TMP/$NAME.log"; then
        grep -v "Unexpected register location" "$TMP/$NAME.log" | tail -n 20 >&2
        return 1
    fi
}

# A boot profile still byte-identical to the source firmware's is keyed to the stock jars: dex2oat drops every
# framework entry and the boot image ships almost uncompiled (9.3.207: boot-framework.oat 228 KiB vs 6 MiB).
SOURCE_BOOT_PROFILE="$FW_DIR/$(cut -d "/" -f 1 -s <<< "$SOURCE_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$SOURCE_FIRMWARE")/system/system/etc/boot-image.prof"
if [ -f "$SOURCE_BOOT_PROFILE" ] && cmp -s "$SYSTEM/etc/boot-image.prof" "$SOURCE_BOOT_PROFILE" \
        && [[ "$ALLOW_STOCK_BOOT_PROFILE" != "true" ]]; then
    FAIL "system/etc/boot-image.prof is the unregenerated source profile (regen_boot_profile.sh did not run profman; ALLOW_STOCK_BOOT_PROFILE=true to build anyway)"
fi

# Primary boot image
ARGS=()
for JAR in "${DEX2OAT_BCP[@]}"; do
    ARGS+=("--dex-file=$JAR" "--dex-location=$JAR")
done
PROFILES=0
for FILE in "/apex/com.android.art/etc/boot-image.prof" "/system/etc/boot-image.prof"; do
    [ -f "$SYSROOT$FILE" ] && ARGS+=("--profile-file=$FILE") && PROFILES=$((PROFILES + 1))
done
[ "$PROFILES" -gt 0 ] || FAIL "No boot image profile found"
for FILE in "/system/etc/dirty-image-objects" "/apex/com.android.art/etc/dirty-image-objects"; do
    [ -f "$SYSROOT$FILE" ] && ARGS+=("--dirty-image-objects=$FILE")
done
[ -f "$SYSTEM/etc/preloaded-classes" ] && ARGS+=("--preloaded-classes=/system/etc/preloaded-classes")
mkdir -p "$OUT/primary/$ISA"
LOG "- Compiling the boot image"
DEX2OAT "primary" "${ARGS[@]}" \
    --runtime-arg "-Xms$IMAGE_XMS" --runtime-arg "-Xmx$IMAGE_XMX" \
    --runtime-arg "-Xbootclasspath:$DEX2OATBOOTCLASSPATH" --runtime-arg "-Xbootclasspath-locations:$DEX2OATBOOTCLASSPATH" \
    --compiler-filter=speed-profile --base=0x70000000 --image-format=lz4hc \
    --image="$OUT/primary/$ISA/boot.art" --oat-file="$OUT/primary/$ISA/boot.oat" \
    --oat-location="/system/framework/$ISA/boot.oat" \
    || FAIL "Failed to compile the boot image"

# Mainline extension: a single image, dex2oat names it after its first jar (boot-<jar>.*) like odrefresh and stock
EXTENSION="boot-$(basename "${MAINLINE_BCP[0]}" ".jar")"
ARGS=()
for JAR in "${MAINLINE_BCP[@]}"; do
    ARGS+=("--dex-file=$JAR" "--dex-location=$JAR")
done
FILTER="verify"
for MODULE in $(printf "%s\n" "${MAINLINE_BCP[@]}" | cut -d "/" -f 3 | sort -u); do
    [ -f "$SYSROOT/apex/$MODULE/etc/boot-image.prof" ] && ARGS+=("--profile-file=/apex/$MODULE/etc/boot-image.prof") \
        && FILTER="speed-profile"
done
mkdir -p "$OUT/extension/$ISA"
LOG "- Compiling the boot image mainline extension ($EXTENSION)"
DEX2OAT "extension" "${ARGS[@]}" \
    --runtime-arg "-Xms$IMAGE_XMS" --runtime-arg "-Xmx$IMAGE_XMX" \
    --runtime-arg "-Xbootclasspath:$BOOTCLASSPATH" --runtime-arg "-Xbootclasspath-locations:$BOOTCLASSPATH" \
    --boot-image="$OUT/primary/boot.art" --compiler-filter="$FILTER" --single-image --image-format=lz4hc \
    --image="$OUT/extension/$ISA/boot.art" --oat-file="$OUT/extension/$ISA/boot.oat" \
    --oat-location="/system/framework/$ISA/boot.oat" \
    || FAIL "Failed to compile the boot image mainline extension"
[ -f "$OUT/extension/$ISA/$EXTENSION.oat" ] || FAIL "dex2oat did not name the mainline extension $EXTENSION"

# Install the boot image the stock way: .art/.oat in framework/<isa>, .vdex in framework with a link in <isa>
mkdir -p "$SYSTEM/framework/$ISA"
SET_ARTIFACT_METADATA "framework/$ISA"
for FILE in "$OUT/primary/$ISA/"* "$OUT/extension/$ISA/"*; do
    NAME="$(basename "$FILE")"
    if [[ "$NAME" == *".vdex" ]]; then
        cp "$FILE" "$SYSTEM/framework/$NAME"
        ln -s "../$NAME" "$SYSTEM/framework/$ISA/$NAME"
        SET_ARTIFACT_METADATA "framework/$NAME"
    else
        cp "$FILE" "$SYSTEM/framework/$ISA/$NAME"
    fi
    SET_ARTIFACT_METADATA "framework/$ISA/$NAME"
done

# Validate: the ART module's runtime has to load every component from /system (it silently drops a component that does
# not match and runs that code from the jars instead)
LOG "- Checking the boot image with the ART module's runtime"
SYSTEM_REAL="$(realpath -e "$SYSTEM")" || FAIL "No $SYSTEM"   # the kernel reports mappings without symlinks
java -cp "$TOOLS_DIR/bin/apktool.jar" com.android.tools.smali.smali.Main assemble -a 30 \
    -o "$TMP/check.dex" "$HELPERS/BootImageCheck.smali" &> "$TMP/smali.log" \
    || FAIL "Failed to assemble BootImageCheck.smali"
TARGET_ANDROID_ROOT="/hostroot" RUN_TARGET "/apex/com.android.art/bin/dalvikvm64" \
    -Xbootclasspath:"$BOOTCLASSPATH" -Xbootclasspath-locations:"$BOOTCLASSPATH" \
    -Ximage:"/system/framework/boot.art:/system/framework/$EXTENSION.art" -Xgc:CC \
    -cp "$TMP/check.dex" BootImageCheck &> "$TMP/check.log" \
    || { tail -n 20 "$TMP/check.log" >&2; FAIL "The boot image check crashed"; }
grep -q "^EXERCISE 2000 example.org$" "$TMP/check.log" || { tail -n 20 "$TMP/check.log" >&2; FAIL "The boot image check failed"; }
if grep -q -e "Could not create image space" -e "imageless" -e "image component" "$TMP/check.log"; then
    grep -e "image space" -e "imageless" -e "image component" "$TMP/check.log" | cut -c 1-600 >&2
    FAIL "The ART runtime rejected the boot image"
fi
COMPONENTS=0
for JAR in "${DEX2OAT_BCP[@]}" "${MAINLINE_BCP[0]}"; do
    if [[ "$JAR" == "${DEX2OAT_BCP[0]}" ]]; then
        NAME="boot"
    elif [[ "$JAR" == "${MAINLINE_BCP[0]}" ]]; then
        NAME="$EXTENSION"
    else
        NAME="boot-$(basename "$JAR" ".jar")"
    fi
    # (.vdex files are only mapped when they hold something the runtime needs)
    for EXT in "art" "oat"; do
        grep -q -F "MAP $SYSTEM_REAL/framework/$ISA/$NAME.$EXT" "$TMP/check.log" \
            || FAIL "The ART runtime did not map $NAME.$EXT"
    done
    COMPONENTS=$((COMPONENTS + 1))
done
grep -q "^MAP .*/dalvik-cache/" "$TMP/check.log" && FAIL "The ART runtime mapped files from a dalvik-cache"

# system_server jars, as odrefresh compiles them: SYSTEMSERVERCLASSPATH jars see the ones before them, standalone
# jars run in their own class loader under all of SYSTEMSERVERCLASSPATH
LOG "- Compiling ${#SSCP[@]} + ${#STANDALONE[@]} system_server jars (filter: ${SYSTEM_SERVER_FILTER:-speed-profile/speed})"
mkdir -p "$OUT/oat/$ISA"
CONTEXT=()
declare -A JAR_CONTEXT JAR_FILTER
for JAR in "${SSCP[@]}" "${STANDALONE[@]}"; do
    NAME="$(ODEX_NAME "$JAR")"
    ARGS=("--dex-file=$JAR" "--dex-location=$JAR")
    if [ -f "$SYSROOT$JAR.prof" ]; then
        ARGS+=("--profile-file=$JAR.prof")
    fi
    if [ "$SYSTEM_SERVER_FILTER" ]; then
        FILTER="$SYSTEM_SERVER_FILTER"
    elif [ -f "$SYSROOT$JAR.prof" ]; then
        FILTER="speed-profile"
    else
        FILTER="speed"
    fi
    if printf "%s\n" "${SSCP[@]}" | grep -q -x -F "$JAR"; then
        JAR_CONTEXT["$JAR"]="PCL[$(JOIN ":" "${CONTEXT[@]}")]"
        CONTEXT+=("$JAR")
    else
        JAR_CONTEXT["$JAR"]="PCL[];PCL[$SYSTEMSERVERCLASSPATH]"
    fi
    JAR_FILTER["$JAR"]="$FILTER"
    DEX2OAT "$NAME" "${ARGS[@]}" \
        --runtime-arg "-Xms$DEX2OAT_XMS" --runtime-arg "-Xmx$DEX2OAT_XMX" \
        --runtime-arg "-Xbootclasspath:$BOOTCLASSPATH" --runtime-arg "-Xbootclasspath-locations:$BOOTCLASSPATH" \
        --boot-image="/system/framework/boot.art:/system/framework/$EXTENSION.art" \
        --class-loader-context="${JAR_CONTEXT["$JAR"]}" --compiler-filter="$FILTER" \
        --compilation-reason=prebuilt --resolve-startup-const-strings=true --image-format=lz4 \
        --oat-file="$OUT/oat/$ISA/$NAME.odex" --oat-location="/system/framework/oat/$ISA/$NAME.odex" \
        --app-image-file="$OUT/oat/$ISA/$NAME.art" \
        || FAIL "Failed to compile $JAR"
done

mkdir -p "$SYSTEM/framework/oat/$ISA"
SET_ARTIFACT_METADATA "framework/oat"
SET_ARTIFACT_METADATA "framework/oat/$ISA"
for FILE in "$OUT/oat/$ISA/"*; do
    NAME="$(basename "$FILE")"
    cp "$FILE" "$SYSTEM/framework/oat/$ISA/$NAME"
    SET_ARTIFACT_METADATA "framework/oat/$ISA/$NAME"
done

# Validate: dexoptanalyzer (the runtime's OatFileAssistant) must accept every odex with the context system_server uses
LOG "- Checking the system_server odex files with the ART module's dexoptanalyzer"
for JAR in "${SSCP[@]}" "${STANDALONE[@]}"; do
    RUN_TARGET "/apex/com.android.art/bin/dexoptanalyzer" --dex-file="$JAR" --isa="$ISA" \
        --compiler-filter="${JAR_FILTER["$JAR"]}" --class-loader-context="${JAR_CONTEXT["$JAR"]}" \
        --image="/system/framework/boot.art:/system/framework/$EXTENSION.art" \
        --runtime-arg "-Xbootclasspath:$BOOTCLASSPATH" --runtime-arg "-Xbootclasspath-locations:$BOOTCLASSPATH" \
        --runtime-arg -Xgc:CC &> "$TMP/dexoptanalyzer.log"
    RESULT="$?"
    if [[ "$RESULT" != "0" ]]; then
        tail -n 10 "$TMP/dexoptanalyzer.log" >&2
        FAIL "dexoptanalyzer rejects the odex of $JAR (status $RESULT)"
    fi
done

LOG "- Boot image ($COMPONENTS components) and $((${#SSCP[@]} + ${#STANDALONE[@]})) system_server odex files OK ($(du -sh "$OUT" | cut -f 1))"

# The apps, against the boot image that is now in place (same sysroot, tools and options)
PREOPT_APPS

exit 0
