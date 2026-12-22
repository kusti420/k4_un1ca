# The screen is created by unica/mods/settings later in the build.
grep -Fxq '    source "$SRC_DIR/target/a52sxq/patches/advanced_diagnostics/settings.sh"' "$SRC_DIR/target/a52sxq/post_mods.sh" \
    || ABORT "Advanced diagnostics: missing post_mods entry"
LOG "- Advanced diagnostics scheduled after K4 settings"
