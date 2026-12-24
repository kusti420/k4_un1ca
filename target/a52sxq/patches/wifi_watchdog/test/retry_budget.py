"""Run the Android watchdog on a host with a simulated clock, wlan0 and Android tools."""
import argparse
import os
import sys
import re
from pathlib import Path
import signal
import subprocess
import tempfile

WATCHDOG = Path(__file__).resolve().parents[1] / "wifi_dp_watchdog"
MOCK = """#!/bin/sh
op=${0##*/}
read -r t _ < "$W/uptime"
t=${t%%.*}
roam_gw=192.0.2.9
if [ "$SCENARIO" = roam_twice ] && [ "$t" -ge 130 ]; then roam_gw=192.0.2.8; fi
case "$op" in
    log)
        [ "$1" = -t ] && printf '%s: %s\n' "$2" "$3" >> "$W/logcat"
        [ -z "$LOG_FAILS" ] || exit 1 ;;
    getprop)
        if [ "$1" = 'persist.sys.k''4.wifiwatch' ]; then echo; exit 0; fi
        if [ "$1" = sys.shutdown.requested ]; then
            if [ -f "$W/last_shutdown" ]; then
                case "$SCENARIO" in *_error) exit 1 ;; esac
                echo 1userrequested
                exit 0
            fi
            case "$SCENARIO" in
                framework_flip_air|framework_flip_wifi) touch "$W/change" ;;
                framework_off) echo 0 ;;
                framework_reboot) echo 1userrequested ;;
                framework_unknown) exit 1 ;;
            esac
            exit 0
        fi
        if [ "$1" = init.svc.hostapd ]; then
            case "$SCENARIO" in
                ap_starting|no_ap_starting) echo running ;;
                ap_during_optout)
                    : > "$W/ap_checked"
                    if [ -f "$W/ap_started" ]; then echo running; else echo stopped; fi ;;
                ap_after_disable)
                    if [ -s "$W/commands" ]; then echo running; else echo stopped; fi ;;
                ap_read_slow)
                    if [ -f "$W/ap_checked" ]; then echo "$((t + 1)) 0" > "$W/uptime"; fi
                    : > "$W/ap_checked"
                    echo stopped ;;
                ap_stopping) echo stopping ;;
                ap_unreadable) exit 1 ;;
                *) echo stopped ;;
            esac
            exit 0
        fi
        if [ "$1" = sys.powerctl ]; then
            if [ -f "$W/last_power" ]; then
                case "$SCENARIO" in *_error) exit 1 ;; esac
                echo shutdown,userrequested
                exit 0
            fi
            case "$SCENARIO" in
                power_flip_air|power_flip_wifi) touch "$W/change" ;;
                shutting_down) echo shutdown,userrequested ;;
                power_unknown) exit 1 ;;
            esac
            exit 0
        fi
        if [ "$SCENARIO" = ap_during_optout ] && [ -f "$W/ap_checked" ]; then
            : > "$W/ap_started"
        fi
        [ "$1" = persist.sys.wifi_dp_watchdog ] || exit 1
        # A nonzero exit is different from the normal absent opt-out.
        case "$SCENARIO:$t" in
            final_queue_prop_error:*|final_queue_prop_partial:*)
                if [ -f "$W/off" ]; then
                    if [ "$SCENARIO" = final_queue_prop_partial ]; then echo 1; fi
                    exit 1
                fi ;;
            late_error:50|late_partial:50)
                if [ -f "$W/off" ]; then
                    if [ "$SCENARIO" = late_partial ]; then echo 1; fi
                    exit 1
                fi ;;
            poll_error:40|probe_error:68) exit 1 ;;
        esac
        if [ "$SCENARIO" = explicit_on ]; then echo 1; exit 0; fi
        # Disable only after the tick's initial property check, during the
        # first stall confirmation. The sleep mock re-enables before t=60.
        if [ "$SCENARIO" = confirm_optout ] && [ "$t" = 50 ]; then
            if [ -f "$W/polled" ]; then : > "$W/off"; fi
            : > "$W/polled"
        fi
        if [ -f "$W/off" ] || { [ "$SCENARIO" = quiet_toggle ] && [ "$t" = 198 ]; }; then
            echo 0
        fi ;;
    dumpsys)
        [ "$*" = "-t 1 connectivity networks" ] || exit 1
        echo 'NetworkAgentInfo{network{101}  handle{1}  ni{MOBILE CONNECTED extra: } Score(Policies : IS_VALIDATED ; KeepConnected : 0) lp{{InterfaceName: rmnet_data0 Routes: [ 0.0.0.0/0 -> 192.0.2.1 wlan0 mtu 0 ]}}  factorySerialNumber=7}'
        row='NetworkAgentInfo{network{143}  handle{2}  ni{WIFI CONNECTED extra: } Score(Policies : EVER_VALIDATED&IS_VALIDATED ; KeepConnected : 0) lp{{InterfaceName: wlan0 Routes: [ 0.0.0.0/0 -> 192.0.2.1 wlan0 mtu 0 ]}}  factorySerialNumber=7}'
        case "$SCENARIO" in
            net_sleep) echo "3650 0" > "$W/uptime" ;;
            net_missing) exit 0 ;;
            net_other) echo "$row" | sed s/192.0.2.1/192.0.2.11/; exit ;;
            net_invalid) echo "$row" | sed s/IS_VALIDATED/IS_UNVALIDATED/; exit ;;
            net_label) echo "$row" | sed 's/IS_VALIDATED/IS_UNVALIDATED/;s/extra: /extra: IS_VALIDATED /'; exit ;;
            net_name) echo "$row" | sed 's/extra: /extra: Permission Denial: *** SERVICE DUMP TIMEOUT *** /'; exit ;;
            net_expired) echo "$row"; echo "*** SERVICE 'connectivity' DUMP TIMEOUT (1000ms) EXPIRED ***"; exit 0 ;;
            net_timeout) echo "$row"; echo '*** SERVICE DUMP TIMEOUT ***'; exit 0 ;;
            net_partial) echo "${row%  factory*}"; exit 0 ;;
            net_duplicate) echo "$row" ;;
            net_denied) echo "$row"; exit 1 ;;
        esac
        echo "$row" ;;
    ifconfig)
        if [ -f "$W/published" ]; then
            case "$1:$SCENARIO" in
                wlan0:shell_sta_flip_*|swlan0:shell_ap_flip_*) touch "$W/change" ;;
                wlan0:shell_sta_rx|swlan0:shell_ap_rx) echo "wlan0: 0 777 0 0 0 0 0 0 0 $t" > "$W/netdev" ;;
                wlan0:shell_sta_lost|swlan0:shell_ap_lost) : > "$W/netdev" ;;
                swlan0:shell_late_denied) exit 1 ;;
                swlan0:shell_deadline) echo "51.01 0" > "$W/uptime" ;;
            esac
        fi
        case "$SCENARIO" in shell_*) ;; *) exit 1 ;; esac
        case "$SCENARIO" in
            shell_unspec*) printf '%-10sLink encap:UNSPEC  \\n' "$1" ;;
            *) printf '%-10sLink encap:Ethernet  Driver icnss2\\n' "$1" ;;
        esac
        flags="BROADCAST MULTICAST"
        case "$1:$SCENARIO" in
            wlan0:shell_down) flags="UP BROADCAST MULTICAST" ;;
            wlan0:*) flags="UP BROADCAST RUNNING MULTICAST" ;;
            swlan0:shell_late_ap)
                if [ -f "$W/published" ]; then flags="UP BROADCAST MULTICAST"; fi ;;
            swlan0:shell_up|swlan0:shell_unspec_up) flags="UP BROADCAST MULTICAST" ;;
            swlan0:shell_empty) exit 0 ;;
            swlan0:shell_junk) flags="NOTUP" ;;
            swlan0:shell_duplicate) echo " UP BROADCAST MULTICAST  MTU:1500  Metric:1" ;;
        esac
        echo "          $flags  MTU:1500  Metric:1"
        case "$1:$SCENARIO" in
            swlan0:shell_error) exit 1 ;;
            swlan0:shell_stderr) echo error >&2 ;;
        esac ;;
    cmd)
        if [ "$*" = "wifi status" ]; then
            if [ -f "$W/published" ]; then
                [ "$SCENARIO" != shell_late_status ] || exit 1
                case "$SCENARIO" in shell_flip_*) touch "$W/change" ;; esac
            fi
            echo "Wifi is enabled"
            sta=wlan0
            [ "$SCENARIO" != shell_secondary ] || sta=wlan1
            echo "==== ClientModeManager instance: ConcreteClientModeManager{id=123 iface=$sta role=ROLE_CLIENT_PRIMARY} ===="
            name=test
            standard=11ac
            [ "$SCENARIO" != shell_short_standard ] || standard=1
            [ "$SCENARIO" != shell_missing_standard ] || standard=,
            [ "$SCENARIO" != shell_blank_connection ] || name="  "
            [ "$SCENARIO" != shell_clipped_standard ] || standard=
            echo "Wifi is connected to $name"
            state=COMPLETED
            [ "$SCENARIO" != shell_disconnect ] || state=DISCONNECTED
            echo "WifiInfo: SSID: test, Supplicant state: $state, Wi-Fi standard: $standard, RSSI: -57, Link speed: 144Mbps"
            case "$SCENARIO" in
                shell_denied) echo "Permission Denial: wifi" >&2 ;;
                shell_duplicate_info) echo "WifiInfo: SSID: other" ;;
                shell_contradiction) echo "Wifi is disconnected" ;;
                shell_timeout) echo "DUMP TIMEOUT" ;;
            esac
            [ "$SCENARIO" != shell_failed ] || exit 1
            exit 0
        fi
        case "$SCENARIO" in net_*|ap_down|ap_starting|shutting_down|framework_off)
            echo "$t $*" >> "$W/commands" ;;
        esac
        if [ "$SCENARIO" = brief_optout ] && [ "$t" = 50 ]; then
            : > "$W/off"
        fi ;;
    sleep)
        if [ "$SCENARIO" = nap ] && [ "$t" = 40 ]; then t=3640; fi
        # Re-enable before the next poll so the top-of-loop check misses it.
        if [ -f "$W/off" ]; then rm "$W/off"; fi
        t=$((t + $1))
        echo "$t 0" > "$W/uptime"
        read -r rx < "$W/rx"
        case "$SCENARIO" in
            weak_*|credit_*) [ "$1" != 1 ] || rx=$((rx + 1)) ;;
            passive_*) [ "$t" != 109 ] || rx=$((rx + 1)) ;;
            status_*) rx=$((rx + 1)) ;;
        esac
        if [ "$SCENARIO" = recovery ] && [ "$t" -ge 60 ] && [ "$t" -le 110 ]; then
            rx=$((rx + 10))
        fi
        case "$SCENARIO" in
            roam_twice)
                if [ "$t" -ge 60 ] && [ "$t" -lt 100 ] ||
                   [ "$t" -ge 130 ] && [ "$t" -lt 170 ]; then rx=$((rx + 10)); fi ;;
            roam_rx|roam_stale|roam_failed)
                if [ "$t" -ge 60 ] && [ "$t" -lt 100 ]; then rx=$((rx + 10)); fi ;;
        esac
        echo "$rx" > "$W/rx"
        echo "wlan0: 0 $rx 0 0 0 0 0 0 0 $t" > "$W/netdev"
        if [ "$SCENARIO" = probe_gap ] && [ "$1" = 15 ]; then
            # Station temporarily absent at the pre-ping sample.
            : > "$W/netdev"
        fi
        if [ "$SCENARIO" = hotspot ]; then
            # The hotspot RX counter moves while the station's RX counter stalls.
            printf ' swlan0: 0 %s 0 0 0 0 0 0 0 %s\n' "$t" "$t" > "$W/netdev"
            echo " wlan0: 0 $rx 0 0 0 0 0 0 0 $t" >> "$W/netdev"
        fi
        if [ "$t" -ge "$STOP" ]; then
            [ "$PPID" = "$WATCHDOG_PID" ] || exit 1
            echo "$t" > "$W/finished" || exit 1
            kill -TERM "$WATCHDOG_PID"
        fi ;;
    ip)
        if [ "$1 $2 $3" = '-4 neigh flush' ]; then
            echo "$op $*" >> "$W/probes"
            echo "Failed to send flush request: Permission denied" >&2
            exit 1
        fi
        case "$1 $2" in
            '-4 route')
                case "$SCENARIO" in
                    net_cell) echo 'default dev rmnet_data0 table 1024' ;;
                    net_vpn) echo 'default dev tun0 table 1040' ;;
                esac
                if [ "$t" = 68 ]; then
                    case "$SCENARIO" in
                        probe_late_optout|probe_late_roam)
                            if [ -f "$W/first_route" ]; then
                                if [ "$SCENARIO" = probe_late_roam ]; then
                                    echo "default via 192.0.2.9 dev wlan0"; exit 0
                                fi
                                : > "$W/off"
                            fi
                            : > "$W/first_route" ;;
                        probe_roam) echo 'default via 192.0.2.9 dev wlan0'; exit 0 ;;
                        probe_optout) : > "$W/off" ;;
                        probe_suspend) echo "3668 0" > "$W/uptime" ;;
                    esac
                fi
                if [ -f "$W/published" ]; then
                    case "$SCENARIO" in
                        final_off|final_air|final_roam|final_lost|final_settings) : > "$W/intent" ;;
                        final_blocked|final_fast|final_queue_*)
                            if [ ! -f "$W/intent" ]; then
                                echo "50.98 0" > "$W/uptime"
                                : > "$W/intent"
                            elif [ "$SCENARIO" = final_blocked ]; then
                                echo "51.98 0" > "$W/uptime"
                                : > "$W/airplane"
                            elif [ ! -f "$W/queued" ]; then
                                echo "51.01 0" > "$W/uptime"
                                : > "$W/queued"
                            else
                                # The final defaults-only query can race user changes too.
                                : > "$W/defaults"
                            fi ;;
                        final_nap) echo "3650 0" > "$W/uptime" ;;
                    esac
                fi
                if [ -f "$W/queried" ]; then
                    case "$SCENARIO" in
                        late_lost) exit 0 ;;
                        late_switch) echo 'default via 192.0.2.9 dev wlan0'; exit 0 ;;
                    esac
                fi
                if [ -f "$W/moved" ]; then
                    case "$SCENARIO" in
                        final_queue_roam) echo 'default via 192.0.2.9 dev wlan0' ;;
                        final_queue_partial) echo 'default via 192.0.2.1 dev wlan0'; exit 1 ;;
                        final_queue_extra)
                            echo 'default via 192.0.2.1 dev wlan0'
                            echo 'default via 192.0.2.9 dev wlan0' ;;
                    esac
                    [ "$SCENARIO" = final_roam ] && echo 'default via 192.0.2.2 dev wlan0'
                    exit 0
                fi
                : > "$W/reads"
                case "$SCENARIO" in
                    dual_*) echo 'default via 192.0.2.1 dev wlan0'
                            echo 'default via 192.0.2.2 dev wlan0'
                            exit 0 ;;
                esac
                if [ "$SCENARIO" = secondary ]; then
                    echo 'default via 192.0.2.2 dev wlan0.1 table 1039'
                fi
                case "$SCENARIO" in
                    roam_*) if [ "$t" -ge 60 ]; then
                        echo "default via $roam_gw dev wlan0"; exit 0
                    fi ;;
                esac
                if [ "$t" -ge "$(cat "$W/route_after")" ]; then
                    echo 'default via 192.0.2.1 dev wlan0'
                fi ;;
            '-4 neigh')
                case "$SCENARIO" in
                    dual_*)
                        echo "$t" >> "$W/reads"
                        echo "$t" >> "$W/allreads"
                        a=FAILED; b=FAILED
                        case "$SCENARIO" in
                            dual_switch)
                                if [ "$(wc -l < "$W/reads")" -gt 1 ]; then a=REACHABLE; else b=REACHABLE; fi ;;
                            dual_error) echo '192.0.2.1 dev wlan0 FAILED'; exit 1 ;;
                            dual_empty) exit 0 ;;
                        esac
                        echo "192.0.2.1 dev wlan0 $a"
                        echo "192.0.2.2 dev wlan0 $b"
                        exit 0 ;;
                esac
                if [ "$SCENARIO" = secondary ]; then
                    echo '192.0.2.1 dev wlan0 REACHABLE'
                    exit 0
                fi
                case "$SCENARIO" in
                    roam_*) if [ "$t" -ge 60 ]; then
                        state=FAILED
                        if [ "$t" -lt 100 ]; then
                            case "$SCENARIO" in
                                roam_rx|roam_no_rx|roam_twice) state=REACHABLE ;;
                                roam_stale) state=STALE ;;
                            esac
                        fi
                        if [ "$roam_gw" = 192.0.2.8 ] && [ "$t" -lt 170 ]; then state=REACHABLE; fi
                        echo "$roam_gw dev wlan0 $state"; exit 0
                    fi ;;
                esac
                state=FAILED
                case "$SCENARIO" in
                    status_*) state=REACHABLE ;;
                esac
                if [ "$SCENARIO" = late_peer ] && [ -f "$W/queried" ]; then state=REACHABLE; fi
                case "$SCENARIO" in
                    weak_*) [ $((t % 69)) != 0 ] || state=${SCENARIO#weak_} ;;
                    credit_*) [ $((t % 69)) != 0 ] || state=REACHABLE ;;
                    passive_*) [ "$t" != 109 ] || state=${SCENARIO#passive_} ;;
                esac
                if [ "$SCENARIO" = probe_gap ] && [ $((t % 69)) = 0 ]; then
                    state=STALE
                fi
                if [ "$SCENARIO" = recovery ] && [ "$t" -ge 60 ] && [ "$t" -le 110 ]; then
                    state=REACHABLE
                elif [ "$SCENARIO" = stale ] && [ "$t" -ge 100 ] && [ "$t" -le 135 ]; then
                    state=STALE
                fi
                echo "192.0.2.1 dev wlan0 $state" ;;
        esac ;;
    svc)
        echo "$t $*" >> "$W/commands"
        case "$SCENARIO:$2:$t" in
            reject_disable:disable:*|reject_enable:enable:*|retry_*:enable:53) exit 1 ;;
        esac
        if [ "$2" = enable ]; then
            delay=0
            case "$SCENARIO" in
                slow) delay=40 ;;
                absent) if [ "$(wc -l < "$W/commands")" -eq 2 ]; then delay=740; fi ;;
            esac
            echo $((t + delay)) > "$W/route_after"
        fi ;;
    ping)
        case "$SCENARIO" in weak_*|credit_ping) exit 1 ;; esac
        # "probes" holds the check after a restart. The question asked before one has its own file.
        case "$*" in
            "-I wlan0 -c 3 "*) echo "$op $*" >> "$W/prechecks" ;;
            *) echo "$op $*" >> "$W/probes" ;;
        esac ;;
    settings)
        if [ "$*" = "list global" ]; then
            # One SettingsProvider snapshot. Preserve changes made during
            # earlier property reads and exercise both normal restore modes.
            air=0
            wifi=1
            if [ -f "$W/change" ]; then
                case "$SCENARIO" in
                    *_flip_air) air=1 ;;
                    *_flip_wifi) wifi=0 ;;
                esac
            fi
            case "$SCENARIO" in
                final_queue_override) air=1 ;;
                final_queue_stable2|final_queue_render_exit) air=1; wifi=2 ;;
            esac
            if [ -f "$W/defaults" ]; then
                echo "$t" >> "$W/snapshots"
                case "$SCENARIO" in
                    final_queue_late_shutdown*) : > "$W/last_shutdown" ;;
                    final_queue_late_power*) : > "$W/last_power" ;;
                    final_queue_prop_*) : > "$W/off" ;;
                    final_queue_air|final_queue_last_air|final_queue_mid_air) air=1 ;;
                    final_queue_last_off) wifi=0 ;;
                    final_queue_mid_error) echo wifi_on=1; exit 1 ;;
                    final_queue_last_error) echo wifi_on=1; exit 0 ;;
                    final_queue_last_wifi_error) echo airplane_mode_on=0; exit 0 ;;
                    final_queue_last_delay) echo "51.98 0" > "$W/uptime" ;;
                    final_queue_last_just) echo "51.97 0" > "$W/uptime" ;;
                    final_queue_race) echo "51.87 0" > "$W/uptime"; wifi=0 ;;
                    final_queue_render*)
                        # The provider has copied wifi_on=1. The user can
                        # switch off while the other rows are being printed.
                        echo "51.06 0" > "$W/uptime"
                        : > "$W/rendered" ;;
                    final_queue_stderr) echo denied >&2 ;;
                    final_queue_empty) exit 0 ;;
                    final_queue_bad) wifi=1extra ;;
                    final_queue_bad_air) air=00 ;;
                    final_queue_duplicate) echo wifi_on=1 ;;
                    final_queue_duplicate_air) echo airplane_mode_on=1 ;;
                    final_queue_failure) echo airplane_mode_on=0; echo wifi_on=1; exit 1 ;;
                esac
            fi
            echo "airplane_mode_on=$air"
            echo "other_wifi_on=0"
            echo "wifi_on=$wifi"
            exit 0
        fi
        if [ -f "$W/rendered" ] && [ "$3" = airplane_mode_on ]; then
            case "$SCENARIO" in
                final_queue_render_air) echo 1; exit ;;
                final_queue_render_exit) echo 0; exit ;;
            esac
        fi
        if [ -f "$W/rendered" ] && [ "$3" = wifi_on ]; then
            case "$SCENARIO" in
                final_queue_render) echo 0; exit ;;
                final_queue_render_stderr) echo 1; echo denied >&2; exit ;;
                final_queue_render_error) echo 1; exit 1 ;;
                final_queue_render_slow) echo "51.98 0" > "$W/uptime" ;;
            esac
        fi
        if [ "$SCENARIO" = final_queue_stable2 ] || [ "$SCENARIO" = final_queue_render_exit ]; then
            if [ "$3" = wifi_on ]; then echo 2; else echo 1; fi
            exit 0
        fi
        # The previous three-read implementation can miss a manual off
        # while confirming airplane mode after its final Wi-Fi read.
        if [ "$SCENARIO" = final_queue_race ] && [ -f "$W/defaults" ]; then
            if [ "$3" = wifi_on ]; then
                if [ -f "$W/useroff" ]; then echo 0; exit 0; fi
                : > "$W/readwifi"
            elif [ -f "$W/readwifi" ] && [ ! -s "$W/commands" ]; then
                echo "51.87 0" > "$W/uptime"
                : > "$W/useroff"
            fi
        fi
        if [ "$SCENARIO:$3" = net_off:wifi_on ]; then echo 0; exit; fi
        if [ -f "$W/change" ]; then
            case "$SCENARIO:$3" in
                *_flip_air:airplane_mode_on) echo 1; exit ;;
                *_flip_wifi:wifi_on) echo 0; exit ;;
            esac
        fi
        if [ "$3" = airplane_mode_on ]; then
            case "$SCENARIO" in
                final_queue_override) echo 1; exit 0 ;;
                final_queue_air) if [ -f "$W/queued" ]; then echo 1; exit 0; fi ;;
            esac
        fi
        if [ -f "$W/defaults" ]; then
            case "$SCENARIO:$3" in
                final_queue_late_shutdown*:wifi_on) : > "$W/last_shutdown" ;;
                final_queue_late_power*:wifi_on) : > "$W/last_power" ;;
                final_queue_mid_*:wifi_on) : > "$W/air" ;;
                final_queue_mid_air:airplane_mode_on) if [ -f "$W/air" ]; then echo 1; exit; fi ;;
                final_queue_mid_error:airplane_mode_on) if [ -f "$W/air" ]; then echo 0; exit 1; fi ;;
                final_queue_last_air:airplane_mode_on) echo 1; exit 0 ;;
                final_queue_prop_*:wifi_on) : > "$W/off"; echo 1; exit 0 ;;
                final_queue_last_off:wifi_on) echo 0; exit 0 ;;
                final_queue_last_error:airplane_mode_on) exit 1 ;;
                final_queue_last_wifi_error:wifi_on) exit 1 ;;
                final_queue_last_delay:wifi_on) echo "51.98 0" > "$W/uptime" ;;
                final_queue_last_just:wifi_on) echo "51.97 0" > "$W/uptime" ;;
            esac
        fi
        if [ -f "$W/queued" ] && [ "$3" = wifi_on ]; then
            # The second route dump after publication finished at 51.01.
            # Wi-Fi may already be off even with the old default still present.
            case "$SCENARIO" in
                final_queue_off) echo 0; exit 0 ;;
                final_queue_error) exit 1 ;;
                final_queue_roam|final_queue_partial|final_queue_extra) : > "$W/moved" ;;
                final_queue_just) echo "51.97 0" > "$W/uptime" ;;
                final_queue_delay) echo "51.98 0" > "$W/uptime" ;;
                final_queue_rx) echo "wlan0: 0 777 0 0 0 0 0 0 0 $t" > "$W/netdev" ;;
            esac
        fi
        case "$SCENARIO:$3:$t" in
            retry_air:airplane_mode_on:54) echo 1; exit 0 ;;
            retry_unknown:airplane_mode_on:54) exit 1 ;;
            retry_already:wifi_on:54) echo 1; exit 0 ;;
            retry_unreadable:wifi_on:54) exit 1 ;;
            retry_sleep:wifi_on:54) echo "3654 0" > "$W/uptime"; echo 0; exit 0 ;;
            retry_*:wifi_on:54|reject_enable:wifi_on:54) echo 0; exit 0 ;;
        esac
        if [ -f "$W/intent" ]; then
            case "$SCENARIO:$3" in
                final_roam:wifi_on|final_lost:wifi_on) : > "$W/moved" ;;
                final_blocked:airplane_mode_on) if [ -f "$W/airplane" ]; then echo 1; exit 0; fi ;;
                final_settings:wifi_on)
                    # Airplane mode changes while the last Wi-Fi read blocks.
                    echo "52 0" > "$W/uptime"
                    : > "$W/airplane" ;;
                final_settings:airplane_mode_on) if [ -f "$W/airplane" ]; then echo 1; exit 0; fi ;;
                final_off:wifi_on) echo 0; exit 0 ;;
                final_air:airplane_mode_on) echo 1; exit 0 ;;
            esac
        fi
        if [ "$3" = airplane_mode_on ] && [ "$t" -ge 53 ]; then
            case "$SCENARIO:$t" in
                restore_*:53) exit 1 ;;
                restore_*:54) echo null; exit 0 ;;
                restore_changed:*) echo 1; exit 0 ;;
                restore_error:*) exit 1 ;;
            esac
        fi
        if [ -f "$W/published" ]; then
            case "$SCENARIO:$3" in
                intent_off:wifi_on) echo 0; exit 0 ;;
                intent_ap:airplane_mode_on) echo 1; exit 0 ;;
                intent_error:wifi_on) exit 1 ;;
            esac
        fi
        if [ "$3" = wifi_on ]; then echo 1 > "$W/queried"; fi
        if [ "$3" = wifi_on ] && [ "$SCENARIO" = settings_rx ]; then
            echo 777 > "$W/rx"
            echo "wlan0: 0 777 0 0 0 0 0 0 0 $t" > "$W/netdev"
        fi
        if [ "$3" = wifi_on ]; then echo 1; else echo 0; fi ;;
    setprop)
        # Status lines only; what is owed after a restart is another property.
        [ "$1" = sys.wifi_dp_watchdog ] || exit 0
        case "$SCENARIO:$t:$2" in
            status_fail:40:ok|status_twice:40:ok|status_twice:50:ok) exit 1 ;;
        esac
        echo "$t $2" >> "$W/status"
        case "$SCENARIO:$t:$2" in
            shell_*:50:unwedge:wifi1|final_*:50:unwedge:wifi1) : > "$W/published" ;;
            intent_*:50:unwedge:wifi1) : > "$W/published" ;;
            publish_rx:50:unwedge:wifi1|publish_second:119:unwedge:wifi2)
                echo 777 > "$W/rx"
                echo "wlan0: 0 777 0 0 0 0 0 0 0 $t" > "$W/netdev" ;;
            publish_missing:50:unwedge:wifi1) : > "$W/netdev" ;;
            late_optout:50:unwedge:wifi1|late_error:50:unwedge:wifi1|late_partial:50:unwedge:wifi1|second_toggle:119:unwedge:wifi2)
                : > "$W/off" ;;
        esac ;;
esac
"""


def check_gateway_reader(watchdog):
    # Retry timing alone cannot catch swapped fields, truncated packet counts
    # or extra output during the gateway-only lookup after a restart.
    source = watchdog.read_text()
    reader = source[source.index("gw_ip() {"):source.index("gw_state() {")]
    script = """ip() {
    [ "$*" = "-4 route show table all" ] || return 1
    printf '%s\\n' "$ROUTES"
}
""" + reader.replace('/proc/net/dev', 'netdev') + """
gw_ip packets
if [ -n "$sample" ]; then echo "$sample"; fi
echo '---'
gw_ip
"""
    other = ("default dev tun0 table 1010\n"
             "default via 192.0.2.2 dev wlan0.1 table 1039\n"
             "default via 192.0.2.3 dev swlan0 table 1040\n"
             "default via 192.0.2.4 dev rmnet_data0 table 1041")
    routes = (other + "\ndefault via 192.0.2.1 dev wlan0 table 1024 proto static\n"
              "default via 192.0.2.5 dev wlan0 table main")
    noise = " swlan0: 0 777 0 0 0 0 0 0 0 555\n wlan0.1: 0 888 0 0 0 0 0 0 0 666\n"
    # A52s netdev sample, then compact output with both counts above 32 bits.
    station = " wlan0: 1442547777 1223975 0 3 0 0 0 0 128683403 400136 0 126 0 0 0 0\n"
    compact = "wlan0:53123987654321 4294967297 0 0 0 0 0 0 98765432101234 12345678901 0 0 0 0 0 0\n"
    with tempfile.TemporaryDirectory() as temp:
        for name, table, dev, expected in (
            ("missing netdev", routes, None, None),
            ("station", routes, noise + station, "1223975 400136"),
            ("compact", routes, noise + compact, "4294967297 12345678901"),
            ("missing station", routes, noise, None),
            ("empty", routes, "", None),
            ("no station route", other, station, None),
        ):
            if dev is not None:
                (Path(temp) / "netdev").write_text(dev)
            gateway = "192.0.2.1\n" if table == routes else ""
            want = gateway + (expected + "\n" if expected else "") + "---\n" + gateway
            got = subprocess.check_output(["sh", "-c", script], text=True, timeout=5,
                                          cwd=temp, env=dict(os.environ, ROUTES=table))
            assert got == want, (name, got, want)

        # Table order can change while a retry is pending. A truncated
        # dump may even contain a valid default before ip reports failure.
        (Path(temp) / "netdev").write_text(station)
        repeat = script[:script.index("gw_ip packets")] + """
last_gw=192.0.2.5
gw_ip packets || exit 1
echo "$sample"
ip() { printf '%s\\n' "$ROUTES"; return 1; }
gw_ip packets && exit 2
exit 0
"""
        got = subprocess.check_output(["sh", "-c", repeat], text=True, timeout=5,
                                      cwd=temp, env=dict(os.environ, ROUTES=routes))
        assert got == "192.0.2.5\n1223975 400136\n", got


        # Budget the two route and two counter reads without starting
        # external parsers between the intent sample and the radio action.
        helpers = (source[source.index("wlan_defaults() {"):source.index("still_stalled() {")] +
                   source[source.index("counters() {"):source.index("paused() {")])
        decision = script[:script.index("gw_ip() {")] + helpers.replace('/proc/net/dev', 'netdev') + """
awk() { exit 97; }
printf() { [ "$2" != "192.0.2.1" ] && [ "$2" != "192.0.2.5" ] || exit 97; command printf "$@"; }
wlan_defaults || exit 1
echo '---'
counters || exit 2
ip() { printf '%s\\n' "$ROUTES"; return 1; }
wlan_defaults && exit 3
exit 0
"""
        for dev, expected in ((station, "1223975 400136"), (compact, "4294967297 12345678901")):
            (Path(temp) / "netdev").write_text(noise + dev)
            got = subprocess.check_output(["sh", "-c", decision], text=True, timeout=5,
                                          cwd=temp, env=dict(os.environ, ROUTES=routes))
            assert got == "192.0.2.1\n192.0.2.5\n---\n" + expected + "\n", got
        for dev in (noise, "wlan0: 1 2\n", station.replace("400136", "bad")):
            (Path(temp) / "netdev").write_text(dev)
            got = subprocess.run(["sh", "-c", decision], text=True, timeout=5, capture_output=True,
                                 cwd=temp, env=dict(os.environ, ROUTES=other))
            assert got.returncode == 2 and got.stdout == "---\n", got


def simulate(watchdog, scenario, stop):
    with tempfile.TemporaryDirectory() as temp:
        root = Path(temp)
        for name, value in (("uptime", "0 0"), ("rx", "100"), ("route_after", "0"),
                            ("commands", ""), ("status", "")):
            (root / name).write_text(value + ("\n" if value else ""))
        mock = root / "android-tool"
        mock.write_text(MOCK)
        mock.chmod(0o700)
        for name in ("ip", "ifconfig", "getprop", "cmd", "dumpsys", "svc", "ping", "settings", "setprop", "sleep", "log"):
            (root / name).symlink_to(mock)
        source = watchdog.read_text()
        for real, fake in (("/proc/uptime", "uptime"), ("/proc/net/dev", "netdev"), ("/dev/kmsg", "kmsg")):
            assert real in source or fake == "kmsg"
            source = source.replace(real, str(root / fake))
        net = root / "net"
        if scenario != "no_ap_no_parent":
            net.mkdir()
            if scenario not in ("no_ap_no_station", "ap_no_station"):
                (net / "wlan0").mkdir()
                if scenario != "ap_no_operstate":
                    state = {"no_ap_down": "down", "ap_down": "down", "ap_dormant": "dormant",
                             "ap_lower": "lowerlayerdown", "ap_unknown_sta": "unknown"}.get(scenario, "up")
                    if scenario in ("ap_unknown_linked", "ap_unknown_unlinked"):
                        state = "unknown"
                        (net / "wlan0/carrier").write_text("1\n" if scenario == "ap_unknown_linked" else "0\n")
                    (net / "wlan0/operstate").write_text(state + "\n")
        if scenario == "ap_dangling":
            (net / "swlan0").symlink_to(root / "absent")
        elif not scenario.startswith("no_ap"):
            (net / "swlan0").mkdir()
            flags = net / "swlan0/flags"
            if scenario == "ap_bad_node":
                flags.mkdir()
            elif scenario != "ap_no_flags":
                value = {"ap_active": "0x1003", "ap_unknown": "unknown", "ap_malformed": "0xjunk2",
                         "ap_spaces": " 0x1002 ", "ap_long": "0x100000002"}.get(scenario, "0x1002")
                flags.write_text(value + "\n")
        source = source.replace("/sys/class/net", str(net))
        if scenario.startswith("shell_"):
            # Reproduce sysfs nodes visible via stat but inaccessible for reading.
            for path in (net / "wlan0/operstate", net / "swlan0/flags"):
                path.chmod(0)
        script = root / "watchdog"
        script.write_text("export WATCHDOG_PID=$$\n" + source)
        env = dict(os.environ, W=temp, SCENARIO=scenario, STOP=str(stop),
                   PATH=temp + os.pathsep + os.environ["PATH"])
        # Simulated time is independent of host scheduling. Under concurrent
        # ROM tests the first 500 simulated seconds can exceed 10 real seconds.
        # Stop the whole group before TemporaryDirectory removes the mock files.
        with subprocess.Popen(["sh", script], env=env, start_new_session=True) as proc:
            try:
                tick = 0
                for window in range(1, 7):
                    try:
                        proc.wait(timeout=10)
                        break
                    except subprocess.TimeoutExpired as exc:
                        # The mock truncates uptime before writing the next tick.
                        fields = (root / "uptime").read_text().split()
                        current = float(fields[0]) if fields else tick
                        if current <= tick or window == 6:
                            raise TimeoutError(
                                f"{scenario}: watchdog timeout after {window * 10}s, "
                                f"mock uptime={current}, stop={stop}"
                            ) from exc
                        tick = current
            except BaseException:
                try:
                    os.killpg(proc.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                proc.wait()
                raise
        assert proc.returncode == -signal.SIGTERM, proc.returncode
        finished = root / "finished"
        assert finished.exists() and int(finished.read_text()) >= stop, scenario
        if scenario == "final_queue_stable2":
            assert (root / "snapshots").read_text().splitlines() == ["51"], scenario
        if scenario in ("final_blocked", "final_settings"):
            assert (root / "airplane").exists()
        if scenario in ("final_roam", "final_lost"):
            assert (root / "moved").exists(), scenario
        if scenario in ("probe_error", "probe_roam", "probe_optout", "probe_suspend", "probe_late_optout", "probe_late_roam"):
            trace = root / "probes"
            actual = trace.read_text().splitlines() if trace.exists() else []
            assert not actual, (scenario, actual)
            if scenario.startswith("probe_late_"):
                assert (root / "first_route").exists()
        if scenario == "recovery":
            probes = (root / "probes").read_text().splitlines()
            assert probes and set(probes) == {"ping -I wlan0 -c 2 -W 1 192.0.2.1"}, probes
        log = [(int(t), status) for t, status in (l.split() for l in (root / "status").read_text().splitlines())]
        if scenario.startswith("dual_"):
            print(scenario, "neighbor dumps", len((root/"allreads").read_text().splitlines()))
        return log, (root / "commands").read_text().splitlines()


def actions(events):
    return [s for _, s in events if s.startswith("unwedge:")]


def check_target(watchdog):
    restart = ["50 wifi disable", "53 wifi enable"]
    for case in ("net_cell", "net_vpn", "net_wifi", "net_missing", "net_denied",
                 "net_off", "net_sleep", "net_label", "net_timeout", "net_partial", "net_expired", "net_name",
                 "net_invalid", "net_duplicate", "net_other", "ap_down", "ap_starting",
                 "shutting_down", "framework_off"):
        _, calls = simulate(watchdog, case, 60)
        expected = restart if case.startswith("net_") and case not in ("net_off", "net_sleep") else []
        if case in ("net_wifi", "net_cell", "net_vpn", "net_name"):
            expected = ["50 connectivity reevaluate 143"] + restart
        assert calls == expected, (case, calls, expected)


def check_link_status(watchdog):
    # A missing read must not masquerade as an observed idle interface.
    for expected, cases in (
        ("unknown", ("shell_failed", "shell_denied", "shell_timeout", "shell_junk", "shell_empty",
                     "shell_stderr", "shell_duplicate", "shell_error", "shell_disconnect",
                     "shell_late_denied", "shell_late_status", "ap_no_operstate", "ap_unknown_sta",
                     "ap_bad_node", "ap_dangling", "ap_no_flags", "ap_malformed", "ap_unreadable")),
        ("idle", ("shell_down", "shell_up", "shell_late_ap", "ap_active", "ap_down", "ap_dormant",
                  "ap_lower", "ap_starting", "ap_stopping")),
    ):
        for case in cases:
            events, calls = simulate(watchdog, case, 59)
            assert not calls and events[-1][1] == expected, (case, events, calls)
            if case.startswith("shell_late_"):
                assert events[-2:] == [(50, "unwedge:wifi1"), (50, expected)], (case, events)


def check_credit(watchdog):
    failures = []
    for case in ("weak_DELAY", "weak_STALE", "weak_PROBE", "weak_REACHABLE",
                 "credit_ping", "passive_STALE", "passive_DELAY",
                 "passive_PROBE", "passive_PERMANENT"):
        events, calls = simulate(watchdog, case, 360)
        if (len(calls) != 4 or not any(s == "failed" for _, s in events)
                or any(s == "recovered:wifi" for _, s in events)):
            failures.append((case, events, calls))
    assert not failures, failures
    print("PASS: failed probes and unconfirmed neighbors retain retry budget")


def check_logging(watchdog):
    """The service's lines must reach a log its SELinux domain may write, and logging must change nothing."""
    rc = (Path(__file__).resolve().parents[1] / "customize.sh").read_text()
    domain = re.search(r"service wifi_dp_watchdog .*?seclabel u:r:(\w+):s0", rc, re.S).group(1)
    with tempfile.TemporaryDirectory() as temp:
        device, logcat = Path(temp) / "kmsg", Path(temp) / "logcat"
        device.write_text("sentinel\n")
        function = re.search(r"^log\(\) \{\n.*?^\}\n", watchdog.read_text(), re.S | re.M).group(0)
        logger = Path(temp) / "log"
        logger.write_text(f'#!/bin/sh\necho "$*" >> "{logcat}"\n')
        logger.chmod(0o700)
        script = function.replace("/dev/kmsg", str(device)) + "log probe\n"
        env = dict(os.environ, PATH=temp + os.pathsep + os.environ["PATH"])
        subprocess.run(["sh", "-c", script], env=env, check=True, timeout=10)
        text = device.read_text()
        if text != "sentinel\n":
            mode = "append" if text.startswith("sentinel\n") else "write"
            policy = Path(__file__).with_name("kmsg_policy.py")
            subprocess.run([sys.executable, str(policy), domain, mode], check=True)
        else:
            assert logcat.read_text() == "-t wifi_dp_watchdog probe\n", "the line reached no log"
    healthy = simulate(watchdog, "hotspot", 200)
    os.environ["LOG_FAILS"] = "1"
    try:
        assert simulate(watchdog, "hotspot", 200) == healthy, "a failing logger changed what the watchdog does"
    finally:
        del os.environ["LOG_FAILS"]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--watchdog", type=Path, default=WATCHDOG)
    parser.add_argument("--reproduce", action="store_true", help="print the slow-association scenario without asserting")
    args = parser.parse_args()
    check_link_status(args.watchdog)
    check_target(args.watchdog)
    _, calls = simulate(args.watchdog, "no_ap", 110)
    assert calls == ["50 wifi disable", "53 wifi enable"], calls
    _, calls = simulate(args.watchdog, "shell_connected", 59)
    assert calls == ["50 wifi disable", "53 wifi enable"], calls
    _, calls = simulate(args.watchdog, "shell_unspec", 59)
    assert calls == ["50 wifi disable", "53 wifi enable"], calls
    for case in ("shell_flip_wifi", "shell_flip_air", "shell_late_ap", "shell_deadline",
                 "shell_sta_flip_air", "shell_sta_flip_wifi", "shell_ap_flip_air", "shell_ap_flip_wifi",
                 "shell_sta_rx", "shell_ap_rx", "shell_sta_lost", "shell_ap_lost"):
        events, calls = simulate(args.watchdog, case, 59)
        assert not calls, (case, events, calls)
    for case in ("shell_down", "shell_up", "shell_unspec_up", "shell_empty", "shell_junk", "shell_duplicate",
                 "shell_blank_connection", "shell_clipped_standard", "shell_short_standard", "shell_missing_standard",
                 "shell_denied", "shell_duplicate_info", "shell_contradiction", "shell_timeout",
                 "shell_error", "shell_stderr", "shell_secondary", "shell_disconnect", "shell_failed"):
        events, calls = simulate(args.watchdog, case, 59)
        assert not calls and not actions(events), (case, events, calls)
    for case in ("ap_down", "ap_no_station", "ap_no_operstate", "ap_dormant", "ap_lower", "ap_unknown_sta",
                 "no_ap_starting", "no_ap_no_parent", "no_ap_no_station", "no_ap_down",
                 "ap_unknown_linked", "ap_unknown_unlinked", "ap_dangling", "ap_bad_node", "ap_no_flags", "ap_malformed", "ap_spaces", "ap_long",
                 "framework_off", "framework_reboot", "framework_unknown",
                 "framework_flip_wifi", "power_flip_wifi",
                 "ap_during_optout", "shutting_down", "power_unknown", "ap_read_slow",
                 "ap_active", "ap_unknown", "ap_starting", "ap_stopping", "ap_unreadable"):
        events, calls = simulate(args.watchdog, case, 110)
        assert not calls, (case, events, calls)
        if case in ("ap_active", "ap_starting", "ap_stopping", "ap_unreadable", "no_ap_starting"):
            assert not actions(events), (case, events)
    for case in ("final_queue_prop_off", "final_queue_prop_error", "final_queue_prop_partial"):
        events, calls = simulate(args.watchdog, case, 59)
        expected = "off" if case == "final_queue_prop_off" else "idle"
        assert not calls and events[-1] == (51, expected), (case, events, calls)
    # A toggle cancels the stale attempt. If Wi-Fi remains requested
    # in airplane mode, only a new observation can authorize a retry.
    for case in ("framework_flip_air", "power_flip_air"):
        events, calls = simulate(args.watchdog, case, 110)
        assert events[-2:] == [(50, "idle"), (70, "unwedge:wifi1")], (case, events)
        assert calls == ["70 wifi disable", "73 wifi enable"], (case, calls)
    _, calls = simulate(args.watchdog, "ap_after_disable", 110)
    assert calls == ["50 wifi disable", "53 wifi enable"], calls
    slow, commands = simulate(args.watchdog, "slow", 500)
    if args.reproduce:
        print("\n".join(commands))
        print(slow)
        return
    one, two = "unwedge:wifi1", "unwedge:wifi2"
    # An unreadable final opt-out must cancel without consuming a retry.
    # After the read recovers, wait for a fresh observation window.
    for case in ("late_error", "late_partial"):
        events, calls = simulate(args.watchdog, case, 110)
        assert calls == ["100 wifi disable", "103 wifi enable"], (case, events, calls)
        assert events == [(0, "idle"), (50, one), (50, "idle"), (100, one)], (case, events)
    events, calls = simulate(args.watchdog, "poll_error", 100)
    assert calls == ["90 wifi disable", "93 wifi enable"], (events, calls)
    for case in ("flat", "explicit_on"):
        events, calls = simulate(args.watchdog, case, 59)
        assert calls == ["50 wifi disable", "53 wifi enable"], (case, events, calls)
    # Healthy traffic takes the fast path after the first ok. Rejected
    # status writes must neither poison that cache nor trigger a restart.
    for case, first_ok in (("status_normal", 40), ("status_fail", 50), ("status_twice", 60)):
        events, calls = simulate(args.watchdog, case, 100)
        assert not calls and events == [(0, "idle"), (first_ok, "ok")], (case, events, calls)
    for case in ("probe_error", "probe_roam", "probe_optout", "probe_suspend", "probe_late_optout", "probe_late_roam"):
        events, calls = simulate(args.watchdog, case, 70)
        assert calls == ["50 wifi disable", "53 wifi enable"], (case, events, calls)
    # A rejected disable gives us no reason to override a subsequent manual off.
    # A failed restore gets at most one retry while settings remain consistent.
    for case in ("reject_disable", "retry_once", "reject_enable", "retry_air",
                 "retry_unknown", "retry_already", "retry_unreadable", "retry_sleep"):
        events, calls = simulate(args.watchdog, case, 59)
        expected = ["50 wifi disable"]
        if case != "reject_disable":
            expected.append("53 wifi enable")
        if case in ("retry_once", "reject_enable"):
            expected.append("54 wifi enable")
        assert calls == expected, (case, events, calls)
        if case in ("reject_disable", "reject_enable"):
            assert events[-1][1] == "failed", (case, events)
    # The final route dump can block while the user changes radio settings
    # or the phone suspends. Never act on that stale decision.
    # Conversely, the route can change while the final settings read blocks.
    for case in ("final_off", "final_air", "final_nap", "final_roam", "final_lost", "final_blocked", "final_settings"):
        events, calls = simulate(args.watchdog, case, 59)
        end = {"final_nap": 3650, "final_blocked": 51, "final_settings": 52}.get(case, 50)
        assert not calls and events[-1] == (end, "idle"), (case, events, calls)
    # The Wi-Fi switch can change inside the last full stall check even
    # when the route dump took just 30 ms. A blocked or stale confirmation
    # must not consume the attempt either.
    for case in ("final_queue_render_air", "final_queue_render_exit",
                 "final_queue_render", "final_queue_render_stderr", "final_queue_render_error", "final_queue_render_slow",
                 "final_queue_race", "final_queue_empty", "final_queue_stderr", "final_queue_bad", "final_queue_bad_air",
                 "final_queue_duplicate", "final_queue_duplicate_air", "final_queue_failure",
                 "final_queue_late_shutdown", "final_queue_late_power",
                 "final_queue_late_shutdown_error", "final_queue_late_power_error",
                 "final_queue_mid_air", "final_queue_mid_error", "final_queue_air", "final_queue_last_air", "final_queue_last_off",
                 "final_queue_last_error", "final_queue_last_wifi_error", "final_queue_last_delay",
                 "final_queue_off", "final_queue_error", "final_queue_roam",
                 "final_queue_partial", "final_queue_extra", "final_queue_delay", "final_queue_rx"):
        events, calls = simulate(args.watchdog, case, 59)
        assert not calls and events[-1] == (51, "idle"), (case, events, calls)
    # Crossing a whole-second boundary need not imply a slow route check.
    for case in ("final_queue_render_quiet", "final_fast", "final_queue_just", "final_queue_last_just", "final_queue_override", "final_queue_stable2"):
        events, calls = simulate(args.watchdog, case, 59)
        assert calls == ["51 wifi disable", "54 wifi enable"], (case, events, calls)
    # A fresh stall still warrants recovery, after the normal grace period.
    events, calls = simulate(args.watchdog, "nap", 3700)
    assert calls == ["3690 wifi disable", "3693 wifi enable"], (events, calls)
    for scenario in ("late_lost", "late_switch", "late_peer"):
        events, calls = simulate(args.watchdog, scenario, 59)
        assert not calls and not actions(events), (scenario, events, calls)
    for case in ("publish_rx", "publish_missing"):
        events, calls = simulate(args.watchdog, case, 59)
        assert not calls and events[-1][1] == "idle", (case, events, calls)
    events, calls = simulate(args.watchdog, "publish_second", 129)
    assert calls == ["50 wifi disable", "53 wifi enable"], (events, calls)
    for case in ("restore_retry", "restore_changed", "restore_error"):
        events, calls = simulate(args.watchdog, case, 64)
        expected = ["50 wifi disable"]
        if case == "restore_retry":
            expected.append("55 wifi enable")
        assert calls == expected, (case, events, calls)
    for case in ("intent_off", "intent_ap", "intent_error"):
        events, calls = simulate(args.watchdog, case, 59)
        assert not calls and events[-1][1] == "idle", (case, events, calls)
    resumed, calls = simulate(args.watchdog, "settings_rx", 59)
    assert not calls and not actions(resumed), (resumed, calls)
    check_gateway_reader(args.watchdog)
    # After restart the new route carries traffic only during grace.
    # Require two fresh attempts for a separate stall on that route.
    # A second brief recovery on yet another gateway cannot keep
    # replenishing attempts indefinitely during the same cooldown.
    for case in ("roam_rx", "roam_twice", "roam_no_rx", "roam_stale", "roam_failed"):
        events, calls = simulate(args.watchdog, case, 265)
        expected = [one, one, two] if case in ("roam_rx", "roam_twice") else [one, two]
        assert actions(events) == expected and len(calls) == 2 * len(expected), (case, events, calls)
        assert events[-1][1] == "failed", (case, events)
    # Opt out during stall confirmation, reevaluation or restart publication.
    # After resuming at 60, allow 30 s of grace and two dead samples (90, 100).
    for scenario in ("confirm_optout", "brief_optout", "late_optout"):
        events, calls = simulate(args.watchdog, scenario, 110)
        expected = [(0, "idle")]
        if scenario == "late_optout":
            expected.append((50, one))
        expected.extend([(50, "off"), (60, "idle"), (100, one)])
        assert events == expected, (scenario, events)
        assert calls == ["100 wifi disable", "103 wifi enable"], (scenario, calls)
    assert actions(slow) == [one, two] and any(s == "failed" for _, s in slow), slow
    assert len(commands) == 4, commands
    extended, _ = simulate(args.watchdog, "slow", 1050)
    # A gateway that two restarts did not bring back gets no new round, even after the pause.
    failed = next(t for t, s in extended if s == "failed")
    assert not [t for t, s in extended if t > failed and s.startswith("unwedge:")], extended
    recovery, _ = simulate(args.watchdog, "recovery", 280)
    assert (69, "recovered:wifi") in recovery, recovery
    assert actions(recovery)[:3] == [one, one, two], recovery
    # Count actual restarts, including a cancellation during status publication.
    second, calls = simulate(args.watchdog, "second_toggle", 275)
    assert (119, "off") in second and (238, "failed") in second, second
    assert calls == ["50 wifi disable", "53 wifi enable",
                     "169 wifi disable", "172 wifi enable"], calls
    quiet, calls = simulate(args.watchdog, "quiet_toggle", 815)
    assert (188, "failed") in quiet and (198, "off") in quiet, quiet
    assert not calls[4:], calls
    for case in ("dual_switch", "dual_error", "dual_empty", "dual_failed"):
        events, calls = simulate(args.watchdog, case, 60)
        expected = [] if case in ("dual_switch", "dual_error") else ["50 wifi disable","53 wifi enable"]
        assert calls == expected, (case, events, calls)
    check_logging(args.watchdog)
    check_credit(args.watchdog)
    gap, calls = simulate(args.watchdog, "probe_gap", 245)
    assert actions(gap) == [one, two] and len(calls) == 4, (gap, calls)
    assert any(s == "failed" for _, s in gap) and not any(s == "recovered:wifi" for _, s in gap), gap
    # Every restart answers one probe round, then the link dies again. The first recovery restores the
    # budget; repeating it within the cooldown must still reach the pause instead of restarting forever.
    flap, calls = simulate(args.watchdog, "credit_flap", 900)
    disables = [int(c.split()[0]) for c in calls if c.endswith("wifi disable")]
    assert (69, "recovered:wifi") in flap and any(s == "failed" for _, s in flap), (flap, calls)
    paused_at = next(t for t, s in flap if s == "failed")
    assert disables[:3] == [50, 119, 188] and not [t for t in disables if paused_at <= t < paused_at + 600], (flap, calls)
    stale, _ = simulate(args.watchdog, "stale", 500)
    assert actions(stale) == [one, two], stale
    absent, _ = simulate(args.watchdog, "absent", 1100)
    assert actions(absent)[:3] == [one, one, two], absent
    secondary, commands = simulate(args.watchdog, "secondary", 200)
    assert not actions(secondary) and not commands, (secondary, commands)
    hotspot, commands = simulate(args.watchdog, "hotspot", 200)
    assert actions(hotspot) == [one, two] and len(commands) == 4, (hotspot, commands)
    print("PASS: late opt-out, fresh grace, second attempt cancellation, cooldown toggle, delayed association, cooldown expiry, verified recovery, stale neighbor and long disconnected interval, secondary route, hotspot counters and combined gateway reader")


if __name__ == "__main__":
    main()
