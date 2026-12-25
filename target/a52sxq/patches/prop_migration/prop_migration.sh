#!/system/bin/sh
# Moves persisted values from the property names of builds up to 9.3.119 to their current names (see module.prop).
# init runs it twice per boot from init.rc, right before load_persist_props ("stored") and right after it, before anything
# reads the values (the GPU selector, the metamodule gate, rc triggers, system_server, Settings). Domain vbmeta_props (file label vbmeta_props_exec);
# every property access goes through the prop tool, which runs in init's domain (vbmeta_props -> init_exec -> init).
#
# A name is only ever deleted from /data/property, and only before init loads that file: it then never becomes live.
# Deleting a live name leaves a hole in its property area. Root modules pack such areas at boot (resetprop -c), which
# moves names other processes point at, and in an area with no name left ksud also gives up the 92 bytes libc keeps for
# the old value of an update: the next update then overwrites the first name and the whole area is lost.
# The life of a retired name:
#   stored with a value  the second run sets the value on the new name through the property service (so init persists it
#                        and fires its triggers), checks that it is stored, then empties the retired name
#   stored empty, or a name that maps to nothing   the first run (this or the next boot) deletes it
# The retired value wins over a current one: a retired name only has a value when a build that still used it wrote it,
# i.e. after this ran (a downgrade), so it is the newer choice; it also beats the build.prop defaults of boot_sound /
# hwui_vulkan.
# The retired namespaces are split in two quoted parts below, so this file holds no retired name in clear text.
# Last step, not a rename: the one-time "Abyss was in use, keep it on" decision (see the end of this file).
# Host tests: test/run.sh (PM_RESETPROP = a stand-in prop tool, PM_KMSG = log file).

RP="${PM_RESETPROP:-/system/bin/init_props}"
A='persist.sys.k''4.'
B='persist.sys.uni''ca.'
C='persist.uni''ca.'

log() {
    if [ -n "$PM_KMSG" ]; then echo "prop_migration: $*" >> "$PM_KMSG"; return; fi
    # ">", not ">>": the vbmeta_props domain may write to the kernel log, not append (every line was lost)
    echo "prop_migration: $*" 2> /dev/null > /dev/kmsg
}

# new name of a retired one, "-" = delete only
new_name() {
    case "$1" in
        "${A}gpu_"*) echo "persist.sys.gpudrv.${1#${A}gpu_}" ;;
        "${A}metamodule") echo "persist.sys.metamodule" ;;
        "${A}wifiwatch") echo "persist.sys.wifi_dp_watchdog" ;;
        "${A}base_fp") echo "persist.sys.staged_base_fp" ;;
        "${A}defaults_v1") echo "persist.sys.setup_defaults_v1" ;;
        "${A}adaptive_idle_ms" | "${A}aod_brightness" | "${A}home_depth_clock" | "${A}home_depth_clock_"* | \
            "${A}lock_bfu_snapshot" | "${A}remaster_dn_kpx" | "${A}samsung_wakeup" | "${A}wakeup_dsp_bits" | \
            "${A}slowmo_"*) echo "persist.sys.${1#${A}}" ;;
        "${A}reset_history" | "${A}reset_rwc") echo "persist.sys.boot${1#${A}}" ;;
        "${A}qs_style") echo "persist.sys.qs_panel_style" ;;
        "${A}qs_shoal_top") echo "persist.sys.qs_panel_top" ;;
        "${A}qs_shoal_wide") echo "persist.sys.qs_panel_wide" ;;
        "${A}abyss.power_menu") echo "persist.sys.abyss_power_menu" ;;
        "${A}abyss.power_menu_confirm") echo "persist.sys.abyss_power_menu_confirm" ;;
        "${B}bootsound") echo "persist.sys.boot_sound" ;;
        "${B}vulkan") echo "persist.sys.hwui_vulkan" ;;
        "${B}pif") echo "persist.sys.gms_certprops" ;;
        "${B}keybox") echo "-" ;;  # v3 (item 9): imported-keybox feature removed; delete the old name, don't rename it
        "${B}asks") echo "persist.sys.asks_check" ;;
        "${B}gamehooks") echo "persist.sys.game_props" ;;
        "${B}gphotos") echo "-" ;;  # the Photos switch is a Settings.Global key now (ichthys_gphotos_props): delete only
        "${B}nativeblur") echo "persist.sys.native_blur" ;;
        "${C}logcat_cache") echo "persist.logcat_cache" ;;
        *) echo "-" ;;
    esac
}

# where a retired name with this value goes. Only documented guarded wakeup modes move: legacy debug mode 1 sends
# incompatible donor models to the A52s DSP. Any current choice (or the default model swap) stays for debug and
# unrecognized values.
target() {
    case "$1=$2" in
        "${A}samsung_wakeup="[023]) new_name "$1" ;;
        "${A}samsung_wakeup="*) echo "-" ;;
        *) new_name "$1" ;;
    esac
}

[ -x "$RP" ] || exit 0
# The /cache evidence directory of builds up to 9.3.119 (play_system_updates): its rc moves it on this trigger.
[ "$1" != stored ] && [ -d "${PM_CACHE:-/cache}/k""4_mainline" ] && "$RP" sys.mainline.legacy 1 > /dev/null 2>&1
# "[name]: [value]" lines of the persistent properties in /data/property (-P: the stored ones only, a few hundred
# lines; a retired name can only be there)
STORED="$("$RP" -P 2> /dev/null)" || {
    log "stored property read failed, deferring migration"
    exit 0
}
# First run, before load_persist_props: names that carry nothing any more leave the file.
# Besides the retired names these are the switches of removed features. Nothing reads them, but a stored value survives
# updates and stays readable (system_prop) by every app: a leftover persist prop is a fingerprint. Only names the ROM's own
# removed patches wrote, never Samsung's.
#   persist.sys.keystore_compat     imported keybox (removed in v3)
#   persist.sys.volume_panel_style  IchthysOS volume panel (volume_ichthys_style, removed 2026-11)
#   persist.sys.qs_oneui8_style     One UI 8 quick panel (oneui8_style, removed 2026-11)
#   persist.sys.shade_anim_style    MIUI-style panel animation (shade_anim_style, removed 2026-11)
#   persist.sys.gphotos_props       Google Photos storage spoof switch, now Settings.Global ichthys_gphotos_props (hidden from
#                                   ordinary apps by the settings read gate; a system property could not be hidden from Photos)
# (The One UI 7 / One UI 8 volume icons switches were overlay states in /data/system/overlays.xml, which the overlay
# manager drops with the missing package; those features never wrote a property or Settings key.)
if [ "$1" = stored ]; then
    removed=0
    for name in $(printf '%s\n' "$STORED" | while IFS= read -r line; do
        name="${line#\[}"
        name="${name%%\]*}"
        case "$name" in
            persist.sys.keystore_compat | persist.sys.volume_panel_style | persist.sys.qs_oneui8_style | \
                persist.sys.shade_anim_style | persist.sys.gphotos_props) echo "$name" ;;
            "$A"* | "$B"* | "$C"*)
                # the whole line: the first line of a longer value is not an empty value
                val="${line#*\]: \[}"
                if [ "$line" = "[$name]: []" ] || [ "$(target "$name" "${val%\]}")" = "-" ]; then echo "$name"; fi ;;
        esac
    done); do
        "$RP" -p -d "$name" > /dev/null 2>&1 && removed=$((removed + 1))
    done
    [ "$removed" -gt 0 ] && log "removed $removed stored properties without a reader"
    exit 0
fi

OLD="$(printf '%s\n' "$STORED" | while IFS= read -r line; do
    name="${line#\[}"
    name="${name%%\]*}"
    case "$name" in "$A"* | "$B"* | "$C"*) echo "$name" ;; esac
done)"

# A failed keyed read can follow a successful write. Leaving the retired
# key then replays stale choices over edits made before the next boot.
stored_copy() {
    if saved="$("$RP" -P "$1" 2> /dev/null)"; then
        [ "$saved" = "$2" ]
        return
    fi
    # Require a fresh, successful disk listing and a complete matching row.
    listing="$("$RP" -P 2> /dev/null)" || return 1  # not proven: the caller keeps the old name and logs it
    case "
$listing
" in
        *"
[$1]: [$2]
"*) return 0 ;;
        *) return 1 ;;
    esac
}

moved=0
kept=""
# values this run gives the two power menu switches of Abyss (the listing above was taken before the moves)
pm_moved=""
pc_moved=""
for old in $OLD; do
    val="$("$RP" "$old" 2> /dev/null)" || {
        log "read failed for $old, deferring migration"
        continue
    }
    new="$(target "$old" "$val")"
    # nothing to carry over: the first run of the next boot deletes it
    [ "$new" != "-" ] && [ -n "$val" ] || continue
    "$RP" "$new" "$val" > /dev/null 2>&1
    live_failed=
    if ! actual="$("$RP" "$new" 2> /dev/null)"; then
        # Ignore partial output. A matching stored copy still proves
        # persistence and prevents replay over a later user edit.
        live_failed=1
    elif [ "$actual" != "$val" ]; then
        # the old value stays (and is retried next boot) rather than being lost
        kept="$kept $old"
        continue
    fi
    # Never retire the only stored copy if just the live write succeeded.
    if ! stored_copy "$new" "$val"; then
        kept="$kept $old"
        continue
    fi
    [ -z "$live_failed" ] || log "live read failed for $new, verified stored copy"
    moved=$((moved + 1))
    case "$new" in
        persist.sys.abyss_power_menu) pm_moved="$val" ;;
        persist.sys.abyss_power_menu_confirm) pc_moved="$val" ;;
    esac
    # Emptied, not deleted (see the top). An empty retired name is inert, while a genuine later downgrade write still
    # takes precedence.
    "$RP" "$old" "" > /dev/null 2>&1
    if ! saved="$("$RP" -P "$old" 2> /dev/null)" || [ -n "$saved" ]; then
        log "could not clear $old, stale choice may replay"
    fi
done
[ "$moved$kept" = 0 ] || log "moved $moved retired persisted properties${kept:+; could not set the new name of:$kept}"

# Abyss is off until the user turns it on (persist.abyss.enabled, default unset = off: abyss.rc then leaves no trace).
# Builds up to 9.3.171 had it always on, so a phone that really used it gets the switch turned on here, once: an update
# must not take Abyss away. "Used" = any of
#   - a stored Abyss setting (persist.abyss.*, written by the Abyss app's pages),
#   - the power menu button switched on by hand (persist.sys.abyss_power_menu not 0), or its confirm step configured
#     while the button is not switched off,
#   - anything inside the four directories of /data/misc/abyss or a *.saved file there (init saves the backlight level
#     there on every entry; modules, their settings and captures live in the directories). Those builds created the
#     empty directories on every boot, so the directories alone say nothing.
# A stored persist.abyss.enabled of any value (1, or 0 = the user turned it off) means it is decided: nothing is done,
# ever again. Without that and without a sign of use nothing is written either, so a phone that never used Abyss
# keeps no Abyss property at all. Costs no prop-tool call unless the switch is turned on.
AD="${PM_ABYSS_DIR:-/data/misc/abyss}"
decided=""
used=""
pm="$pm_moved"
pc="$pc_moved"
# one word per finding: D = decided, U = a stored setting, M<value> / C<value> = the two power menu switches
# (a pipe, as above: this shell keeps here-documents in temporary files, which it cannot create this early)
for t in $(printf '%s\n' "$STORED" | while IFS= read -r line; do
    name="${line#\[}"
    name="${name%%\]*}"
    val="${line#*\]: \[}"
    val="${val%\]}"
    [ -n "$val" ] || continue
    case "$name" in
        persist.abyss.enabled) echo D ;;
        persist.abyss.*) echo U ;;
        persist.sys.abyss_power_menu) echo "M${val%% *}" ;;
        persist.sys.abyss_power_menu_confirm) echo "C${val%% *}" ;;
    esac
done); do
    case "$t" in
        D) decided=1 ;;
        U) used="a stored setting" ;;
        M*) [ -n "$pm" ] || pm="${t#M}" ;;
        C*) [ -n "$pc" ] || pc="${t#C}" ;;
    esac
done
if [ -z "$decided" ]; then
    if [ -z "$used" ] && [ "$pm" != 0 ] && [ -n "$pm$pc" ]; then
        used="the power menu button"
    fi
    if [ -z "$used" ]; then
        for f in "$AD"/*/* "$AD"/*.saved; do
            if [ -e "$f" ]; then
                used="its data"
                break
            fi
        done
    fi
    if [ -n "$used" ]; then
        "$RP" persist.abyss.enabled 1 > /dev/null 2>&1
        if [ "$("$RP" persist.abyss.enabled 2> /dev/null)" = 1 ]; then
            log "Abyss was in use before the switch existed ($used): turned on"
        else
            log "Abyss was in use ($used) but its switch could not be turned on; retried next boot"
        fi
    fi
fi
exit 0
