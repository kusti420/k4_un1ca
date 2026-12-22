#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")/.."
SRC_DIR=$(realpath ../../../..)
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT
rc=$WORK_DIR/system/system/etc/init/ker.init.rc
accounts=$WORK_DIR/vendor/etc
mkdir -p "$(dirname "$rc")" "$accounts"
ABORT() { echo "$*" >&2; exit 31; }
DELETE_FROM_WORK_DIR() {
    [[ "$1/$2" == system/system/etc/init/ker.init.rc ]] || exit 32
    unlink "$WORK_DIR/$1/$2"
}
apply() ( source customize.sh )
for file in passwd group; do echo 'vendor_example::5010:' > "$accounts/$file"; done
cp test/ker.rc.input "$rc"
apply
test ! -e "$rc"
apply
cp test/ker.rc.input "$rc"
echo '    chmod 600 /unrelated' >> "$rc"
refuse() {
    cp "$rc" "$WORK_DIR/before"
    if apply 2>/dev/null; then exit 1; else test "$?" = 31; fi
    cmp "$rc" "$WORK_DIR/before"
}
refuse
cp test/ker.rc.input "$rc"
echo 'vendor_ker::5554:5554::/:/bin/sh' >> "$accounts/passwd"
refuse
echo 'vendor_ker::5554:' >> "$accounts/group"
apply
cmp test/ker.rc.input "$rc"
echo "KER absent, repeated, changed, partial and supported vendor checks passed"
