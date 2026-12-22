# PrepareZramBackingDevice opens and truncates /data/per_boot/zram_swap without
# allocating its blocks. F2FS on 6.12 rejects writes into holes of pinned files.
# Both the quiet and logging paths reach 0x4d5a0. Branch to 0x4d6c0 there to
# skip F2FS_IOC_SET_PIN_FILE while retaining loop setup, direct I/O and unlink.
# Validate the whole library because the branch also depends on code outside
# the search pattern. The output must match the lab readback control.
RAMPLUS_LIB="$WORK_DIR/system/system/lib64/libfs_mgr.so"
echo "147cfe0bcd7d228185aff0ed370b50ca9ebd0765c28adcbff838eec1beff5516  $RAMPLUS_LIB" | sha256sum -c --status - || \
    { ABORT "RAM Plus: review changed libfs_mgr.so before skipping F2FS pin"; return 1; }
HEX_PATCH_ONCE "$RAMPLUS_LIB" "e82b433928093837a1a19e52" "e82b43392809383748000014" || \
    { ABORT "RAM Plus: failed to skip F2FS pin"; return 1; }
echo "cd56911a545e63c0617400ba821703bcd8a2ac78e299a10caff5382cf5ec1b01  $RAMPLUS_LIB" | sha256sum -c --status - || \
    { ABORT "RAM Plus: unexpected libfs_mgr.so output"; return 1; }
unset RAMPLUS_LIB
