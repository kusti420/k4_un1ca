#!/usr/bin/env bash
set -eu
configs=$(realpath "${1:-.}")
src=$(realpath "$(dirname "$0")/../../../../..")
source <(sed -n '/^SET_METADATA()/,/^}/p; /^_HANDLE_SPECIAL_CHARS()/,/^}/p; /^_CHECK_NON_EMPTY_PARAM()/,/^}/p; /^IS_VALID_PARTITION_NAME()/,/^}/p' "$src/scripts/utils/common_utils.sh")
LOG() { :; }
LOGE() { echo "$*" >&2; }
WORK_DIR=$(mktemp -d)
trap 'rm -rf "$WORK_DIR"' EXIT
mkdir "$WORK_DIR/configs"
cd "$WORK_DIR/configs"
failed=0
check() {
    if "$@"; then echo "PASS $*"; else echo "FAIL $*"; failed=1; fi
}
set_entry() {
    SET_METADATA system "system/etc/kernels/$1" 0 0 644 u:object_r:kernel_pkg_file:s0
}
touch fs_config-system file_context-system
set_entry kernel-6x12-susfsXzip
set_entry kernel-6.12-susfs.zip
set_entry kernel-6.12-susfs.zip
check grep -qF 'system/etc/kernels/kernel-6x12-susfsXzip ' fs_config-system
check test "$(grep -cF 'kernel-6.12-susfs.zip ' fs_config-system)" = 1
check test "$(grep -cF 'kernel-6\.12-susfs\.zip ' file_context-system)" = 1
set_entry 'sample[1].zip'
set_entry 'sample[1].zip'
check test "$(grep -cF 'sample[1].zip ' fs_config-system)" = 1
check test "$(grep -cF 'sample\[1\]\.zip ' file_context-system)" = 1
# Reused metadata can mix tabs and spaces and include literal path spaces.
printf 'system/etc/kernels/test.zip\t1 1 600 capabilities=0x0\n' >> fs_config-system
printf '%s\t%s\n' '/system/etc/kernels/test\.zip' u:object_r:old:s0 >> file_context-system
printf 'system/etc/kernels/test.zip.bak\t1 1 600 capabilities=0x0\n' >> fs_config-system
set_entry test.zip
check test "$(grep -cE '^system/etc/kernels/test[.]zip[[:blank:]]' fs_config-system)" = 1
check test "$(grep -cF '/system/etc/kernels/test\.zip' file_context-system)" = 1
check grep -qF 'system/etc/kernels/test.zip.bak' fs_config-system
set_entry 'path with spaces.zip'
set_entry 'path with spaces.zip'
check test "$(grep -cF 'path with spaces.zip ' fs_config-system)" = 1
set_entry kernels.conf
for file in fs_config-system file_context-system; do
    cp fs_config-system fs.before
    cp file_context-system context.before
    mv "$file" "$file.old"
    mkdir "$file"
    if SET_METADATA system system/etc/kernels/kernels.conf 0 0 600 u:object_r:test:s0 2>/dev/null; then
        echo "FAIL ignored $file error"
        failed=1
    else
        echo "PASS rejected $file error"
    fi
    rmdir "$file"
    mv "$file.old" "$file"
    check cmp fs.before fs_config-system
    check cmp context.before file_context-system
    cp fs.before fs_config-system
    cp context.before file_context-system
done
# Fail the second publication after the first has succeeded.
mv() {
    if [[ ${!#} == */file_context-system ]]; then return 1; fi
    command mv "$@"
}
if SET_METADATA system system/etc/kernels/kernels.conf 0 0 600 u:object_r:test:s0; then
    echo "FAIL ignored second rename error"
    failed=1
fi
check cmp fs.before fs_config-system
check cmp context.before file_context-system
if SET_METADATA vendor etc/example 0 0 644 u:object_r:test:s0; then
    check grep -qF 'vendor/etc/example 0 0 644' fs_config-vendor
    check grep -qF '/vendor/etc/example u:object_r:test:s0' file_context-vendor
else
    failed=1
fi
rm -f fs_config-system file_context-system
if set_entry kernels.conf; then failed=1; fi
check test ! -e fs_config-system
check test ! -e file_context-system
cp fs.before fs_config-system
cp context.before file_context-system
chmod 640 fs_config-system
chmod 600 file_context-system
unset -f mv
set_entry kernels.conf
check test "$(stat -c %a fs_config-system)" = 640
check test "$(stat -c %a file_context-system)" = 600
check cmp fs.before fs_config-system
check cmp context.before file_context-system
check test -z "$(find . -name '.metadata-*' -print -quit)"
if [[ $# -gt 0 ]]; then
    for file in fs_config-system file_context-system; do
        cp "$configs/$file" "$file"
    done
    SET_METADATA system system/etc/kernels 0 0 755 u:object_r:kernel_pkg_file:s0
    for name in kernel-5.4.zip kernel-6.12.zip kernel-6.12-susfs.zip kernel-5.4-rootfree.zip kernels.conf; do
        set_entry "$name"
    done
    for file in fs_config-system file_context-system; do
        check cmp <(LC_ALL=C sort "$configs/$file") <(LC_ALL=C sort "$file")
        echo "checked $file $(wc -l < "$file") rows"
    done
fi
exit "$failed"
