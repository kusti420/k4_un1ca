#!/usr/bin/env python3
"""k4_reset_reason against fake roots. RR_SH = shell, RR_SCRIPT = another script (to see the test fail).

resetspec/ is the decision table's own data and judge: every case must give the judge's verdict and reason.
K4_RING = a real 40 KiB log ring (not committed: it is a phone's)."""
import hashlib, importlib.machinery, importlib.util, os, re, shlex, struct, subprocess, sys, tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
SCRIPT = os.environ.get('RR_SCRIPT', str(HERE.parent/'k4_reset_reason'))
SH = shlex.split(os.environ.get('RR_SH', 'sh'))
RING = Path(os.environ.get('K4_RING', '/mnt/B1/night-build2/evidence/reader/real/k4-debug.bin'))
# no .py in its name: it is the reference, not a test, and romtest takes every .py below test/ for one
spec = importlib.util.spec_from_loader('judge', importlib.machinery.SourceFileLoader('judge', str(HERE/'resetspec/judge')))
judge = importlib.util.module_from_spec(spec); spec.loader.exec_module(judge)
failed = 0
ID = '%08x-0000-4000-8000-000000000000'


def check(name, got, want):
    global failed
    if got != want:
        failed += 1
        print(f'FAIL {name}: got {got!r} want {want!r}')
    else:
        print('ok  ', name)


def entry(n, cause='  Watchdog Reset (AOP ARC TIMEOUT)', gcc='SECURE_WATCHDOG | PMIC_RESIN |', up='500.250000',
          code='0x00000003', extra=''):
    return (f'@ Ramdump Auto Summary\n@ General Info (RWC={n})\nPRODUCT NAME = SECRETMODEL\n@ Upload Cause ={cause}\n'
            f' GCC_RESET_STATUS [1st pass(SDI:0x146aa764)] ::{code} = {gcc}\n{extra}@ AOP error logs:\n{up}: RAMDUMP_FATAL_ERROR 0x0\n')


class Phone:
    def __init__(self, temp):
        self.root = Path(temp)
        for d in ('dev/block/by-name', 'proc/sys/kernel/random'):
            (self.root/d).mkdir(parents=True, exist_ok=True)
        self.partition = self.root/'dev/block/by-name/debug'
        self.props = {}
        self.release = '6.12.97-4k-g11eb79be566c'
        self.boot(1)
        self.cmdline('console=null')

    def image(self, count, entries={}, rr=7, magic=0x41114729, ring=None):
        b = bytearray(16384 + 40960)
        struct.pack_into('<II', b, 0, magic, count)
        b[8192:8200] = b'APHEALTH'
        struct.pack_into('<I', b, 8208, rr)
        if ring:
            b[16384:] = ring
        for slot, text in entries.items():
            o = 16384 + (slot - 1) % 10 * 4096
            b[o:o+4096] = text.encode().ljust(4096, b'\0')
        self.partition.write_bytes(b)

    def boot(self, n, start=1000, up=30):
        (self.root/'proc/sys/kernel/random/boot_id').write_text(ID % n + '\n')
        (self.root/'proc/uptime').write_text(f'{up}.51 12.00\n')
        self.now = str(start + up) if isinstance(start, int) else start

    def cmdline(self, text):
        (self.root/'proc/cmdline').write_text(text + '\n')

    def run(self, *args):
        """-> {property: value}; a second run of the same boot gives {'kept': line}."""
        (self.root/'props').write_text(''.join(f'{k}={v}\n' for k, v in self.props.items()))
        before = hashlib.sha256(self.partition.read_bytes()).digest() if self.partition.is_file() else None
        r = subprocess.run([*SH, SCRIPT, *(args or ['--boot'])], capture_output=True, text=True, errors='replace',
                           env={**os.environ, 'RR_ROOT': str(self.root), 'RR_NOW': self.now, 'RR_UNAME': self.release}, timeout=60)
        global failed
        if r.returncode or r.stderr:
            failed += 1
            print(f'FAIL script rc={r.returncode} {r.stderr[-400:]}')
        if before and before != hashlib.sha256(self.partition.read_bytes()).digest():
            failed += 1
            print('FAIL the partition was written')
        self.text = r.stdout
        if r.stdout.startswith('kept:'):
            return {'kept': r.stdout.strip()}
        out = dict(line.split('=', 1) for line in r.stdout.splitlines() if re.match(r'(sys|persist)\.[a-z0-9_.]+=', line))
        for k, v in out.items():
            if len(v.encode()) > 91:
                failed += 1
                print(f'FAIL {k} is {len(v)} bytes')
            self.props[k] = v
        return out

    def shutdown(self):
        """what the .rc's shutdown trigger does"""
        self.props['persist.sys.bootreset_down'] = self.props.get('sys.k4.reset_boot_id', '')

    def reboot(self, n, **kw):
        self.props = {k: v for k, v in self.props.items() if k.startswith('persist.')}
        self.boot(n, **kw)


def spec_cases():
    want = [l.split('\t') for l in (HERE/'resetspec/expected.tsv').read_text().splitlines() if l and l[0] != '#'][1:]
    check('spec: 25 cases', len(want), 25)
    good = 0
    for row in want:
        v, text = judge.load(HERE/'resetspec/data'/row[0])
        verdict, reason = judge.judge(v, text)
        with tempfile.TemporaryDirectory() as temp:
            p = Phone(temp)
            now, before = judge.num(v, 'rwc_now'), judge.num(v, 'rwc_before')
            boot, prev = judge.num(v, 'boot_t'), judge.num(v, 'prev_boot_t')
            off = judge.num(v, 'android_shutdown_t')
            if v.get('rwc_now') != 'missing':
                p.image(now or 1, {now or 1: text} if text else {}, rr=judge.num(v, 'rr') or 0,
                        magic=0x41114729 if now else 0)
            p.boot(1, start=boot if boot else 'missing')
            (p.root/'proc/sys/kernel/random/boot_id').write_text(v['boot_id'] + '\n')
            if before is not None:
                p.props['persist.sys.bootreset_state'] = f"{v['prev_boot_id']} {before} {prev or '-'}"
            if (None not in (boot, prev, off) and prev < off <= boot) or v.get('console_end') == 'restarting_system':
                p.props['persist.sys.bootreset_down'] = v['prev_boot_id']
            elif off is not None:
                p.props['persist.sys.bootreset_down'] = ID % 999
            if v.get('boot_id') == v.get('prev_boot_id'):
                p.props['persist.sys.bootreset_state'] = f"{v['boot_id']} {before} {prev}"
            out = p.run()
        if 'kept' in out:
            got = ['unknown', 'same_boot' if 'same_boot' in out['kept'] else out['kept']]
        else:
            got = out.get('sys.k4.reset_verdict', 'none none').split(' ', 1)
        if verdict == judge.RESET:
            assert 'AOP ARC TIMEOUT' in reason
            reason = 'aop_arc_timeout'
        expected = [verdict.replace(' ', '_'), reason]
        good += got == expected
        check('spec ' + row[0], got, expected)
        if 'kept' not in out:
            check('spec unexpected ' + row[0], out.get('sys.k4.reset_unexpected'),
                  {'reset_proven': '1', 'orderly_restart_proven': '0'}.get(expected[0], 'unknown'))
    print(f'spec: {good} of {len(want)} verdicts as the judge')


def boots():
    with tempfile.TemporaryDirectory() as temp:
        p = Phone(temp)
        p.image(20, {20: entry(20)})
        p.cmdline('a=1 a52round.id=r21-a8cb6c3b androidboot.serialno=R5SECRET00 b=2')
        p.boot(1, start=1000)
        o = p.run()
        check('first reading', (o.get('sys.k4.reset_counter'), o.get('sys.k4.reset_verdict')),
              ('now=20 before=first new=unknown', 'unknown first_reading'))
        check('no other part of the command line', 'SECRET' in p.text, False)
        state = p.props.get('persist.sys.bootreset_state')
        check('second run of a boot', (list(p.run()), p.props.get('persist.sys.bootreset_state')), (['kept'], state))
        p.shutdown(); p.reboot(2, start=2000)
        o = p.run()
        check('orderly restart', (o.get('sys.k4.reset_counter'), o.get('sys.k4.reset_verdict'), o.get('sys.k4.reset_uptime')),
              ('now=20 before=20 new=0', 'orderly_restart_proven no_new_entry_and_shutdown_record', None))
        # boot 3: a reset 500 s into boot 2
        p.image(21, {20: entry(20), 21: entry(21)}); p.reboot(3, start=2520)
        o = p.run()
        check('reset proven', (o.get('sys.k4.reset_verdict'), o.get('sys.k4.reset_uptime'), o.get('sys.k4.reset_counter'),
                               o.get('sys.k4.reset_unexpected')),
              ('reset_proven aop_arc_timeout', '500', 'now=21 before=20 new=1', '1'))
        check('history, newest first', [p.props.get(f'persist.sys.bootreset_{k}_{i}') for i in range(3) for k in ('boot', 'verdict')], [
            'boot=00000003 start=2520 round=r21-a8cb6c3b rr=7 before=20 now=21',
            'boot=00000003 verdict=reset_proven why=aop_arc_timeout up=500',
            'boot=00000002 start=2000 round=r21-a8cb6c3b rr=7 before=20 now=20',
            'boot=00000002 verdict=orderly_restart_proven why=no_new_entry_and_shutdown_record',
            'boot=00000001 start=1000 round=r21-a8cb6c3b rr=7 before=first now=20',
            'boot=00000001 verdict=unknown why=first_reading'])
    with tempfile.TemporaryDirectory() as temp:
        p = Phone(temp)
        p.image(5)
        for n in range(1, 9):
            p.reboot(n, start=1000 * n)
            p.run(); p.shutdown()
        check('six boots kept', [p.props.get(f'persist.sys.bootreset_boot_{i}', '')[:13] for i in range(7)],
              ['boot=%08x' % n for n in range(8, 2, -1)] + [''])
        # a run cut off before the state was written: the same boot again adds no second line
        p.props['persist.sys.bootreset_state'] = ID % 7 + ' 5 7000'
        lines = [p.props[f'persist.sys.bootreset_boot_{i}'] for i in range(6)]
        p.run()
        check('half written run repeated', [p.props[f'persist.sys.bootreset_boot_{i}'] for i in range(6)], lines)
    for counter, want, new in ((70, 'unknown no_new_entry_no_shutdown_record', 'now=70 before=70 new=0'),
                               (71, 'unknown uptime_missing', 'now=71 before=70 new=1')):
        with tempfile.TemporaryDirectory() as temp:
            p = Phone(temp)
            p.image(counter, {counter: entry(counter)})
            p.props.update({'persist.sys.bootreset_rwc': '70', 'persist.sys.bootreset_history': '1798000000:KPON'})
            o = p.run()
            check(f'first boot after the update, counter {counter}', (o.get('sys.k4.reset_verdict'),
                  o.get('sys.k4.reset_counter'), o.get('sys.k4.reset_unexpected')), (want, new, 'unknown'))
    with tempfile.TemporaryDirectory() as temp:
        p = Phone(temp)
        p.image(9); p.run(); p.shutdown()
        p.image(9, magic=1); p.reboot(2)
        check('unreadable counter', p.run().get('sys.k4.reset_counter'), 'now=unreadable before=9 new=unknown')
        p.shutdown(); p.image(9); p.reboot(3)
        check('after an unreadable counter', p.run().get('sys.k4.reset_verdict'), 'unknown first_reading')
        p.partition.unlink(); p.reboot(4)
        o = p.run()
        check('no partition', (o.get('sys.k4.reset_verdict'), o.get('sys.k4.reset_raw'), o.get('sys.k4.reset_entry_0')),
              ('unknown counter_missing', 'src=none rr=na pon=na fault=na', None))
        p.image(12, {12: entry(12), 11: entry(11)}); p.reboot(5); p.props.clear()
        o = p.run()
        p.reboot(6); p.props['persist.sys.bootreset_state'] = ID % 5 + ' 9 1000'
        check('counter rose by three', p.run().get('sys.k4.reset_counter'), 'now=12 before=9 new=1 rose=3')
    # nonsense in the partition: the history line of this boot still fits a property
    for round_id, magic, want in (('r21-a8cb6c3b', 0x41114729, 'round=r21-a8cb6c3b rr=na before=999999998 now=999999999'),
                                  ('r123-a8cb6c3b1234', 0x41114729, 'round=r123-a8cb6c3b1234 rr=na before=999999998 now=999999999'),
                                  ('r123-a8cb6c3b1234', 1, 'round=unknown rr=na before=999999998 now=unreadable')):
        with tempfile.TemporaryDirectory() as temp:
            p = Phone(temp)
            p.cmdline('a52round.id=' + round_id)
            p.boot(2, start=1798047898)
            p.image(999999999, rr=4294967295, magic=magic)
            p.props['persist.sys.bootreset_state'] = ID % 1 + ' 999999998 1798000000'
            check('longest history line: ' + want, p.run().get('persist.sys.bootreset_boot_0'),
                  'boot=00000002 start=1798047898 ' + want)
    with tempfile.TemporaryDirectory() as temp:
        p = Phone(temp)
        p.image(3)
        p.run('')
        check('a manual run sets nothing', [l for l in p.text.splitlines() if l.startswith(('sys.', 'persist.'))], [])


def sources():
    """where the raw registers come from: Samsung's 5.4 kernel has them in /proc, 6.12 in the partition's AP_HEALTH"""
    with tempfile.TemporaryDirectory() as temp:
        p = Phone(temp)
        p.image(5, rr=4)
        check('raw: AP_HEALTH', p.run().get('sys.k4.reset_raw', '').split(' ')[:2], ['src=ap_health', 'rr=4'])
        (p.root/'proc/reset_reason').write_text('RPON\n'); p.props.clear()
        check('raw: 5.4 proc comes first', p.run().get('sys.k4.reset_raw'), 'src=proc rr=na pon=na fault=na')
        (p.root/'proc/reset_reason').write_text('\n'); p.props.clear()
        check('raw: empty proc file is no source', p.run().get('sys.k4.reset_raw', '').split(' ')[0], 'src=ap_health')
        (p.root/'proc/reset_reason').unlink(); p.props.clear()
        b = bytearray(p.partition.read_bytes()); b[8192:8200] = b'XXXXXXXX'; p.partition.write_bytes(b)
        check('raw: wrong AP_HEALTH magic is not read', p.run().get('sys.k4.reset_raw'), 'src=none rr=na pon=na fault=na')


def rounds():
    with tempfile.TemporaryDirectory() as temp:
        p = Phone(temp)
        p.image(1)
        word = 'a52round.id='
        for name, line, want in (
                ('good', f'x=1 {word}r21-a8cb6c3b y=2', 'r21-a8cb6c3b'), ('absent', 'x=1 y=2', 'unknown'),
                ('empty', f'x {word} y', 'unknown'), ('twice', f'{word}r21-a8cb6c3b {word}r22-a8cb6c3b', 'unknown'),
                ('twice, second empty', f'{word}r21-a8cb6c3b {word}', 'unknown'),
                ('malformed', f'{word}r21-A8CB6C3B', 'unknown'), ('too long', f'{word}r1234-a8cb6c3b', 'unknown'),
                ('hash too long', f'{word}r21-a8cb6c3b12345', 'unknown'), ('no file', None, 'unknown')):
            if line is None:
                (p.root/'proc/cmdline').unlink()
            else:
                p.cmdline(line + ' androidboot.serialno=R5SECRET00')
            p.props.clear()
            o = p.run()
            check('round ' + name, (o.get('sys.k4.reset_round'), 'SECRET' in p.text), (want, False))
        p.cmdline(f'{word}r21-a8cb6c3b')
        for release, want in (('5.4.302-bone-machine-qgki', 'unknown'), ('6.120.1', 'unknown'), ('', 'unknown'),
                              ('6.12.97-4k-g11eb79be566c', 'r21-a8cb6c3b')):
            p.release = release
            p.props.clear()
            check(f'round on release {release!r}', p.run().get('sys.k4.reset_round'), want)


def entries():
    if not RING.is_file():
        check('real log ring present', str(RING), 'a file')
        return
    ring = RING.read_bytes()
    with tempfile.TemporaryDirectory() as temp:
        p = Phone(temp)
        p.image(20, ring=ring)
        o = p.run()
        got = [o.get(f'sys.k4.reset_entry_{k}', 'none') for k in range(10)]
        check('real: ten entries newest first', [e.split(' ')[0] for e in got], ['n=%d' % n for n in range(20, 10, -1)])
        check('real: causes', [e.split(' ')[1] for e in got if ' ' in e], ['c=aop_arc_timeout'] * 9 + ['c=reset_keys'])
        check('real: entry 19', got[1], 'n=19 c=aop_arc_timeout up=30266 f=0x3 q=0.0 s=87450:87449 cpu=pppppppp')
        check('real: entry 11', got[9], 'n=11 c=reset_keys up=20323 f=0x42 q=16.1 s=16293:16293 cpu=-')
        # the counter names one more than the log holds
        p.image(21, ring=ring); p.props.clear()
        o = p.run()
        check('real: stale slot is missing', (o.get('sys.k4.reset_entry_0'), o.get('sys.k4.reset_entry_1', '')[:4]), ('missing', 'n=20'))
    with tempfile.TemporaryDirectory() as temp:
        p = Phone(temp)
        many = '@ DDR PowerCollapse[4294967295] / Restore[4294967295]\n' + ''.join(f'CPU{n}: [Running]  / 0x0\n' for n in range(8))
        p.image(3, {3: entry(3, cause=' 0x1 / SECRET text 8821234567', code='0xfbffffff', up='999999999.5',
                                    extra='@ DDR Freq\n999999998.000000:    1555 MHz\n' + many),
                    2: entry(2, cause=' 0x5dbac60b / TZBSP_ERR_FATAL_SECRET_THING'),
                    1: entry(1, cause=' 0x5dbac60b / TZBSP_ERR_FATAL_NOC_ERROR')})
        o = p.run()
        check('unknown cause is unlisted, what does not fit is said', o.get('sys.k4.reset_entry_0'),
              'n=3 c=unlisted up=999999999 f=0xfbffffff q=1.5 s=4294967295:4294967295 more=cut')
        check('other causes', [o.get(f'sys.k4.reset_entry_{k}', '  ').split(' ')[1] for k in (1, 2)], ['c=tz_unlisted', 'c=tz_noc_error'])
        p.image(3, {3: entry(3, up='3000000.000000', extra='@ DDR Freq\n1.000000:    1555 MHz\n')})
        p.props.clear()
        check('a silence too long to count is not guessed', ' q=- ' in p.run().get('sys.k4.reset_entry_0', ''), True)
        check('no text of the bootloader leaves the script', 'SECRET' in p.text or '882123' in p.text, False)


def rules():
    top = HERE.parent
    cil = (top/'sepolicy.cil').read_text().splitlines()
    check('one rule for the command line', [l for l in cil if 'proc_cmdline' in l and l[0] == '('],
          ['(allow k4_reset_reason proc_cmdline (file (read getattr open)))'])
    check('rule for uptime', '(allow k4_reset_reason proc_uptime (file (read getattr open)))' in cil, True)
    check('no rule writes the partition', [l for l in (top/'sepolicy_vendor_types.cil').read_text().splitlines()
                                          if 'debug_block_device' in l], ['(allow k4_reset_reason debug_block_device (blk_file (read getattr open ioctl)))'])
    rc = (top/'k4_reset_reason.rc').read_text()
    check('shutdown record in the rc', 'on shutdown && property:sys.k4.reset_boot_id=*\n'
          '    setprop persist.sys.bootreset_down ${sys.k4.reset_boot_id}\n' in rc, True)


if __name__ == '__main__':
    spec_cases()
    boots()
    sources()
    rounds()
    entries()
    rules()
    sys.exit(failed > 0)
