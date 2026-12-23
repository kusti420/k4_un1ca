# A528BXXU5FWK4 SimConfig runs as radio during fs. Only a successful
# factory.prop read can identify a single-slot unit. A failed open must
# keep Samsung's two-slot fallback until the next boot. Tray count is
# one on both variants. Recheck both paths before accepting new firmware.
# Single-slot A528N never gets here: sim_model selects it from
# ro.boot.em.model. On a single-slot unit that falls back, stock
# libsec-ril writes factory.prop from the modem's SIM count and the
# framework asks for a reboot ("SIM count mismatch").
(
    service="$WORK_DIR/vendor/bin/secril_config_svc"
    digest=$(sha256sum "$service") || exit 1
    [[ ${digest%% *} == 2199574eaa4e0347f5b2966ada273039683b033333839d043828edc6226ad3d4 ]]
) || ABORT "singlesim: missing or unreviewed A528B SIM configuration service"
