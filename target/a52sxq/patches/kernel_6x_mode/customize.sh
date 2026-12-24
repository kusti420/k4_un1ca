# See module.prop. SELinux side of "6.x mode": labels and rules that only a 6.x kernel exercises, so the ROM boots
# cleanly on both kernels with one image. The runtime switch itself (ro.boot.a52sxq.k612vb=1 from the 6.12 package's
# vendor command line) lives in the rc files of the patches it concerns: tethering (netbpfload.rc), tethering_trains
# (mainline_tethering_gate.rc), susfs_defaults, kernel_feature_check.
SRC="$SRC_DIR/target/a52sxq/patches/kernel_6x_mode"
SEL="$WORK_DIR/system/system/etc/selinux"
PCIL="$SEL/plat_sepolicy.cil"
VCIL="$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
[ -f "$PCIL" ] || ABORT "kernel_6x_mode: plat_sepolicy.cil not found"
[ -f "$VCIL" ] || ABORT "kernel_6x_mode: vendor_sepolicy.cil not found"
# every policy part init compiles (a genfscon path may appear only once across all of them)
ALL_CIL=("$PCIL" "$VCIL")
for f in "$SEL"/plat_sepolicy_genfs_*.cil "$WORK_DIR/system/system/system_ext/etc/selinux/system_ext_sepolicy.cil" \
    "$WORK_DIR/system_ext/etc/selinux/system_ext_sepolicy.cil" "$WORK_DIR/product/etc/selinux/product_sepolicy.cil" \
    "$WORK_DIR/odm/etc/selinux/odm_sepolicy.cil"; do
    [ -f "$f" ] && ALL_CIL+=("$f")
done
has_type() { grep -q -x -F "(type $1)" "$PCIL" "$VCIL"; }

# 1. genfscon for 6.x-only sysfs paths -> vendor_sepolicy.cil, in the stock vendor's own CIL form
N=0
HDR=0
while read -r KW FS P CTX REST; do
    case "$KW" in "" | "#"*) continue ;; esac
    [ "$KW" = genfscon ] && [ -n "$FS" ] && [ -n "$P" ] && [ -z "$REST" ] || \
        ABORT "kernel_6x_mode: bad line in genfs_contexts_6x: $KW $FS $P $CTX $REST"
    [[ "$P" == /* ]] && [[ "$P" != *[\"\(\)\ ]* ]] || ABORT "kernel_6x_mode: bad path $P"
    [[ "$CTX" =~ ^u:object_r:([a-z0-9_]+):s0$ ]] || ABORT "kernel_6x_mode: bad context $CTX (want u:object_r:<type>:s0)"
    T="${BASH_REMATCH[1]}"
    has_type "$T" || ABORT "kernel_6x_mode: type $T (for $P) is in neither plat_sepolicy.cil nor vendor_sepolicy.cil"
    LINE="(genfscon $FS $P (u object_r $T ((s0) (s0))))"
    if grep -q -x -F "$LINE" "$VCIL"; then
        continue
    fi
    for f in "${ALL_CIL[@]}"; do
        if grep -q -F -e "(genfscon $FS $P " -e "(genfscon $FS \"$P\" " "$f"; then
            ABORT "kernel_6x_mode: $P is already labelled in ${f//$WORK_DIR/}: $(grep -F -e "(genfscon $FS $P " -e "(genfscon $FS \"$P\" " "$f" | head -n 1)"
        fi
    done
    if [ "$HDR" = 0 ]; then
        [ -z "$(tail -c 1 "$VCIL")" ] || echo >> "$VCIL"
        echo "; 6.x kernel sysfs labels (target/a52sxq/patches/kernel_6x_mode/genfs_contexts_6x)" >> "$VCIL"
        HDR=1
    fi
    echo "$LINE" >> "$VCIL"
    N=$((N + 1))
done < "$SRC/genfs_contexts_6x"
[ "$(grep -v -c -E '^[[:space:]]*(#|$)' "$SRC/genfs_contexts_6x")" = \
    "$(grep -v -E '^[[:space:]]*(#|$)' "$SRC/genfs_contexts_6x" | while read -r _ FS P CTX; do T="${CTX#u:object_r:}"; \
        grep -c -x -F "(genfscon $FS $P (u object_r ${T%:s0} ((s0) (s0))))" "$VCIL"; done | grep -c -x 1)" ] || \
    ABORT "kernel_6x_mode: not every genfs_contexts_6x line is in vendor_sepolicy.cil exactly once"
LOG "- 6.x kernel sysfs labels: $N genfscon line(s) added to vendor_sepolicy.cil"

# 2. platform rules (sepolicy_6x.cil) -> plat_sepolicy.cil
N=0
while IFS= read -r RULE; do
    case "$RULE" in "" | ";"*) continue ;; esac
    [[ "$RULE" =~ ^\(allow\ ([a-z0-9_]+)\ ([a-z0-9_]+)\ \(([a-z0-9_]+)\ \(([a-z0-9_ ]+)\)\)\)$ ]] || \
        ABORT "kernel_6x_mode: sepolicy_6x.cil: only single-line allow rules are supported: $RULE"
    for t in "${BASH_REMATCH[1]}" "${BASH_REMATCH[2]}"; do
        [ "$t" = self ] || has_type "$t" || ABORT "kernel_6x_mode: type $t not in the policy, review sepolicy_6x.cil"
    done
    grep -q "^(class ${BASH_REMATCH[3]} (" "$PCIL" || ABORT "kernel_6x_mode: class ${BASH_REMATCH[3]} not in plat_sepolicy.cil"
    grep -q -x -F "$RULE" "$PCIL" && continue
    [ -z "$(tail -c 1 "$PCIL")" ] || echo >> "$PCIL"
    echo "$RULE" >> "$PCIL"
    N=$((N + 1))
done < "$SRC/sepolicy_6x.cil"
LOG "- 6.x kernel platform rules: $N added to plat_sepolicy.cil"

# 3. 6.x-only runtime settings (a52sxq_kernel_6x.rc: sync_on_suspend off, fuse-bpf off, ...) and no debugfs mount.
# The first two are setprops of
# properties nothing else may set first (a ro property set by a build.prop would make the setprop fail silently), and
# they rely on init.rc's own sync_on_suspend action.
SYS="$WORK_DIR/system/system"
grep -q -x -F "on boot && property:suspend.disable_sync_on_suspend=true" "$SYS/etc/init/hw/init.rc" && \
    grep -q -x -F "    write /sys/power/sync_on_suspend 0" "$SYS/etc/init/hw/init.rc" || \
    ABORT "kernel_6x_mode: init.rc no longer writes sync_on_suspend on suspend.disable_sync_on_suspend=true"
for f in "$SYS/build.prop" "$SYS/system_ext/etc/build.prop" "$WORK_DIR/system_ext/etc/build.prop" \
    "$WORK_DIR/product/etc/build.prop" "$WORK_DIR/vendor/build.prop" "$WORK_DIR/vendor/default.prop" \
    "$WORK_DIR/odm/etc/build.prop"; do
    [ -f "$f" ] || continue
    grep -q -E "^(ro\.fuse\.bpf\.enabled|suspend\.disable_sync_on_suspend)=" "$f" && \
        ABORT "kernel_6x_mode: ${f//$WORK_DIR/} already sets ro.fuse.bpf.enabled or suspend.disable_sync_on_suspend, review a52sxq_kernel_6x.rc"
done
# debugfs is never mounted. The only mounters in the image are the vendor's init.qcom.rc and init.qti.kernel.rc, both
# "mount debugfs debugfs /sys/kernel/debug" + "chmod 0755 /sys/kernel/debug" in an early-init action. On the ROM's
# 5.4 kernel CONFIG_DEBUG_FS is not set: the filesystem type does not exist, /sys/kernel/debug does not exist, both
# commands fail on every boot, so without them 5.4 does exactly what it did (two init error lines less). A 6.x GKI
# kernel has debugfs, and there this user build ran with it mounted read-write: attack surface and a tell. Unmounting
# it later cannot work (9.3.173 on the phone: EBUSY, about 50 processes hold /sys/kernel/debug/tracing/trace_marker,
# the tracefs automount inside debugfs), so the two commands are taken out of both files here; nothing can then open
# a file in it. The actions' other commands stay, among them "mount tracefs tracefs /sys/kernel/tracing".
# Tracing then runs as on 5.4, through /sys/kernel/tracing alone, and that is checked too: init.rc mounts tracefs
# there at early-init, atrace.rc opens up its trace_marker, and libcutils knows that path (it tries it first, the
# debugfs one second). The build stops when a mounter is not where it was, or when anything else mounts debugfs.
DBG_MARK="    # (target/a52sxq/patches/kernel_6x_mode: debugfs is not mounted, see /system/etc/init/a52sxq_kernel_6x.rc)"
for f in "$WORK_DIR/vendor/etc/init/hw/init.qcom.rc" "$WORK_DIR/vendor/etc/init/hw/init.qti.kernel.rc"; do
    [ -f "$f" ] || ABORT "kernel_6x_mode: ${f//$WORK_DIR/} not found"
    if grep -q -x -F -- "$DBG_MARK" "$f" && ! grep -q -E "^[[:space:]]*mount[[:space:]]+debugfs[[:space:]]" "$f"; then
        continue
    fi
    # exactly one mount, in an "on early-init" action, followed by its chmod, with the tracefs mount in the same action
    [ "$(awk '
        /^on[[:space:]]/ { act = $0; inact = 0; next }
        /^[[:space:]]*mount[[:space:]]+debugfs[[:space:]]/ {
            n++
            if ($0 ~ /^[[:space:]]+mount debugfs debugfs \/sys\/kernel\/debug$/ && act == "on early-init") { want = NR + 1; inact = 1 }
            next
        }
        NR == want && /^[[:space:]]+chmod 0755 \/sys\/kernel\/debug$/ { pair = 1; next }
        inact && pair && /^[[:space:]]+mount tracefs tracefs \/sys\/kernel\/tracing$/ { tr = 1 }
        END { print (n == 1 && pair && tr) ? "ok" : "changed" }
    ' "$f")" = "ok" ] || \
        ABORT "kernel_6x_mode: ${f//$WORK_DIR/}: the early-init debugfs mount (mount, chmod, then the tracefs mount) is not as expected"
    sed -i -E '/^[[:space:]]+mount debugfs debugfs \/sys\/kernel\/debug$/{
        N
        s|^.*\n[[:space:]]+chmod 0755 /sys/kernel/debug$|'"$DBG_MARK"'|
    }' "$f"
    grep -q -x -F -- "$DBG_MARK" "$f" && ! grep -q -E "(mount[[:space:]]+debugfs[[:space:]]|chmod 0755 /sys/kernel/debug$)" "$f" && \
        grep -q -x -E "[[:space:]]+mount tracefs tracefs /sys/kernel/tracing" "$f" || \
        ABORT "kernel_6x_mode: failed to take the debugfs mount out of ${f//$WORK_DIR/}"
done
# nothing else may mount it: no rc file of any partition, no fstab, no script. The one script line there is belongs
# to another board (init.qcom.post_boot.sh, target qsd8650a_st1x) and never runs here.
DBG_HITS="$(grep -r -I -l -E "^[[:space:]]*mount[[:space:]]+(-t[[:space:]]+)?debugfs[[:space:]]" \
    "$SYS/etc/init" "$SYS/system_ext/etc/init" "$WORK_DIR/system_ext/etc/init" "$WORK_DIR/product/etc/init" \
    "$WORK_DIR/vendor/etc/init" "$WORK_DIR/odm/etc/init" "$SRC/a52sxq_kernel_6x.rc" 2> /dev/null || true)"
[ -z "$DBG_HITS" ] || ABORT "kernel_6x_mode: debugfs is still mounted by: ${DBG_HITS//$WORK_DIR/}"
DBG_HITS="$(grep -l -E "^[^#]*debugfs" "$WORK_DIR/vendor/etc"/fstab* "$SYS/etc"/fstab* "$WORK_DIR/odm/etc"/fstab* 2> /dev/null || true)"
[ -z "$DBG_HITS" ] || ABORT "kernel_6x_mode: an fstab mounts debugfs: ${DBG_HITS//$WORK_DIR/}"
DBG_HITS="$(grep -r -I -n -E "mount[^#]*debugfs" "$WORK_DIR/vendor/bin" "$SYS/bin" "$SYS/system_ext/bin" 2> /dev/null || true)"
if [ -n "$DBG_HITS" ]; then
    [ "$(wc -l <<< "$DBG_HITS")" = 1 ] && [[ "$DBG_HITS" == "$WORK_DIR/vendor/bin/init.qcom.post_boot.sh:"*"mount -t debugfs none /sys/kernel/debug" ]] && \
        grep -B 1 -E "mount -t debugfs none /sys/kernel/debug" "$WORK_DIR/vendor/bin/init.qcom.post_boot.sh" | \
            grep -q -x -E '[[:space:]]*"qsd8650a_st1x"\)' || \
        ABORT "kernel_6x_mode: a script mounts debugfs: ${DBG_HITS//$WORK_DIR/}"
fi
grep -q -E "debugfs_restrictions|keep_debugfs_mounted|mount[[:space:]]+debugfs" "$SYS/etc/init/hw/init.rc" && \
    ABORT "kernel_6x_mode: init.rc now handles debugfs itself (debugfs_restrictions), review this step"
# tracing without debugfs: tracefs at /sys/kernel/tracing from init.rc's early-init, its trace_marker opened up by
# atrace.rc, and a libcutils that opens that path
[ "$(awk '/^on[[:space:]]/ { act = $0 } /^[[:space:]]+mount tracefs tracefs \/sys\/kernel\/tracing( |$)/ { print act; exit }' \
    "$SYS/etc/init/hw/init.rc")" = "on early-init" ] || \
    ABORT "kernel_6x_mode: init.rc no longer mounts tracefs at /sys/kernel/tracing at early-init"
grep -q -x -E "[[:space:]]+chmod 0222 /sys/kernel/tracing/trace_marker" "$SYS/etc/init/atrace.rc" || \
    ABORT "kernel_6x_mode: atrace.rc no longer opens up /sys/kernel/tracing/trace_marker"
for f in "$SYS/lib64/libcutils.so" "$SYS/lib/libcutils.so"; do
    [ -f "$f" ] || { [ "$f" = "$SYS/lib/libcutils.so" ] && continue; ABORT "kernel_6x_mode: ${f//$WORK_DIR/} not found"; }
    grep -q -a -F "/sys/kernel/tracing/trace_marker" "$f" || \
        ABORT "kernel_6x_mode: ${f//$WORK_DIR/} does not know /sys/kernel/tracing/trace_marker (tracing would need debugfs)"
done
LOG "- 6.x kernel: debugfs mount taken out of the vendor rc files (it only ever succeeded on 6.x), tracing stays on /sys/kernel/tracing"
unset DBG_MARK DBG_HITS
# Software A2DP on 6.x (a52sxq_kernel_6x.rc: persist.bluetooth.a2dp_offload.disabled=true) needs the vendor's software
# path: the "bluetooth" audio module in the policy the audio server loads, its HAL, and the Samsung Bluetooth audio HAL
# with a software A2DP provider; and the Bluetooth audio HAL must not be switched off.
VE="$WORK_DIR/vendor/etc"
grep -q '<xi:include href="bluetooth_audio_policy_configuration.xml"/>' "$VE/audio_policy_configuration_sec.xml" && \
    grep -q '<module name="bluetooth" halVersion=' "$VE/bluetooth_audio_policy_configuration.xml" && \
    grep -q '<mixPort name="a2dp output" role="source"' "$VE/bluetooth_audio_policy_configuration.xml" && \
    grep -q 'type="AUDIO_DEVICE_OUT_BLUETOOTH_A2DP" role="sink"' "$VE/bluetooth_audio_policy_configuration.xml" || \
    ABORT "kernel_6x_mode: the audio policy has no bluetooth module with an A2DP output (software A2DP impossible)"
for f in lib/hw/audio.bluetooth.default.so lib/hw/vendor.samsung.hardware.bluetooth.audio@2.1-impl.so; do
    [ -f "$WORK_DIR/vendor/$f" ] || ABORT "kernel_6x_mode: /vendor/$f missing (software A2DP impossible)"
done
grep -q -a "A2dpSoftwareAudioProvider" "$WORK_DIR/vendor/lib/hw/vendor.samsung.hardware.bluetooth.audio@2.1-impl.so" || \
    ABORT "kernel_6x_mode: the vendor Bluetooth audio HAL has no software A2DP provider"
for f in "$SYS/build.prop" "$WORK_DIR/product/etc/build.prop" "$WORK_DIR/vendor/build.prop" "$WORK_DIR/vendor/default.prop"; do
    [ -f "$f" ] || continue
    grep -q -E "^persist\.bluetooth\.bluetooth_audio_hal\.disabled=(true|1)" "$f" && \
        ABORT "kernel_6x_mode: ${f//$WORK_DIR/} disables the Bluetooth audio HAL (software A2DP needs it)"
done
unset VE

# 4. Performance HAL node variants for 6.x (a52sxq_kernel_6x.rc binds them over the stock files at early-boot on a
# 6.x kernel, the way the GPU driver selector binds its files; the stock files stay as they are, so 5.4 is untouched).
# 4a. Qualcomm perf HAL: /vendor/etc/k6x/perf/targetresourceconfigs.xml = the stock file + one Node override per line
# of perf_nodes_6x. Checked first: each line's 5.4 node is what the stock pair of files resolves to for yupik and the
# resource is supported; the result parses and resolves every listed resource to its 6.x node, nothing else changed.
PERF="$WORK_DIR/vendor/etc/perf"
K6X="$WORK_DIR/vendor/etc/k6x"
for f in commonresourceconfigs.xml commonsysnodesconfigs.xml targetresourceconfigs.xml targetconfig.xml; do
    [ -f "$PERF/$f" ] || ABORT "kernel_6x_mode: /vendor/etc/perf/$f not found"
done
grep -q -a -F "/vendor/etc/perf/targetresourceconfigs.xml" "$WORK_DIR/vendor/lib64/libqti-perfd.so" || \
    ABORT "kernel_6x_mode: libqti-perfd.so no longer reads /vendor/etc/perf/targetresourceconfigs.xml"
PERF_RC="$WORK_DIR/vendor/etc/init/vendor.qti.hardware.perf@2.2-service.rc"
HYP_RC="$WORK_DIR/vendor/etc/init/hyper-default-sec.rc"
[ -f "$PERF_RC" ] && [ -f "$HYP_RC" ] || ABORT "kernel_6x_mode: the perf HAL or HYPER HAL rc is missing"
grep -A3 -E '^service perf-hal-2-2 /vendor/bin/hw/vendor\.qti\.hardware\.perf@2\.2-service$' "$PERF_RC" | grep -q -x -E '[[:space:]]*class hal' || \
    ABORT "kernel_6x_mode: perf-hal-2-2 is no longer a class hal service (the early-boot bind in a52sxq_kernel_6x.rc must precede its start)"
grep -A3 -E '^service vendor\.samsung\.hardware\.hyper-default ' "$HYP_RC" | grep -q -x -E '[[:space:]]*class hal' || \
    ABORT "kernel_6x_mode: the HYPER HAL is no longer a class hal service (the early-boot bind must precede its start)"
EVAL "mkdir -p \"$K6X/perf\" \"$K6X/hyper\"" || ABORT "kernel_6x_mode: mkdir /vendor/etc/k6x failed"
python3 "$SRC/perf_nodes_6x.py" "$PERF/commonresourceconfigs.xml" "$PERF/targetresourceconfigs.xml" "$SRC/perf_nodes_6x" \
    "$K6X/perf/targetresourceconfigs.xml" || ABORT "kernel_6x_mode: building the 6.x perf HAL node file failed"
# The HAL also obtains its CPU maximum node from a separate system-node table.
# It opens index 3 to monitor CPU hotplug events from the same driver.
[ "$(grep -c -F '<SysNode Idx="0x2" Node="/sys/module/msm_performance/parameters/cpu_max_freq"' "$PERF/commonsysnodesconfigs.xml")" = 1 ] || \
    ABORT "kernel_6x_mode: expected CPU maximum frequency system node at index 0x2"
[ "$(grep -c -F '<SysNode Idx="0x3" Node="/sys/module/msm_performance/events/cpu_hotplug"' "$PERF/commonsysnodesconfigs.xml")" = 1 ] || \
    ABORT "kernel_6x_mode: expected CPU hotplug event at index 0x3"
sed -e 's|Idx="0x2" Node="/sys/module/msm_performance/parameters/cpu_max_freq"|Idx="0x2" Node="/sys/kernel/msm_performance/parameters/cpu_max_freq"|' \
    -e 's|Idx="0x3" Node="/sys/module/msm_performance/events/cpu_hotplug"|Idx="0x3" Node="/sys/kernel/msm_performance/events/cpu_hotplug"|' \
    "$PERF/commonsysnodesconfigs.xml" > "$K6X/perf/commonsysnodesconfigs.xml" || ABORT "kernel_6x_mode: writing the 6.x CPU system nodes failed"
SET_METADATA "vendor" "etc/k6x" 0 2000 755 "u:object_r:vendor_configs_file:s0"
SET_METADATA "vendor" "etc/k6x/perf" 0 2000 755 "u:object_r:vendor_configs_file:s0"
SET_METADATA "vendor" "etc/k6x/perf/commonsysnodesconfigs.xml" 0 0 644 "u:object_r:vendor_configs_file:s0"
SET_METADATA "vendor" "etc/k6x/perf/targetresourceconfigs.xml" 0 0 644 "u:object_r:vendor_configs_file:s0"
LOG "- 6.x perf HAL nodes: /vendor/etc/k6x/perf/targetresourceconfigs.xml ($(grep -c -v -E '^[[:space:]]*(#|$)' "$SRC/perf_nodes_6x") resources moved)"
# 4b. Samsung HYPER HAL: its chipset file names the governor directory in three sysfs ids (down_rate_limit_us of
# cpu0/4/7); on 6.x the WALT governor's directory is "walt". Everything else in the file is byte-identical.
HYP="$WORK_DIR/vendor/etc/hyper/config_chipset.json"
[ -f "$HYP" ] || ABORT "kernel_6x_mode: /vendor/etc/hyper/config_chipset.json not found"
grep -q -a -F "config_chipset.json" "$WORK_DIR/vendor/lib64/libhyper.so" "$WORK_DIR/vendor/bin/hw/vendor.samsung.hardware.hyper-service" || \
    ABORT "kernel_6x_mode: the HYPER HAL no longer reads config_chipset.json"
[ "$(grep -c -F "/cpufreq/schedutil/" "$HYP")" = 3 ] && \
    [ "$(grep -c -E '^      "Path": "/sys/devices/system/cpu/cpu[047]/cpufreq/schedutil/down_rate_limit_us"$' "$HYP")" = 3 ] || \
    ABORT "kernel_6x_mode: config_chipset.json no longer has exactly the three schedutil/down_rate_limit_us paths"
# DDR floor: the chipset file turns the DDR MHz steps of DDRMinFreq / DDRMaxFreq into the 5.4 devfreq unit (MB/s at
# 4 bytes: x * 1000 * 1000 * 4 / 1024 / 1024); the 6.x memlat nodes take kHz (memlat.c: memfreq_khz), i.e. x * 1000.
[ "$(grep -c -x -F '      "Formula": "x * 1000 * 1000 * 4 / 1024 / 1024",' "$HYP")" = 2 ] && \
    [ "$(grep -B1 -x -F '      "Formula": "x * 1000 * 1000 * 4 / 1024 / 1024",' "$HYP" | grep -c -E '^      "Name": "DDR(Min|Max)Freq",$')" = 2 ] || \
    ABORT "kernel_6x_mode: config_chipset.json no longer has the MB/s formula on exactly DDRMinFreq and DDRMaxFreq"
sed -e 's|/cpufreq/schedutil/down_rate_limit_us"$|/cpufreq/walt/down_rate_limit_us"|' \
    -e 's|^      "Formula": "x \* 1000 \* 1000 \* 4 / 1024 / 1024",$|      "Formula": "x * 1000",|' "$HYP" > "$K6X/hyper/config_chipset.json" || \
    ABORT "kernel_6x_mode: writing the 6.x HYPER chipset file failed"
[ "$(grep -c -F "/cpufreq/walt/down_rate_limit_us" "$K6X/hyper/config_chipset.json")" = 3 ] && \
    ! grep -q -F "schedutil" "$K6X/hyper/config_chipset.json" && \
    [ "$(diff "$HYP" "$K6X/hyper/config_chipset.json" | grep -c '^[<>]')" = 10 ] && \
    python3 -c 'import json,sys; json.load(open(sys.argv[1]))' "$K6X/hyper/config_chipset.json" || \
    ABORT "kernel_6x_mode: the 6.x HYPER chipset file is not the stock one with three paths moved"
SET_METADATA "vendor" "etc/k6x/hyper" 0 2000 755 "u:object_r:vendor_configs_file:s0"
SET_METADATA "vendor" "etc/k6x/hyper/config_chipset.json" 0 0 644 "u:object_r:vendor_configs_file:s0"
[ "$(grep -c -x -F '      "Formula": "x * 1000",' "$K6X/hyper/config_chipset.json")" = 2 ] || ABORT "kernel_6x_mode: the 6.x DDR formula is not in the chipset variant"
# ... and config_vendor.json names the node: the gold cluster's compute ("latfloor") DDR monitor, on 6.x
# bus_dcvs/DDR/soc:qcom,memlat:ddr:gold-compute (in the 6.12 phone listing, with min_freq / max_freq). perf_tuning,
# which runs after this patch, edits config_vendor.json (Light profile CPU cap) and repeats that edit on this variant.
HYPV="$WORK_DIR/vendor/etc/hyper/config_vendor.json"
[ -f "$HYPV" ] || ABORT "kernel_6x_mode: /vendor/etc/hyper/config_vendor.json not found"
for f in min_freq max_freq; do
    [ "$(grep -c -E "^      \"BoostPath\" ?: \"/sys/class/devfreq/soc:qcom,cpu4-cpu-ddr-latfloor/$f\",\$" "$HYPV")" = 1 ] || \
        ABORT "kernel_6x_mode: config_vendor.json no longer has one BoostPath .../soc:qcom,cpu4-cpu-ddr-latfloor/$f"
done
[ "$(grep -c -F "cpu4-cpu-ddr-latfloor" "$HYPV")" = 2 ] || ABORT "kernel_6x_mode: config_vendor.json uses the cpu4 DDR latfloor node elsewhere too"
for f in init.samsung.rc; do
    for t in "chmod 0664" "chown root system"; do
        for n in min_freq max_freq; do
            grep -q -x -E "[[:space:]]*$t /sys/class/devfreq/soc:qcom,cpu4-cpu-ddr-latfloor/$n" "$WORK_DIR/vendor/etc/init/hw/$f" || \
                ABORT "kernel_6x_mode: $f no longer does '$t' on the 5.4 DDR latfloor $n (a52sxq_kernel_6x.rc mirrors it for 6.x)"
            grep -q -x -F "    $t /sys/devices/system/cpu/bus_dcvs/DDR/soc:qcom,memlat:ddr:gold-compute/$n" "$SRC/a52sxq_kernel_6x.rc" || \
                ABORT "kernel_6x_mode: a52sxq_kernel_6x.rc lacks '$t' for the 6.x DDR $n node"
        done
    done
done
# HYPER's TOPAPP_SHARE default is the value a52sxq_kernel_6x.rc writes to the top-app group (reason there), or HYPER
# would put 1024 back whenever it applies its default.
TOPSHARE="$(sed -n 's|^    write /dev/cpuctl/top-app/cpu\.shares \([0-9][0-9]*\)$|\1|p' "$SRC/a52sxq_kernel_6x.rc")"
[[ "$TOPSHARE" =~ ^[0-9]+$ ]] || ABORT "kernel_6x_mode: a52sxq_kernel_6x.rc does not write the top-app cpu.shares once"
[ "$(sed -n '/^      "Name": "TOPAPP_SHARE",$/,/^    }/p' "$HYPV" | grep -c -x -E '      "(BoostPath" : "/dev/cpuctl/top-app/cpu\.shares|DefaultValue": "1024)",')" = 2 ] || \
    ABORT "kernel_6x_mode: config_vendor.json's TOPAPP_SHARE is no longer top-app/cpu.shares with default 1024"
sed -e "/^      \"Name\": \"TOPAPP_SHARE\",\$/,/^    }/s/\"DefaultValue\": \"1024\"/\"DefaultValue\": \"$TOPSHARE\"/" \
    -e 's|"/sys/class/devfreq/soc:qcom,cpu4-cpu-ddr-latfloor/\(m[ia][nx]_freq\)",$|"/sys/devices/system/cpu/bus_dcvs/DDR/soc:qcom,memlat:ddr:gold-compute/\1",|' \
    "$HYPV" > "$K6X/hyper/config_vendor.json" || ABORT "kernel_6x_mode: writing the 6.x HYPER vendor file failed"
[ "$(diff "$HYPV" "$K6X/hyper/config_vendor.json" | grep -c '^[<>]')" = 6 ] && \
    [ "$(diff "$HYPV" "$K6X/hyper/config_vendor.json" | grep -c -x -F ">       \"DefaultValue\": \"$TOPSHARE\",")" = 1 ] && \
    [ "$(grep -c -F '"/sys/devices/system/cpu/bus_dcvs/DDR/soc:qcom,memlat:ddr:gold-compute/m' "$K6X/hyper/config_vendor.json")" = 2 ] && \
    python3 -c 'import json,sys; json.load(open(sys.argv[1]))' "$K6X/hyper/config_vendor.json" || \
    ABORT "kernel_6x_mode: the 6.x HYPER vendor file is not the stock one with the two DDR paths moved and the top-app share set"
SET_METADATA "vendor" "etc/k6x/hyper/config_vendor.json" 0 0 644 "u:object_r:vendor_configs_file:s0"
# the switch: one action sets sys.a52sxq.k6x_perf from the persistent property with a default, the bind action keys on it
[ "$(grep -c -E '^    setprop sys\.a52sxq\.k6x_perf \$\{persist\.sys\.a52sxq\.k6x_perf:-(on|off)\}$' "$SRC/a52sxq_kernel_6x.rc")" = 1 ] && \
    grep -q -x -F "on zygote-start && property:ro.boot.a52sxq.k612vb=1" "$SRC/a52sxq_kernel_6x.rc" && \
    grep -q -x -F "on early-boot && property:ro.boot.a52sxq.k612vb=1 && property:sys.a52sxq.k6x_perf=on" "$SRC/a52sxq_kernel_6x.rc" || \
    ABORT "kernel_6x_mode: the 6.x performance switch actions are not in a52sxq_kernel_6x.rc as expected"
awk '/^on late-init$/ {f = 1; next} /^(on|service|import) / {f = 0} f' "$SYS/etc/init/hw/init.rc" | grep -E '^[[:space:]]*trigger (post-fs-data|zygote-start|early-boot|boot)$' | tr -s '[:space:]' ' ' | \
    grep -q -x -F " trigger post-fs-data trigger zygote-start trigger early-boot trigger boot " || \
    ABORT "kernel_6x_mode: init.rc's late-init no longer runs post-fs-data, zygote-start, early-boot, boot in that order (the switch relies on it)"
# The binds are init "mount ... bind" lines in a /system rc (init's own domain): file targets labelled
# vendor_configs_file, which init may mount on (sepolicy_6x.cil; the GPU driver selector adds the same rule), and both
# sources carry that label through the platform file_contexts (/vendor/etc(/.*)?).
grep -q -E '^/\(vendor\|system/vendor\)/etc\(/\.\*\)\?[[:space:]]+u:object_r:vendor_configs_file:s0$' "$SEL/plat_file_contexts" || \
    ABORT "kernel_6x_mode: /vendor/etc is no longer vendor_configs_file in plat_file_contexts, review the binds"
grep -q -E '/etc/(perf|hyper|k6x)[/(]' "$SEL/plat_file_contexts" "$WORK_DIR/vendor/etc/selinux/vendor_file_contexts" && \
    ABORT "kernel_6x_mode: /vendor/etc/perf, hyper or k6x have their own file_contexts entry now, review the binds"
grep -q -x -F "(allow init vendor_configs_file (file (mounton)))" "$PCIL" || \
    ABORT "kernel_6x_mode: init may not mount on vendor_configs_file files (sepolicy_6x.cil rule missing)"
for f in perf/targetresourceconfigs.xml perf/commonsysnodesconfigs.xml hyper/config_chipset.json hyper/config_vendor.json; do
    grep -q -x -F "    mount none /vendor/etc/k6x/$f /vendor/etc/$f bind" "$SRC/a52sxq_kernel_6x.rc" || \
        ABORT "kernel_6x_mode: a52sxq_kernel_6x.rc does not bind /vendor/etc/k6x/$f"
done
LOG "- 6.x HYPER HAL nodes: /vendor/etc/k6x/hyper/config_{chipset,vendor}.json (governor directory walt, DDR floor on bus_dcvs in kHz); the 6.x performance block is $(grep -o -E 'k6x_perf:-(on|off)' "$SRC/a52sxq_kernel_6x.rc" | cut -d- -f2) by default"
unset PERF K6X HYP HYPV PERF_RC HYP_RC TOPSHARE n

# 5. Removable storage on 6.x. The 5.4 kernel mounts exFAT (and FAT on SD cards) through Samsung's sdfat driver, which
# the vendor policy labels vfat (genfscon sdfat / vfat); it registers no "exfat" filesystem. The 6.x kernels have the
# upstream exfat driver instead, and this vold then takes its AOSP branch: type "exfat" with the plain uid/gid/mask
# options when /proc/filesystems has no sdfat (the Samsung branch: type "sdfat", "fs=exfat,adj_req,..."), FAT as "vfat".
# Checked here: vold still has both branches and reads /proc/filesystems, and the helpers both branches require exist.
VOLD="$SYS/bin/vold"
[ -f "$VOLD" ] || ABORT "kernel_6x_mode: /system/bin/vold not found"
for t in "/proc/filesystems" "uid=%d,gid=%d,fmask=%o,dmask=%o" "fs=exfat,adj_req,iocharset=iso8859-1,utf8,uid=%d,gid=%d,fmask=%o,dmask=%o" \
    "utf8,uid=%d,gid=%d,fmask=%o,dmask=%o,shortname=mixed"; do
    [ "$(tr '\0' '\n' < "$VOLD" | grep -a -c -x -F -- "$t")" -ge 1 ] || \
        ABORT "kernel_6x_mode: vold no longer has \"$t\" (its exfat/vfat fallback for kernels without sdfat changed, review section 5)"
done
for f in fsck.exfat_sec mkfs.exfat_sec fsck.vfat mkfs.vfat; do
    [ -f "$SYS/bin/$f" ] || ABORT "kernel_6x_mode: /system/bin/$f missing (vold reports exFAT/FAT unsupported without it)"
done
# Label parity: with the platform's "genfscon exfat / exfat" an exFAT card is labelled exfat on 6.x but vfat on 5.4
# (sdfat), and the vendor policy only knows vfat (camera, media, installd, sdcard daemon, kernel, ueventd rules have no
# exfat twin). Label exfat mounts vfat as well, so a card looks the same to every domain on both kernels. The 5.4
# kernel has no exfat filesystem type, so this line is never used there.
grep -q -x -F "(genfscon sdfat / (u object_r vfat ((s0) (s0))))" "$VCIL" || \
    ABORT "kernel_6x_mode: the vendor policy no longer labels sdfat mounts vfat, review the exfat label"
grep -E "^\(typeattributeset sdcard_type \(" "$PCIL" | grep -q -E "[( ]vfat[ )]" || ABORT "kernel_6x_mode: vfat is not an sdcard_type"
EXF_OLD='(genfscon exfat "/" (u object_r exfat ((s0) (s0))))'
EXF_NEW='(genfscon exfat "/" (u object_r vfat ((s0) (s0))))'
if ! grep -q -x -F "$EXF_NEW" "$PCIL"; then
    [ "$(grep -c -x -F "$EXF_OLD" "$PCIL")" = 1 ] || ABORT "kernel_6x_mode: plat_sepolicy.cil has no single '$EXF_OLD'"
    python3 - "$PCIL" "$EXF_OLD" "$EXF_NEW" << 'PYEOF' || ABORT "kernel_6x_mode: relabelling exfat failed"
import sys
p, old, new = sys.argv[1:4]
s = open(p).read()
if s.count("\n" + old + "\n") != 1:
    sys.exit("anchor not found exactly once")
open(p, "w").write(s.replace("\n" + old + "\n", "\n" + new + "\n"))
PYEOF
fi
for f in "${ALL_CIL[@]}"; do
    [ "$f" = "$PCIL" ] && continue
    grep -q -E '^\(genfscon exfat ' "$f" && ABORT "kernel_6x_mode: ${f//$WORK_DIR/} labels exfat too"
done
[ "$(grep -c -E '^\(genfscon exfat ' "$PCIL")" = 1 ] && grep -q -x -F "$EXF_NEW" "$PCIL" || \
    ABORT "kernel_6x_mode: the exfat label did not become vfat"
LOG "- 6.x removable storage: vold's exfat/vfat fallback present, exfat mounts labelled vfat (as sdfat on 5.4)"
unset VOLD EXF_OLD EXF_NEW

EVAL "cp -f \"$SRC/a52sxq_kernel_6x.rc\" \"$SYS/etc/init/a52sxq_kernel_6x.rc\"" || ABORT "kernel_6x_mode: rc copy failed"
SET_METADATA "system" "system/etc/init/a52sxq_kernel_6x.rc" 0 0 644 "u:object_r:system_file:s0"
LOG "- 6.x kernel runtime settings: /system/etc/init/a52sxq_kernel_6x.rc"
unset SRC SEL PCIL VCIL ALL_CIL N HDR KW FS P CTX REST T LINE RULE t f SYS
unset -f has_type
