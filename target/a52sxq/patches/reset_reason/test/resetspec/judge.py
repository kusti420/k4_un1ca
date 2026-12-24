#!/usr/bin/env python3
"""Reference judge for resetspec.md. Usage: python3 -I judge.py [--rr-only] FILE...   prints: file<TAB>verdict<TAB>reason
A case file has key=value lines, then optionally "[entry]" and the newest bootloader entry as text.
Values: a number, "missing" (never read, not in the report) or "unreadable" (read failed, wrong magic)."""
import re, sys, os
RESET, KEYS, ORDERLY, UNKNOWN = 'reset proven', 'power key held', 'orderly restart proven', 'unknown'
EARLY, LATE = 5, 90          # seconds: gap between the boots minus uptime in the entry; seen: 19 and 27

def load(path):
    head, _, entry = open(path, encoding='utf-8').read().partition('\n[entry]\n')
    v = dict(l.split('=', 1) for l in head.splitlines() if '=' in l and not l.startswith('#'))
    return v, entry

def num(v, key):
    return int(v[key]) if re.fullmatch(r'[0-9]{1,10}', v.get(key, '')) else None

def parse(entry):
    g = lambda p: (re.search(p, entry, re.M) or [None, None])[1]
    log = entry.partition('@ AOP error logs:\n')[2]
    t = re.match(r'([0-9]+\.[0-9]+): [A-Z]', log)
    gcc = g(r'^ *GCC_RESET_STATUS.*= (.*)$')
    return dict(rwc=g(r'General Info \(RWC=([0-9]+)\)'), up=float(t[1]) if t else None,
                cause=(g(r'^@ Upload Cause = *(?:0x[0-9a-f]+ / *)?(.*?) *$') or ''),
                gcc=None if gcc is None else [x.strip() for x in gcc.split('|') if x.strip()])

def judge(v, entry):
    if v.get('boot_id') and v.get('boot_id') == v.get('prev_boot_id'): return UNKNOWN, 'same_boot'
    now, before = num(v, 'rwc_now'), num(v, 'rwc_before')
    if now is None: return UNKNOWN, 'counter_' + v.get('rwc_now', 'missing')
    if before is None: return UNKNOWN, 'first_reading'
    if now < before: return UNKNOWN, 'counter_went_back'
    boot, prev, off = num(v, 'boot_t'), num(v, 'prev_boot_t'), num(v, 'android_shutdown_t')
    # an Android record counts only when it was written during the boot before this one
    android = None not in (boot, prev, off) and prev < off <= boot
    orderly = android or v.get('console_end') == 'restarting_system'
    if now == before:
        return (ORDERLY, 'no_new_entry_and_shutdown_record') if orderly else (UNKNOWN, 'no_new_entry_no_shutdown_record')
    e = parse(entry)
    if e['rwc'] is None: return UNKNOWN, 'entry_missing'
    if int(e['rwc']) != now: return UNKNOWN, 'entry_is_not_the_newest'
    if orderly: return UNKNOWN, 'new_entry_and_shutdown_record'
    if not e['cause'] or e['gcc'] is None: return UNKNOWN, 'entry_incomplete'
    if e['up'] is None or None in (boot, prev): return UNKNOWN, 'uptime_missing'
    if not -EARLY <= boot - prev - e['up'] <= LATE: return UNKNOWN, 'uptime_does_not_match'
    keys = e['cause'].startswith('User press reset keys')
    if keys != ('PMIC_ABNORMAL_RESIN' in e['gcc']): return UNKNOWN, 'cause_and_flags_disagree'
    return (KEYS, 'keys') if keys else (RESET, e['cause'])

def rr_only(v, entry):       # the wrong way, kept as the counter-example
    rr = num(v, 'rr')
    return (RESET if rr in (1, 2, 3, 4, 5, 6, 10, 11) else ORDERLY if rr in (7, 8) else UNKNOWN), 'rr=%s' % rr

if __name__ == '__main__':
    a = sys.argv[1:]; f = judge
    if a[:1] == ['--rr-only']: f = rr_only; a = a[1:]
    for p in a: print(os.path.basename(p), *f(*load(p)), sep='\t')
