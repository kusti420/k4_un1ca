# See module.prop.
SRC="$SRC_DIR/target/a52sxq/patches/launch_tuning"
EVAL "cp -f \"$SRC/a52sxq_launch_tuning.rc\" \"$WORK_DIR/system/system/etc/init/a52sxq_launch_tuning.rc\"" || ABORT "launch_tuning: failed to install the rc"
SET_METADATA "system" "system/etc/init/a52sxq_launch_tuning.rc" 0 0 644 "u:object_r:system_file:s0"
# zram compressor: the rc writes it on the trigger that sizes zram and switches it on (sys.boot_completed, RAM Plus), just
# before the vendor's action. A zram entry in the boot fstab, another trigger for fstab.ramplus or a post_boot script that
# sets zram up itself would come before the write.
RAMPLUS_RC="$WORK_DIR/vendor/etc/init/init.ramplus.rc"
[ -f "$RAMPLUS_RC" ] || ABORT "launch_tuning: init.ramplus.rc not found"
[ "$(grep -v '^[[:space:]]*#' "$RAMPLUS_RC" | grep -v '^[[:space:]]*$' | tr -s '[:space:]' ' ' | sed 's/ $//')" = "on property:sys.boot_completed=1 swapon_all /vendor/etc/fstab.ramplus" ] \
    || ABORT "launch_tuning: init.ramplus.rc no longer switches zram on at sys.boot_completed only"
! grep -v '^[[:space:]]*#' "$WORK_DIR/vendor/etc/fstab.qcom" "$WORK_DIR/vendor/etc/fstab.emmc" | grep -q zram \
    || ABORT "launch_tuning: zram is in the boot fstab (set up before the rc writes the compressor)"
! grep -q "comp_algorithm" "$WORK_DIR/system/system/bin/init" \
    || ABORT "launch_tuning: init itself writes the zram compressor now"
[ "$(sed -n '/^function configure_memory_parameters() {$/{n;p;}' "$WORK_DIR/vendor/bin/init.kernel.post_boot-yupik.sh" | grep -c -E '^[[:space:]]*return( |$)')" = 1 ] \
    || ABORT "launch_tuning: post_boot-yupik.sh sets up memory (zram) itself, before the rc writes the compressor"
# 6.x kernel: the rc repeats the vendor post_boot script's WALT / governor writes on the 6.x names (/proc/sys/walt,
# policyN/walt). Every value there is a copy of a line of init.kernel.post_boot-yupik.sh; a vendor that changes one
# must change the rc with it, so each mirrored line has to be in the script exactly as copied, the script must still
# select the governor by the name "schedutil" on all three policies, and it must still end with the property the rc
# triggers on.
PB="$WORK_DIR/vendor/bin/init.kernel.post_boot-yupik.sh"
[ -f "$PB" ] || ABORT "launch_tuning: init.kernel.post_boot-yupik.sh not found"
while IFS= read -r L; do
    [ -n "$L" ] || continue
    [ "$(grep -c -x -F "$L" "$PB")" = 1 ] || ABORT "launch_tuning: post_boot-yupik.sh no longer has exactly one \"$L\", review the 6.x block of a52sxq_launch_tuning.rc"
done << 'EOF'
echo 71 95 > /proc/sys/kernel/sched_upmigrate
echo 65 85 > /proc/sys/kernel/sched_downmigrate
echo 100 > /proc/sys/kernel/sched_group_upmigrate
echo 85 > /proc/sys/kernel/sched_group_downmigrate
echo 1 > /proc/sys/kernel/sched_walt_rotate_big_tasks
echo 0 > /proc/sys/kernel/sched_coloc_busy_hysteresis_enable_cpus
echo 240 > /proc/sys/kernel/sched_busy_hysteresis_enable_cpus
echo 0 > /proc/sys/kernel/sched_boost
echo "schedutil" > /sys/devices/system/cpu/cpufreq/policy0/scaling_governor
echo 0 > /sys/devices/system/cpu/cpufreq/policy0/schedutil/down_rate_limit_us
echo 0 > /sys/devices/system/cpu/cpufreq/policy0/schedutil/up_rate_limit_us
echo 1152000 > /sys/devices/system/cpu/cpufreq/policy0/schedutil/hispeed_freq
echo 0 > /sys/devices/system/cpu/cpufreq/policy0/schedutil/pl
echo "schedutil" > /sys/devices/system/cpu/cpufreq/policy4/scaling_governor
echo 0 > /sys/devices/system/cpu/cpufreq/policy4/schedutil/down_rate_limit_us
echo 0 > /sys/devices/system/cpu/cpufreq/policy4/schedutil/up_rate_limit_us
echo 1228800 > /sys/devices/system/cpu/cpufreq/policy4/schedutil/hispeed_freq
echo 85 > /sys/devices/system/cpu/cpufreq/policy4/schedutil/hispeed_load
echo 0 > /sys/devices/system/cpu/cpufreq/policy4/schedutil/rtg_boost_freq
echo 0 > /sys/devices/system/cpu/cpufreq/policy4/schedutil/pl
echo "schedutil" > /sys/devices/system/cpu/cpufreq/policy7/scaling_governor
echo 0 > /sys/devices/system/cpu/cpufreq/policy7/schedutil/down_rate_limit_us
echo 0 > /sys/devices/system/cpu/cpufreq/policy7/schedutil/up_rate_limit_us
echo 1324800 > /sys/devices/system/cpu/cpufreq/policy7/schedutil/hispeed_freq
echo 85 > /sys/devices/system/cpu/cpufreq/policy7/schedutil/hispeed_load
echo 0 > /sys/devices/system/cpu/cpufreq/policy7/schedutil/rtg_boost_freq
echo 0 > /sys/devices/system/cpu/cpufreq/policy7/schedutil/pl
echo 691200 > /sys/devices/system/cpu/cpufreq/policy0/schedutil/rtg_boost_freq
echo 51 > /proc/sys/kernel/sched_min_task_util_for_boost
echo 35 > /proc/sys/kernel/sched_min_task_util_for_colocation
echo 20000000 > /proc/sys/kernel/sched_task_unfilter_period
echo 1 > /proc/sys/kernel/sched_conservative_pl
setprop vendor.post_boot.parsed 1
EOF
# ... and nothing else of that kind: a new sched sysctl or governor tunable in the script needs a 6.x line too
[ "$(grep -c -E '^echo .* > /proc/sys/kernel/sched_' "$PB")" = 12 ] && \
    [ "$(grep -c -E '^echo .* > /sys/devices/system/cpu/cpufreq/policy[047]/(scaling_governor|schedutil/)' "$PB")" = 20 ] || \
    ABORT "launch_tuning: post_boot-yupik.sh has other sched sysctl / governor writes than the 6.x block of a52sxq_launch_tuning.rc mirrors"
# each mirrored value is in the rc's 6.x actions, on the 6.x name (the two-value sysctls quoted, as init needs them)
RC="$SRC/a52sxq_launch_tuning.rc"
# ... in the one action that keys on the 6.x performance switch (a52sxq_kernel_6x.rc sets sys.a52sxq.k6x_perf)
[ "$(grep -c -x -F "on property:vendor.post_boot.parsed=1 && property:ro.boot.a52sxq.k612vb=1 && property:sys.a52sxq.k6x_perf=on" "$RC")" = 1 ] && \
    [ "$(grep -c -E '^    setprop sys\.a52sxq\.k6x_perf \$\{persist\.sys\.a52sxq\.k6x_perf:-(on|off)\}$' "$SRC/../kernel_6x_mode/a52sxq_kernel_6x.rc")" = 1 ] || \
    ABORT "launch_tuning: the 6.x performance switch (sys.a52sxq.k6x_perf) is not wired between a52sxq_launch_tuning.rc and a52sxq_kernel_6x.rc"
M=0
while IFS=$'\t' read -r N V; do
    case "$N" in
        /proc/sys/kernel/*) N="/proc/sys/walt/${N#/proc/sys/kernel/}" ;;
        */scaling_governor) [ "$V" = schedutil ] || ABORT "launch_tuning: post_boot-yupik.sh selects the governor $V" ; V=walt ;;
        */schedutil/*) N="${N/\/schedutil\//\/walt\/}" ;;
        *) ABORT "launch_tuning: unexpected node $N" ;;
    esac
    [[ "$V" == *" "* ]] && V="\"$V\""
    [ "$(grep -c -x -F "    write $N $V" "$RC")" = 1 ] || ABORT "launch_tuning: a52sxq_launch_tuning.rc lacks the 6.x line \"write $N $V\""
    M=$((M + 1))
done < <(sed -n -E 's/^echo "?([^">]*[^"> ])"? > (\/proc\/sys\/kernel\/sched_[a-z_]+|\/sys\/devices\/system\/cpu\/cpufreq\/policy[047]\/(scaling_governor|schedutil\/[a-z_]+))$/\2\t\1/p' "$PB")
[ "$M" = 32 ] || ABORT "launch_tuning: $M of 32 post_boot-yupik.sh lines matched against the rc"
unset PB L RC V N M
# SELinux: init may write the Qualcomm input boost nodes (label sysfs_devices_system_cpu; plat policy only lets init
# setattr them). A rule naming a missing type would stop the boot, so both types must exist first.
CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
RULE="(allow init sysfs_devices_system_cpu (file (write open)))"
[ -f "$CIL" ] || ABORT "launch_tuning: plat_sepolicy.cil not found"
for t in init sysfs_devices_system_cpu; do
    grep -q -x -F "(type $t)" "$CIL" || ABORT "launch_tuning: type $t not in plat_sepolicy.cil"
done
if ! grep -q -x -F "$RULE" "$CIL"; then
    [ -z "$(tail -c 1 "$CIL")" ] || echo >> "$CIL"
    echo "$RULE" >> "$CIL"
fi
grep -q -x -F "$RULE" "$CIL" || ABORT "launch_tuning: input boost rule missing from plat_sepolicy.cil"
LOG "- lz4 zram; vendor sched_downmigrate/upmigrate (65 85 / 71 95) and input boost (gold/prime 1766 MHz, 150 ms) applied after post_boot, then the perf HAL restarted; 6.x kernel: the post_boot WALT sysctls on /proc/sys/walt and the walt governor with the vendor tunables"
unset SRC CIL RULE t RAMPLUS_RC
