#!/usr/bin/env bash
set -eu
here="$(cd "$(dirname "$0")" && pwd)"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT
mkdir -p "$WORK_DIR/system/system/etc"
file="$WORK_DIR/system/system/etc/mapconprovider.xml"
ABORT() { echo "$*" >&2; exit 1; }
for mode in valid absent duplicate collision unrelated; do
    row='<operator mnoname="Almadar_LY "><apn apnName="xcap" ratPriority="IWLAN:LTE" /></operator>'
    case "$mode" in
        absent) row='' ;;
        duplicate) row="$row$row" ;;
        collision) row="$row"'<operator mnoname="Almadar_LY"/>' ;;
        unrelated) row="$row"'<operator mnoname="Other "/>' ;;
    esac
    echo "<ratpriority><mapcon>$row</mapcon></ratpriority>" > "$file"
    cp "$file" "$WORK_DIR/before"
    if (source "$here/../customize.sh"); then
        [[ "$mode" == valid ]] || exit 1
        sed 's/Almadar_LY /Almadar_LY/' "$WORK_DIR/before" | cmp - "$file"
    else
        [[ "$mode" != valid ]] || exit 1
        cmp "$WORK_DIR/before" "$file"
    fi
done
