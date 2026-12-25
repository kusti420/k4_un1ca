#!/usr/bin/env python3
"""blind.py [SHOW]: faults are planted into the input of the real code; only the K4CAUSE lines it prints go to the judge.
judge() knows the lines and the key (component, step, end of the wait chain), nothing about the fault. Healthy records must print no line.
The records follow Android's text formats, all names are made up. The shell parts run the functions of the shipped scripts."""
import pathlib, re, subprocess, sys, tempfile
M = pathlib.Path(__file__).resolve().parents[1]; P = M.parent; T = pathlib.Path(tempfile.mkdtemp(prefix='k4blind.'))
LINE = re.compile(r'K4CAUSE action=(\S+) step=(\S+) expected=(\S+) got=(\S+) waiting_on=(\S+) since=(\d+|unknown) last_good=(\S+) src=(\S+)$')
subprocess.run(['javac', '-nowarn', '-d', T] + [str(f) for d in ('test/stubs', 'src') for f in (M / d).rglob('*.java')] + [str(M / 'test/T.java')], check=True)
HEAD = 'Process: %s\nPID: 4242\nFlags: 0x3\nSubject: %s\nBuild: x\n\n'


def java(kind, text, trace=None, name='tombstone_00'):
    d = pathlib.Path(tempfile.mkdtemp(dir=T)); (d / name).write_text(text); a = ['java', '-cp', T, 'org.ichthys.cause.T', kind, d / name]
    if trace: (d / 'trace').write_text(trace); a.append(d / 'trace')
    return subprocess.run(a, capture_output=True, text=True).stdout


def thread(name, tid, frames, wait=None, state='Blocked'):
    s = '"%s" prio=5 tid=%d %s\n  | group="main" sCount=1\n' % (name, tid, state); f = ['  at %s(X.java:1)' % x for x in frames]
    if wait: f.insert(1, '  - waiting to lock <0x0a> (a %s)' % wait[0] + (' held by thread %d' % wait[1] if wait[1] else ''))
    return s + '\n'.join(f) + '\n\n'


def dump(proc, *t): return '----- pid 4242 at 2026-12-25 10:00:00 -----\nCmd line: %s\n\n' % proc + ''.join(t) + '----- end 4242 -----\n'


def shell(file, first, last, setup, call):
    s = (P / file).read_text(); a = s.index(first); body = s[a:s.index(last, a)].replace('/system/etc/k4cause.sh', str(M / 'k4cause.sh'))
    return subprocess.run(['bash', '-c', setup + '\n' + body + '\n' + call], capture_output=True, text=True).stdout


IDLE = thread('main', 1, ['android.os.MessageQueue.nativePollOnce', 'android.os.Looper.loop'], state='Native')
WD = 'Blocked in monitor com.android.server.am.ActivityManagerService on foreground thread (android.fg) for 62s, Blocked in handler on ui thread (android.ui)'
KS = 'kernel_selector/twrp/keep-kernel.sh'; KSET = 'log() { echo "$*"; }; ui_print() { :; }; state_put() { :; }; prop_put() { :; }; finish() { :; }; MODE=preflight; PLANMODE=1'
def refuse(msg): return subprocess.run(['bash', '-c', KSET + '\n' + cut(KS, '# cause <step>', '# fail <code>') + cut(KS, 'KNOTE=""', '\n}\n') + '\n}\nrefuse "%s"' % msg], capture_output=True, text=True).stdout
def cut(file, a, b): s = (P / file).read_text(); i = s.index(a); return s[i:s.index(b, i)]


# name, what the code printed, key: regex for step, got, waiting_on
CASES = [
 ('ANR, lock chain over three threads', lambda: java('data_app_anr', HEAD % ('com.example.app', 'Input dispatching timed out (w is not responding. Waited 5002ms for MotionEvent)'), dump('com.example.app',
    thread('main', 1, ['com.example.app.Home.draw'], ('com.example.app.Store', 9)), thread('worker', 9, ['com.example.app.Store.save'], ('java.lang.Object', 12)), thread('sync', 12, ['java.net.Socket.read', 'com.example.app.Net.fetch'], state='Native'))),
    ('com.example.app/main', 'blocked_on_lock', r'sync\(Net\.fetch\)$')),
 ('ANR, answer of another process', lambda: java('system_app_anr', HEAD % ('com.example.app', 'executing service com.example.app/.Sync'), dump('com.example.app',
    thread('main', 1, ['android.os.BinderProxy.transactNative', 'android.os.BinderProxy.transact', 'com.example.IStore$Stub$Proxy.load', 'com.example.app.Home.start'], state='Native'))),
    ('com.example.app/main', 'binder', r'binder:IStore\.load$')),
 ('ANR, two threads lock each other out', lambda: java('data_app_anr', HEAD % ('com.example.app', 'Broadcast of Intent { act=x }'), dump('com.example.app',
    thread('main', 1, ['com.example.app.A.a'], ('com.example.B', 9)), thread('worker', 9, ['com.example.app.B.b'], ('com.example.A', 1)))), ('com.example.app/main', 'blocked_on_lock', 'deadlock$')),
 ('ANR, main thread in native code', lambda: java('data_app_anr', HEAD % ('com.example.app', 'failed to complete startup'), dump('com.example.app',
    thread('main', 1, ['com.example.app.Codec.open'], state='Native'))), ('com.example.app/main', r'^native_in:Codec\.open$', 'none')),
 ('watchdog, holder waits for a service', lambda: java('system_server_watchdog', HEAD % ('system_server', WD), dump('system_server', IDLE,
    thread('android.fg', 20, ['com.android.server.am.ActivityManagerService.monitor'], ('com.android.server.am.ActivityManagerService', 77)),
    thread('Binder:4242_7', 77, ['android.os.BinderProxy.transactNative', 'android.hardware.IPower$Stub$Proxy.setMode', 'com.android.server.am.OomAdjuster.apply'], state='Native'))),
    ('system_server/android.fg', 'blocked_on_lock', r'binder:IPower\.setMode$')),
 ('native crash of a HAL', lambda: java('tombstone', '*** *** ***\nBuild fingerprint: \'x\'\npid: 901, tid: 950, name: RxThread  >>> /vendor/bin/hw/vendor.example.camera@1.0-service <<<\nuid: 1047\nsignal 6 (SIGABRT), code -1 (SI_QUEUE), fault addr --------\n'
    "Abort message: 'Check failed: buf != nullptr'\n\nbacktrace:\n      #00 pc 000000000004e1a4  /apex/com.android.runtime/lib64/bionic/libc.so (abort+164) (BuildId: aa)\n      #01 pc 0000000000012340  /vendor/lib64/libexamplecam.so (submit+64) (BuildId: bb)\n"),
    (r'vendor\.example\.camera@1\.0-service/RxThread/libexamplecam\.so\(submit', 'SIGABRT:Check_failed', 'unknown')),
 ('Java crash with a root cause', lambda: java('system_app_crash', 'Process: com.example.app\nPID: 1\n\njava.lang.RuntimeException: outer\n\tat android.app.ActivityThread.main(A.java:1)\nCaused by: java.lang.IllegalStateException: jane@example.com\n\tat java.util.Objects.check(O.java:1)\n\tat com.example.app.Login.read(L.java:7)\n'),
    (r'com\.example\.app/Login\.read', 'IllegalStateException$', 'none')),
 ('radio request never answered', lambda: java('ril', 'No Response for OEM_EXAMPLE(10099) during 600500ms'), ('rild/OEM_EXAMPLE', 'no_answer', 'rild')),
 ('B28 package missing from the update', lambda: refuse('This update is missing the 5.4-rootfree package required to keep root-free mode.'), ('keep_kernel', '5.4-rootfree', 'none')),
 ('B15 B40 Tethering module not readable', lambda: refuse('Cannot verify the Tethering compatibility list or kernel markers.'), ('keep_kernel', 'Tethering', 'none')),
 ('B26 /data not usable', lambda: refuse('Cannot read the selected kernel from /data/ota_package.'), ('keep_kernel', '/data', 'none')),
 ('B35 firmware recovery never ends', lambda: shell('wifi_watchdog/wifi_fw_rescue', 'published=\n[ -r', 'verdict() {', 'log() { echo "$*"; }; setprop() { :; }', 'status waiting 7; status failed 7; status failed 7'), ('wlan_firmware/recovery', 'never_completed', 'wpss')),
]
HEALTHY = [
 lambda: java('system_server_wtf', HEAD % ('system_server', 'odd') + 'java.lang.Throwable: x\n\tat com.example.A.a(A.java:1)\n'),
 lambda: java('system_server_pre_watchdog', HEAD % ('system_server', WD), dump('system_server', IDLE)),
 lambda: java('data_app_native_crash', HEAD % ('com.example.app', 'x')), lambda: java('data_app_strictmode', HEAD % ('com.example.app', 'x')),
 lambda: java('tombstone', 'pid: 1, tid: 1, name: a  >>> b <<<\nsignal 35 (<debuggerd signal>), code -1\n'),
 lambda: java('tombstone', 'pid: 1, tid: 1, name: a  >>> b <<<\nsignal 11 (SIGSEGV), code 1\n', name='tombstone_00.pb'),
 lambda: java('ril', 'RESET_BY_USER'), lambda: shell('wifi_watchdog/wifi_fw_rescue', 'published=\n[ -r', 'verdict() {', 'log() { echo "$*"; }; setprop() { :; }', 'status idle; status waiting 1; status completed 1'),
]


def judge(lines, key):
    m = LINE.search(lines[0]) if lines else None
    return bool(m and re.search(key[0], m[2]) and re.search(key[1], m[4]) and re.search(key[2], m[5]))


def lines(s): return [l for l in s.split('\n') if 'K4CAUSE' in l]


good = 0
for name, plant, key in CASES:
    l = lines(plant()); ok = judge(l, key) and len(l) == 1; good += ok
    print(('named  ' if ok else 'MISSED ') + name)
    if not ok or len(sys.argv) > 1: print('       ' + '\n       '.join(l or ['no line']))
loud = [l for h in HEALTHY for l in lines(h())]
print('named by the first line: %d of %d; healthy records with a line: %d of %d' % (good, len(CASES), len(loud), len(HEALTHY)))
sys.exit(0 if good == len(CASES) and not loud else 1)
