#!/bin/bash
set -eu
expect() {
    local rc=0
    printf '%b' "$2" > "$dir/input"
    java -cp "$dir" com.android.systemui.k4.Replay "$dir/input" > "$dir/hits" 2> "$dir/errors" || rc=$?
    [[ $rc == "$1" ]]
    if [[ $rc == 1 ]]; then grep -Fq "$3" "$dir/hits"; else test ! -s "$dir/hits"; fi
}
dir=$1
expect 2 '0\tcall_window\ton\tunknown\n1\tcall_window\toff\tunknown\n'
expect 2 '0\tcall_window\tunknown\tunknown\n'
expect 2 '0\tcall_window\tactive\tunknown\n'
expect 2 '0\toff_call_window\t1\tunknown\n'
expect 2 '0\tcall_window\ton\tsystem\n'
expect 2 '0\tcamera\tactive\tunknown\n1\tcamera\tobserved_end\tunknown\n'
expect 2 '0\tcamera_other\tactive\tunknown\n1\tcamera_other\tobserved_end\tunknown\n'
expect 1 '0\twifi\ton\tunknown\n1\tcamera\tactive\tunknown\n2\twifi\toff\tunknown\n3\tcamera\tobserved_end\tunknown\n30004\ttick\tok\tunknown\n' camera_restore
expect 2 '0\twifi\ton\tunknown\n1\tcamera\tactive\tunknown\n2\twifi\toff\tunknown\n3\tcamera\tunknown\tunknown\n4\tcamera\tactive\tunknown\n5\tcamera\tobserved_end\tunknown\n30006\ttick\tok\tunknown\n'
expect 0 '0\tcall_phase\tringing\tunknown\n1\tcall_phase\toffhook\tunknown\n2\taudio_mode\tcall\tunknown\n3\tmic_mute\ton\tunknown\n4\tmic_mute\toff\tunknown\n5\tcomm_route\twired\tunknown\n6\tcall_phase\tidle\tunknown\n'
expect 2 '0\tcall_phase\toffhook\tunknown\n'
expect 2 '0\taudio_gap\tdropped\tunknown\n1\tcomm_route\tspeaker\tunknown\n'
expect 2 '0\tmic_mute\toff\tuser\n'
expect 2 '0\tcomm_route\t123\tunknown\n'
expect 2 '0\toff_call_phase\t1\tunknown\n'
expect 0 '0\towner_foreground\ton\tunknown\n1\tuser_switch\tchanged\tunknown\n1\towner_foreground\toff\tunknown\n2\tcamera_other\tactive\tunknown\n3\tcamera_other\tidle\tunknown\n'
expect 2 '0\towner_foreground\tunknown\tunknown\n'
expect 2 '0\tuser_switch\t1\tunknown\n'
expect 2 '0\tcamera_other\tactive\tunknown\n'
expect 2 '0\toff_camera_other\t123\tunknown\n'
expect 0 '0\twifi\ton\tunknown\n1\twifi_network\tconnected\tunknown\n'
expect 1 '0\twifi\ton\tunknown\n1\twifi_network\tdisconnected\tunknown\n30001\ttick\tok\tunknown\n' wifi_loss
expect 2 '0\twifi\ton\tunknown\n1\twifi_network\tdisconnected\tunknown\n'
# Wi-Fi firmware recovery that never completed (daily 9.3.230, 12-19): red; a completed one: green.
expect 1 '0\tscreen\ton\tunknown\n1\twifi_fw\trecovering\tunknown\n90001\twifi_fw\tstuck\tunknown\n' wifi_fw_stuck
expect 0 '0\tscreen\ton\tunknown\n1\twifi_fw\trecovering\tunknown\n1200\twifi_fw\tok\tunknown\n'
expect 2 '0\twifi_fw\tbroken\tunknown\n'
expect 2 '0\twifi\tregistered\tunknown\n'
expect 2 '0\twifi_loss\tbad\tunknown\n'
expect 2 '1\tsim\tpresent\tunknown\n0\tsim\tabsent\tunknown\n'
expect 2 ''
expect 2 '0\tabyss\tactive\tunknown\n'
snapshot='0\tbaseline\tbegin\tunknown\n0\twifi\ton\tunknown\n0\treboot\tbegin\tunknown\n0\twifi\tunknown\tunknown\n0\treboot\tend\tunknown\n0\tbaseline\tend\tunknown\n'
expect 2 "$snapshot"
expect 0 "${snapshot}1\twifi\ton\tunknown\n"
expect 1 "${snapshot}1\twifi\toff\tunknown\n30002\ttick\tok\tunknown\n" reboot_restore
expect 1 '0\tcrash\tfatal\tunknown\nmalformed\n' crash
test -s "$dir/errors"
expect 0 '0\tcall_window\ton\tunknown\n1\twifi\ton\tunknown\n2\tcall\tidle\tunknown\n'
expect 1 '0\tcall_window\ton\tunknown\n1\twifi\toff\tunknown\n2\tcall\tidle\tunknown\n30002\ttick\tok\tunknown\n' call_restore
expect 0 '0\tcall_window\ton\tunknown\n1\twifi\toff\tsettings\n2\tcall\tidle\tunknown\n30002\ttick\tok\tunknown\n'
echo 'K4 replay: genuine transitions, forged verdict, truncation and preserved incident passed'
