# Which KernelSU manager and ksud this build needs (sourced by knox_kernel_compat and ksud_update; functions only).

# KSU_ROM_UAPI: prints the UAPI (5 or 7) that every kernel zip this ROM ships speaks. One manager serves all of them,
# so an unlisted zip or a mix returns 1 with the reason on stdout.
KSU_ROM_UAPI()
{
    local PATCHES="$SRC_DIR/target/a52sxq/patches" SHA NAME ID U FIRST="" LIST
    local KSEL="$SRC_DIR/target/a52sxq/patches/kernel_selector"

    SHA="$(sed -n 's/^KSHA="\([0-9a-f]\{64\}\)"$/\1/p' "$PATCHES/kernel_bone_machine/customize.sh")"
    [ -n "$SHA" ] || { echo "no KSHA in kernel_bone_machine/customize.sh"; return 1; }
    LIST="$SHA 5.4"
    if [ ! -f "$KSEL/disable" ]; then
        . "$KSEL/lib.sh" || { echo "cannot read kernel_selector/lib.sh"; return 1; }
        for ID in $(KSEL_IDS "$KSEL/kernels.conf"); do
            [ "$(KSEL_GET "$KSEL/kernels.conf" "$ID" source)" = prebuilt ] || continue
            [ "$(KSEL_GET "$KSEL/kernels.conf" "$ID" enabled)" = 1 ] || continue
            NAME="$(KSEL_GET "$KSEL/kernels.conf" "$ID" file)"
            SHA="$(awk -v f="$NAME" '$2 == f { print $1 }' "$KSEL/prebuilt/$ID/SHA256SUMS")"
            [ -n "$SHA" ] || { echo "no sha256 for kernel $ID"; return 1; }
            LIST="$LIST
$SHA $ID"
        done
    fi
    while read -r SHA NAME; do
        U="$(awk -v s="$SHA" '$1 == s { print $2 }' "$PATCHES/ksud_update/kernels.uapi")"
        case "$U" in
            5 | 7) ;;
            *)
                echo "kernel $NAME ($SHA) is not listed in ksud_update/kernels.uapi: add '<sha256> <5|7> <name>' with its KernelSU driver's UAPI"
                return 1
                ;;
        esac
        [ -z "$FIRST" ] || [ "$U" = "$FIRST" ] || {
            echo "kernels speak different KernelSU UAPI ($NAME: $U, 5.4: $FIRST); one manager cannot serve both, move them together"
            return 1
        }
        FIRST="${FIRST:-$U}"
    done <<< "$LIST"
    echo "$FIRST"
}

# KSU_ROM_APK <uapi>: sets KSU_APK, KSU_SHA and KSU_NAME to the pinned manager release for that UAPI
KSU_ROM_APK()
{
    local DIR="$SRC_DIR/prebuilts/kernel/bone-machine"
    case "$1" in
        5)
            KSU_APK="$DIR/ReSukiSU_v4.2.0-rc3_35222-arm64-v8a-release.apk"
            KSU_SHA="29516aa9f4f72a688722f0e21ae0784cbd6b1aa255f76f27b459df0d18a7c66e"
            KSU_NAME="ReSukiSU v4.2.0-rc3 (35222)"
            ;;
        7)
            KSU_APK="$DIR/BakaSU_v1.0.0_35341-arm64-v8a-release.apk"
            KSU_SHA="5c6bcda2f965bdefbdbb80ed4e9ebe0999c8619985beef4aee1c37bc4932a8da"
            KSU_NAME="BakaSU v1.0.0 (35341)"
            ;;
        *) return 1 ;;
    esac
}
