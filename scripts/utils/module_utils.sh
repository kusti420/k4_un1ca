# Copyright (c) 2025 Salvo Giangreco
# SPDX-License-Identifier: GPL-3.0-or-later

# [
source "$SRC_DIR/scripts/utils/smali_utils.sh"
# ]

# ABORT <message>
# Stops the build process, additionally prints a log message if supplied.
ABORT()
{
    if [ "$1" ]; then
        LOGE "$1"
    fi
    return 1
}

# ALLOW_SYSTEM_PRELOAD <package>
# One UI skips an app on a system partition that is not named in allowed-system-preload-apps.xml
# (InstallPackageHelper.processParseResult). The APK then lies in the ROM and is never installed.
ALLOW_SYSTEM_PRELOAD()
{
    local LIST="$WORK_DIR/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
    local ENTRY="    <allowed-system-preload package=\"$1\"/>"

    [[ "$1" =~ ^[A-Za-z0-9_]+(\.[A-Za-z0-9_]+)+$ ]] || ABORT "ALLOW_SYSTEM_PRELOAD: not a package name: $1"
    [ -f "$LIST" ] || ABORT "ALLOW_SYSTEM_PRELOAD: no allowed-system-preload-apps.xml"
    if ! grep -qF "<allowed-system-preload package=\"$1\"" "$LIST"; then
        [ "$(grep -c "^</config>" "$LIST")" = "1" ] || ABORT "ALLOW_SYSTEM_PRELOAD: unexpected list layout"
        sed -i "s|^</config>|$ENTRY\n</config>|" "$LIST" || ABORT "ALLOW_SYSTEM_PRELOAD: list not written"
    fi
    [ "$(grep -cF "<allowed-system-preload package=\"$1\"" "$LIST")" = "1" ] || ABORT "ALLOW_SYSTEM_PRELOAD: $1 is not on the list once"
    return 0
}

# APPLY_PATCH <partition> <apk/jar> <patch>
# Applies a unified diff patch to the provided APK/JAR decoded directory.
APPLY_PATCH()
{
    _CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    _CHECK_NON_EMPTY_PARAM "FILE" "$2" || return 1
    _CHECK_NON_EMPTY_PARAM "PATCH" "$3" || return 1

    local PARTITION="$1"
    local FILE="$2"
    local PATCH="$3"

    if ! IS_VALID_PARTITION_NAME "$PARTITION"; then
        LOGE "\"$PARTITION\" is not a valid partition name"
        return 1
    fi

    if [ ! -f "$PATCH" ]; then
        LOGE "File not found: ${PATCH//$SRC_DIR\//}"
        return 1
    fi

    while [[ "${FILE:0:1}" == "/" ]]; do
        FILE="${FILE:1}"
    done

    DECODE_APK "$PARTITION" "$FILE" || return 1

    LOG "- Applying \"$(grep "^Subject:" "$PATCH" | sed "s/.*PATCH] //")\" to /$PARTITION/$FILE"

    local DIR="$APKTOOL_DIR/$PARTITION/${FILE//system\//}"
    if LC_ALL=C git apply --directory="$DIR" --unsafe-paths --check "$PATCH" &> /dev/null; then
        EVAL "LC_ALL=C git apply --directory=\"$DIR\" --verbose --unsafe-paths \"$PATCH\"" || return 1
        return 0
    fi

    if LC_ALL=C git apply --directory="$DIR" --unsafe-paths -R --check "$PATCH" &> /dev/null; then
        LOGW "Patch already applied, skipping: $(basename "$PATCH")"
        return 0
    fi

    # Newer sources: classes may have moved between smali_classesN dirs and lines drift.
    # Remap paths, then retry with reduced context.
    local REMAPPED="$TMP_DIR/remapped-$(basename "$PATCH")"
    mkdir -p "$TMP_DIR"
    python3 - "$PATCH" "$DIR" "$REMAPPED" <<'PYEOF'
import os, re, sys, glob
patch, root, out = sys.argv[1:]
s = open(patch, errors="surrogateescape").read()
def remap(rel):
    if os.path.exists(os.path.join(root, rel)) or not rel.startswith("smali"):
        return rel
    tail = rel.split("/", 1)[1]
    hits = sorted(glob.glob(os.path.join(root, "smali*", tail)))
    return os.path.relpath(hits[0], root) if hits else rel
paths = set(re.findall(r"^diff --git a/(\S+) b/", s, re.M))
for rel in paths:
    new = remap(rel)
    if new != rel:
        s = s.replace("a/" + rel, "a/" + new).replace("b/" + rel, "b/" + new)
open(out, "w", errors="surrogateescape").write(s)
PYEOF
    if LC_ALL=C git apply --directory="$DIR" --unsafe-paths --recount -C1 --check "$REMAPPED" &> /dev/null; then
        LOGW "Patch needed path remap/reduced context: $(basename "$PATCH")"
        EVAL "LC_ALL=C git apply --directory=\"$DIR\" --verbose --unsafe-paths --recount -C1 \"$REMAPPED\"" || return 1
        return 0
    fi

    # A patch that is put off on purpose is not applied by its module and recorded as "(deferred)" there
    LOGE "Patch does not apply: ${PATCH//$SRC_DIR\//} on /$PARTITION/$FILE"
    LC_ALL=C git apply --directory="$DIR" --unsafe-paths --check "$PATCH" >&2
    return 1
}

# DECODE_APK <partition> <apk/jar>
# Same usage as `run_cmd apktool d <partition> <apk/jar>`.
DECODE_APK()
{
    _CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    _CHECK_NON_EMPTY_PARAM "FILE" "$2" || return 1

    if [ ! -d "$APKTOOL_DIR/$1/${2//system\/}" ]; then
        "$SRC_DIR/scripts/apktool.sh" d "$1" "$2"
        return $?
    fi

    return 0
}

# GET_GALAXY_STORE_DOWNLOAD_URL "<package name/id>"
# Returns a URL to download the desired app from Samsung servers.
GET_GALAXY_STORE_DOWNLOAD_URL()
{
    _CHECK_NON_EMPTY_PARAM "PACKAGE" "$1" || return 1

    local PACKAGE="$1"
    local DEVICES
    local OS
    local ONEUI
    local PROTOCOL

    # Galaxy S25 Ultra EUR_OPENX
    # Galaxy S22 Ultra GBL_OPENX
    DEVICES=("SM-S938B" "SM-S901E")

    OS="$(GET_PROP "system" "ro.build.version.sdk")"
    ONEUI="$(GET_PROP "system" "ro.build.version.oneui")"

    if [ ! "$OS" ]; then
        # Fallback to Android 16
        OS="36"
    fi
    if [ ! "$ONEUI" ]; then
        # Fallback to One UI 8.0
        ONEUI="80000"
    fi

    PROTOCOL+="<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\" ?>"
    PROTOCOL+="<SamsungProtocol networkType=\"0\" openApiVersion=\"$OS\" deviceModel=\"DEVICE\""
    PROTOCOL+=" mcc=\"262\" mnc=\"01\" csc=\"EUX\" version=\"7.7\""
    PROTOCOL+=" deviceFeature=\"locale=en_GB||abi32=armeabi-v7a:armeabi||abi64=arm64-v8a||oneUiVersion=$ONEUI\">"
    PROTOCOL+="<request id=\"2303\" numParam=\"2\">"
    PROTOCOL+="<param name=\"stduk\">0</param>"
    PROTOCOL+="<param name=\"productID\">PRODUCTID</param>"
    PROTOCOL+="</request>"
    PROTOCOL+="</SamsungProtocol>"

    local OUT
    local REQUEST
    for i in "${DEVICES[@]}"; do
        if [[ "$PACKAGE" =~ ^[+-]?[0-9]+$ ]]; then
            OUT="$PACKAGE"
        else
            OUT="$(curl -L -s "https://vas.samsungapps.com/stub/stubUpdateCheck.as?appId=$PACKAGE&versionCode=0&deviceId=$i&mcc=262&mnc=01&csc=EUX&sdkVer=$OS&oneUiVersion=$ONEUI&systemId=0")"
            OUT="$(grep -o -P "(?<=<productId>)[^<]+" <<< "$OUT")"
            if [ ! "$OUT" ]; then
                continue
            fi
        fi

        REQUEST="$PROTOCOL"
        REQUEST="${REQUEST//DEVICE/$i}"
        REQUEST="${REQUEST//PRODUCTID/$OUT}"

        OUT="$(curl -L -s "https://uk-odc.samsungapps.com/ods.as" -H "Content-Type: text/plain" -d "$REQUEST")"
        OUT="$(grep -o -P "(?<=<value name=\"downLoadURI\">)[^<]+" <<< "$OUT")"
        if [ "$OUT" ]; then
            echo "${OUT//amp;/}"
            return 0
        fi
    done

    LOGE "No download URI found for app \"$PACKAGE\""
    return 1
}

# GET_FLOATING_FEATURE_CONFIG "<file>" "<config>"
# Returns the supplied config value, file can be omitted.
GET_FLOATING_FEATURE_CONFIG()
{
    local FILE
    if [ "$2" ]; then
        FILE="$1"
        shift
    else
        FILE="$WORK_DIR/system/system/etc/floating_feature.xml"
    fi

    _CHECK_NON_EMPTY_PARAM "CONFIG" "$1" || return 1

    local CONFIG="$1"

    if [ ! -f "$FILE" ]; then
        LOGE "File not found: ${FILE//$WORK_DIR/}"
        return 1
    fi

    # Missing optional features have an empty value. A grep error is a failed read.
    local status=0
    grep -o -P "(?<=<$CONFIG>)[^<]+" "$FILE" || status=$?
    if [ "$status" -gt 1 ]; then
        return "$status"
    fi
    return 0
}

# HEX_PATCH "<file>" "<old pattern>" "<new pattern>"
# Applies the supplied hex patch to the desired file.
HEX_PATCH()
{
    _CHECK_NON_EMPTY_PARAM "FILE" "$1" || return 1
    _CHECK_NON_EMPTY_PARAM "FROM" "$2" || return 1
    _CHECK_NON_EMPTY_PARAM "TO" "$3" || return 1

    local FILE="$1"
    local FROM="$2"
    local TO="$3"

    if [ ! -f "$FILE" ]; then
        LOGE "File not found: ${FILE//$WORK_DIR/}"
        return 1
    fi

    FROM="${FROM// /}"
    TO="${TO// /}"

    FROM="$(tr "[:upper:]" "[:lower:]" <<< "$FROM")"
    TO="$(tr "[:upper:]" "[:lower:]" <<< "$TO")"

    if ! xxd -p -c 0 "$FILE" | grep -q "$FROM"; then
        LOGE "No \"$FROM\" match in ${FILE//$WORK_DIR/}"
        return 1
    fi

    if [[ "$(echo -n "$FROM" | wc -c)" != "$(echo -n "$TO" | wc -c)" ]]; then
        LOGE "Byte strings length must be equal"
        return 1
    fi

    LOG "- Patching \"$FROM\" to \"$TO\" in ${FILE//$WORK_DIR/}"
    # Conditional callers disable errexit inside this function. Never publish
    # a failed conversion or a truncated image, even if the decoder exits zero.
    local TMP
    TMP="$(mktemp -- "$FILE.XXXXXXXX")" || return 1
    if ! (set -o pipefail; xxd -p -c 0 "$FILE" | sed "s/$FROM/$TO/" | xxd -r -p > "$TMP") ||
            ! test "$(stat -c %s -- "$FILE")" -eq "$(stat -c %s -- "$TMP")" ||
            ! chmod --reference="$FILE" -- "$TMP" ||
            ! mv -fT -- "$TMP" "$FILE"; then
        rm -f -- "$TMP"
        LOGE "Failed to patch ${FILE//$WORK_DIR/}"
        return 1
    fi

    return 0
}

# HEX_PATCH_ONCE <file> <from> <to>
# HEX_PATCH, but only when <from> occurs exactly once and at a byte boundary. HEX_PATCH's sed replaces the first
# match of the hex stream only: a second copy would be left unpatched silently, and a match starting at an odd
# nibble would corrupt two unrelated bytes.
HEX_PATCH_ONCE()
{
    _CHECK_NON_EMPTY_PARAM "FILE" "$1" || return 1
    _CHECK_NON_EMPTY_PARAM "FROM" "$2" || return 1
    _CHECK_NON_EMPTY_PARAM "TO" "$3" || return 1

    local FILE="$1"
    local FROM="${2// /}"
    local MATCHES

    FROM="$(tr "[:upper:]" "[:lower:]" <<< "$FROM")"

    if [ ! -f "$FILE" ]; then
        LOGE "File not found: ${FILE//$WORK_DIR/}"
        return 1
    fi

    # "<total> <byte-aligned>"
    MATCHES="$(xxd -p -c 0 "$FILE" | grep -b -o "$FROM" | awk -F: '{ n++; if ($1 % 2 == 0) a++ } END { print n + 0, a + 0 }')"
    if [ "$MATCHES" != "1 1" ]; then
        LOGE "\"$FROM\" must occur exactly once in ${FILE//$WORK_DIR/} (matches: ${MATCHES% *}, byte-aligned: ${MATCHES#* })"
        return 1
    fi

    HEX_PATCH "$1" "$2" "$3"
}

# SEPOLICY_ADD_TO_ATTRIBUTE "<cil file>" "<attribute>" "<type>"...
# Puts types into the policy's own typeattributeset statement of that attribute. The modules rely on exactly one
# statement per attribute, so never append a second one: the next module that extends it would stop the build.
SEPOLICY_ADD_TO_ATTRIBUTE()
{
    local FILE="$1"
    local ATTRIBUTE="$2"
    shift 2

    [ "$#" -gt 0 ] || ABORT "SEPOLICY_ADD_TO_ATTRIBUTE: no type given for $ATTRIBUTE"
    [ -f "$FILE" ] || ABORT "File not found: $FILE"
    [ "$(grep -c "^(typeattributeset $ATTRIBUTE (" "$FILE")" = 1 ] || \
        ABORT "No single $ATTRIBUTE attribute set in ${FILE##*/}"
    sed -i "s/^(typeattributeset $ATTRIBUTE (/&$* /" "$FILE"
    grep -q "^(typeattributeset $ATTRIBUTE ($* " "$FILE" || ABORT "Failed to add $* to $ATTRIBUTE"
}

# SET_FLOATING_FEATURE_CONFIG "<config>" "<value>"
# Sets the supplied config to the desired value.
# "-d" or "--delete" can be passed as value to delete the config.
SET_FLOATING_FEATURE_CONFIG()
{
    _CHECK_NON_EMPTY_PARAM "CONFIG" "$1" || return 1
    _CHECK_NON_EMPTY_PARAM "VALUE" "$2" || return 1

    local CONFIG="$1"
    local VALUE="$2"
    local FILE="$WORK_DIR/system/system/etc/floating_feature.xml"

    if [ ! -f "$FILE" ]; then
        LOGE "File not found: ${FILE//$WORK_DIR/}"
        return 1
    fi

    # Match the whole tag: a key that is a prefix of another one (SETTINGS_ENABLE_EU_BATTERY_REGULATORY vs ..._WITHOUT_IC)
    # used to hit the replace branch with an empty line address, and `sed c\` without an address rewrote every line
    # of the file (9.3.108: 7-line floating_feature.xml, SystemUI crash loop at boot).
    if grep -q "<$CONFIG>" "$FILE"; then
        if [[ "$VALUE" == "-d" ]] || [[ "$VALUE" == "--delete" ]]; then
            LOG "- Deleting \"$CONFIG\" config in /system/system/etc/floating_feature.xml"
            sed -i "/<$CONFIG>/d" "$FILE"
        else
            LOG "- Replacing \"$CONFIG\" config with \"$VALUE\" in /system/system/etc/floating_feature.xml"
            sed -i "$(sed -n "/<${CONFIG}>/=" "$FILE") c\ \ \ \ <${CONFIG}>${VALUE}</${CONFIG}>" "$FILE"
        fi
    elif [[ "$VALUE" != "-d" ]] && [[ "$VALUE" != "--delete" ]]; then
        LOG "- Adding \"$CONFIG\" config with \"$VALUE\" in /system/system/etc/floating_feature.xml"
        sed -i "/<\/SecFloatingFeatureSet>/d" "$FILE"
        if ! grep -q "Added by scripts" "$FILE"; then
            echo "    <!-- Added by scripts/utils/module_utils.sh -->" >> "$FILE"
        fi
        echo "    <${CONFIG}>${VALUE}</${CONFIG}>" >> "$FILE"
        echo "</SecFloatingFeatureSet>" >> "$FILE"
    fi

    return 0
}

# SET_PROP_IF_DIFF "<partition>" "<prop>" "<value>"
# Calls SET_PROP if the current prop value does not match, partition name CANNOT be omitted.
SET_PROP_IF_DIFF()
{
    _CHECK_NON_EMPTY_PARAM "PARTITION" "$1" || return 1
    _CHECK_NON_EMPTY_PARAM "PROP" "$2" || return 1
    _CHECK_NON_EMPTY_PARAM "EXPECTED" "$3" || return 1

    local PARTITION="$1"
    local PROP="$2"
    local EXPECTED="$3"

    if ! IS_VALID_PARTITION_NAME "$PARTITION"; then
        LOGE "\"$PARTITION\" is not a valid partition name"
        return 1
    fi

    local CURRENT
    CURRENT="$(GET_PROP "$PARTITION" "$PROP")"
    [ -z "$CURRENT" ] || [ "$CURRENT" = "$EXPECTED" ] || SET_PROP "$PARTITION" "$PROP" "$EXPECTED"
}
