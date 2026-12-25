# 6.12 refuses every module on the vendor partition (all built for 5.4.233), but init tried them at every start.
python3 "$SRC_DIR/target/a52sxq/patches/vendor_modules_54/gate.py" "$WORK_DIR/vendor" || \
    ABORT "vendor_modules_54: the vendor's module loading commands are not as expected"
LOG "- 6.12 kernel: the vendor's 5.4 modules are not tried at start"
