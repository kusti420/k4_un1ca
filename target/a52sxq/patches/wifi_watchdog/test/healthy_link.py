"""Count the real watchdog's Wi-Fi restarts on healthy, silent and dead links.

Unlike retry_budget.py the fake router here reacts to being asked: a ping makes a
router that answers ARP resolve (and rx move) even if it ignores ICMP.
"""
import argparse
import os
from pathlib import Path
import signal
import subprocess
import tempfile

WATCHDOG = Path(__file__).resolve().parents[1] / "wifi_dp_watchdog"
MOCK = r"""#!/bin/sh
op=${0##*/}
read -r t _ < "$W/uptime"; t=${t%.*}
get() { read -r v < "$W/$1"; echo "$v"; }
pass_time() { echo "$((t + $1)) 0" > "$W/uptime"; }
add() { echo $(($(get "$1") + $2)) > "$W/$1"; }
netdev() { echo "wlan0: 0 $(get rx) 0 0 0 0 0 0 0 $(get tx)" > "$W/netdev"; }
# A link that works: the whole time, or again after the event named by the case.
works() {
    case "$SCENARIO" in
        dead_cured) grep -q disable "$W/commands" ;;
        silent_then_back) [ "$t" -ge 1500 ] && [ "$t" -lt 1600 ] ;;
        mesh_roam) [ "$t" -lt 60 ] ;;
        *) return 1 ;;
    esac
}
case "$op" in
    getprop) [ "$SCENARIO:$1" != hotspot:init.svc.hostapd ] || echo running ;;
    log) echo "$*" >> "$W/logged" ;;
    setprop|cmd) ;;
    dumpsys) [ "$SCENARIO" != dead_slow ] || pass_time 6 ;;
    settings)
        wifi=1; [ "$SCENARIO" != user_off ] || wifi=0
        if [ "$1" = list ]; then echo airplane_mode_on=0; echo "wifi_on=$wifi"
        elif [ "$3" = wifi_on ]; then echo "$wifi"; else echo 0; fi ;;
    svc) echo "$t $*" >> "$W/commands" ;;
    sleep)
        step=$1
        [ "$SCENARIO" != doze ] || step=$((step + 600))
        t=$((t + step)); echo "$t 0" > "$W/uptime"
        add tx 3
        if works || [ "$SCENARIO" = captive ]; then add rx 5; fi
        netdev
        if [ "$t" -ge "$STOP" ]; then
            # Only the script this test started: an orphan's parent is the user's systemd, and SIGTERM there ends the session.
            [ "$PPID" = "$WATCHDOG_PID" ] || exit 1
            : > "$W/finished"; kill -TERM "$WATCHDOG_PID"
        fi ;;
    ip)
        if [ "$2 $3" = "route get" ]; then
            # Where a plain ping would go: a VPN takes it away from wlan0.
            case "$SCENARIO" in vpn_*) echo "$4 dev tun0 src 10.0.0.2 uid 0" ;; *) echo "$4 dev wlan0 src 192.0.2.5 uid 0" ;; esac
            exit 0
        fi
        if [ "$2" = route ]; then
            case "$SCENARIO" in
                ipv6_only|dhcp) exit 0 ;;
                vpn|vpn_*) echo 'default dev tun0 table 1040' ;;
                two_routes) echo 'default via 192.0.2.2 dev wlan0 table 1039' ;;
            esac
            echo 'default via 192.0.2.1 dev wlan0 table 1024'
            exit 0
        fi
        [ "$SCENARIO" != two_routes ] || echo '192.0.2.2 dev wlan0 REACHABLE'
        state=$(get neigh)
        if works; then state=REACHABLE; elif [ "$state" = REACHABLE ] &&
            { [ "$SCENARIO" = mesh_roam ] || [ "$SCENARIO" = silent_then_back ]; }; then state=FAILED; fi
        [ "$state" = MISSING ] || echo "192.0.2.1 dev wlan0 $state" ;;
    ping)
        # Kernel 5.4: binding to a device needs a capability that the shell domain does not have.
        case "$BIND:$*" in denied:*"-I wlan0"*) echo "ping: SO_BINDTODEVICE: Operation not permitted" >&2; exit 2 ;; esac
        add tx 1
        answered=1
        [ "$SCENARIO" != dead_slow ] || pass_time 5
        case "$*" in
            # The stuck link: the AP holds back unicast, multicast still arrives. Asking all nodes would move rx.
            *ff02::1) case "$SCENARIO" in dead_multicast) add rx 2; answered=0 ;; esac ;;
            *) case "$SCENARIO" in
                   icmp_deaf|idle_missing|idle_failed|mesh_roam|weak)
                       echo REACHABLE > "$W/neigh"; add rx 1
                       [ "$SCENARIO" = icmp_deaf ] || answered=0 ;;
               esac
               if works; then answered=0; add rx 1; fi ;;
        esac
        netdev
        exit "$answered" ;;
esac
"""

# case: (first neighbour state, seconds to run, restarts wanted)
CASES = {
    "icmp_deaf_stale": ("STALE", 400, 0),
    "icmp_deaf": ("MISSING", 400, 0),
    "sleeping_stale": ("STALE", 400, 0),
    "sleeping_delay": ("DELAY", 400, 0),
    "sleeping_probe": ("PROBE", 400, 0),
    "ipv6_only": ("MISSING", 400, 0),
    "captive": ("REACHABLE", 400, 0),
    "vpn": ("STALE", 400, 0),
    "mesh_roam": ("MISSING", 400, 0),
    "two_routes": ("FAILED", 400, 0),
    "idle_missing": ("MISSING", 60, 0),
    "idle_failed": ("FAILED", 400, 0),
    "weak": ("FAILED", 400, 0),
    "hotspot": ("FAILED", 400, 0),
    "dhcp": ("MISSING", 400, 0),
    "user_off": ("FAILED", 400, 0),
    "doze": ("FAILED", 6000, 0),
    "dead": ("FAILED", 500, 2),
    "dead_slow": ("FAILED", 200, 2),
    # Only multicast gets through: must be restarted like any dead link.
    "dead_multicast": ("FAILED", 2000, 2),
    "dead_cured": ("FAILED", 500, 1),
    "silent_forever": ("FAILED", 4000, 2),
    "silent_then_back": ("FAILED", 2500, 4),
}


# With the bind denied and the route elsewhere nobody can be asked: the old decision, and a log line that says so.
UNASKED = {"vpn_dead": ("FAILED", 500, 2)}
CASES.update(UNASKED)


def restarts(watchdog, case, bind="allowed"):
    state, stop, _ = CASES[case]
    with tempfile.TemporaryDirectory() as temp:
        root = Path(temp)
        for name, value in (("uptime", "0 0"), ("rx", "100"), ("tx", "100"), ("neigh", state)):
            (root / name).write_text(value + "\n")
        (root / "commands").write_text("")
        (root / "tool").write_text(MOCK)
        (root / "tool").chmod(0o700)
        for name in ("ip", "getprop", "cmd", "dumpsys", "svc", "ping", "settings", "setprop", "sleep", "log"):
            (root / name).symlink_to(root / "tool")
        for dev, key, value in (("wlan0", "operstate", "up"), ("swlan0", "flags", "0x1002")):
            (root / "net" / dev).mkdir(parents=True)
            (root / "net" / dev / key).write_text(("0x1003" if case == "hotspot" and dev == "swlan0" else value) + "\n")
        source = watchdog.read_text()
        for real, fake in (("/proc/uptime", "uptime"), ("/proc/net/dev", "netdev"), ("/sys/class/net", "net")):
            assert real in source, real
            source = source.replace(real, str(root / fake))
        (root / "watchdog").write_text("export WATCHDOG_PID=$$\n" + source)
        env = dict(os.environ, W=temp, SCENARIO=case, BIND=bind, STOP=str(stop), PATH=temp + os.pathsep + os.environ["PATH"])
        proc = subprocess.run(["sh", str(root / "watchdog")], env=env, timeout=240, capture_output=True, text=True)
        assert proc.returncode == -signal.SIGTERM and (root / "finished").exists(), (case, proc.returncode, proc.stderr)
        logged = (root / "logged").read_text() if (root / "logged").exists() else ""
        assert ("could not be asked" in logged) == (bind == "denied" and case in UNASKED), (case, bind, logged)
        return sum(line.endswith("wifi disable") for line in (root / "commands").read_text().splitlines())


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--watchdog", type=Path, default=WATCHDOG)
    parser.add_argument("cases", nargs="*")
    args = parser.parse_args()
    wrong = []
    for bind in ("allowed", "denied"):
        for case in args.cases or CASES:
            got, want = restarts(args.watchdog, case, bind), CASES[case][2]
            print(f"{case}, bind {bind}: {got} restarts, want {want}")
            if got != want:
                wrong.append((case, bind))
    assert not wrong, f"wrong restart count: {wrong}"
    print("PASS: only a link that answers nothing is restarted, and at most twice until it answers again")


if __name__ == "__main__":
    main()
