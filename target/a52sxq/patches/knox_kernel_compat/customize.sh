# Userspace companion for the bone-machine kernel (ReSukiSU/KernelSU built in, Samsung Knox kernel features off).
# Applies only when the kernel patch is enabled, so a build with the stock kernel is unchanged.
if [ -f "$SRC_DIR/target/a52sxq/patches/kernel_bone_machine/disable" ]; then
    LOG "- Stock kernel in use, nothing to do"
    return 0
fi

# KernelSU (throne_tracker) only accepts a manager installed under /data/app whose signing certificate is in the
# kernel's allowlist; a copy in /system/app is never recognised. Samsung's PrePackageInstaller installs every APK in
# /system/preload/<dir>/ as a regular user app on first boot, after an upgrade and whenever the build fingerprint
# changes (every flash of this ROM), skipping it when a higher version is already installed.
# The release that speaks the UAPI of the kernels this build ships (patches/ksud_update/ksu_pin.sh): ReSukiSU for
# UAPI 5, BakaSU (same package and signing key, higher versionCode) for UAPI 7.
[ -f "$SRC_DIR/target/a52sxq/patches/ksud_update/disable" ] && \
    ABORT "knox_kernel_compat: needs patches/ksud_update (manager pin)"
. "$SRC_DIR/target/a52sxq/patches/ksud_update/ksu_pin.sh"
KSU_UAPI="$(KSU_ROM_UAPI)" || ABORT "knox_kernel_compat: $KSU_UAPI"
KSU_ROM_APK "$KSU_UAPI" || ABORT "knox_kernel_compat: no manager pinned for UAPI $KSU_UAPI"
[ -f "$KSU_APK" ] || ABORT "knox_kernel_compat: $KSU_APK not found"
[ "$(sha256sum "$KSU_APK" | cut -d " " -f 1)" = "$KSU_SHA" ] || ABORT "knox_kernel_compat: sha256 mismatch for $KSU_APK"
# unica/patches/_debloat deletes /system/preload after the target patches run, so stage the APK outside the
# partition trees; unica/mods/preload copies .extra_preload/* into /system/preload, sets its metadata and adds it
# to vpl_apks_count_list.txt (PrePackageInstaller only installs listed APKs).
mkdir -p "$WORK_DIR/.extra_preload/ReSukiSU"
# PrePackageInstaller keeps the file name (/system/preload/ReSukiSU/X.apk -> /data/app/ReSukiSU/X.apk) and
# throne_tracker only matches files named exactly base.apk: as ReSukiSU.apk the kernel never recognised the manager,
# so its seccomp was never lifted ("KernelSU driver install syscall was blocked by seccomp") and root was dead.
# The file name is not enough on a clean install: there the manager ends up as /data/app/ReSukiSU/base.apk, and the
# kernel takes the package name from the directory name up to its first '-' (apk_sign.c get_pkg_from_apk_path, used by
# throne_tracker.c crown_manager), so "ReSukiSU" names no package and the manager is never crowned ("No KernelSU
# driver detected"). patches/first_boot_defaults (SecManagerRepair) installs the same APK again through an ordinary
# session at boot, which moves it to /data/app/~~x/com.resukisu.resukisu-y/base.apk. Kernel-side alternative for a
# later kernel build: read the package name from the APK/packages.list instead of the directory name.
[ -f "$SRC_DIR/target/a52sxq/patches/first_boot_defaults/disable" ] && \
    ABORT "knox_kernel_compat: needs patches/first_boot_defaults (KernelSU manager code path repair)"
cp -f "$KSU_APK" "$WORK_DIR/.extra_preload/ReSukiSU/base.apk"
LOG "- $KSU_NAME manager staged for /system/preload (installed as a user app on first boot)"
unset KSU_APK KSU_SHA KSU_NAME KSU_UAPI
