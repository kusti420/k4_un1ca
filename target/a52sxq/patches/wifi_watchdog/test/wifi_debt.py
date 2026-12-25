"""Whoever switches Wi-Fi off switches it on again: failed commands, a killed script and airplane mode in between do
not cancel that, but a user who used the switch meanwhile does. The real watchdog runs with a simulated clock."""
import argparse
import os
from pathlib import Path
import subprocess
import tempfile
import time

WATCHDOG = Path(__file__).resolve().parents[1] / "wifi_dp_watchdog"
DEBT = "persist.sys.wifi_dp_watchdog.restore"
# The gateway never answers. Each case changes what happens after the script's first "svc wifi disable" at second OFF.
MOCK = r"""#!/bin/sh
op=${0##*/}
read -r t _ < "$W/uptime"; t=${t%.*}
get() { read -r v < "$W/$1"; echo "$v"; }
switch() { [ "$(get wifi)" = "$1" ] || { echo "$1" > "$W/wifi"; echo $(($(get row) + 3)) > "$W/row"; }; }
off=$(get off); since=$((t - off))
down() { [ "$off" != 0 ] && [ "$since" -lt 60 ]; }
fail() { echo "cmd: Failure calling service: Broken pipe" >&2; exit 1; }
# Signals are sent by the test, never from here: see fw_rescue.py.
stop() { echo "$1" > "$W/ask~"; mv "$W/ask~" "$W/ask"; while [ -e "$W/ask" ]; do command -p sleep 0.01; done; exit 1; }
case "$op" in
    getprop) [ ! -f "$W/prop.$1" ] || cat "$W/prop.$1"; [ "$1:$SCENARIO" != persist.sys.wifi_dp_watchdog:optout ] || [ "$off" = 0 ] || echo 0 ;;
    setprop) [ "$SCENARIO:$1" != unsaved:"$DEBT" ] || exit 1; echo "$2" > "$W/prop.$1" ;;
    log) shift 2; echo "$t $*" >> "$W/logged" ;;
    content)
        case "$SCENARIO" in no_row|killed_no_row) fail ;; esac
        [ "$SCENARIO" != killed_early ] || [ -e "$W/killed" ] || { : > "$W/killed"; stop kill; }
        echo "Row: 0 _id=$(get row), value=$(get wifi)" ;;
    settings)
        ! { [ "$SCENARIO" = services ] && down && [ "$since" -ge 1 ]; } || fail
        plane=0; [ "$SCENARIO" != airplane ] || ! down || [ "$since" -lt 2 ] || plane=1
        if [ "$1" = list ]; then echo "airplane_mode_on=$plane"; echo "wifi_on=$(get wifi)"
        elif [ "$3" = wifi_on ]; then get wifi; else echo "$plane"; fi ;;
    svc)
        if [ "$2" = disable ]; then [ "$off" != 0 ] || echo "$t" > "$W/off"; switch 0; echo "$t disable" >> "$W/commands"; exit 0; fi
        case "$SCENARIO" in enable|services|unsaved|user|no_row|optout) ! down || fail ;; esac
        switch 1; echo "$t enable" >> "$W/commands" ;;
    ping) [ "$2" != lo ] || exit 0; exit 1 ;;
    sleep)
        t=$((t + $1)); echo "$t 0" > "$W/uptime"; echo $(($(get tx) + 3)) > "$W/tx"
        echo "wlan0: 0 100 0 0 0 0 0 0 0 $(get tx)" > "$W/netdev"
        case "$SCENARIO:$1" in killed:3|killed_no_row:3) [ -e "$W/killed" ] || { : > "$W/killed"; stop kill; } ;; esac
        # The user finds Wi-Fi off, switches it on and, a moment later, off again. The script sees neither.
        if [ "$SCENARIO" = user ] && down && [ "$since" -ge 5 ] && [ ! -e "$W/used" ]; then : > "$W/used"; switch 1; switch 0; fi
        [ "$t" -lt "$STOP" ] || stop end ;;
    ip)
        [ "$2 $3" != "route get" ] || { echo "$4 dev wlan0 src 192.0.2.5 uid 0"; exit 0; }
        [ "$(get wifi)" = 1 ] || exit 0
        if [ "$2" = route ]; then echo 'default via 192.0.2.1 dev wlan0 table 1024'; else echo '192.0.2.1 dev wlan0 FAILED'; fi ;;
esac
exit 0
"""
# case: is Wi-Fi on at the end, and was it switched on again within this many seconds after it could be?
CAUSE_SH = Path(__file__).resolve().parents[2] / "cause_line/k4cause.sh"
CAUSE = ("K4CAUSE action=wifi_recovery step=wifi_switch/on expected=Wi-Fi_on_again_after_our_restart got=still_off "
         "waiting_on=none since=unknown last_good=unknown src=wifi_watchdog")
CASES = {"plain": 1, "enable": 1, "services": 1, "unsaved": 1, "airplane": 1, "optout": 1, "killed": 1, "killed_early": 1,
         "user": 0,
         # The row cannot be read, so nobody can prove who switched it off: one immediate retry, then hands off.
         "no_row": 0, "killed_no_row": 0}


def run(watchdog, case, stop=220):
    with tempfile.TemporaryDirectory() as temp:
        root = Path(temp)
        for name, value in (("uptime", "0 0"), ("tx", "100"), ("wifi", "1"), ("row", "500"), ("off", "0")):
            (root / name).write_text(value + "\n")
        (root / "commands").write_text("")
        (root / "tool").write_text(MOCK)
        (root / "tool").chmod(0o700)
        for name in ("ip", "getprop", "cmd", "content", "dumpsys", "svc", "ping", "settings", "setprop", "sleep", "log"):
            (root / name).symlink_to(root / "tool")
        for dev, key, value in (("wlan0", "operstate", "up"), ("swlan0", "flags", "0x1002")):
            (root / "net" / dev).mkdir(parents=True)
            (root / "net" / dev / key).write_text(value + "\n")
        source = watchdog.read_text()
        for real, fake in (("/proc/uptime", "uptime"), ("/proc/net/dev", "netdev"), ("/sys/class/net", "net")):
            assert real in source, real
            source = source.replace(real, str(root / fake))
        (root / "watchdog").write_text(source)
        env = dict(os.environ, W=temp, SCENARIO=case, STOP=str(stop), DEBT=DEBT, WIFI_CAUSE_SH=str(CAUSE_SH), K4CAUSE_OUT=temp + "/causes", PATH=temp + os.pathsep + os.environ["PATH"])
        ask = root / "ask"
        for _ in range(3):  # init starts a killed service again
            proc = subprocess.Popen(["sh", str(root / "watchdog")], env=env)
            limit = time.monotonic() + 120
            while proc.poll() is None and not ask.exists() and time.monotonic() < limit:
                time.sleep(0.005)
            wish = ask.read_text().strip() if ask.exists() else "timeout"
            proc.kill()
            proc.wait()
            ask.unlink(missing_ok=True)
            assert wish in ("kill", "end"), (case, wish, proc.returncode)
            if wish == "end":
                break
        debt = root / f"prop.{DEBT}"
        logged = (root / "logged").read_text()
        return int((root / "wifi").read_text()), (root / "commands").read_text().split("\n")[:-1], debt.read_text().strip() if debt.exists() else "", logged, (root / "causes").read_text().splitlines() if (root / "causes").exists() else []


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--watchdog", type=Path, default=WATCHDOG)
    args = parser.parse_args()
    wrong = []
    for case, want in CASES.items():
        wifi, commands, debt, logged, causes = run(args.watchdog, case)
        ok = wifi == want and not debt and any(c.endswith("disable") for c in commands)
        # One line per run of the script while the switch refuses, none when Wi-Fi came back at once
        if case in ("enable", "plain") and causes != ([CAUSE] if case == "enable" else []):
            ok = False
            print(case, "cause lines:", causes)
        print(f"{'ok  ' if ok else 'WRONG'} {case}: Wi-Fi {wifi}, want {want}; {', '.join(commands)}; owed '{debt}'")
        if not ok:
            wrong.append(case)
    assert not wrong, wrong
    print("PASS: Wi-Fi comes back after our own switch-off, and stays off when the user used the switch")


if __name__ == "__main__":
    main()
