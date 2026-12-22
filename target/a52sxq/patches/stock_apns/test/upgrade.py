"""Run decoded TelephonyProvider branch slices with stubbed Android calls.
Usage: python3 upgrade.py DECODED_APK EXPECTED_EFFECTIVE_CHECKSUM
"""
import re
import sqlite3
import sys
from pathlib import Path

root = Path(sys.argv[1]) / 'smali/com/android/providers/telephony'
stock = int(sys.argv[2], 0)
T = (root / 'TelephonyProvider.smali').read_text()
H = (root / 'TelephonyProvider$DatabaseHelper.smali').read_text()


def method(source, name):
    body, = re.findall(r'(?ms)^\.method [^\n]* ' + name + r'\(.*?^\.end method', source)
    return [s.strip() for s in body.splitlines() if s.strip() and not s.strip().startswith('.')]


def run(code, calls, events):
    # Register values are scalar even for longs. No verifier or Android runtime.
    reg = {'p1': 'db', 'v6': 0, 'v9': 0}
    pc = 0
    for _ in range(120):
        line = code[pc]
        pc += 1
        op, _, args = line.partition(' ')
        a, b, c = (args.split(', ', 2) + [None, None])[:3]
        if op.startswith(':'):
            continue
        if op.startswith('const'):
            reg[a] = b if op == 'const-string' else int(b.rstrip('L'), 0)
        elif op.startswith('move-result'):
            reg[a] = result
        elif op == 'move-object':
            reg[a] = reg[b]
        elif op == 'add-int/lit8':
            reg[a] = reg[b] + int(c, 0)
        elif op == 'cmp-long':
            reg[a] = (reg[b] > reg[c]) - (reg[b] < reg[c])
        elif op in ('if-eq', 'if-ne', 'if-eqz', 'if-nez'):
            equal = reg[a] == (reg[b] if c else 0)
            if equal == op.startswith('if-eq'):
                pc = code.index(c or b)
        elif op.startswith('goto'):
            pc = code.index(a)
        elif op.startswith('invoke'):
            fn = args.split('->')[1].split('(')[0]
            if fn == 'needsStockApns':
                result = run(method(H, fn), calls, events)
            elif fn == 'getColumnIndexOrThrow':
                result = reg['v0']
            elif fn == 'getInt' and 'getInt' not in calls:
                result = calls[reg['v0']]
            elif fn == 'valueOf':
                result = reg[args.split('}')[0][1:]]
            elif fn == 'put':
                events.append(('put', reg['p2'], reg['v0']))
            elif fn in ('updateApnDb', 'mergeFieldsAndUpdateDb', 'close'):
                events.append(fn)
            elif fn != 'log':
                result = calls[fn]
        elif op == 'return':
            return reg[a]
        elif op == 'return-void':
            return
        elif op == 'iget-boolean' and '->mNeedRecovery:' in line:
            reg[a] = calls['recovery']
        elif op != 'iget-object':
            raise ValueError(line)
    raise RuntimeError('loop')


failures = []
def check(name, actual, wanted):
    if actual != wanted:
        failures.append(name)
        print('FAIL', name, actual, 'expected', wanted)


create = method(T, 'onCreate')
start = next(i for i, s in enumerate(create) if 'getApnMpsChecksumFromSp' in s)
create = create[max(i for i in range(start) if '->mNeedRecovery:' in create[i]):
                create.index(':goto_c') + 1] + ['return-void']
cases = [
    ('same-ID stale', stock-1, stock, 7, False, True),
    ('wide stale', stock+2**32, stock, 7, False, True),
    ('unchanged', stock, stock, 7, False, False),
    ('override', stock-1, stock+1, 7, False, False),
    ('wide override', stock-1, stock+2**32, 7, False, False),
    ('read failed', stock-1, -1, 7, False, False),
    ('missing MPS', stock, stock, -1, False, True),
    ('recovery', stock, stock, 7, True, True),
]
for name, saved, effective, mps, recovery, update in cases:
    events = []
    run(create, {'recovery': recovery, '-$$Nest$mgetApnMpsChecksumFromSp': mps,
                 'getApnConfChecksum': saved, 'getApnConfFile': 'file',
                 'getChecksum': effective}, events)
    check(name, events, ['updateApnDb'] if update else [])

insert = method(H, 'insertAddingDefaults')
# Start before conflict mode is loaded, resume at the conflicting cursor's edited read.
insert = insert[insert.index('const/4 v1, 0x2'):][:1] + insert[insert.index('const-string p2, "edited"'):]
for edited in range(7):
    events = []
    run(insert, {'getColumnIndex': 1, 'getInt': edited}, events)
    wanted = []
    if edited not in (1, 4):
        if edited:
            wanted.append(('put', '"edited"', {2: 3, 5: 6}.get(edited, edited)))
        wanted.append('mergeFieldsAndUpdateDb')
    check('edited=' + str(edited), events, wanted + ['close'])
# The parser rejects the combined Mid-Rivers default/MMS record. A false
# return erases the entire EFS change file and issues a carrier reset.
parser = method(T, 'getCvFromParser')
assert any('Mid-Rivers Internet' in line for line in parser)
assert parser.count('return-object v1') == 1
caller = [x for x in method(T, 'updateApns') if not x.startswith(':try_')]
call = next(i for i, line in enumerate(caller) if '->updateAPNChange(' in line)
assert caller[call+1:call+3] == ['move-result v0', 'if-nez v0, :cond_0']
assert any('carriers/restore' in line for line in caller[call:caller.index(':cond_0')])
change = method(T, 'updateAPNChange')
reject = change[:change.index(':cond_1')]
assert 'if-nez v14, :cond_1' in reject
values = {line.split()[1].rstrip(','): int(line.split()[-1], 0)
          for line in reject if line.startswith('const/4 ')}
check('skip rejected record without reset', values[reject[-1].split()[1]], 1)

# Play only the cursor gate. Reaching mvno_type means the update is attempted.
gate = change[change.index(':cond_2'):change.index('const-string v0, "mvno_type"')]
gate += ['return v9', ':goto_0', 'return v9']
assert 'const/4 v9, 0x0' in change[:change.index(':cond_2')]
after = change.index('const-wide/16 v15, 0x0')
exit_gate = change[after - 1]
skip = exit_gate.startswith('if-nez v9, ') and change[change.index(exit_gate.split()[-1])+1] == 'return v12'

assert change.count('move v0, v6') == 1
# A protected match must neither insert (0) nor claim one preferred update (1).
assert any(x.startswith("if-ne v0, v12, ") for x in change)
assert change[next(i for i, x in enumerate(change) if 'SQLiteDatabase;->insert(' in x) - 1].startswith('if-nez v0, ')
suffix, = [line.split('"')[1] for line in change if 'bearer_bitmask!="' in line]
db = sqlite3.connect(':memory:')
db.execute('CREATE TABLE carriers(edited INT,owned_by INT,bearer_bitmask INT,apn TEXT)')
for edited, owner in [(0, 1), (4, 1), (1, 1), (0, 0), (2, 1), (5, 1)]:
    protected = owner == 0 or edited not in (0, 4)
    handled = run(gate, {'"edited"': edited, '"owned_by"': owner}, [])
    db.execute('DELETE FROM carriers')
    db.execute("INSERT INTO carriers VALUES(?,?,0,'custom')", (edited, owner))
    # A peer row with the same MVNO can run the UPDATE even if this one skipped.
    db.execute("UPDATE carriers SET apn='stale' WHERE 1" + suffix + '2296')
    current, = db.execute('SELECT apn FROM carriers').fetchone()
    check(f'persistent {edited}/{owner}', (handled if skip else 0, current),
          (int(protected), 'custom' if protected else 'stale'))

# VZW refresh also deletes whole numeric groups before the conflict handler.
selector, = [line.split('"')[1] for line in method(H, 'queryValFirst')
             if line.startswith('const-string p1,')]
assert selector == '=?', "legacy migration runs before owned_by exists"
refresh = method(T, 'updateApnDb')
base, = [line.split('"')[1] for line in refresh if '"edited=0 and owned_by!=0"' in line]
extra = any('mdeleteRowWhereVzwNumeric' in line for line in refresh)
codes = re.findall(r'const-string v\d+, "(\d+)"', '\n'.join(method(H, 'deleteRowWhereVzwNumeric')))
assert len(codes) == 4 and H.count('->queryValFirst(') == 2
for name in ('deleteRow', 'deleteRowWhereNumeric'):
    body = '\n'.join(method(H, name))
    assert body.index('"numeric"') < body.index('->queryValFirst(') < body.index('->delete(')
db = sqlite3.connect(':memory:')
db.execute('CREATE TABLE carriers(numeric TEXT,mcc TEXT,mnc TEXT,edited INT,owned_by INT)')
for code in codes:
    key = (code, code[:3], code[3:])
    protected = [(1, 1), (4, 1), (0, 0)]
    db.executemany('INSERT INTO carriers VALUES(?,?,?,?,?)',
                   [key + row for row in protected + [(0, 1)]])
    db.execute('DELETE FROM carriers WHERE ' + base)
    if extra:
        db.execute('DELETE FROM carriers WHERE numeric' + selector + ' AND mcc=? AND mnc=?', key)
    rows = db.execute('SELECT edited,owned_by FROM carriers WHERE numeric=?', (code,))
    check('numeric ' + code, sorted(rows), sorted(protected))
print(len(cases), 'upgrade checks, 7 conflict checks, 1 rejection, 6 replay, 4 numeric checks, failures', len(failures))
sys.exit(bool(failures))
