#!/usr/bin/env python3
"""wifi_fw_rescue with the driver's own recovery state (/sys/wifi/recovery).

Runs the real script with a fast clock (20 s per second). The event file is a
normal file; inotify events come from a stand-in, or with --phone WORK_DIR from
the ROM's own sh and toybox inotifyd under qemu-aarch64.
"""
import os
import signal
import subprocess
import sys
import tempfile
import threading
import time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

RESCUE = Path(__file__).resolve().parents[1] / "wifi_fw_rescue"
if "--script" in sys.argv:
    RESCUE = Path(sys.argv[sys.argv.index("--script") + 1])
PHONE = sys.argv[sys.argv.index("--phone") + 1] if "--phone" in sys.argv else None
MOCK = r"""#!/bin/sh
op=${0##*/}
case "$op" in
    uname) echo 6.12.123-4k ;;
    dmesg) echo x >> "$W/dmesg_reads" ;;
    log) echo "$*" >> "$W/log" ;;
    getprop)
        case "$1" in
            persist.sys.wifi_dp_watchdog) echo x >> "$W/passes"; cat "$W/switch" ;;
            sys.wifi_fw_recovery.warning) cat "$W/warning" 2>/dev/null ;;
        esac
        exit 0 ;;
    setprop)
        case "$1" in
            sys.wifi_fw_recovery) echo "$2" >> "$W/props" ;;
            sys.wifi_fw_recovery.warning) echo "$2" > "$W/warning" ;;
        esac ;;
    settings) [ "$1" = list ] && { echo wifi_on=1; echo "airplane_mode_on=$(cat "$W/plane")"; } || echo 1 ;;
    cmd) echo "$*" >> "$W/posts" ;;
esac
"""


class Phone:
    def __init__(self, event="0 ready 0", switch="", plane="0"):
        self.dir = tempfile.TemporaryDirectory()
        w = self.w = Path(self.dir.name)
        (w / "bin").mkdir()
        (w / "net").mkdir()
        (w / "net/operstate").write_text("dormant\n")
        (w / "switch").write_text(switch + "\n")
        (w / "plane").write_text(plane + "\n")
        for op in ("uname", "dmesg", "log", "getprop", "setprop", "settings", "cmd"):
            (w / "bin" / op).write_text(MOCK)
        fake = '#!/bin/sh\n[ ! -e "$W/no_inotify" ] || exit 1\nexec tail -n 0 -s 0.05 -f "$W/pipe"\n'
        shell = ["sh"]
        if PHONE:
            lib = f"{PHONE}/system/system/lib64"
            run = ["qemu-aarch64", "-E", f"LD_LIBRARY_PATH={lib}/bootstrap:{lib}",
                   f"{PHONE}/system/system/bin/bootstrap/linker64"]
            shell = run + [f"{PHONE}/system/system/bin/sh"]
            fake = ('#!/bin/sh\n[ ! -e "$W/no_inotify" ] || exit 1\nexec ' + " ".join(run) +
                    f' {PHONE}/system/system/bin/toybox inotifyd "$@"\n')
        (w / "bin/inotifyd").write_text(fake)
        for p in (w / "bin").iterdir():
            p.chmod(0o755)
        (w / "pipe").write_text("")
        self.start = time.monotonic()
        self.tick()
        self.alive = True
        if event is not None:
            (w / "recovery").write_text(event + "\n")
        self.shell = shell

    def now(self):
        return 1000 + int((time.monotonic() - self.start) * 20)

    def tick(self):
        tmp = self.w / "uptime.new"
        tmp.write_text(f"{self.now()}.00 0\n")
        tmp.rename(self.w / "uptime")

    def clock(self):
        while self.alive:
            self.tick()
            time.sleep(0.02)

    def __enter__(self):
        env = dict(os.environ, W=str(self.w), PATH=f"{self.w}/bin:{os.environ['PATH']}", WIFI_FW_TICK="1",
                   WIFI_FW_NET=str(self.w / "net"), WIFI_FW_UPTIME=str(self.w / "uptime"),
                   WIFI_FW_EVENT=str(self.w / "recovery"))
        threading.Thread(target=self.clock, daemon=True).start()
        self.p = subprocess.Popen([*self.shell, str(RESCUE)], env=env, stdin=subprocess.DEVNULL,
                                  stderr=subprocess.DEVNULL, start_new_session=True)
        time.sleep(3 if PHONE else 2)
        return self

    def __exit__(self, *_):
        # Its own session, started above: nothing else is in this group.
        os.killpg(self.p.pid, signal.SIGKILL)
        self.p.wait()
        self.alive = False
        time.sleep(0.1)
        self.dir.cleanup()

    def driver(self, number, state):
        (self.w / "recovery").write_text(f"{number} {state} {self.now()}\n")
        with open(self.w / "pipe", "a") as f:
            f.write("c recovery\n")

    def read(self, name):
        p = self.w / name
        return p.read_text().split("\n")[:-1] if p.exists() else []

    def until(self, name, count, limit=20):
        end = time.monotonic() + limit
        while len(self.read(name)) < count and time.monotonic() < end:
            time.sleep(0.05)
        return self.read(name)


def healthy():
    with Phone() as f:
        before = len(f.read("passes"))
        time.sleep(4)
        return len(f.read("passes")) == before > 0 and not f.read("dmesg_reads"), \
            (before, len(f.read("passes")), len(f.read("dmesg_reads")))


def stuck():
    with Phone() as f:
        f.driver(1, "requested")
        posts = f.until("posts", 1)
        first = len(posts) == 1 and "Wi-Fi needs a restart" in posts[0] and f.read("props")[-1] == "failed"
        time.sleep(3)
        first = first and len(f.read("posts")) == 1
        f.driver(1, "restarting")
        time.sleep(1)
        held = len(f.read("posts")) == 1
        f.driver(1, "ready")
        posts = f.until("posts", 2, 5)
        return (first and held and "recovered" in posts[-1] and f.read("props")[-1] == "completed"
                and not f.read("dmesg_reads")), (posts, f.read("props"))


def successor():
    with Phone() as f:
        f.driver(1, "requested")
        f.until("posts", 1)
        f.driver(2, "requested")
        posts = f.until("posts", 3)
        return len(posts) == 3 and "previous Wi-Fi recovery completed" in posts[1] and "needs a restart" in posts[2], posts


def recovers():
    with Phone() as f:
        f.driver(1, "requested")
        time.sleep(0.5)
        f.driver(1, "restarting")
        time.sleep(7)
        f.driver(1, "ready")
        time.sleep(1)
        before = len(f.read("passes"))
        time.sleep(3)
        return not f.read("posts") and len(f.read("passes")) == before and "failed" not in f.read("props"), \
            (f.read("posts"), f.read("props"), before, len(f.read("passes")))


def quiet(**start):
    def case():
        with Phone(**start) as f:
            f.driver(1, "requested")
            time.sleep(10)
            return not f.read("posts") and "failed" not in f.read("props"), (f.read("posts"), f.read("props"))
    return case


def plane_ends():
    with Phone(plane="1") as f:
        f.driver(1, "requested")
        time.sleep(6)
        silent = not f.read("posts")
        (f.w / "plane").write_text("0\n")
        return silent and len(f.until("posts", 1)) == 1, f.read("posts")


def relaunch():
    """init starts the script again during an incident: seen without a new event."""
    with Phone(event="3 requested 1000") as f:
        return len(f.until("posts", 1)) == 1, f.read("posts")


def no_inotify():
    f = Phone()
    (f.w / "no_inotify").touch()
    with f:
        before = len(f.read("passes"))
        time.sleep(4)
        passes = len(f.read("passes")) - before
        f.driver(1, "requested")
        return passes <= 6 and len(f.until("posts", 1)) == 1, (passes, f.read("posts"))


def bad_state():
    with Phone(event="1 burning 1000") as f:
        time.sleep(3)
        return not f.read("posts") and f.read("props")[-1] == "unknown", f.read("props")


def old_kernel():
    with Phone(event=None) as f:
        time.sleep(3)
        return len(f.read("dmesg_reads")) >= 2, f.read("dmesg_reads")


CASES = [("healthy firmware: asleep until the driver speaks, kernel log not read", healthy),
         ("unanswered request: one warning, replaced after reinit", stuck),
         ("next incident: old warning ends, new one is posted", successor),
         ("restart that takes long and completes: no warning", recovers),
         ("airplane mode: no warning", quiet(plane="1")),
         ("airplane mode ends: fresh observation, then a warning", plane_ends),
         ("switch off: no warning", quiet(switch="0")),
         ("started during an incident: warns", relaunch),
         ("no inotifyd: one look per tick, still warns", no_inotify),
         ("unknown state from the driver: unknown, no warning", bad_state),
         ("kernel without the state: kernel log as before", old_kernel)]


def main():
    bad = 0
    with ThreadPoolExecutor(4) as pool:
        for (name, _), (ok, got) in zip(CASES, pool.map(lambda c: c[1](), CASES)):
            print(("ok   " if ok else "FAIL ") + name + ("" if ok else f": {got}"))
            bad += not ok
    return bool(bad)


if __name__ == "__main__":
    sys.exit(main())
