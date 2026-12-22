#!/system/bin/sh
#
# Modified for the K4_UN1CA ROM (Galaxy A52s 5G), 2026-11-14, kusti420. Upstream: meta-overlayfs v1.3.1,
# github.com/KernelSU-Modules-Repo/meta-overlayfs commit 7143eb79 (metamodule/post-mount.sh: the nuke-ext4-sysfs
# line), GPL-3.0; this modified file is under the same licence. Change (marked "ROM"):
#   5. The module mounts go on KernelSU's per-app umount list here, before zygote starts. KernelSU unmounts the
#      mount points on that list in every app it does not grant root (default on), but only after it has been told
#      that modules are mounted. ksud tells it only when it mounts modules itself, which it never does when a
#      metamodule is installed, so the umount did nothing. This stage runs inside ksud's post-fs-data, after
#      metamount.sh, and init starts zygote only after that, so every app gets the stock partitions, also the ones
#      started during boot (SystemUI, the launcher, the keyboard, persistent apps).
#      Listed: the ext4 image mount, then each partition overlay metamount.sh made (source "KSU", read from
#      mountinfo, so only partitions that really are overlaid: unmounting one that is not would hide the real
#      partition), then the kernel is notified. Nothing is done when the image is not mounted. A mount point that is
#      already on the list (ksud's umount config) stays as it is. Apps granted root and the shell keep the modules.

ksud kernel nuke-ext4-sysfs /data/adb/modules/meta-overlayfs/mnt

# ROM: per-app umount (change 5)
ROM_MNT=/data/adb/modules/meta-overlayfs/mnt
if mountpoint -q "$ROM_MNT" 2>/dev/null; then
    ROM_N=0
    for ROM_MP in "$ROM_MNT" $(awk '/ - overlay KSU / { print $5 }' /proc/self/mountinfo 2>/dev/null | sort -u); do
        case "$ROM_MP" in /?*) ;; *) continue ;; esac
        ksud kernel umount add "$ROM_MP" >/dev/null 2>&1 && ROM_N=$((ROM_N + 1))
    done
    ksud kernel notify-module-mounted >/dev/null 2>&1
    echo "meta-overlayfs: per-app umount: $ROM_N module mount point(s) registered at post-mount, kernel notified" > /dev/kmsg 2>/dev/null
fi
exit 0
