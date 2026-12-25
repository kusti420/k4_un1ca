#!/usr/bin/env bash
# No module mounted at boot, or an install refused: the user must see why. metamount.sh hands ksud a temporary
# description (the manager shows it, ksud drops it at the next boot); metainstall.sh prints on the install screen.
# Usage: reasons.sh [directory with metamount.sh and metainstall.sh]
set -u
cd "$(dirname "$0")/.."
SRC=${1:-meta-overlayfs-rom}
QA=$(mktemp -d)
export QA
trap 'rm -rf "$QA"' EXIT
fail=0
check() { if [ "$2" = 0 ]; then echo "PASS $1"; else echo "FAIL $1"; fail=1; fi; }

sed -e 's|/data/adb/modules|$MODDIR/modules|g' -e 's|/system/bin/gpudrv|$MODDIR/gpudrv|g' \
    -e "s|/system/etc/k4cause.sh|$QA/k4cause.sh|g" -e "s|/dev/kmsg|$QA/kmsg|g" "$SRC/metamount.sh" > "$QA/metamount.sh"
sed "s|> /dev/kmsg|>> $QA/kmsg|" ../cause_line/k4cause.sh > "$QA/k4cause.sh"
# ksud: `module config set --temp override.description TEXT` for the module in KSU_MODULE
cat > "$QA/ksud" <<'KSUD'
#!/usr/bin/env bash
[ "$KSU_MODULE $1 $2 $3 $4 $5 $#" = "meta-overlayfs module config set --temp override.description 6" ] || exit 2
printf '%s\n' "$6" >> "$QA/description"
KSUD
printf '#!/usr/bin/env bash\necho mounted > "$QA/mounted"\nexit "${BINARY_RC:-0}"\n' > "$QA/binary"
chmod +x "$QA/ksud" "$QA/binary"
mountpoint() { [ "$mode" != image-missing ] && [ "$mode" != image-broken ]; }
mount() { return 1; }
mktemp() { [ "$mode" != no-space ] && [ "$mode" != no-space-link ] && command mktemp "$@"; }
mv() { case "$mode:$1" in no-space:*/gpu) return 1 ;; esac; command mv "$@"; }
export -f mountpoint mount mktemp mv
for mode in normal no-space no-space-link image-missing image-broken no-binary binary-error old-ksud; do
    export mode
    rm -rf "$QA/mnt" "$QA/modules" "$QA/description" "$QA/mounted" "$QA/kmsg" "$QA/modules.img" "$QA/meta-overlayfs"
    mkdir -p "$QA/modules/gpu" "$QA/modules/healthy" "$QA/mnt/healthy/vendor" "$QA/mnt/.driver/vendor/lib64/egl"
    touch "$QA/kmsg" "$QA/gpudrv" "$QA/modules/gpu/module.prop" "$QA/modules/healthy/module.prop" "$QA/mnt/.driver/vendor/lib64/egl/libGLESv2_adreno.so"
    if [ "$mode" = no-space-link ]; then ln -s .driver "$QA/mnt/gpu"; else command mv "$QA/mnt/.driver" "$QA/mnt/gpu"; fi
    [ "$mode" = image-missing ] || touch "$QA/modules.img"
    [ "$mode" = no-binary ] || cp "$QA/binary" "$QA/meta-overlayfs"
    code=0; ksud=$QA/ksud
    case "$mode" in
        normal) want="" ;;
        no-space | no-space-link) want="GPU driver module gpu could not be left out (no temporary folder could be made). Free some storage" ;;
        image-missing) want="the modules image is missing" ;;
        image-broken) want="the modules image could not be mounted" ;;
        no-binary) want="a file of this module is missing" ;;
        *) want="mounting ended with error 3"; code=3 ;;
    esac
    [ "$mode" != old-ksud ] || ksud=/bin/false
    rc=0
    BINARY_RC=$code ROM_KSUD=$ksud timeout 20 bash "$QA/metamount.sh" > "$QA/log" 2>&1 || rc=$?
    ok=0
    [ -f "$QA/modules/healthy/module.prop" ] && [ -f "$QA/modules/gpu/module.prop" ] || ok=1   # no module is lost
    if [ -z "$want" ]; then
        [ "$rc" = 0 ] && [ -f "$QA/mounted" ] && [ ! -e "$QA/description" ] && ! grep -q K4CAUSE "$QA/kmsg" || ok=1
    else
        # ksud goes on with the boot after a non-zero end; the script must end by itself (timeout: 124)
        [ "$rc" = 1 ] || ok=1
        [ "$(grep -c '^<4>K4CAUSE action=module_mount step=metamount/' "$QA/kmsg")" = 1 ] || ok=1
        [ "$code" = 3 ] || [ ! -e "$QA/mounted" ] || ok=1
        if [ "$mode" = old-ksud ]; then grep -q "$want" "$QA/log" || ok=1
        else [ -f "$QA/description" ] && [ "$(wc -l < "$QA/description")" = 1 ] && grep -F -q "$want" "$QA/description" || ok=1; fi
    fi
    check "boot $mode" "$ok"
done
unset -f mountpoint mount mktemp mv

sed "s|^MNT_DIR=.*|MNT_DIR=$QA/mnt|;s|^IMG_FILE=.*|IMG_FILE=$QA/modules.img|" "$SRC/metainstall.sh" > "$QA/metainstall.sh"
for mode in installed no-snapshot no-marker unreadable-script empty-sum link ends-early marker-stays; do
    A=$QA/adb
    rm -rf "$A" "$QA/mnt" "$QA/modules.img"
    mkdir -p "$A/modules/example" "$A/modules_update/example"
    printf 'id=example\nname=old\n' > "$A/modules/example/module.prop"
    printf 'id=example\nname=new\n' > "$A/modules_update/example/module.prop"
    echo ":" > "$A/modules_update/example/customize.sh"
    [ "$mode" != link ] || { mv "$A/modules/example" "$A/elsewhere"; ln -s "$A/elsewhere" "$A/modules/example"; }
    rc=0
    (
        set +u
        BOOTMODE=true NVBASE=$A KSU_MODULE=example TMPDIR=$QA ZIPFILE=none
        ui_print() { echo "$1"; }
        abort() { ui_print "$1"; exit 42; }
        chcon() { :; }
        mountpoint() { return 1; }
        mktemp() { [ "$mode" != no-snapshot ] && command mktemp "$@"; }
        touch() { [ "$mode" != no-marker ] && command touch "$@"; }
        sha256sum() { case "$mode" in unreadable-script) return 1 ;; empty-sum) return 0 ;; esac; command sha256sum "$@"; }
        rm() { case "$mode:$*" in marker-stays:*/pending) return 1 ;; esac; command rm "$@"; }
        install_module() {
            [ "$mode" != ends-early ] || exit 0
            MODID=example MODPATH=$A/modules_update/example
            cp "$MODPATH/module.prop" "$A/modules/example/module.prop"
            command touch "$A/modules/example/update"
        }
        . "$QA/metainstall.sh"
    ) > "$QA/screen" 2>&1 || rc=$?
    ok=0
    if [ "$mode" = installed ]; then [ "$rc" = 0 ] && grep -q 'Installation complete' "$QA/screen" || ok=1
    else
        [ "$rc" != 0 ] && grep -q '^! .*\(Cannot\|link\|ended early\)' "$QA/screen" && grep -q 'Module not installed' "$QA/screen" || ok=1
        grep -q 'name=old' "$A/modules/example/module.prop" && [ ! -e "$A/modules_update/example" ] || ok=1
    fi
    check "install $mode" "$ok"
done
exit "$fail"
