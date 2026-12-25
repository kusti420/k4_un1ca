#!/usr/bin/env bash
# The ROM zip's AROMA front end (aroma/update-binary) on the host: a stand-in recovery root, the real
# twrp/keep-kernel.sh (menu-plan, then preflight's menu_choose reading the page's answer), a fake AROMA binary and a
# fake real updater (update-binary-k4) inside a real zip. Checks the plan the page gets (options, preselection,
# hidden entries), argument and exit-code pass-through, the choice handoff, and that every AROMA failure only skips
# the page.
#   target/a52sxq/patches/kernel_selector/test/aroma-wrapper.sh
set -u
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
export K4_AROMA_TESTMODE=1 K4_AROMA_TEST_ROOT=$r K4_KEEP_TESTMODE=1 K4_KEEP_TEST_ROOT=$r K4_AROMA_TIMEOUT=5
PASS=0
FAIL=0
eq() { if [ "$2" = "$3" ]; then PASS=$((PASS + 1)); else FAIL=$((FAIL + 1)); echo "FAIL: $1: expected <$3>, got <$2>"; fi; }
A=META-INF/com/google/android
z=$r/zipsrc
mkdir -p "$z/$A/k4" "$z/kernels" "$r/bin"
cp "$k/twrp/keep-kernel.sh" "$z/kernels/keep-kernel.sh"
printf 'boot=/boot\nvendor_boot=/vendor_boot\nversion=9.3.999-test\n' > "$z/kernels/aroma.prop"
# fake AROMA: records its arguments and the page plan; $FAKE_AROMA = pick:<n> (the n-th shown entry, as aroma-config
# writes it) | 77 (no display) | crash (exit 139 after writing a bogus answer) | hang (until the timeout) | quit (the script
# began, no answer, exit 0: what the real binary does on Quit) | nothing (no script ran, exit 0) | noanswer (the script
# reached its end without an answer)
cat > "$z/$A/k4/aroma_installer-arm64" << 'SH'
#!/bin/sh
R=$K4_AROMA_TEST_ROOT
printf '%s\n' "$@" > "$R/aroma.args"
cp "$R/tmp/k4-aroma-menu.prop" "$R/aroma.menu" 2>/dev/null
case $FAKE_AROMA in
pick:*) echo started > "$R/tmp/k4-aroma-state"; echo done > "$R/tmp/k4-aroma-state"; sed -n "s/^id\.${FAKE_AROMA#pick:}=//p" "$R/tmp/k4-aroma-menu.prop" > "$R/tmp/k4-kernel-choice"; exit 0;;
77) exit 77;;
crash) echo bogus > "$R/tmp/k4-kernel-choice"; exit 139;;
hang) exec sleep 60;;
stop-*) exec python3 -I "$R/mute.py";;
quit) echo started > "$R/tmp/k4-aroma-state"; exit 0;;
nothing) exit 0;;
noanswer) echo done > "$R/tmp/k4-aroma-state"; exit 0;;
esac
SH
# fake real updater: records its arguments and the choice it sees, then runs preflight (whose menu takes the choice)
cat > "$z/$A/update-binary-k4" << 'SH'
#!/bin/sh
R=$K4_AROMA_TEST_ROOT
printf '%s\n' "$@" > "$R/updater.args"
cat "$R/tmp/k4-kernel-choice" > "$R/updater.choice" 2>/dev/null || : > "$R/updater.choice"
# No display also simulates no input device: getevent fails immediately. Give that positive
# control a wide deadline so a clock tick between read_key's date calls cannot skip the probe.
wait_seconds=1
[ "$FAKE_AROMA" = 77 ] && wait_seconds=60
K4_KEEP_TEST_MENU_WAIT=$wait_seconds sh "$R/zipsrc/kernels/keep-kernel.sh" preflight "$R/manifest" /boot /vendor_boot > "$R/preflight.out" 2>&1
cat "$R/tmp/k4-kernel-chosen" > "$R/chosen" 2>/dev/null || : > "$R/chosen"
exit "${FAKE_UPDATER_RC:-0}"
SH
chmod 755 "$z/$A/k4/aroma_installer-arm64" "$z/$A/update-binary-k4"
# Observe the wait commands themselves. Host scheduling and ZIP I/O are unrelated to a recovery input wait.
export K4_REAL_TIMEOUT K4_REAL_SLEEP
K4_REAL_TIMEOUT=$(type -P timeout) || exit 1
K4_REAL_SLEEP=$(type -P sleep) || exit 1
cat > "$r/bin/getevent" << 'SH'
#!/bin/sh
cmd=${0##*/}
echo "$cmd" >> "$K4_AROMA_TEST_ROOT/waits"
case $cmd in
getevent)
	[ "$FAKE_AROMA" = 77 ] && exit 1
	exec "$K4_REAL_SLEEP" 30;; # no key pressed; the key menu times out after 1 s
timeout) exec "$K4_REAL_TIMEOUT" "$@";;
sleep) exec "$K4_REAL_SLEEP" "$@";;
esac
SH
chmod +x "$r/bin/getevent" || exit 1
ln -s getevent "$r/bin/timeout" || exit 1
ln -s getevent "$r/bin/sleep" || exit 1
export PATH="$r/bin:$PATH"
state=$r/data/ota_package/kernel-switch.state
# setup <installed release> <data: open|fresh> [state] [rootfree: 1 = this build ships 5.4-rootfree]
setup() {
	rm -rf "$r/tmp" "$r/data" "$r/dev" "$r/cache" "$r/boot" "$r/vendor_boot" "$r"/*.args "$r/aroma.menu" "$r/rom.zip"
	mkdir -p "$r/tmp" "$r/dev/block/by-name" "$r/cache/recovery"
	printf '\001' > "$r/dev/block/by-name/param"
	echo "Linux version $1 (builder)" > "$r/boot"
	echo vb > "$r/vendor_boot"
	case $2 in
	open) mkdir -p "$r/data/ota_package" "$r/data/system"; [ -z "${3:-}" ] || printf '%s' "$3" > "$state";;
	fresh) mkdir -p "$r/data";;
	esac
	sed -e '/^\[5.4\]$/a default=1' -e '/^\[6.12\(-susfs\)\?\]$/a package=x.zip\nsha256=x' "$k/kernels.conf" > "$r/manifest"
	if [ "${4:-0}" = 1 ]; then
		printf '\n[5.4-rootfree]\nlabel=5.4 root-free\nsource=prebuilt\nfile=r.zip\npackage=r.zip\nsha256=x\nenabled=1\n' >> "$r/manifest"
	fi
	cp "$r/manifest" "$z/kernels/kernels.conf"
	(cd "$z" && zip -qr "$r/rom.zip" .)
}
# run [updater rc]: the recovery's call: update-binary <api> <fd> <zip>
run() {
	FAKE_UPDATER_RC=${1:-0} sh "$k/aroma/update-binary" 3 1 "${RUN_ZIP:-$r/rom.zip}" > "$r/wrapper.stdout" 2> "$r/wrapper.out"
	RC=$?
	ARGS=$(cat "$r/updater.args" 2>/dev/null | tr "\n" " ")
	GOT=$(cat "$r/updater.choice" 2>/dev/null)
	CH=$(cat "$r/chosen" 2>/dev/null)
	PLAN_OPTS=$(sed -n 's/^options=//p' "$r/tmp/k4-kernel-menu.plan" 2>/dev/null)
	MENU=$(grep '^s\.' "$r/aroma.menu" 2>/dev/null | tr '\n' ' ')
}

# fd 1 is the mock recovery UI pipe. Only stderr can carry these receipts.
receipt() {
	if [ -s "$r/wrapper.stdout" ] || [ "$(cat "$r/wrapper.out")" != "$1" ]; then
		echo "FAIL: expected only stderr <$1>"
		cat "$r/wrapper.stdout" "$r/wrapper.out"
		FAIL=$((FAIL + 1))
	fi
}

# Retry after an interrupted run in the same recovery. A skipped page must
# leave a custom kernel alone, even if the old choice is valid in this ZIP.
printf '%s\n' 'if file_getprop("/tmp/k4-kernel-mode.prop", "mode") == "own" then' > "$r/updater-script"
export K4_KEEP_TEST_UPDATER=$r/updater-script
cat "$k/twrp/board.sh" "$k/twrp/keep-kernel.sh" > "$z/kernels/keep-kernel.sh"
mkdir -p "$r/proc"
echo androidboot.revision=2 > "$r/proc/cmdline"
for retry in unattended missing badprop; do
	setup 6.13.7-custom open
	sed -i '/^\[5.4\]$/a package=legacy.zip\nsha256=x' "$r/manifest"
	echo 5.4 > "$r/tmp/k4-kernel-choice"
	echo sideload > "$r/tmp/openrecoveryscript"
	case $retry in
	unattended) echo 'install /rom.zip' > "$r/tmp/openrecoveryscript";;
	missing) zip -qd "$r/rom.zip" "$A/k4/aroma_installer-arm64" || exit 1;;
	badprop) mv "$z/kernels/aroma.prop" "$r/saved"
		echo version=test > "$z/kernels/aroma.prop"
		(cd "$z" && zip -q "$r/rom.zip" kernels/aroma.prop) || exit 1
		mv "$r/saved" "$z/kernels/aroma.prop";;
	esac
	FAKE_AROMA=nothing run
	eq "$retry: updater ran" "$ARGS" "3 1 $r/rom.zip "
	eq "$retry: stale choice discarded" "$GOT" ""
	eq "$retry: kept custom" "$(cat "$r/tmp/k4-kernel-mode.prop")" mode=own
done
unset K4_KEEP_TEST_UPDATER
cp "$k/twrp/keep-kernel.sh" "$z/kernels/keep-kernel.sh"
rm -f "$r/proc/cmdline"
setup 5.4.302-test fresh
mkdir "$r/tmp/k4-kernel-choice"
echo 'install /rom.zip' > "$r/tmp/openrecoveryscript"
FAKE_AROMA=quit run
eq "cannot clear previous answer: updater never started" "$ARGS" ""

# fresh install: all shipped, 6.12-susfs preselected; the page's pick reaches the updater and preflight
setup 5.4.302-test fresh; FAKE_AROMA=pick:2 run
receipt "K4 AROMA page rc=0 choice=6.12"
eq "fresh: wrapper rc" "$RC" 0
eq "fresh: updater args" "$ARGS" "3 1 $r/rom.zip "
eq "fresh: plan" "$PLAN_OPTS" "6.12-susfs 6.12 5.4"
eq "fresh: page" "$MENU" "s.6.12-susfs=1 s.6.12=0 s.5.4=0 s.5.4-rootfree=3 "
eq "fresh: aroma args" "$(tr '\n' ' ' < "$r/aroma.args")" "3 1 $r/rom.zip "
eq "fresh: choice handed over" "$GOT" "6.12"
eq "fresh: preflight took it" "$CH" "6.12"
# the real updater's exit code comes back unchanged
setup 5.4.302-test fresh; FAKE_AROMA=pick:1 run 7
eq "updater rc passes through" "$RC" 7
eq "pick 1" "$CH" "6.12-susfs"
# Settings choice preselected on the page; 5.4-rootfree shown only when shipped and /data is readable
setup 5.4.302-test open 'selected=5.4
' 1; FAKE_AROMA=pick:4 run
eq "rootfree shipped: page" "$MENU" "s.6.12-susfs=0 s.6.12=0 s.5.4=1 s.5.4-rootfree=0 "
eq "rootfree shipped: plan" "$PLAN_OPTS" "6.12-susfs 6.12 5.4 5.4-rootfree"
eq "rootfree shipped: pick 4" "$GOT" "5.4-rootfree"
# installed kernel preselected (6.12 release, no state)
setup 6.12.58-test open; FAKE_AROMA=nothing run
case $MENU in *"=1 "*) PASS=$((PASS + 1));; *) FAIL=$((FAIL + 1)); echo "FAIL: installed 6.12: no preselection <$MENU>";; esac
receipt "K4 AROMA page rc=0 choice=none"
eq "no answer: no choice handed over" "$GOT" ""
eq "no answer: key menu answered (timeout = preselected)" "$([ -n "$CH" ] && echo yes)" yes
# Quit is the user saying no: the real updater never runs
setup 6.12.58-test open; : > "$r/chosen"; FAKE_AROMA=quit run
eq "quit: updater never started" "$ARGS" ""
eq "quit: nothing chosen or installed" "$CH" ""
eq "quit: the flash fails" "$RC" 1
grep -q "Installation cancelled. Nothing was changed." "$r/wrapper.stdout" && PASS=$((PASS + 1)) || { FAIL=$((FAIL + 1)); echo "FAIL: quit: no message"; }
# a script that reached its end without an answer is not a Quit
setup 6.12.58-test open; FAKE_AROMA=noanswer run
eq "finished without answer: the updater runs" "$([ -n "$ARGS" ] && echo yes)" yes
# the page marks its start and its end in the file the wrapper reads
head=$(grep -n 'k4-aroma-state", "started' "$k/aroma/aroma-config" | cut -d: -f1)
tail=$(grep -n 'k4-aroma-state", "done' "$k/aroma/aroma-config" | cut -d: -f1)
first=$(grep -n '^viewbox(' "$k/aroma/aroma-config" | cut -d: -f1)
answer=$(grep -n 'write("/tmp/k4-kernel-choice"' "$k/aroma/aroma-config" | cut -d: -f1)
eq "page marks: started before the first page, done after the answer" \
	"$([ "${head:-999}" -lt "${first:-0}" ] && [ "${tail:-0}" -gt "${answer:-999}" ] && echo yes)" yes
# no display: exit 77, the key menu asks, the updater still runs with the same args
: > "$r/waits" || exit 1
setup 5.4.302-test fresh; FAKE_AROMA=77 run 0
receipt "K4 AROMA page rc=77 choice=none
Touch installer: no display in this recovery, using the volume-key menu."
eq "77: key menu observed" "$(grep -Fxm1 getevent "$r/waits")" getevent
eq "77: wrapper rc" "$RC" 0
eq "77: updater args" "$ARGS" "3 1 $r/rom.zip "
eq "77: no choice" "$GOT" ""
eq "77: key menu default" "$CH" "6.12-susfs"
grep -q "no display" "$r/wrapper.out" && PASS=$((PASS + 1)) || { FAIL=$((FAIL + 1)); echo "FAIL: 77: no message"; }
# a crash with a bogus answer: the answer is dropped
setup 5.4.302-test fresh; FAKE_AROMA=crash run 0
receipt "K4 AROMA page rc=139 choice=none"
eq "crash: bogus answer dropped" "$GOT" ""
eq "crash: key menu default" "$CH" "6.12-susfs"
# Real AROMA suspends every ancestor through recovery. Only stop processes
# inside the private session created below, never the test runner.
cat > "$r/mute.py" <<'PYTHON'
import os, signal
from pathlib import Path

root = Path(os.environ["K4_AROMA_TEST_ROOT"])
mode = os.environ["FAKE_AROMA"]
def term(*args):
    (root/"term").touch()
    if mode == "stop-term":
        os._exit(0)
signal.signal(signal.SIGTERM, term)
# Look at the whole chain before the first signal: it has to end at the wrapper this test started. If a parent
# is already dead, the chain leads to the user's systemd instead and nobody is stopped.
top = int((root/"wrapper.pid").read_text())
assert os.getsid(0) == top, "not in the session of this test"
chain = [os.getppid()]
while chain[-1] != top:
    assert chain[-1] > 1 and os.getsid(chain[-1]) == top, "a parent outside this test"
    chain.append(int(Path(f"/proc/{chain[-1]}/stat").read_text().rsplit(") ", 1)[1].split()[1]))
for pid in chain:
    os.kill(pid, signal.SIGSTOP)
(root/"muted").touch()
if mode == "stop-crash":
    os._exit(139)
while True:
    signal.pause()
PYTHON
for mode in stop-term stop-kill stop-crash; do
    setup 5.4.302-test fresh
    FAKE_AROMA=$mode K4_AROMA_TIMEOUT=1 python3 -I - "$k/aroma/update-binary" "$r" <<'PYTHON' || FAIL=$((FAIL + 1))
import os, signal, subprocess, sys, time
from pathlib import Path

root = Path(sys.argv[2])
for name in ("term", "muted", "chosen", "updater.args", "wrapper.pid"):
    (root/name).unlink(missing_ok=True)
# sh writes down its own pid and then becomes the wrapper: same process, same pid.
p = subprocess.Popen(["sh", "-c", 'echo $$ > "$0/wrapper.pid"; exec sh "$@"', root, sys.argv[1], "3", "1", root/"rom.zip"], start_new_session=True,
                     stdout=subprocess.PIPE, stderr=subprocess.PIPE)
def await_event(name, seconds):
    deadline = time.monotonic() + seconds
    while not (root/name).exists():
        if p.poll() is not None:
            assert (root/name).exists(), (name, p.returncode, "wrapper exited before event")
            return
        if time.monotonic() >= deadline:
            raise TimeoutError(f"{os.environ['FAKE_AROMA']}: waiting for {name} after {seconds}s")
        try:
            p.wait(timeout=0.05)
        except subprocess.TimeoutExpired:
            pass

try:
    # Only the interval from stopped parents to the resumed updater measures
    # the watchdog. Bound ZIP setup and kernel preflight independently.
    await_event("muted", 30)
    await_event("updater.args", 17 if os.environ["FAKE_AROMA"] == "stop-kill" else 6)
    output, err = p.communicate(timeout=30)
    assert p.returncode == 0 and not output, output
    mode = os.environ["FAKE_AROMA"]
    rc = {"stop-kill": 137, "stop-term": 0, "stop-crash": 139}[mode]
    expected = []
    if mode != "stop-crash":
        expected.append("K4 AROMA timer timeout=1s signal=TERM sent=yes")
    if mode == "stop-kill":
        expected.append("K4 AROMA timer timeout=1s signal=KILL sent=yes")
    expected.append(f"K4 AROMA page rc={rc} choice=none")
    assert err.decode().splitlines() == expected, (mode, err, expected)
    assert (root/"muted").exists()
    assert (root/"term").exists() == (os.environ["FAKE_AROMA"] != "stop-crash")
    assert (root/"chosen").read_text().strip() == "6.12-susfs"
finally:
    # GNU timeout creates a second process group within our session.
    for entry in Path("/proc").glob("[0-9]*"):
        try:
            pid = int(entry.name)
            if os.getsid(pid) == p.pid:
                os.kill(pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
    p.wait()
PYTHON
done
# a page nobody answers: the timeout ends it
setup 5.4.302-test fresh; FAKE_AROMA=hang run 0
receipt "K4 AROMA timer timeout=5s signal=TERM sent=yes
K4 AROMA page rc=143 choice=none"
eq "hang: rc" "$RC" 0
eq "hang: key menu default" "$CH" "6.12-susfs"
# a root-free kernel in place: preflight would not ask, so the page stays out
setup 5.4.302-test open 'selected=5.4-rootfree
' 1; rm -f "$r/aroma.args"; FAKE_AROMA=pick:1 run 0
receipt ""
eq "rootfree installed: plan empty" "$PLAN_OPTS" ""
eq "rootfree installed: page not shown" "$([ -f "$r/aroma.args" ] && echo shown)" ""
eq "rootfree installed: updater still runs" "$ARGS" "3 1 $r/rom.zip "
# The fake page sleeps and the volume-key fallback uses timeout.
for cmd in sleep timeout; do
	eq "interactive: observed $cmd" "$(grep -Fxm1 "$cmd" "$r/waits")" "$cmd"
done
: > "$r/waits" || exit 1
# an unattended flash (TWRP runs /tmp/openrecoveryscript, the Settings OTA): no page, the key menu does not wait and
# takes the preselection (here the Settings choice 6.12)
setup 5.4.302-test open 'selected=6.12
'; echo 5.4 > "$r/tmp/k4-kernel-choice"; echo 'install /x.zip' > "$r/tmp/openrecoveryscript"; rm -f "$r/aroma.args"; FAKE_AROMA=pick:3 run 0
eq "ors: page not shown" "$([ -f "$r/aroma.args" ] && echo shown)" ""
eq "ors: updater args" "$ARGS" "3 1 $r/rom.zip "
eq "ors: preselection kept" "$CH" "6.12"
eq "ors: no wait" "$(cat "$r/waits" || echo missing)" ""
grep -q "unattended install" "$r/preflight.out" && PASS=$((PASS + 1)) || { FAIL=$((FAIL + 1)); echo "FAIL: ors: no message"; }
# a leftover "sideload" script (adb twrp sideload; the user is at the phone): the page shows (9.3.219 lab regression)
setup 5.4.302-test fresh; echo 'sideload' > "$r/tmp/openrecoveryscript"; rm -f "$r/aroma.args"; FAKE_AROMA=pick:2 run 0
eq "ors sideload: page shown" "$([ -f "$r/aroma.args" ] && echo shown)" "shown"
eq "ors sideload: page answer used" "$CH" "6.12"
rm -f "$r/tmp/openrecoveryscript"
# K4 recovery: no script, the job is in the bootloader message and the package arrives as /sideload/package.zip
# misc <argument line>...: the message recovery writes back while it works on a job
misc() {
	{ printf 'boot-recovery'; head -c 51 /dev/zero; { printf 'recovery\n'; [ $# = 0 ] || printf '%s\n' "$@"; } |
		dd bs=768 count=1 iflag=fullblock conv=sync 2>/dev/null; head -c 1216 /dev/zero; } > "$r/dev/block/by-name/misc"
}
mkdir -p "$r/sideload"
OTA=--update_package=/data/ota_package/update.zip
# k4 <name> <zip> <page: shown or empty>: one install with FAKE_AROMA=pick:2 (6.12) against the Settings choice 5.4
k4() {
	mkdir -p "$(dirname "$2")"; cp "$r/rom.zip" "$2"; rm -f "$r/aroma.args"; : > "$r/waits"
	FAKE_AROMA=pick:2 RUN_ZIP=$2 run 0
	eq "k4 $1: page" "$([ -f "$r/aroma.args" ] && echo shown)" "$3"
	eq "k4 $1: updater args" "$ARGS" "3 1 $2 "
	if [ -z "$3" ]; then
		eq "k4 $1: Settings choice kept" "$CH" "5.4"
		eq "k4 $1: no wait" "$(cat "$r/waits")" ""
	else
		eq "k4 $1: page answer used" "$CH" "6.12"
	fi
}
new() { setup 5.4.302-test open 'selected=5.4
'; }
new; misc "$OTA"; k4 "updater job" "$r/sideload/package.zip" ""
# the same recovery session: the job ended, recovery cleared the message, the user installs by hand
misc; k4 "by hand after a job" "$r/sideload/package.zip" shown
new; misc "$OTA" --retry_count=1; k4 "retried job" "$r/sideload/package.zip" ""
new; misc "$OTA"; k4 "updater job, path kept" "$r/data/ota_package/update.zip" ""
new; misc "$OTA"; k4 "another zip" "$r/other.zip" shown
new; misc --sideload; k4 "adb sideload" "$r/sideload/package.zip" shown
new; misc --update_pa=/data/ota_package/kernel.zip --update_package=@/cache/recovery/k4-kernel-switch
k4 "kernel switch message left" "$r/sideload/package.zip" shown
new; misc --update_package=/data/ota_package/update.zip.part; k4 "similar name" "$r/sideload/package.zip" shown
new; echo "$OTA" > "$r/cache/recovery/command"; k4 "no readable message, command file only" "$r/sideload/package.zip" shown
# no real updater in the zip: stops before anything else
setup 5.4.302-test fresh; zip -qd "$r/rom.zip" "$A/update-binary-k4"; rm -f "$r/updater.args"; FAKE_AROMA=pick:1 run 0
eq "no updater: rc" "$RC" 1
eq "no updater: page not shown" "$([ -f "$r/aroma.args" ] && echo shown)" ""

echo "$PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
