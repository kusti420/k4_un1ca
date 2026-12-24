#!/bin/bash
# Host tests for prop_migration.sh: bash test/run.sh
H="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
pass=0; failn=0
ok() { pass=$((pass + 1)); }
bad() { failn=$((failn + 1)); echo "FAIL [$CASE] $*"; }
eq() { [ "$2" = "$3" ] && ok || bad "$1: got '$2' want '$3'"; }
# property store: one "name=value" line each; a name can hold an empty value (persisted empty, like init keeps it)
has() { grep -q "^$1=" "$T/props"; }
prop() { awk -v k="$1" 'index($0, k "=") == 1 { v = substr($0, length(k) + 2) } END { print v }' "$T/props"; }
gone() { has "$2" && bad "$1: $2 still there" || ok; }
there() { has "$2" && ok || bad "$1: $2 missing"; }
O="persist.sys.k""4."; U="persist.sys.uni""ca."; L="persist.uni""ca."
# stand-in for the prop tool (Magisk resetprop): list, get, set (via the "property service"), -p -d delete
cat > "$T/rp" << 'R'
#!/bin/bash
P="$PM_T/props"
if [ "$#" = 1 ] && [ "$1" = "$PM_FAILREAD" ]; then
    printf '%s' "$PM_PARTIAL"
    exit 1
fi
case "$#:$1" in
    1:-P) while IFS= read -r l; do
              [ "${l%%=*}" != "$PM_LIVE_ONLY" ] || continue
              case "$l" in persist.*) printf '[%s]: [%s]\n' "${l%%=*}" "${l#*=}" ;; esac; done < "$P"
          if [ -n "$PM_LIST_ERROR" ] && [ -s "$PM_T/calls" ]; then exit 1; fi ;;
    3:-p) [ "$2" = -d ] || exit 2; echo "del $3" >> "$PM_T/calls"
          [ ! -e "$PM_T/loaded" ] || echo "$3" >> "$PM_T/live_deletes"
          [ -z "$PM_DELETE_STATUS" ] || exit "$PM_DELETE_STATUS"
          grep -v -F -x -e "$3=$(awk -v k="$3" 'index($0, k "=") == 1 { print substr($0, length(k) + 2) }' "$P")" "$P" > "$P.n"; mv "$P.n" "$P" ;;
    1:*) awk -v k="$1" 'index($0, k "=") == 1 { v = substr($0, length(k) + 2); f = 1 } END { if (!f) exit 1; print v }' "$P" ;;
    2:-P) [ "$PM_DISK_ERROR" != "$2" ] || exit 1
          shift; exec "$0" "$1" ;;
    2:*) echo "set $1=$2" >> "$PM_T/calls"
         case " $PM_FAILSET " in *" $1 "*) exit 1 ;; esac
         grep -v "^$1=" "$P" > "$P.n"; echo "$1=$2" >> "$P.n"; mv "$P.n" "$P" ;;
    *) exit 2 ;;
esac
R
chmod +x "$T/rp"
fresh() { CASE="$1"; : > "$T/props"; : > "$T/calls"; : > "$T/kmsg"; unset PM_FAILSET; rm -rf "$T/abyss"; }
add() { echo "$1=$2" >> "$T/props"; }
pm() { PM_T="$T" PM_RESETPROP="$T/rp" PM_KMSG="$T/kmsg" PM_ABYSS_DIR="$T/abyss" sh "$H/prop_migration.sh" "$@"; }
# one boot as init.rc orders it: the stored names, load_persist_props, the live values
one_boot() { rm -f "$T/loaded"; pm stored || return; touch "$T/loaded"; pm; }
# a boot and the first run of the next one, which drops what this boot emptied
run() { one_boot; local rc=$?; rm -f "$T/loaded"; pm stored || rc=1; return $rc; }
# /data/misc/abyss as the builds up to 9.3.171 made it on every boot: four empty directories
abyss_dirs() { mkdir -p "$T/abyss/conf" "$T/abyss/out" "$T/abyss/handoff" "$T/abyss/store"; }
kmsg() { cat "$T/kmsg"; }
calls() { grep -c "^$1 " "$T/calls"; }

# 1. nothing retired: no write, no log line
fresh nothing
add persist.sys.gpudrv.driver 849; add sys.gpudrv.active 849; add ro.build.version.rom 9.3.120-x
cp "$T/props" "$T/before"
run; eq "exit" "$?" 0
eq "props unchanged" "$(cmp -s "$T/props" "$T/before" && echo same)" same
eq "no calls" "$(wc -l < "$T/calls")" 0
eq "no log" "$(kmsg)" ""

# 2. the test phone's 9.3.119 set (part4 baseline) + this build's build.prop defaults
fresh tester
add persist.sys.boot_sound true; add persist.sys.hwui_vulkan false
add ${O}aod_brightness 0; add ${O}base_fp "samsung/m3qxeea/m3q:17/CP2A.260605.016/S948BXXS4BZIG:user/release-keys"
add ${O}defaults_v1 1; add ${O}gpu_driver 849; add ${O}gpu_trial ok; add ${O}wifiwatch_defaults 1
add ${U}asks false; add ${U}bootsound true; add ${U}gphotos true; add ${U}keybox ""; add ${U}vulkan true
run; eq "exit" "$?" 0
eq "aod" "$(prop persist.sys.aod_brightness)" 0
eq "base_fp" "$(prop persist.sys.staged_base_fp)" "samsung/m3qxeea/m3q:17/CP2A.260605.016/S948BXXS4BZIG:user/release-keys"
eq "defaults_v1 (no second Reduce transparency)" "$(prop persist.sys.setup_defaults_v1)" 1
eq "gpu driver" "$(prop persist.sys.gpudrv.driver)" 849
eq "gpu trial" "$(prop persist.sys.gpudrv.trial)" ok
eq "asks" "$(prop persist.sys.asks_check)" false
eq "bootsound" "$(prop persist.sys.boot_sound)" true
gone "gphotos: only deleted (a Settings key holds the switch now)" persist.sys.gphotos_props
eq "vulkan: the stored choice beats the build default" "$(prop persist.sys.hwui_vulkan)" true
gone "empty keybox not carried over" persist.sys.keystore_compat
gone "dead marker" persist.sys.wifiwatch_defaults
for k in ${O}aod_brightness ${O}base_fp ${O}defaults_v1 ${O}gpu_driver ${O}gpu_trial ${O}wifiwatch_defaults \
    ${U}asks ${U}bootsound ${U}gphotos ${U}keybox ${U}vulkan; do gone "retired name deleted" "$k"; done
eq "a value already there is set again (init skips an unchanged persist write)" "$(grep -c "^set persist.sys.boot_sound=true" "$T/calls")" 1
eq "deletes" "$(calls del)" 11
eq "log" "$(kmsg)" "prop_migration: removed 3 stored properties without a reader
prop_migration: moved 8 retired persisted properties
prop_migration: removed 8 stored properties without a reader"
cp "$T/props" "$T/after"; : > "$T/calls"; : > "$T/kmsg"
run
eq "second run: nothing to do" "$(wc -l < "$T/calls")" 0
eq "second run: props unchanged" "$(cmp -s "$T/props" "$T/after" && echo same)" same
eq "second run: no log" "$(kmsg)" ""

# 3. a GPU trial in progress survives with every selector value
fresh gpu_trial
add ${O}gpu_driver u_1a2b; add ${O}gpu_trial testing; add ${O}gpu_prev 849; add ${O}gpu_failed 863; add ${O}gpu_reset 1
add ${O}gpu_vendor_seen "0530.0 1637599860"
run
eq "driver" "$(prop persist.sys.gpudrv.driver)" u_1a2b
eq "trial" "$(prop persist.sys.gpudrv.trial)" testing
eq "prev" "$(prop persist.sys.gpudrv.prev)" 849
eq "failed" "$(prop persist.sys.gpudrv.failed)" 863
eq "reset request" "$(prop persist.sys.gpudrv.reset)" 1
eq "vendor seen (value with a space)" "$(prop persist.sys.gpudrv.vendor_seen)" "0530.0 1637599860"
eq "no retired name left" "$(grep -c "^$O" "$T/props")" 0

# An old debug override must never opt a new installation into donor DSP models.
# Require the complete matrix independently of the original suite's count.
check_wakeup_upgrade() {
    local pass=0 failn=0
    for mode in 1 01 0x1 +1 unexpected; do
        fresh "legacy_wakeup_$mode"
        add ${O}samsung_wakeup "$mode"
        run
        gone "default model substitution" persist.sys.samsung_wakeup
        gone "retire old override" ${O}samsung_wakeup
        : > "$T/calls"
        run
        eq "no retry on second boot" "$(wc -l < "$T/calls")" 0
    done
    fresh wakeup_conflict
    add persist.sys.samsung_wakeup 2
    add ${O}samsung_wakeup 1
    run
    eq "debug override cannot replace refusal" "$(prop persist.sys.samsung_wakeup)" 2

    [ "$pass" = 16 ] && [ "$failn" = 0 ]
}
check_wakeup_upgrade || { echo "FAIL: wakeup upgrade matrix"; exit 1; }

# 4. opt-outs and feature switches, the other namespaces, dead and unknown names
fresh switches
add ${O}metamodule 0; add ${O}wifiwatch 0; add ${O}adaptive_idle_ms 250; add ${O}home_depth_clock 1
add ${O}home_depth_clock_y 40; add ${O}home_depth_clock_color accent; add ${O}home_depth_clock_shared 0
add ${O}lock_bfu_snapshot 0; add ${O}remaster_dn_kpx -1; add ${O}samsung_wakeup 2; add ${O}wakeup_dsp_bits 3
add ${O}slowmo_neural 0; add ${O}slowmo_quality_save 2; add ${U}pif true; add ${U}keybox true; add ${U}gamehooks false
add persist.sys.keystore_compat true   # v3: a device that had the keybox switch on under the new name
add ${U}nativeblur true; add ${U}launcher_anim_type 2; add ${O}something_old 1; add ${L}logcat_cache 1
add sys.k4.gpu_active 849
add ${O}qs_style shoal; add ${O}qs_shoal_top 12; add ${O}abyss.power_menu 1; add ${O}abyss.power_menu_confirm 0
run
eq "metamodule opt-out" "$(prop persist.sys.metamodule)" 0
eq "wifi watchdog opt-out" "$(prop persist.sys.wifi_dp_watchdog)" 0
eq "adaptive idle" "$(prop persist.sys.adaptive_idle_ms)" 250
eq "home clock" "$(prop persist.sys.home_depth_clock)" 1
eq "home clock y" "$(prop persist.sys.home_depth_clock_y)" 40
eq "home clock color" "$(prop persist.sys.home_depth_clock_color)" accent
eq "home clock shared" "$(prop persist.sys.home_depth_clock_shared)" 0
eq "bfu snapshot" "$(prop persist.sys.lock_bfu_snapshot)" 0
eq "remaster" "$(prop persist.sys.remaster_dn_kpx)" -1
eq "preserve explicit wakeup refusal" "$(prop persist.sys.samsung_wakeup)" 2
eq "dsp bits" "$(prop persist.sys.wakeup_dsp_bits)" 3
eq "slowmo neural" "$(prop persist.sys.slowmo_neural)" 0
eq "slowmo quality save" "$(prop persist.sys.slowmo_quality_save)" 2
eq "IchthysOS quick panel style" "$(prop persist.sys.qs_panel_style)" shoal
eq "quick panel top" "$(prop persist.sys.qs_panel_top)" 12
eq "Abyss power menu" "$(prop persist.sys.abyss_power_menu)" 1
eq "Abyss power menu confirm" "$(prop persist.sys.abyss_power_menu_confirm)" 0
eq "pif" "$(prop persist.sys.gms_certprops)" true
gone "keybox old name deleted, not renamed" ${U}keybox
gone "keybox switch prop cleared" persist.sys.keystore_compat
eq "gamehooks" "$(prop persist.sys.game_props)" false
eq "nativeblur" "$(prop persist.sys.native_blur)" true
eq "logcat cache" "$(prop persist.logcat_cache)" 1
gone "launcher anim type: only deleted" persist.sys.launcher_anim_type
gone "unknown: only deleted" persist.sys.something_old
eq "no retired persist name left" "$(grep -c -E "^($O|$U|$L)" "$T/props")" 0
there "a non-persist name is not touched" sys.k4.gpu_active
eq "log" "$(kmsg)" "prop_migration: removed 4 stored properties without a reader
prop_migration: moved 21 retired persisted properties
prop_migration: Abyss was in use before the switch existed (the power menu button): turned on
prop_migration: removed 21 stored properties without a reader"
eq "Abyss stays on for a phone that had its power menu button switched on" "$(prop persist.abyss.enabled)" 1

# 5. the new name cannot be set: the retired value stays for the next boot
fresh set_fails
add ${O}gpu_driver 863; add ${O}aod_brightness 1
PM_FAILSET="persist.sys.gpudrv.driver" run
there "old kept" ${O}gpu_driver
eq "old value" "$(prop ${O}gpu_driver)" 863
gone "other one moved" ${O}aod_brightness
eq "log" "$(kmsg)" "prop_migration: moved 1 retired persisted properties; could not set the new name of: ${O}gpu_driver
prop_migration: removed 1 stored properties without a reader"

# A failed or silently ineffective delete must not replay an old choice.
for pair in wifiwatch:wifi_dp_watchdog aod_brightness:aod_brightness; do
  for status in 0 1; do
    fresh "legacy cleanup status=$status"
    add "${O}${pair%:*}" 0
    PM_DELETE_STATUS=$status run
    eq "migrated" "$(prop persist.sys.${pair#*:})" 0
    eq "no replayable choice" "$(prop "${O}${pair%:*}")" ""
    there "emptied, waits for a delete that works" "${O}${pair%:*}"
    PM_T="$T" "$T/rp" persist.sys.${pair#*:} 1
    PM_DELETE_STATUS=$status run
    run
    eq "later edit" "$(prop persist.sys.${pair#*:})" 1
    gone "cleanup retry" "${O}${pair%:*}"
    add "${O}${pair%:*}" 0
    run
    eq "genuine downgrade" "$(prop persist.sys.${pair#*:})" 0
  done
done

# Successful writes can outlive a failed keyed verification read. A later
# edit must survive reboot, including when a retired opt-in was migrated.
for pair in wifiwatch:wifi_dp_watchdog aod_brightness:aod_brightness; do
    for error in PM_DISK_ERROR PM_FAILREAD; do
        fresh "$error after write $pair"
        old="${O}${pair%:*}"
        new="persist.sys.${pair#*:}"
        add "$old" 1
        ( export "$error=$new"; run )
        if [ "$error" = PM_FAILREAD ]; then
            kmsg | grep -Fq "live read failed for $new, verified stored copy" && ok || bad "missing live read diagnostic"
        fi
        eq "new value" "$(prop "$new")" 1
        gone "stored copy verified independently" "$old"
        PM_T="$T" "$T/rp" "$new" 0
        run
        eq "later opt-out" "$(prop "$new")" 0
        add "$old" 1
        run
        eq "fresh downgrade wins" "$(prop "$new")" 1
    done
done

for failure in live_only incomplete_list unreadable; do
    fresh "$failure"
    add "${O}wifiwatch" 0
    new=persist.sys.wifi_dp_watchdog
    add "$new.extra" 0
    if [ "$failure" = live_only ]; then
        PM_LIVE_ONLY="$new" PM_DISK_ERROR="$new" run
    elif [ "$failure" = unreadable ]; then
        PM_FAILREAD="$new" PM_PARTIAL=0 PM_LIST_ERROR=1 run
    else
        PM_LIST_ERROR=1 PM_DISK_ERROR="$new" run
    fi
    eq "live value" "$(prop "$new")" 0
    eq "retained until disk verified" "$(prop "${O}wifiwatch")" 0
    run
    gone "retry" "${O}wifiwatch"
done

# 6. no prop tool: nothing happens
fresh no_tool
add ${O}gpu_driver 863
PM_T="$T" PM_RESETPROP="$T/missing" PM_KMSG="$T/kmsg" sh "$H/prop_migration.sh"; eq "exit" "$?" 0
there "untouched" ${O}gpu_driver

# 7b. the /cache evidence dir of builds up to 9.3.119: the rc trigger is set only when it exists
fresh cache_dir
mkdir -p "$T/cache/k""4_mainline"
PM_CACHE="$T/cache" PM_T="$T" PM_RESETPROP="$T/rp" PM_KMSG="$T/kmsg" sh "$H/prop_migration.sh"; eq "exit" "$?" 0
eq "trigger set" "$(prop sys.mainline.legacy)" 1
eq "no log line for it" "$(kmsg)" ""
fresh no_cache_dir
rm -rf "$T/cache/k""4_mainline"
PM_CACHE="$T/cache" PM_T="$T" PM_RESETPROP="$T/rp" PM_KMSG="$T/kmsg" sh "$H/prop_migration.sh"
eq "no trigger" "$(wc -l < "$T/calls")" 0

# 8. Abyss became opt-in (persist.abyss.enabled): turned on once for a phone that used it, never for one that did not
fresh abyss_never
add persist.sys.boot_sound true
run; eq "exit" "$?" 0
gone "no switch on a phone without Abyss data" persist.abyss.enabled
eq "no calls" "$(wc -l < "$T/calls")" 0
eq "no log" "$(kmsg)" ""

fresh abyss_empty_dirs
abyss_dirs
run
gone "the empty directories every old boot made are not use" persist.abyss.enabled
eq "no calls" "$(wc -l < "$T/calls")" 0

fresh abyss_out_file
abyss_dirs; echo '{}' > "$T/abyss/out/last.json"
run
eq "abyssd's files: on" "$(prop persist.abyss.enabled)" 1
eq "one write" "$(cat "$T/calls")" "set persist.abyss.enabled=1"
eq "log" "$(kmsg)" "prop_migration: Abyss was in use before the switch existed (its data): turned on"
: > "$T/calls"; : > "$T/kmsg"
run
eq "second boot: decided, nothing written" "$(wc -l < "$T/calls")" 0
eq "second boot: no log" "$(kmsg)" ""

fresh abyss_entered_once
abyss_dirs; echo 120 > "$T/abyss/brightness.saved"
run
eq "the backlight level init saves on every entry: on" "$(prop persist.abyss.enabled)" 1

fresh abyss_module
abyss_dirs; mkdir -p "$T/abyss/store/radio"
run
eq "an installed module: on" "$(prop persist.abyss.enabled)" 1

fresh abyss_setting
add persist.abyss.screen_timeout_s 30
run
eq "a stored Abyss setting: on" "$(prop persist.abyss.enabled)" 1
eq "log" "$(kmsg)" "prop_migration: Abyss was in use before the switch existed (a stored setting): turned on"

fresh abyss_cleared_setting
add persist.abyss.after_leave ""; abyss_dirs
run
gone "a setting stored empty (the app clears after_leave) is not use" persist.abyss.enabled

fresh abyss_button_on
add persist.sys.abyss_power_menu 1
run
eq "power menu button switched on by hand: on" "$(prop persist.abyss.enabled)" 1

fresh abyss_one_tap
add persist.sys.abyss_power_menu_confirm 0
run
eq "one-tap entry configured, button not hidden: on" "$(prop persist.abyss.enabled)" 1

fresh abyss_button_hidden
add persist.sys.abyss_power_menu 0; add persist.sys.abyss_power_menu_confirm 0; abyss_dirs
run
gone "button hidden by the user and no data: stays off" persist.abyss.enabled
eq "no calls" "$(wc -l < "$T/calls")" 0

fresh abyss_button_hidden_retired
add ${O}abyss.power_menu 0
run
eq "moved" "$(prop persist.sys.abyss_power_menu)" 0
gone "a retired 'button hidden' is not use" persist.abyss.enabled

fresh abyss_button_hidden_but_used
add persist.sys.abyss_power_menu 0; abyss_dirs; echo x > "$T/abyss/out/captures.jsonl"
run
eq "button hidden but Abyss data there (entered from the app): on" "$(prop persist.abyss.enabled)" 1

fresh abyss_user_turned_off
add persist.abyss.enabled 0; add persist.abyss.screen_timeout_s 30; add persist.sys.abyss_power_menu 1
abyss_dirs; echo x > "$T/abyss/out/last.json"
run
eq "the user's off is never undone" "$(prop persist.abyss.enabled)" 0
eq "no calls" "$(wc -l < "$T/calls")" 0

fresh abyss_already_on
add persist.abyss.enabled 1; abyss_dirs
run
eq "still on" "$(prop persist.abyss.enabled)" 1
eq "no calls" "$(wc -l < "$T/calls")" 0

fresh abyss_set_fails
abyss_dirs; echo x > "$T/abyss/out/last.json"
PM_FAILSET="persist.abyss.enabled" run
gone "not set" persist.abyss.enabled
eq "log" "$(kmsg)" "prop_migration: Abyss was in use (its data) but its switch could not be turned on; retried next boot"
unset PM_FAILSET; : > "$T/kmsg"
run
eq "next boot: on" "$(prop persist.abyss.enabled)" 1

# 8b. switches of removed features (IchthysOS volume panel, One UI 8 quick panel, MIUI-style panel animation) are deleted, not set to ""
fresh stale_removed
add persist.sys.volume_panel_style ichthys; add persist.sys.qs_oneui8_style 1; add persist.sys.shade_anim_style miui; add persist.sys.qs_panel_style shoal; add persist.sys.boot_sound true
add persist.sys.gphotos_props false
run
gone "Photos switch (a Settings key now)" persist.sys.gphotos_props
gone "volume panel switch" persist.sys.volume_panel_style
gone "one ui 8 quick panel switch" persist.sys.qs_oneui8_style
gone "panel animation switch" persist.sys.shade_anim_style
there "live switch kept" persist.sys.qs_panel_style
there "boot sound kept" persist.sys.boot_sound
eq "only the four deletes" "$(calls del)" 4
eq "no set" "$(calls set)" 0
eq "log" "$(kmsg)" "prop_migration: removed 4 stored properties without a reader"
: > "$T/kmsg"; : > "$T/calls"; run
eq "second boot: nothing to do" "$(wc -l < "$T/calls")" 0
fresh stale_empty_value
add persist.sys.volume_panel_style ""
run
gone "stored empty value is deleted too" persist.sys.volume_panel_style

# 8c. what one boot does, step by step: a live name is emptied and never deleted, the next boot deletes it unloaded
fresh steps
add ${O}wifiwatch 0; add ${O}something_old 1; add ${O}base_fp ""; add persist.sys.boot_sound true
rm -f "$T/loaded"; pm stored; eq "exit" "$?" 0
eq "a value to carry over survives the first run" "$(prop ${O}wifiwatch)" 0
gone "unknown name" ${O}something_old; gone "empty name" ${O}base_fp; there "a current name" persist.sys.boot_sound
eq "the first run sets nothing" "$(calls set)" 0
touch "$T/loaded"; : > "$T/calls"; pm; eq "exit" "$?" 0
eq "moved" "$(prop persist.sys.wifi_dp_watchdog)" 0
there "still there" ${O}wifiwatch; eq "but empty" "$(prop ${O}wifiwatch)" ""
eq "no delete while names are live" "$(calls del)" 0
eq "set, then emptied" "$(cat "$T/calls")" "set persist.sys.wifi_dp_watchdog=0
set ${O}wifiwatch="
one_boot; gone "deleted by the next boot" ${O}wifiwatch; eq "value stays" "$(prop persist.sys.wifi_dp_watchdog)" 0
# the first line of a value with a line break looks empty in the listing
fresh line_break
cat > "$T/rp_lines" << 'R'
#!/bin/bash
[ "$1" = -P ] && printf '[%s]: [\nsecond]\n' "$PM_NAME" && exit 0
echo "$*" >> "$PM_T/calls"
R
chmod +x "$T/rp_lines"
PM_NAME="${O}base_fp" PM_T="$T" PM_RESETPROP="$T/rp_lines" PM_KMSG="$T/kmsg" sh "$H/prop_migration.sh" stored
eq "not taken for an empty one" "$(cat "$T/calls")" ""
fresh first_run_trigger
mkdir -p "$T/cache/k""4_mainline"
PM_CACHE="$T/cache" pm stored; eq "the /cache trigger waits for the second run" "$(calls set)" 0
rm -rf "$T/cache"

# 9. this shell keeps here-documents in temporary files, which it cannot create this early in the boot
CASE=no_heredoc
eq "no here-document" "$(grep -c '<<' "$H/prop_migration.sh")" 0

# A read error can include misleading partial stdout. Never retire the only opt-out.
for key in -P "${O}wifiwatch"; do
    for partial in "" 1; do
        fresh "read error $key partial=$partial"
        add "${O}wifiwatch" 0
        add persist.abyss.enabled 0
        abyss_dirs
        touch "$T/abyss/out/last.json"
        PM_FAILREAD="$key" PM_PARTIAL="$partial" run
        eq "retained" "$(prop "${O}wifiwatch")" 0
        gone "no partial write" persist.sys.wifi_dp_watchdog
        eq "explicit off" "$(prop persist.abyss.enabled)" 0
        kmsg | grep -q 'read failed' && ok || bad "missing diagnostic"
        run
        eq "retry" "$(prop persist.sys.wifi_dp_watchdog)" 0
        gone "retired" "${O}wifiwatch"
    done
done

# 7. the script itself carries no retired namespace in clear text
CASE=clear_text
eq "no retired token" "$(grep -c -i -E 'k4|unica|miracle|monsterrom|kusti' "$H/prop_migration.sh")" 0

# 7b. the real device path: a plain file stands for /dev/kmsg. A sentinel that survives means it was opened for append.
CASE=kmsg_open_mode
printf 'sentinel\n' > "$T/devkmsg"
sed "s|/dev/kmsg|$T/devkmsg|g" "$H/prop_migration.sh" > "$T/pm_dev"
: > "$T/calls"; echo "${O}wifiwatch=0" > "$T/props"
env -u PM_KMSG PM_T="$T" PM_RESETPROP="$T/rp" PM_ABYSS_DIR="$T/abyss" sh "$T/pm_dev"
grep -q "^prop_migration: " "$T/devkmsg" && ok || bad "no line in the kernel log"
mode=write; grep -q -x sentinel "$T/devkmsg" && mode=append
got="$(sed -n 's/.*(allow vbmeta_props kmsg_device (chr_file (\(.*\)))).*/\1/p' "$H/customize.sh")"
for need in open "$mode"; do
    case " $got " in *" $need "*) ok ;; *) bad "vbmeta_props may not $need /dev/kmsg, it has: $got" ;; esac
done

# 8. migration, then the reset script, over three boots: every boot stays in the history
CASE=reset_history
RR="$H/../reset_reason/k4_reset_reason"
: > "$T/props"; : > "$T/calls"
boot() { # boot <digit>: prop_migration runs first, as init orders them
    PM_T="$T" PM_RESETPROP="$T/rp" PM_KMSG="$T/kmsg" PM_ABYSS_DIR="$T/abyss" sh "$H/prop_migration.sh"
    mkdir -p "$T/rr/proc/sys/kernel/random"
    echo "0000000$1-0000-4000-8000-000000000000" > "$T/rr/proc/sys/kernel/random/boot_id"
    cp "$T/props" "$T/rr/props"
    out=$(RR_ROOT="$T/rr" RR_NOW=1000 sh "$RR" --boot | grep '^persist\.')
    { echo "$out" | sed 's/=.*/=/' | grep -v -f - "$T/props"; echo "$out"; } > "$T/props.n"; mv "$T/props.n" "$T/props"
}
boot 1; boot 2; boot 3
eq "three boots, three lines" "$(sed -n 's/^persist\.sys\.bootreset_boot_[0-9]=boot=\([0-9a-f]*\).*/\1/p' "$T/props" | sort | tr '\n' ' ')" "00000001 00000002 00000003 "
# the history of the builds before is neither read nor changed
echo "persist.sys.k""4.reset_history=1766000000:KPON" > "$T/props"; boot 4
eq "old history carried over" "$(sed -n 's/^.*reset_history=//p' "$T/props")" "1766000000:KPON"

# 9. no patch may use a name this script deletes
CASE=sweep
python3 -B "$H/test/sweep.py"; eq "no retired name in shipped sources" "$?" 0

# 10. nobody deletes a live property: not one of the runs above, and no other shipped script does at all
CASE=live_delete
eq "live names deleted in all runs above" "$(cat "$T/live_deletes" 2> /dev/null)" ""
R="$(cd "$H/../../../.." && pwd)"
# deletes or packs property areas: a prop tool by name or variable, then -d / --delete / -c / --compact / --rebuild
live_deletes() { grep -rnIE --include='*.sh' --include='*.rc' --include='*.java' --include='*.py' --exclude-dir=test --exclude-dir=tests \
    '(resetprop|init_props|"?\$\{?RP\}?"?)["'"'"' ,].*(-[pnv]*[dc]|--delete|--compact|--rebuild)["'"'"' ,]' "$@"
    # scripts without an ending
    grep -rlIE --exclude='*.*' --exclude-dir=test --exclude-dir=tests '^#!.*sh' "$@" | while IFS= read -r f; do
        grep -HnE '(resetprop|init_props|"?\$\{?RP\}?"?)["'"'"' ,].*(-[pnv]*[dc]|--delete|--compact|--rebuild)["'"'"' ,]' "$f"; done; }
found="$(live_deletes "$R/target" "$R/unica" "$R/platform" 2> /dev/null | grep -vE ':[0-9]+: *(#|\*|//)')"
eq "one place in the shipped sources deletes properties" "$(echo "$found" | sed 's/:[0-9]*:.*//')" "$R/target/a52sxq/patches/prop_migration/prop_migration.sh"
eq "and it is in the run before the names are loaded" "$(sed -n '/^if \[ "$1" = stored \]; then$/,/^fi$/p' "$H/prop_migration.sh" | grep -c -- '-p -d')" 1
mkdir -p "$T/plant"; printf '#!/system/bin/sh\nresetprop -p -d persist.sys.x\n' > "$T/plant/tool"; printf 'x() {\n  "$RP" --delete y\n}\n' > "$T/plant/a.sh"
eq "the sweep sees two planted ones" "$(live_deletes "$T/plant" | wc -l)" 2

# 11. init.rc: before and after load_persist_props, also when the build runs twice; anything else stops the build
CASE=init_rc
rc_build() ( SRC_DIR="$R"; WORK_DIR="$T/work"; MODPATH="$H"
    LOG_STEP_IN() { :; }; LOG_STEP_OUT() { :; }; EVAL() { eval "$1"; }; SET_METADATA() { :; }
    ABORT() { echo "ABORT $*"; exit 1; }; . "$H/customize.sh" )
W="$T/work/system/system"; mkdir -p "$W/bin" "$W/etc/init/hw" "$W/etc/selinux"
printf '(type abyss_data_file)\n(type system_data_root_file)\n(type system_data_file)\n' > "$W/etc/selinux/plat_sepolicy.cil"
printf 'on post-fs-data\n    mkdir /data/property 0700 root root\n    load_persist_props\n    start logd-reinit\n' > "$W/etc/init/hw/init.rc"
order="    mkdir /data/property 0700 root root
    exec - root root -- /system/bin/prop_migration.sh stored
    load_persist_props
    exec - root root cache system -- /system/bin/prop_migration.sh
    start logd-reinit"
for n in 1 2; do
    rc_build; eq "build $n" "$?" 0
    eq "order $n" "$(grep '^    [a-z]' "$W/etc/init/hw/init.rc")" "$order"
done
sed -i '/ stored$/d' "$W/etc/init/hw/init.rc"
rc_build > /dev/null; eq "a build without the first run stops" "$?" 1

# 12. the same boots on real area files with the real prop tool
CASE=area
python3 -B "$H/test/area.py"; eq "no property area is lost" "$?" 0

echo "prop_migration: $pass passed, $failn failed"
[ "$failn" = 0 ]
