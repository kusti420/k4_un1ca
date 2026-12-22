# The BPF objects (netd_a52*.o, libbpf.so, the re-signed APEX) are generated from the SOURCE firmware's
# com.google.android.tethering APEX by regen.py: since 2026-10-09 the Galaxy S25 / S26 Ultra Tethering 371021120
# (Fold8 370547200 before). The source system also ships a precompiled odex for that APEX's service-connectivity.jar,
# so the APEX must match the source exactly (guard below).
# The loader netbpfload_a52b is built from source by build_netbpfload.sh (IchthysOS tree, AOSP NetBpfLoad.cpp of
# 26Q2 with the 5.10/5.15 kernel floors relaxed to 5.4, plus netbpfload_a52.patch: both struct bpf_map_def layouts,
# 192 bytes up to Tethering 26Q3 and 180 bytes since the 26Q4 train 373041100; netd.o taken from
# /system/etc/bpf/a52_netd.<active Tethering versionCode>.o when present, else /system/etc/bpf/a52_netd.o; the
# st_dev check relaxed since we run from /system while the objects live in the APEX). Until 2026-11-03 it was
# Google's 371021120 binary with those gates patched (git history), which SIGABRTed on the 180-byte objects of the
# 26Q4 train -> reboot,bpfloader-failed -> apexd reverted the whole 25-module train (2026-11-02).
# a52_netd.o is a copy of Google's netd.o whose ingress/egress_stats_5_4 programs get max_api_level 3610 -> 65536:
# Google ships no 5.4 stats variant for API >= 3610, so nothing got pinned and netd aborts (IchthysOS fixed the same
# gap in source); a52_netd.<versionCode>.o the same for a train whose userspace needs other map layouts (regen.py).
#
# Two modes (TARGET_TETHERING_RESIGN_APEX, scripts/internal/gen_config_file.sh):
# - false (default): Google's ORIGINAL, Google-signed com.google.android.tethering_compressed.apex stays untouched, so
#   Google Play system update trains can update Tethering. Needs a kernel with BPF_MAP_TYPE_RINGBUF (bone-machine k4
#   patch 0006, checked below): /system/etc/bpf/a52_netd.o was netd_a52rb.o, i.e. the netd.o above plus
#   * the maps only the Play train Tethering 372038420's netd.o defines (regen.py extra input, bpf_union.py; programs
#     untouched), so that train's userspace finds its pins too - it aborts system_server without
#       /sys/fs/bpf/netd_shared/map_netd_loopback_permission_enabled_map   ARRAY u32->bool  root:net_bw_acct 0460
#     (netd_readonly create location -> fs_bpf_netd_readonly, like the factory loopback_checks_enabled_map it replaces),
#     while the factory userspace keeps its five maps that 372038420 dropped (uid_permission_map, uid_migration_enabled,
#     permission_propagation_enabled, local_net_blocked_uid, loopback_checks_enabled). Under the train's userspace the
#     factory programs take their legacy branches: INTERNET-permission / local-network checks fail open (on 5.4 no
#     program does loopback checks). netd_a52rb_train.o (regen.py --train-progs; INSTALLED since 2026-10-10, user
#     decision, see NETD_O below) is the reverse:
#     the train's programs + the factory maps, INTERNET enforced under both userspaces, no local-network filtering;
#   * all ringbuf maps' min_kver lowered 5.10 -> 5.4 (see regen.py). The loader then creates and pins them itself like
#     on a 5.10 device, before bpf.progs_loaded=1 and therefore before netd/system_server start:
#     /sys/fs/bpf/netd_shared/map_netd_packet_trace_ringbuf       32 KiB  root:system          0060
#     /sys/fs/bpf/netd_shared/map_netd_local_net_note_op_ringbuf   4 KiB  root:net_bw_acct     0060
#     /sys/fs/bpf/netd_shared/map_netd_loopback_access_ringbuf     8 KiB  root:system          0060
#     /sys/fs/bpf/netd_shared/map_netd_tcp_metrics_ringbuf         8 KiB  root:system          0060  (372038420)
#     /sys/fs/bpf/netd_shared/map_netd_test_ringbuf                4 KiB  root:network_stack   0060  (372038420)
#   all created as /sys/fs/bpf/net_shared/tmp and renamed, so labelled u:object_r:fs_bpf_net_shared:s0 (plat policy
#   already allows bpfloader to create/rename and system_server to read/write those; no sepolicy change). Nothing else
#   creates these pins, so the loader's "pin already exists" failure path cannot trigger. Only the 5.10+ program
#   variants write to the rings and those still do not load on 5.4, so system_server's LocalNetEventListener /
#   LoopbackEventHandler and libnetworkstats' packet tracing just never receive events.
# - true (rollback, kernels without ringbuf): ship our re-signed APEX with libservice-connectivity.so's ringbuf users
#   stubbed (below) and the plain netd_a52.o. Play system updates then fail with INSTALL_FAILED_VERIFICATION_FAILURE
#   ("APK container signature ... is not compatible") for Tethering.
#
# Known risk of the default mode: our loader and netd objects live in /system and only know the Tethering versions
# this build has seen. After a Play train updates Tethering, the new APEX's own netbpfload/netd.o are not used
# (offload.o, test.o, clatd.o, dscpPolicy.o are read from the live APEX), while its new
# libservice-connectivity.so/libnetd_updatable.so may expect maps or programs that only its own netd.o defines, or
# its objects may need loader/kernel features 5.4 lacks -> netd/system_server abort or bpfloader failure -> bootloop
# (both have reboot_on_failure). Covered: Tethering 371021120 and 372038420 by a52_netd.o (map union above),
# 373041100 by a52_netd.373041100.o, 373511120 by a52_netd.373511120.o. A train nobody has seen is reverted by tethering_trains' tethering_gate in one
# clean reboot (versionCode not in /system/etc/bpf/a52_netd.known) - it still fails, so after every new Tethering
# train: copy its five objects from /cache/mainline_diag/failed_staged_tethering_<obj>.o (play_system_updates; Android
# 17 keeps updated APEXes as pinned images that cannot be copied as files) to tethering_trains/known/
# <versionCode>_train_<obj>.o, rerun regen.py --train-progs with every known train's netd.o, rebuild; the
# tethering_trains patch aborts the build while the netd objects do not cover every known train. Reading the live
# APEX netd.o instead is not done on purpose: the 5.4 stats max_api relaxation is name-specific (a newer netd.o may
# rename the variants or add its own 5.4 ones, which would then collide on the same pin path) and the 5.10-only
# ringbuf maps need their min_kver lowered. After a train has been applied check
# `logcat -b all | grep -iE "netbpfload|LibBpfLoader|bpf map|ringbuf"`, `dmesg | grep a52sxq:` and mainline_diag.
# Recovery if a Tethering train breaks boot. A fresh update boot is reverted automatically (netd is `updatable`, so
# its crash loop makes apexd revert; a boot that never completes is reverted by apexd's boot timeout; a bpfloader
# reboot loop by the vold checkpoint). The unprotected case is a ROM flashed under an already active train that the
# new a52_netd.o does not cover (tethering_trains prevents building such a ROM). If it happens anyway: Android 17
# keeps updated APEXes as pinned images listed in /metadata/apex/images/active (/data/apex/active is unused), so
# boot TWRP, make sure /metadata is mounted, and either drop just Tethering from that list with
# tethering_trains/drop_active_apex.py (usage in its header) or, bluntly,
#     rm /metadata/apex/images/active           # ALL Play-updated modules fall back to their /system versions
#     rm -rf /metadata/apex/sessions/* /data/app-staging/session_*   # optional: drops pending/old update sessions
# and reboot: apexd activates the pre-installed /system Tethering APEX that matches our loader and a52_netd.o and
# frees the unreferenced images. The blunt variant downgrades every module without restoring its data snapshot
# (Play reinstalls the updates later). Not tested on a device yet.
TETH_RESIGN="${TARGET_TETHERING_RESIGN_APEX:-false}"
TETH_SRC="$FW_DIR/$SOURCE_FIRMWARE_PATH/system/system/apex/com.google.android.tethering_compressed.apex"
[ "$(sha256sum "$TETH_SRC" | cut -d " " -f 1)" = "540ee27099939f2d1e698228ced265b2505dca1f82af2d785c43b37e0c2b652d" ] || \
    ABORT "tethering: source Tethering APEX changed - regenerate netbpfload_a52*, lib*B.so, netd_a52*.o and the re-signed APEX from it"
# The regenerated files themselves are pinned too (SHA256SUMS; after regen.py: sha256sum <files> > SHA256SUMS): they run as bpfloader (root) and
# define every BPF program, so a hand-edited or stale copy must not ship.
(cd "$SRC_DIR/target/a52sxq/patches/tethering" && sha256sum --quiet --strict -c SHA256SUMS) || \
    ABORT "tethering: netbpfload_a52*, lib*B.so, netd_a52*.o or the re-signed APEX differ from SHA256SUMS - rerun regen.py"
unset TETH_SRC
# netbpfload_a52 (the built loader with its original NEEDED names) stays in the patch dir and in SHA256SUMS
# (build_netbpfload.sh derives netbpfload_a52b from it) but is not installed: nothing runs it (the rc below starts
# netbpfload_a52b) and a second binary labelled bpfloader_exec (root, SYS_ADMIN, writes every BPF pin) has no
# business in the image. netbpfload_a52b: same binary linked against the libbase/libbpf/libc++ it was built with,
# shipped under the sonames libbasB/libbpB/libcBB so the ROM's own /system/lib64 copies (Samsung's builds) are
# never involved. `netbpfload_a52b parse <object>` prints an object's map/program definitions as the loader reads
# them (any user; no kernel state touched) - the check to run on a new train's objects before its update boot.
for f in bin/netbpfload_a52b lib64/libbasB.so lib64/libcBB.so lib64/libbpB.so; do
    EVAL "cp -a \"$SRC_DIR/target/a52sxq/patches/tethering/$(basename $f)\" \"$WORK_DIR/system/system/$f\""
done
SET_METADATA "system" "system/bin/netbpfload_a52b" 0 2000 755 "u:object_r:bpfloader_exec:s0"
SET_METADATA "system" "system/lib64/libbasB.so" 0 0 644 "u:object_r:system_lib_file:s0"
SET_METADATA "system" "system/lib64/libcBB.so" 0 0 644 "u:object_r:system_lib_file:s0"
SET_METADATA "system" "system/lib64/libbpB.so" 0 0 644 "u:object_r:system_lib_file:s0"
# The APEX's libbpf.so (its libbase/libc++/libz needs resolve against /system), installed for netbpfload_a52 when
# that ran. It replaces the S26U's own /system/lib64/libbpf.so (also linked by the unused stock bin/bpfloader and by
# lib64/liblibbpf_rs.dylib.so); left as shipped so far - review whether the stock copy can stay.
EVAL "cp -a \"$SRC_DIR/target/a52sxq/patches/tethering/libbpf.so\" \"$WORK_DIR/system/system/lib64/libbpf.so\""
SET_METADATA "system" "system/lib64/libbpf.so" 0 0 644 "u:object_r:system_lib_file:s0"
if $TETH_RESIGN; then
    NETD_O="netd_a52.o"
else
    # netd.o is critical: a ringbuf map the kernel cannot create fails the whole load -> reboot,bpfloader-failed loop.
    # The kernel_bone_machine patch runs before this one; k4 patch 0006's BTF names bpf_ringbuf_map (the Image is
    # stored uncompressed in boot.img).
    strings -n 15 "$WORK_DIR/kernel/boot.img" | grep -qx "bpf_ringbuf_map" || \
        ABORT "tethering: kernel in boot.img lacks BPF_MAP_TYPE_RINGBUF (bone-machine k4 patch 0006); use the ringbuf kernel or set TARGET_TETHERING_RESIGN_APEX=true"
    NETD_O="netd_a52rb_train.o"
fi
EVAL "cp -a \"$SRC_DIR/target/a52sxq/patches/tethering/$NETD_O\" \"$WORK_DIR/system/system/etc/bpf/a52_netd.o\""
SET_METADATA "system" "system/etc/bpf/a52_netd.o" 0 0 644 "u:object_r:system_file:s0"
if ! $TETH_RESIGN; then
    # One object per Play train whose userspace cannot share a52_netd.o (regen.py): the loader picks
    # /system/etc/bpf/a52_netd.<versionCode>.o when that Tethering version is active. The re-signed APEX can never be
    # updated by Play, so these are pointless there.
    for f in "$SRC_DIR"/target/a52sxq/patches/tethering/netd_a52_[0-9]*.o; do
        [ -f "$f" ] || continue
        TT_V="$(basename "$f" .o)"; TT_V="${TT_V#netd_a52_}"
        LOG "- Tethering train $TT_V: /system/etc/bpf/a52_netd.$TT_V.o"
        EVAL "cp -a \"$f\" \"$WORK_DIR/system/system/etc/bpf/a52_netd.$TT_V.o\""
        SET_METADATA "system" "system/etc/bpf/a52_netd.$TT_V.o" 0 0 644 "u:object_r:system_file:s0"
    done
    unset TT_V
fi
unset NETD_O

LOG "- Pointing bpfloader/mdnsd_netbpfload at /system/bin/netbpfload_a52b (5.4), bpfloader_apex at the APEX's own loader (6.x)"
# netbpfload parses the first line ("# YYYY Q A B C # ...") of this file in a static initializer and abort()s
# without it: keep the stock header.
# Two kernels (target/a52sxq/patches/kernel_6x_mode): the 6.12 kernel-only package puts androidboot.a52sxq.k612vb=1 on
# the vendor command line (-> ro.boot.a52sxq.k612vb=1). Without it (the ROM's own 5.4 kernel) everything below runs
# exactly as before: our loader, our netd.o. With it, Google's stock path: the live Tethering APEX's own netbpfload
# (kernel >= 5.15 gate passes, ringbuf/BTF native) with the APEX's own netd.o; /system/etc/bpf/a52_netd*.o are not
# read (the platform bpfloader only loads its fixed list). init has no "!=": both actions name the marker, "=" with
# an empty value matches only while the property is unset (CheckPropertyTriggers, AOSP atrace.rc uses the same form),
# so exactly one of them runs. bpfloader_apex is a new service name because "service bpfloader" must stay
# non-updatable (that is what keeps the APEX's override of it out on 5.4); same settings as the APEX's netbpfload.35rc.
NB_RC="$WORK_DIR/system/system/etc/init/netbpfload.rc"
NB_HDR="$(head -n 1 "$NB_RC")"
[[ "$NB_HDR" == "# "*" #"* ]] || ABORT "Unexpected netbpfload.rc header: $NB_HDR"
{ echo "$NB_HDR"; echo; cat << 'EOF'
on load-bpf-programs && property:ro.boot.a52sxq.k612vb=1
    write /proc/sys/kernel/kptr_restrict 1
    exec_start bpfloader_apex
    wait_for_prop bpf.progs_loaded 1
    write /proc/sys/kernel/kptr_restrict 2
    exec_start netd1shot
    start netd

# 6.x kernels only (above): Google's own loader from the live Tethering APEX, as on a stock 6.x device.
service bpfloader_apex /apex/com.android.tethering/bin/netbpfload
    disabled # started on demand via trigger
    capabilities CHOWN SYS_ADMIN NET_ADMIN SYSLOG
    group root graphics network_stack net_admin net_bw_acct net_bw_stats net_raw system
    user root
    file /dev/kmsg w
    rlimit memlock 1073741824 1073741824
    oneshot
    reboot_on_failure reboot,bpfloader-failed

on load-bpf-programs && property:ro.boot.a52sxq.k612vb=
    write /proc/sys/kernel/kptr_restrict 1
    exec_start bpfloader
    wait_for_prop bpf.progs_loaded 1
    write /proc/sys/kernel/kptr_restrict 2
    exec_start netd1shot
    start netd

# Not updatable on purpose: the Tethering APEX's own definitions (stock netbpfload, kernel >= 5.10 gate) must not win.
service bpfloader /system/bin/netbpfload_a52b
    disabled # started on demand via trigger
    capabilities CHOWN SYS_ADMIN NET_ADMIN SYSLOG
    group root graphics network_stack net_admin net_bw_acct net_bw_stats net_raw system
    user root
    file /dev/kmsg w
    rlimit memlock 1073741824 1073741824
    oneshot
    reboot_on_failure reboot,bpfloader-failed

service mdnsd_netbpfload /system/bin/netbpfload_a52b
    disabled # started on demand by netd
    capabilities CHOWN SYS_ADMIN NET_ADMIN
    group system root graphics network_stack net_admin net_bw_acct net_bw_stats net_raw
    user system
    rlimit memlock 1073741824 1073741824
    oneshot
    reboot_on_failure reboot,netbpfload-failed
EOF
} > "$NB_RC"
# exactly one gated loader action per kernel line. The APEX's bin/netbpfload is labelled bpfloader_exec in its payload
# (checked 2026-11-22 on the 371021120 payload; init's typetransition init bpfloader_exec -> bpfloader is plat policy);
# the APEX itself is pinned by the sha256 checks above, so the label cannot change without this patch noticing.
[ "$(grep -c "^on load-bpf-programs && property:ro.boot.a52sxq.k612vb=$" "$NB_RC")" = 1 ] && \
    [ "$(grep -c "^on load-bpf-programs && property:ro.boot.a52sxq.k612vb=1$" "$NB_RC")" = 1 ] && \
    [ "$(grep -c "^on load-bpf-programs" "$NB_RC")" = 2 ] || ABORT "tethering: netbpfload.rc does not have exactly the two kernel-line loader actions"
grep -q -x -F "(typetransition init bpfloader_exec process bpfloader)" "$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil" || \
    ABORT "tethering: plat policy no longer moves init's bpfloader_exec children into bpfloader (6.x loader would not start)"
unset NB_RC NB_HDR

if $TETH_RESIGN; then
    # LocalNetEventHandler::GetRingbuf() abort()s when the BPF ringbuf map is missing (kernel < 5.8), killing
    # system_server in ConnectivityService.<init>. Ship Google's Tethering APEX (371021120) re-signed with keys/
    # (payload: RSA4096 AVB hashtree, container: keys/container.*), uncompressed, with libservice-connectivity.so's
    # nativeGetLocalNetAccessRingbufFd (+0xdeec) replaced by "mov x0, xzr; ret" -> null FD; the listener is only used
    # when local-net metrics/note-ops are enabled. Also LoopbackEventHandler::GetPoller (+0x11ea8) -> return nullptr
    # (Start/Stop handle it; it aborted in ConnectivityService.systemReady), and since Start() inlines that logic:
    # Start (+0x12110) -> return false, Stop (+0x12394) -> ret. Inner APKs stay Google-signed (PRESIGNED). Same module
    # name, so apexd treats it as the pre-installed com.android.tethering.
    LOG "- Shipping the re-signed Tethering APEX (TARGET_TETHERING_RESIGN_APEX=true)"
    DELETE_FROM_WORK_DIR "system" "system/apex/com.google.android.tethering_compressed.apex"
    EVAL "cp -a \"$SRC_DIR/target/a52sxq/patches/tethering/com.google.android.tethering.apex\" \"$WORK_DIR/system/system/apex/com.google.android.tethering.apex\""
    SET_METADATA "system" "system/apex/com.google.android.tethering.apex" 0 0 644 "u:object_r:system_file:s0"
else
    LOG "- Keeping Google's original Tethering APEX (BPF ringbuf maps created by our loader)"
    [ "$(sha256sum "$WORK_DIR/system/system/apex/com.google.android.tethering_compressed.apex" 2> /dev/null | cut -d " " -f 1)" = \
        "540ee27099939f2d1e698228ced265b2505dca1f82af2d785c43b37e0c2b652d" ] || \
        ABORT "tethering: system/apex/com.google.android.tethering_compressed.apex in the work dir is missing or not the source's"
fi
unset TETH_RESIGN
