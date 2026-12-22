# A17 init loads /vendor/build.prop and /vendor/default.prop with an SELinux check in the vendor_init context
# ("SELinux permission check failed (source_context=u:r:vendor_init:s0 ...)" in the kernel log), and the A17 platform
# property_contexts/policy no longer let vendor_init set the labels these A14 vendor props get:
#   persist.vendor.bt.a2dp_offload_cap -> bluetooth_prop   (A2DP offload codec list; without it the Bluetooth stack only
#                                                           offers SBC/aptX/SSC: no AAC, aptX HD, aptX TWS+, LDAC)
#   ro.build.scafe.version, ro.apk_verity.mode, ro.smps.enable, persist.backup.ntpServer -> default_prop
#   persist.vendor.cne.feature -> vendor_cnd_prop
# /system/build.prop is loaded without that check, so non-vendor-prefixed keys are re-declared there. init refuses
# vendor-prefixed keys (persist.vendor.*) from system prop files, so those are set from an init script instead
# (init's own context may set any property).
LOG_STEP_IN "- Re-declaring vendor props that A17 init rejects from /vendor"
RC="$WORK_DIR/system/system/etc/init/a52sxq_vendor_props.rc"
RC_LINES=""
# persist.bluetooth.a2dp_offload.disabled is the A2DP offload/software switch (Bluetooth app updateBtDevToAudio, native
# stack at Bluetooth start). Keep the 5.4 choice separate from the live value,
# which kernel_6x_mode must force to software on every 6.x boot. Older builds
# left the same value after a 6.x boot as an explicit software selection.
# On first upgrade retain the old 5.4 default until a choice is saved.
RC_LINES_54=""
# A2DP offload: ro.bluetooth.a2dp_offload.supported / persist.bluetooth.a2dp_offload.* carry the A17 label
# bluetooth_a2dp_offload_prop, which vendor_init may not set either. Without them the native Bluetooth stack
# runs the software A2DP path ("IsCodecOffloadingEnabled: offload mode - false"), for which the A52s audio
# policy has no output: the policy picks the A2DP device but opens no output (getOutput() ... output 0) and
# Bluetooth headsets stay silent.
for p in persist.vendor.bt.a2dp_offload_cap persist.vendor.cne.feature ro.build.scafe.version ro.apk_verity.mode ro.smps.enable persist.backup.ntpServer \
        ro.bluetooth.a2dp_offload.supported persist.bluetooth.a2dp_offload.disabled persist.bluetooth.a2dp_offload.cap vendor.audio.feature.a2dp_offload.enable; do
    v=""
    for f in "$WORK_DIR/vendor/build.prop" "$WORK_DIR/vendor/default.prop"; do
        [ -f "$f" ] || continue
        v="$(grep -m1 "^$p=" "$f" | cut -d "=" -f 2-)"
        [ "$v" ] && break
    done
    if [ ! "$v" ]; then
        LOG "  - $p not found in the target vendor props, skipping"
    elif [ "$p" = persist.bluetooth.a2dp_offload.disabled ]; then
        [ "$v" = false ] || ABORT "vendor_props: review changed 5.4 A2DP default"
        RC_LINES_54="$RC_LINES_54    setprop $p $v"$'\n'
        LOG "  - Setting \"$p\" to \"$v\" from a52sxq_vendor_props.rc (5.4 kernel only)"
    elif [[ "$p" == *.vendor.* ]] || [[ "$p" == vendor.* ]] || [[ "$p" == persist.* ]]; then
        RC_LINES="$RC_LINES    setprop $p $v"$'\n'
        LOG "  - Setting \"$p\" to \"$v\" from a52sxq_vendor_props.rc"
    else
        SET_PROP "system" "$p" "$v"
    fi
done
if [ "$RC_LINES" ]; then
    {
        echo "# Vendor-prefixed and persist props from the A14 /vendor/build.prop that A17 init rejects there (vendor_init may not"
        echo "# set their A17 property labels) or that /system/build.prop cannot carry. See the a52sxq_vendor_props patch."
        echo "on init"
        printf "%s" "$RC_LINES"
        echo ""
        echo "# persist.* values set before the persistent properties are loaded are not written back; apply again afterwards"
        echo "on property:ro.persistent_properties.ready=true"
        printf "%s" "$RC_LINES"
        if [ "$RC_LINES_54" ]; then
            echo ""
            echo "# The ROM's 5.4 kernel only (ro.boot.a52sxq.k612vb unset; target/a52sxq/patches/kernel_6x_mode sets software A2DP on 6.x)"
            echo "on init && property:ro.boot.a52sxq.k612vb="
            printf "%s" "$RC_LINES_54"
            echo ""
            echo "on property:ro.persistent_properties.ready=true && property:ro.boot.a52sxq.k612vb="
            cat <<'A2DP'
    setprop persist.bluetooth.a2dp_offload.disabled ${persist.sys.a2dp_54_disabled:-false}

# Save only after the boot override has settled, never during 6.x.
on property:sys.boot_completed=1 && property:persist.bluetooth.a2dp_offload.disabled=* && property:ro.boot.a52sxq.k612vb=
    setprop persist.sys.a2dp_54_disabled ${persist.bluetooth.a2dp_offload.disabled}
A2DP
        fi
    } > "$RC"
    SET_METADATA "system" "system/etc/init/a52sxq_vendor_props.rc" 0 0 644 "u:object_r:system_file:s0"
    # the offload switch must only ever be set by the gated actions
    [ "$(grep -c "setprop persist.bluetooth.a2dp_offload.disabled " "$RC")" = "$([ "$RC_LINES_54" ] && echo 2 || echo 0)" ] && \
        [ "$(grep -c "property:ro.boot.a52sxq.k612vb=$" "$RC")" = "$([ "$RC_LINES_54" ] && echo 3 || echo 0)" ] || \
        ABORT "vendor_props: persist.bluetooth.a2dp_offload.disabled is not confined to the 5.4-only actions"
fi
unset RC RC_LINES RC_LINES_54 p v f
LOG_STEP_OUT

# S26 Ultra SurfaceFlinger computes the density from ro.sf.init.lcd_density (native-resolution density, used for its
# QHD+/FHD+ switching); unset it fell back to 213 dpi -> tablet UI (smallest width 811dp). The A52s panel is natively
# 1080 wide, so the native density equals ro.sf.lcd_density.
SET_PROP "vendor" "ro.sf.init.lcd_density" "450"

# liba2dpoffload's configure_aac_enc_format_v3 (taken when aac_vbr_frm_ctl is on) reads a frame-control pointer at
# offset 0x20 of libbthost_if's aac_codec, which is only 0x1c bytes: it reads ldac_codec+4 instead. After an LDAC
# device was used that holds the LDAC bitrate (990000 = 0xf1b30), so the next AAC stream start SIGSEGVs the audio HAL.
# Off -> configure_aac_enc_format_v2 (ABR frame control kept, reads only up to 0x18).
SET_PROP "vendor" "persist.vendor.bt.aac_vbr_frm_ctl.enabled" "false"
