SKIPUNZIP=1

EVAL "cp -f \"$MODPATH/wifi_dp_watchdog\" \"$WORK_DIR/system/system/bin/wifi_dp_watchdog\""
SET_METADATA "system" "system/bin/wifi_dp_watchdog" 0 2000 755 "u:object_r:system_file:s0"
cat > "$WORK_DIR/system/system/etc/init/wifi_dp_watchdog.rc" << 'EOF2'
# Wi-Fi data-path watchdog (target/a52sxq/patches/wifi_watchdog). Root in the shell domain like init's console
# service: ip/netlink, /proc/net, binder for cmd/svc.
on property:sys.boot_completed=1
    start wifi_dp_watchdog

service wifi_dp_watchdog /system/bin/sh /system/bin/wifi_dp_watchdog
    user root
    group root
    seclabel u:r:shell:s0
    disabled
EOF2
SET_METADATA "system" "system/etc/init/wifi_dp_watchdog.rc" 0 0 644 "u:object_r:system_file:s0"
PLAT_PC="$WORK_DIR/system/system/etc/selinux/plat_property_contexts"
if ! grep -q "^sys\.wifi_dp_watchdog " "$PLAT_PC"; then
    grep -q "metamod_status_prop" "$PLAT_PC" || ABORT "wifi_watchdog: metamod_status_prop not in plat_property_contexts (needs ksu_metamodule)"
    [ -z "$(tail -c 1 "$PLAT_PC")" ] || echo >> "$PLAT_PC"
    echo "sys.wifi_dp_watchdog            u:object_r:metamod_status_prop:s0" >> "$PLAT_PC"
    echo "persist.sys.wifi_dp_watchdog    u:object_r:metamod_prop:s0 exact string" >> "$PLAT_PC"
fi
# What the watchdog still has to switch on again. It writes this itself, so it has the status type.
grep -q "^persist\.sys\.wifi_dp_watchdog\.restore " "$PLAT_PC" || \
    echo "persist.sys.wifi_dp_watchdog.restore u:object_r:metamod_status_prop:s0 exact string" >> "$PLAT_PC"
PLAT_CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
grep -q -x -F "(allow shell metamod_status_prop (property_service (set)))" "$PLAT_CIL" || {
    [ -z "$(tail -c 1 "$PLAT_CIL")" ] || echo >> "$PLAT_CIL"
    echo "(allow shell metamod_status_prop (property_service (set)))" >> "$PLAT_CIL"
}
# `ip route show table all` looks up table names in /data/misc/net/rt_tables, which shell may not search: harmless (it
# prints numbers) but it was 3 kernel audit lines per 5 s tick, ~1000 per hour of Wi-Fi. Silence that one lookup.
grep -q -x -F "(type net_data_file)" "$PLAT_CIL" || ABORT "wifi_watchdog: type net_data_file not in plat_sepolicy.cil"
grep -q -x -F "(dontaudit shell net_data_file (dir (search)))" "$PLAT_CIL" || \
    echo "(dontaudit shell net_data_file (dir (search)))" >> "$PLAT_CIL"
# Observe recovery and warn once if the driver remains stuck. Reading the
# kernel log with dmesg still requires KernelSU on this build. SELinux denies
# syslog_read to shell and the user build does not enable logd's kernel buffer.
EVAL "cp -f \"$MODPATH/wifi_fw_rescue\" \"$WORK_DIR/system/system/bin/wifi_fw_rescue\""
SET_METADATA "system" "system/bin/wifi_fw_rescue" 0 2000 755 "u:object_r:system_file:s0"
cat > "$WORK_DIR/system/system/etc/init/wifi_fw_rescue.rc" << 'EOF2'
# Observe Wi-Fi firmware recovery after KernelSU becomes available.
on property:sys.boot_completed=1 && property:sys.metamod_gate=ksu
    start wifi_fw_rescue

# With driver events the script sleeps: a changed switch starts it afresh.
on property:persist.sys.wifi_dp_watchdog=* && property:sys.boot_completed=1 && property:sys.metamod_gate=ksu
    restart wifi_fw_rescue

service wifi_fw_rescue /system/bin/sh /system/bin/wifi_fw_rescue
    user root
    group root
    seclabel u:r:ksu:s0
    disabled
EOF2
SET_METADATA "system" "system/etc/init/wifi_fw_rescue.rc" 0 0 644 "u:object_r:system_file:s0"
grep -q "^sys\.wifi_fw_recovery " "$PLAT_PC" || \
    echo "sys.wifi_fw_recovery            u:object_r:metamod_status_prop:s0" >> "$PLAT_PC"
# SystemUI (advanced diagnostics, wifi_fw) reads the status. Only the status type, never the opt-in type.
grep -q -x -F "(type platform_app)" "$PLAT_CIL" || ABORT "wifi_watchdog: type platform_app not in plat_sepolicy.cil"
grep -q -x -F "(allow platform_app metamod_status_prop (file (read getattr map open)))" "$PLAT_CIL" || \
    echo "(allow platform_app metamod_status_prop (file (read getattr map open)))" >> "$PLAT_CIL"
LOG "- Wi-Fi data-path watchdog: /system/bin/wifi_dp_watchdog (wifi_dp_watchdog.rc); firmware recovery notifications (KernelSU): /system/bin/wifi_fw_rescue"
unset PLAT_PC PLAT_CIL
