# Run after the final SystemUI row and K4 System settings page are available.
python3 -B "$SRC_DIR/target/a52sxq/patches/advanced_diagnostics/apply.py" "$APKTOOL_DIR" \
    || ABORT "Advanced diagnostics: incomplete Settings or SystemUI instrumentation"
