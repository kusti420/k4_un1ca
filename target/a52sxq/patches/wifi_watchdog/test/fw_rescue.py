"""Exercise the notification-only detector with a fake clock and Android services."""
import hashlib
import os
import re
from pathlib import Path
import subprocess
import sys
import tempfile

RESCUE = Path(__file__).resolve().parents[1] / "wifi_fw_rescue"
STUCK = ("[ 1300.969082] [kworke][0x5e6b06a4c][17:36:00.587689] wlan: [133:E:QDF] cds_trigger_recovery_handler: "
         "critical host timeout trigger fw recovery for reason code 8\n"
         "[ 1300.969118] [kworke][0x5e6b06cf6][17:36:00.587725] wlan: [133:I:QDF] cds_force_assert_target_via_pld: "
         "Target force assert triggered via PLD\n")
TRIGGER = STUCK
STUCK += "[ 1335.549941] wlan: wlan_hdd_state_ctrl_param_write: is_driver_loaded 1 is_driver_recovering 1\n"
READY = "[ {t}.789983] icnss2: WLAN FW is ready: 0x48168f\n"
REINIT = ("[ {t}.175086] [kworke][0x12e6e5125][18:54:06.324975] wlan: [14:I:HDD] hdd_wlan_re_init: "
          "WLAN host driver reinitiation completed!\n")
MOCK = r"""#!/bin/sh
op=${0##*/}
read -r t _ < "$W/uptime"; t=${t%%.*}
case "$op" in
    uname)
        case "$SCENARIO" in
            legacy*) echo 5.4.302-bone-machine-qgki ;;
            *) echo 6.12.81-4k-g8a69376da734 ;;
        esac ;;
    sleep)
        t=$((t + $1))
        if [ "$SCENARIO:$t" = sleep_complete:220 ]; then
            t=3820
            echo "[ 1430.111] WLAN host driver reinitiation completed" >> "$W/dmesg"
        fi
        echo "$t.00 0" > "$W/uptime"
        case "$SCENARIO:$t" in
            trailing:340)
                echo "[ 1429.222] WLAN host driver reinitiation completed" >> "$W/dmesg"
                echo "[ 1430.111] WPSS went down" >> "$W/dmesg" ;;
            legacynear:340|replacement_denied:340)
                echo "[ 1430.111] WLAN host driver reinitiation completed" >> "$W/dmesg" ;;
            legacynear:400)
                echo "[ 1435.222] Target force assert triggered via PLD" >> "$W/dmesg"
                echo "[ 1470.222] is_driver_recovering 1" >> "$W/dmesg" ;;
            foldedopen:340|foldeddenied:340)
                echo "[ 1430.111] WLAN host driver reinitiation completed" >> "$W/dmesg"
                echo "[ 1435.222] trigger fw recovery" >> "$W/dmesg" ;;
            foldedopen:400|foldeddenied:400) echo "[ 1470.222] is_driver_recovering 1" >> "$W/dmesg" ;;
            wrap_linked_old:340|wrap_linked_bad:340) : ;;
            wrap_other*:340) echo "[ 1430.123] trigger fw recovery" > "$W/dmesg" ;;
            wrap*:340|legacy_wrap:340) echo "[ 1420.100] unrelated" > "$W/dmesg" ;;
            wrap*:400|legacy_wrap:400)
                case "$SCENARIO" in
                    wrap_ready) echo "[ 1490.123] WLAN FW is ready" >> "$W/dmesg" ;;
                    wrap_old|wrap_linked_old) echo "[ 1200.123] WLAN host driver reinitiation completed" >> "$W/dmesg" ;;
                    wrap_bad|wrap_linked_bad) echo "[ invalid] WLAN host driver reinitiation completed" >> "$W/dmesg" ;;
                    wrap_other) echo "[ 1490.123] WLAN host driver reinitiation completed" > "$W/dmesg" ;;
                    *) echo "[ 1490.123] WLAN host driver reinitiation completed" >> "$W/dmesg" ;;
                esac
                if [ "$SCENARIO" = wrap_request ]; then echo "[ 1491.000] Host SSR unanswered, requesting WPSS recovery" >> "$W/dmesg"; fi
                if [ "$SCENARIO" = wrap_later ] || [ "$SCENARIO" = wrap_other_later ]; then echo "[ 1491.000] WPSS went down" >> "$W/dmesg"; fi
                if [ "$SCENARIO" != wrap_down ] && [ "$SCENARIO" != wrap_other_down ]; then echo up > "$W/net/operstate"; fi ;;
            successor_orphan:340) echo "[ 1430.123] trigger fw recovery" > "$W/dmesg" ;;
            successor*:340) echo "[ 1430.123] trigger fw recovery" >> "$W/dmesg" ;;
            legacy_successor:340) echo "[ 1430.123] Target force assert triggered via PLD" >> "$W/dmesg" ;;
            successor_ready:400) echo "[ 1490.123] WLAN FW is ready" >> "$W/dmesg" ;;
            successor:400|legacy_successor:400|successor_orphan:400)
                echo "[ 1490.123] WLAN host driver reinitiation completed" >> "$W/dmesg"
                echo up > "$W/net/operstate" ;;
            natural_relaunch:340|delayed_relaunch:340) [ "$PPID" = "$WATCHDOG_PID" ] && kill -KILL "$WATCHDOG_PID"; exit ;;
            natural_ready:400) echo "[ 1490.123] WLAN FW is ready" >> "$W/dmesg" ;;
            natural*:400|delayed_relaunch:640)
                echo "[ 1490.123] WLAN host driver reinitiation completed" >> "$W/dmesg"
                echo up > "$W/net/operstate" ;;
            natural_toggle:340) echo 0x1003 > "$W/swlan0/flags" ;;
            natural_toggle:460) echo 0x1002 > "$W/swlan0/flags" ;;
            slow:220) echo "[ 1350.1] icnss2: WPSS went down, state: 0" >> "$W/dmesg" ;;
            slow:400) echo "[ 1450.1] icnss2: WLAN FW is ready" >> "$W/dmesg" ;;
            brief_drop:340) echo dormant > "$W/net/operstate" ;;
            brief_drop:400) echo up > "$W/net/operstate" ;;
            connected:280|brief_drop:280) echo up > "$W/net/operstate" ;;
            resume_retry_ap:340) echo 0x1003 > "$W/swlan0/flags" ;;
            resume_retry_ap:400) echo 0x1002 > "$W/swlan0/flags" ;;
            resume_retry_link:340) echo up > "$W/net/operstate" ;;
            resume_retry_link:400) echo dormant > "$W/net/operstate" ;;
            resume_*_short:400) echo up > "$W/net/operstate" ;;
            resume_ap_*:280) echo 0x1003 > "$W/swlan0/flags" ;;
            resume_ap_*:340) echo 0x1002 > "$W/swlan0/flags" ;;
            hotspot:280) echo 0x1003 > "$W/swlan0/flags" ;;
        esac
        # Only the script this test started: an orphan's parent is the user's systemd, and SIGTERM there ends the session.
        [ "$t" -lt "$END" ] || { [ "$PPID" = "$WATCHDOG_PID" ] && kill -TERM "$WATCHDOG_PID"; } ;;
    log) echo "$*" >> "$W/events" ;;
    dmesg)
        echo x >> "$W/dmesg_reads"
        if [ "$SCENARIO" = resume_read ] && [ "$t" = 160 ]; then exit 1; fi
        if [ "$SCENARIO" = failed_read ]; then head -3 "$W/dmesg"; exit 1; fi
        # The third read at 280 is the last confirmation after both
        # Settings snapshots. A real dump can overlap an AP or link change.
        if [ "$t" = 280 ]; then
            echo x >> "$W/at280"
            if [ "$SCENARIO" = "interrupt_$(wc -l < "$W/at280")" ]; then
                cat "$W/dmesg"
                exit 1
            fi
            if [ "$(wc -l < "$W/at280")" = 3 ]; then
                case "$SCENARIO" in dump_*) touch "$W/injected" ;; esac
                case "$SCENARIO" in
                    dump_ap) echo 0x1003 > "$W/swlan0/flags" ;;
                    dump_link) echo up > "$W/net/operstate" ;;
                    dump_hostapd|dump_shutdown|dump_optout) touch "$W/change" ;;
                esac
            fi
        fi
        cat "$W/dmesg"
        if [ "$SCENARIO" = wrap_failed ] && [ "$t" -ge 400 ]; then exit 1; fi ;;
    getprop)
        if [ -f "$W/change" ]; then
            case "$SCENARIO:$1" in
                dump_hostapd:init.svc.hostapd) echo running; exit ;;
                dump_shutdown:sys.shutdown.requested) echo 1; exit ;;
                dump_optout:persist.sys.wifi_dp_watchdog) echo 0; exit ;;
            esac
        fi
        if [ "$1" = sys.shutdown.requested ]; then
            case "$SCENARIO" in
                framework_off) echo 0 ;;
                framework_reboot) echo 1userrequested ;;
                framework_unknown) exit 1 ;;
            esac
            exit 0
        fi
        if [ "$1" = sys.powerctl ]; then
            [ "$SCENARIO" != shutdown ] || echo shutdown
            [ "$SCENARIO" != power_denied ] || exit 1
        fi
        if [ "$1" = sys.wifi_fw_recovery.warning ]; then
            [ ! -f "$W/warning" ] || cat "$W/warning"; exit
        fi

        if [ "$1" = init.svc.hostapd ] && [ "$SCENARIO" = ap_start ]; then echo running; exit; fi
        if [ "$1" = persist.sys.wifi_dp_watchdog ] && [ "$SCENARIO" = optout ] && [ "$t" -ge 280 ]; then echo 0; fi
        exit 0 ;;
    settings)
        if [ "$*" = "get global wifi_on" ]; then
            case "$SCENARIO" in
                idle_off) echo 0 ;;
                idle_error) echo 0; exit 1 ;;
                idle_partial) echo denied >&2; echo 0 ;;
                idle_resume) if [ "$t" -lt 340 ]; then echo 0; else echo 1; fi ;;
                natural) if [ "$t" -ge 340 ]; then echo 0; else echo 1; fi ;;
                *) echo 1 ;;
            esac
            exit 0
        fi
        if [ "$*" = "list global" ]; then
            air=0 wifi=1 status=0
            case "$SCENARIO" in
                late_air|late_air_error|race|wifi_off)
                    if [ -f "$W/checked" ]; then
                        case "$SCENARIO" in
                            late_air) air=1 ;;
                            late_air_error) status=1 ;;
                            race|wifi_off) wifi=0 ;;
                        esac
                    fi
                    : > "$W/checked" ;;
                resume_retry_off) if [ "$t" = 340 ]; then wifi=0; fi ;;
                resume_retry_plane) if [ "$t" = 340 ]; then air=1; fi ;;
                resume_off_*) if [ "$t" = 280 ]; then wifi=0; fi ;;
                resume_plane_*) if [ "$t" = 280 ]; then air=1; fi ;;
                airplane) if [ "$t" -ge 280 ]; then air=1; fi ;;
                idle_off) wifi=0 ;;
                idle_resume) if [ "$t" -lt 340 ]; then wifi=0; fi ;;
                off) if [ "$t" -ge 280 ]; then wifi=0; fi ;;
                denied) echo wifi_on=1; exit 1 ;;
                partial_failure) status=1 ;;
                partial_stderr) echo denied >&2 ;;
                final_reinit)
                    if [ -f "$W/checked" ]; then
                        echo "[ 1370.789999] WLAN host driver reinitiation completed!" >> "$W/dmesg"
                    fi
                    : > "$W/checked" ;;
                complete) echo "[ 1360.2] WLAN FW is ready" >> "$W/dmesg" ;;
                duplicate_wifi) echo wifi_on=1 ;;
                duplicate_air) echo airplane_mode_on=0 ;;
                conflict_wifi) echo wifi_on=0 ;;
                conflict_air) echo airplane_mode_on=1 ;;
                override) wifi=2 ;;
                malformed_air) air=00 ;;
            esac
            echo prefix_wifi_on=1
            echo prefix_airplane_mode_on=0
            [ "$SCENARIO" = missing_wifi ] || echo "wifi_on=$wifi"
            [ "$SCENARIO" = missing_air ] || echo "airplane_mode_on=$air"
            exit "$status"
        fi
        # Legacy split reads reproduce the peer's OFF before the final airplane read.
        if [ "$SCENARIO" = wifi_off ] || [ "$SCENARIO" = final_reinit ]; then
            if [ "$3" = wifi_on ]; then
                if [ -f "$W/off" ]; then echo 0; exit 0; fi
                if [ -f "$W/first" ]; then : > "$W/second"; fi
                : > "$W/first"
            elif [ "$3" = airplane_mode_on ] && [ -f "$W/second" ]; then
                if [ "$SCENARIO" = final_reinit ]; then
                    echo "[ 1370.789999] WLAN host driver reinitiation completed!" >> "$W/dmesg"
                else
                    : > "$W/off"
                fi
            fi
        fi
        [ "$1" = get ] || { echo "$op $*" >> "$W/writes"; exit 1; }
        case "$SCENARIO:$3" in
            late_air*:wifi_on)
                if [ -f "$W/checked" ]; then : > "$W/air"; fi
                : > "$W/checked" ;;
            late_air:airplane_mode_on) if [ -f "$W/air" ]; then echo 1; exit; fi ;;
            late_air_error:airplane_mode_on) if [ -f "$W/air" ]; then echo 0; exit 1; fi ;;
            airplane:airplane_mode_on) if [ "$t" -ge 280 ]; then echo 1; exit; fi ;;
            off:wifi_on) if [ "$t" -ge 280 ]; then echo 0; exit; fi ;;
            denied:wifi_on) echo 1; exit 1 ;;
            race:wifi_on)
                if [ -f "$W/checked" ]; then echo 0; exit; fi
                touch "$W/checked" ;;
            complete:wifi_on) echo "[ 1360.2] WLAN FW is ready" >> "$W/dmesg" ;;
        esac
        if [ "$3" = wifi_on ]; then echo 1; else echo 0; fi ;;

    setprop)
        case "$1" in
            sys.wifi_fw_recovery.warning) echo "$2" > "$W/warning" ;;
            sys.wifi_fw_recovery) echo "$2" >> "$W/props" ;;
            *) echo "$op $*" >> "$W/writes"; exit 1 ;;
        esac ;;
    cmd)
        [ "$1 $2" = "notification post" ] || { echo "$op $*" >> "$W/writes"; exit 1; }
        echo "$t $*" >> "$W/actions"
        case "$SCENARIO:$*" in foldeddenied:*"Wi-Fi firmware recovered"*) exit 1 ;; esac
        if [ "$SCENARIO" = replacement_denied ] && [ "$t" -gt 280 ]; then exit 1; fi
        if { [ "${SCENARIO#resume_retry_}" != "$SCENARIO" ] || [ "$SCENARIO" = retry ]; } && [ ! -e "$W/failed" ]; then touch "$W/failed"; exit 1; fi
        [ "$SCENARIO" != natural_denied ] && [ "$SCENARIO" != persistent_denial ] ;;
    *) echo "$op $*" >> "$W/writes"; exit 1 ;;
esac
"""


def replay(scenario, log, up=False, end=760, *, source):
    with tempfile.TemporaryDirectory() as d:
        w = Path(d)
        (w / "bin").mkdir()
        for op in ("uname", "sleep", "dmesg", "getprop", "setprop", "settings", "cmd", "svc", "ip", "tee", "log"):
            p = w / "bin" / op
            p.write_text(MOCK)
            p.chmod(0o755)
        (w / "uptime").write_text("100.00 0\n")
        (w / "dmesg").write_text(log)
        (w / "swlan0").mkdir()
        (w / "swlan0/flags").write_text("0x1002\n")
        if scenario == "ap_bad_flags":
            (w / "swlan0/flags").write_text("0x1003 2\n")
        if scenario in ("ap_absent", "ap_dangling"):
            (w / "swlan0/flags").unlink()
            (w / "swlan0").rmdir()
            if scenario == "ap_dangling":
                (w / "swlan0").symlink_to(w / "unavailable")
        (w / "net").mkdir()
        (w / "net" / "operstate").write_text("up\n" if up else "dormant\n")
        rp = w / "rp" / "remoteproc0"
        rp.mkdir(parents=True)
        (rp / "name").write_text("soc:remoteproc-wpss@8a00000\n")
        (rp / "state").write_text("running\n")
        # A stop followed immediately by a start must also fail the check.
        protected = [rp / "state", rp / "name", w / "net/operstate", w / "swlan0/flags"]
        def snapshot():
            return [(f.read_bytes(), f.stat().st_ctime_ns) if f.exists() else None for f in protected]
        before = snapshot()
        env = dict(os.environ, W=str(w), SCENARIO=scenario, END=str(end), PATH=f"{w}/bin:{os.environ['PATH']}",
                   WIFI_FW_RPROC=str(w / "rp"), WIFI_FW_NET=str(w / "net"), WIFI_FW_UPTIME=str(w / "uptime"),
                   WIFI_FW_TICK="60")
        script = w / "rescue"
        script.write_text("export WATCHDOG_PID=$$\n" + source)
        result = subprocess.run(["sh", str(script)], env=env, timeout=60)
        if scenario in ("natural_relaunch", "delayed_relaunch"):
            assert result.returncode in (-9, 137), result.returncode
            result = subprocess.run(["sh", str(script)], env=env, timeout=60)
        assert result.returncode == -15 and int(float((w / "uptime").read_text().split()[0])) >= end
        read = lambda n: (w / n).read_text().split("\n")[:-1] if (w / n).exists() else []

        if scenario.startswith("dump_"):
            assert (w / "injected").exists(), scenario
        after = snapshot()
        # The clock fixture changes only operstate and hotspot flags in specific cases.
        assert before[:2] == after[:2], (scenario, before, after)
        if not scenario.startswith(("wrap", "legacy_wrap", "resume_")) and scenario not in ("dump_ap", "dump_link", "brief_drop", "connected", "hotspot", "natural_toggle", "natural", "natural_denied",
                            "natural_relaunch", "delayed_relaunch", "successor", "legacy_successor", "successor_orphan"):
            assert before == after, (scenario, before, after)
        assert not read("writes"), (scenario, read("writes"))
        if scenario == "stuck":
            for status in ("started", "failed"):
                assert any(f"wifi_fw_rescue {status} event=1300.969082" in event for event in read("events")), read("events")
        return read("props"), read("actions"), len(read("dmesg_reads"))


def main():
    fails = []

    def expect(name, cond, got):
        print(("ok   " if cond else "FAIL ") + name + ("" if cond else f": {got}"))
        if not cond: fails.append(name)

    if not RESCUE.exists():
        print("FAIL wifi_fw_rescue missing")
        return 1
    source = RESCUE.read_text()
    print("wifi_fw_rescue sha256", hashlib.sha256(source.encode()).hexdigest())

    def run(*args, **kwargs):
        return replay(*args, source=source, **kwargs)

    forbidden = re.findall(r"remoteproc|WIFI_FW_RPROC|wifi_fw_rescue\.pending|wifi_fw_recovery\.last|"
                           r"(?m:^[ \t]*(?:svc|ip|tee)\s)|>\s*[\"']?(?:/sys/|\$)", source)
    expect("no remoteproc access, mutable sysfs targets or restart tickets", not forbidden, forbidden)
    if forbidden:
        return 1

    def warning(actions):
        return len(actions) == 1 and "Wi-Fi needs a restart" in actions[0] and " wifi_fw_rescue " in actions[0]

    props, actions, _ = run("stuck", STUCK, end=1500)
    expect("one warning per unresolved recovery", warning(actions) and props[-1:] == ["failed"]
           and "started" in props[:-1], (props, actions))

    props, actions, _ = run("retry", STUCK, end=820)
    expect("failed post retries after 120 seconds and success stops retries",
           len(actions) == 2 and warning(actions[:1]) and warning(actions[1:])
           and int(actions[1].split()[0]) - int(actions[0].split()[0]) == 120
           and props[-1:] == ["failed"], (props, actions))

    for veto in ("ap", "link", "off", "plane"):
        props, actions, _ = run(f"resume_retry_{veto}", STUCK, end=760)
        expect(f"{veto} interrupts a pending warning retry",
               [a.split()[0] for a in actions] == ["280", "520"], (props, actions))

    # Eleven ticks before the stop at 820 plus one fresh read per actual post.
    props, actions, reads = run("persistent_denial", STUCK, end=820)
    expect("persistent denial stops after one retry", reads == 15 and len(actions) == 2 and warning(actions[:1])
           and warning(actions[1:]) and int(actions[1].split()[0]) - int(actions[0].split()[0]) == 120,
           (props, actions, reads))

    props, actions, _ = run("optout", STUCK)
    expect("opt-out during observation suppresses alerts", not actions and props[-1:] == ["off"], (props, actions))

    for index in (1, 2, 3):
        props, actions, _ = run(f"interrupt_{index}", STUCK, end=640)
        expect(f"failed log read {index} restarts observation",
               "unknown" in props and warning(actions) and actions[0].startswith("460 "),
               (props, actions))

    props, actions, reads = run("failed_read", STUCK)
    expect("incomplete dumps cannot report healthy firmware",
           reads > 1 and not actions and props == ["idle", "unknown"], (props, actions, reads))

    props, actions, reads = run("resume_read", "")
    expect("a successful empty dump clears unknown",
           reads > 1 and not actions and props == ["idle", "unknown", "idle"], (props, actions, reads))

    props, actions, reads = run("fresh_boot", "")
    expect("empty boot log stays quiet", reads and not actions and "failed" not in props, (props, actions))

    props, actions, _ = run("sleep_complete", STUCK, end=3950)
    expect("reinit during suspend cancels warning",
           not actions and "completed" in props and "failed" not in props, (props, actions))

    props, actions, _ = run("ok", STUCK + READY.format(t=1301) + REINIT.format(t=1302))
    expect("a recovery that completed is left alone",
           not actions and not {"stuck", "failed"}.intersection(props), (props, actions))


    for scenario in ("foldedopen", "legacynear"):
        props, actions, _ = run(scenario, STUCK)
        expect(scenario + " ends the old incident before warning on the next",
               len(actions) == 3 and warning(actions[:1]) and warning(actions[-1:])
               and "Wi-Fi firmware recovered" in actions[1] and " wifi_fw_rescue " in actions[1]
               and [p for p in props if p in ("failed", "completed")] == ["failed", "completed", "failed"],
               (props, actions))

    props, actions, _ = run("foldeddenied", STUCK)
    expect("failed replacement cannot starve the next warning",
           len(actions) == 4 and warning(actions[:1]) and warning(actions[-1:])
           and all("Wi-Fi firmware recovered" in a for a in actions[1:3])
           and int(actions[2].split()[0]) - int(actions[1].split()[0]) == 120
           and [p for p in props if p in ("failed", "completed")] == ["failed", "completed", "failed"],
           (props, actions))

    props, actions, _ = run("replacement_denied", STUCK)
    expect("failed recovery post retries only once after 120 seconds",
           len(actions) == 3 and warning(actions[:1])
           and all("No restart needed" in a for a in actions[1:])
           and int(actions[2].split()[0]) - int(actions[1].split()[0]) == 120
           and props[-1:] == ["completed"], (props, actions))

    for scenario in ("trailing", "natural", "natural_toggle", "natural_denied", "natural_relaunch", "delayed_relaunch", "natural_ready",
                     "successor", "legacy_successor", "successor_ready"):
        props, actions, _ = run(scenario, STUCK)
        done = scenario not in ("natural_ready", "successor_ready")
        replace = done and scenario != "natural_denied"
        expect(scenario + " replaces only a posted warning after confirmed reinit",
               warning(actions[:1]) and len(actions) == 1 + int(replace)
               and (not replace or ("No restart needed" in actions[-1] and " wifi_fw_rescue " in actions[-1]))
               and props[-1:] == (["completed"] if done else ["failed"]), (props, actions))

    for case in ("successor_orphan", "wrap_other", "wrap", "legacy_wrap"):
        props, actions, reads = run(case, STUCK, end=1360)
        expect(case + " replaces stale advice with link state only",
               warning(actions[:1]) and len(actions) == 2 and reads == 7
               and "Wi-Fi link active wifi_fw_rescue" in actions[-1] and "recover" not in actions[-1]
               and "completed" not in props and props[-1:] == ["idle"], (props, actions, reads))

    for case in ("wrap_ready", "wrap_old", "wrap_bad", "wrap_other_down", "wrap_other_later",
                 "wrap_later", "wrap_down", "wrap_failed", "wrap_request", "wrap_linked_bad", "wrap_linked_old"):
        props, actions, reads = run(case, STUCK, end=1360)
        expect(case + " requires fresh host reinit and station after log rotation",
               warning(actions[:1]) and len(actions) == 1
               and props[-1:] == ["failed"], (props, actions, reads))

    props, actions, reads = run("ok", STUCK + REINIT.format(t=1302), up=True)
    expect("connected Wi-Fi: kernel log not read", reads == 0 and not actions, (props, actions, reads))


    for scenario, count in (("idle_off", 0), ("idle_error", 11), ("idle_partial", 11)):
        props, actions, reads = run(scenario, "[ 1.000000] normal\n", end=820)
        expect(scenario + " skips log only on confirmed off",
               reads == count and not actions and props == ["idle"], (props, actions, reads))

    props, actions, reads = run("idle_resume", STUCK, end=820)
    expect("radio on starts fresh observation",
           warning(actions) and actions[0].startswith("460 "), (props, actions, reads))

    for scenario, expected_reads in (("connected", 2), ("brief_drop", 3)):
        props, actions, reads = run(scenario, STUCK, end=1360)
        expect(scenario + " stops pending stall checks on association",
               reads == expected_reads and not actions and props[-1:] == ["idle"],
               (props, actions, reads))

    for veto in ("off", "plane", "ap"):
        for duration in ("short", "stuck"):
            case = f"resume_{veto}_{duration}"
            props, actions, _ = run(case, STUCK)
            expect(case + " requires fresh observation after veto",
                   (not actions if duration == "short" else
                    warning(actions) and actions[0].startswith("460 ")), (props, actions))

    props, actions, _ = run("ap_absent", STUCK)
    expect("absent hotspot interface permits warning", warning(actions), (props, actions))

    for scenario in ("dump_ap", "dump_link", "dump_hostapd", "dump_shutdown", "dump_optout", "ap_bad_flags", "ap_dangling", "airplane", "late_air", "late_air_error", "hotspot", "off", "connected", "denied", "race", "complete",
                     "framework_off", "framework_reboot", "framework_unknown", "shutdown", "power_denied",
                     "failed_read", "ap_start", "slow", "unconfirmed", "wifi_off", "partial_failure", "partial_stderr", "final_reinit",
                     "duplicate_wifi", "duplicate_air", "conflict_wifi", "conflict_air",
                     "override", "malformed_air", "missing_wifi", "missing_air"):
        props, actions, reads = run(scenario, TRIGGER if scenario == "unconfirmed" else STUCK)
        expect(scenario + " suppresses warning", reads and not actions and "failed" not in props, (props, actions))

    request = "[ 1305.9] icnss2: Host SSR unanswered, requesting WPSS recovery\n"
    props, actions, _ = run("ignored", STUCK.replace(TRIGGER, TRIGGER + request))
    expect("kernel request without shutdown cannot permanently mask a stall",
           warning(actions) and props[-1:] == ["failed"], (props, actions))

    # A missing delayed recovery observation or recovery already in progress cannot
    # justify a warning even if the driver reported recovery once.
    for delay in (1, 29, 30, 40):
        trace = TRIGGER + f"[ {1301 + delay}.000000] is_driver_recovering 1\n"
        props, actions, _ = run("threshold", trace)
        expect(f"recovering state at {delay}s", (warning(actions) if delay >= 30 else not actions and "failed" not in props),
               (props, actions))

    for timestamp, warn in [("130.122999", False), ("130.123000", True), ("130.123001", True)]:
        trace = "[ 100.123000] trigger fw recovery\n" + f"[ {timestamp}] is_driver_recovering 1\n"
        props, actions, _ = run("threshold", trace, end=520)
        expect(f"microsecond boundary {timestamp}", (warning(actions) if warn else not actions and "failed" not in props),
               (props, actions))

    # Both shipped 5.4 wlan.ko variants lack the newer recovery trigger.
    pld = "[ 1300.969118] cds_force_assert_target_via_pld: Target force assert triggered via PLD\n"
    delayed = "[ 1335.549941] wlan_hdd_state_ctrl_param_write: is_driver_recovering 1\n"
    for name, log, warn in [
        ("legacy_stuck", pld + delayed, True),
        ("legacy_silent", pld, False),
        ("legacy_early", pld + delayed.replace("1335", "1305"), False),
        ("legacy_done", pld + delayed + REINIT.format(t=1340), False),
        ("legacy_hang", pld + "[ 1301.1] Received firmware hang event\n" + delayed, False),
        ("legacy_raced", "[ 1300.1] Received firmware hang event\n" + pld + delayed, False),
        ("modern_missing_trigger", pld + delayed, False),
    ]:
        props, actions, _ = run(name, log, end=520)
        expect(name + " only warns on a delayed unresolved legacy assertion",
               len(actions) == int(warn) and ("failed" in props) == warn and all("Wi-Fi needs a restart" in a for a in actions),
               (props, actions))

    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
