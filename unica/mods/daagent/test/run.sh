#!/usr/bin/env bash
# Changing a package or its owner-only flag need not change the launcher count.
set -eu
cd "$(dirname "$0")/.."
python3 - <<'PY'
if not __debug__: raise RuntimeError('assertions required')
from pathlib import Path
patch, = Path('smali').rglob('*Dual-Messenger.patch')
text = patch.read_text()
assert text.count('.method public static refreshWhiteList(') == 1
body = text.split('.method public static refreshWhiteList(', 1)[1].split('\n .end method', 1)[0]
code = [line[1:].strip() for line in body.splitlines() if line.startswith(('+', ' ')) and line[1:].strip()]
def index(token):
    i, = [i for i, line in enumerate(code) if token in line]
    return i
query = index('->queryIntentActivities(')
sort = index('->sort(')
flags = index('and-int/lit16 v3, v3, 0x81')
owner = index('com.samsung.android.multiuser.install_only_owner')
add = index('->add(')
publish = index('->DUAL_APP_WHITELIST_PACKAGES:')
assert query < sort < flags < owner < add < publish
assert code[query+1] == 'move-result-object v1'
assert not any(op.startswith(('if-', 'goto', 'return')) for op in code[query+1:sort]), 'launcher refresh can return before checking package eligibility'
assert 'if-eqz v3, :cond_1' in code[owner:add]
assert 'if-nez v2, :cond_1' in code[owner:add]
assert code[publish+1:] == ['return-void']
print('Dual Messenger: refresh reaches sorting and eligibility filters regardless of launcher count')

# Execute the provider's whitelist lookup up to the existing cursor loop.
# Stub refreshWhiteList at its filtered output boundary.
provider = text.split('/DualAppProvider.smali\n', 2)[2].split('\n--- ', 1)[0]
ops = [line[1:].strip() for line in provider.splitlines()
       if line.startswith(('+', ' ')) and line[1:].strip()]
start = ops.index('if-ne p3, p1, :cond_d') + 1
end = ops.index('array-length p2, p1')
field = 'Lcom/samsung/android/da/daagent/provider/WhiteListApps;'

def query(cache, eligible):
    pc, calls = start, 0
    p0, p1 = 'provider', 3
    while pc <= end:
        op = ops[pc]
        pc += 1
        if op == 'sget-object p1, ' + field + '->DUAL_APP_WHITELIST_PACKAGES:[Ljava/lang/String;':
            p1 = cache
        elif op.startswith('if-nez p1, '):
            target = ops.index(op.split()[-1])
            assert pc <= target < end
            if p1 is not None:
                pc = target + 1
        elif op == 'invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;':
            assert p0 == 'provider'
            assert ops[pc] == 'move-result-object p1'
            pc += 1
            p1 = 'context'
        elif op == 'invoke-static {p1}, ' + field + '->refreshWhiteList(Landroid/content/Context;)V':
            assert p1 == 'context'
            calls += 1
            cache = eligible
        elif op == 'new-instance p0, Landroid/database/MatrixCursor;':
            p0 = 'cursor'
        elif op == 'invoke-direct {p0, p2, p4}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;I)V':
            assert p0 == 'cursor'
        elif op == 'array-length p2, p1':
            assert p0 == 'cursor' and isinstance(p1, list), 'null or invalid whitelist at array-length'
            return p1, calls
        elif not op.startswith((':', '#')):
            raise AssertionError(op)

warm, calls = query(None, ['one', 'two'])
assert (warm, calls) == (['one', 'two'], 1)
assert query(warm, ['other']) == (warm, 0)
assert query(None, []) == ([], 1)
assert query([], ['other']) == ([], 0)
assert query(['replacement', 'two'], []) == (['replacement', 'two'], 0)
# Public package changes must schedule instead of sorting on the broadcast thread.
receiver = text.split('/DualAppIntentReceiver.smali\n', 2)[2].split('\n--- ', 1)[0]
publish = 'Lcom/samsung/android/da/daagent/utils/DAUtility;->updateWhitelistAppsInSystemServer(Landroid/content/Context;)V'
schedule = 'Lcom/samsung/android/da/daagent/service/PackageRefreshJob;->schedule(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V'
assert receiver.count('+    invoke-static {v2, v1}, ' + schedule) == 1, 'missing package refresh job'
assert receiver.count('+    invoke-static {v2}, ' + publish) == 1, 'synchronous package refresh'
assert 'android:exported="false" android:name="com.samsung.android.da.daagent.service.PackageRefreshJob" android:permission="android.permission.BIND_JOB_SERVICE"' in text
assert '+.field public static volatile DUAL_APP_WHITELIST_PACKAGES:' in text
generated = text.split('--- /dev/null', 1)[1]
checked = 'Lcom/samsung/android/da/daagent/utils/DAUtility;->publishWhitelistChecked(Landroid/content/Context;)Z'
assert generated.count(checked) == 1 and publish not in generated, 'missing publication acknowledgement'
assert '+    invoke-static {p0}, ' + checked in text
assert '+    if-eqz p0, :cond_1' in text and '+    move v5, v0' in text
assert '+    const/4 v1, 0x1\n+    if-ne v5, v1, :cond_1\n+    return v1' in text
assert '+    :cond_1\n+    const/4 v1, 0x0\n+    return v1' in text
assert '->schedule(Landroid/app/job/JobInfo;)I' in generated and '->execute(Ljava/lang/Runnable;)V' in generated
assert "->remove(Ljava/lang/Runnable;)Z" in generated and "->removeCallbacks(Ljava/lang/Runnable;)V" in generated
assert '->goAsync()' in generated and '->finish()V' in generated and '->postDelayed(' in generated
assert '->jobFinished(Landroid/app/job/JobParameters;Z)V' in generated
assert '->setMinimumLatency(J)' in generated and '->setOverrideDeadline(J)' in generated
assert receiver.count('-    invoke-static {v2}, ' + publish) == 1
assert '->refreshWhiteList(' in text.split('/DAUtility.smali\n', 2)[2]
for name in ('PACKAGE_ADDED', 'PACKAGE_REMOVED'):
    assert 'android.intent.action.' + name in text.split('--- a/smali/', 1)[0]
event = [line[1:].strip() for line in receiver.splitlines() if line.startswith('+') and line[1:].strip()]
event = event[event.index(':k4_package_start'):]
assert receiver.index('     :cond_23') < receiver.index('+    :k4_package_start')
assert '+    :k4_other\n     const-string v0, "android.intent.action.MY_PACKAGE_REPLACED"' in receiver

def dispatch(action, replacing=False, user=0, main=0):
    regs = {'p2': 'intent', 'v1': 'receiver', 'v2': 'context'}
    pc = 0
    for _ in range(60):
        op = event[pc]
        pc += 1
        args = op.replace(',', '').split()
        if op == ':k4_other' or op == 'return-void':
            return False
        if op.startswith((':', '.catch')):
            continue
        if op.startswith('const-string '):
            regs[args[1]] = op.split('"')[1]
        elif op.startswith('const/4 '):
            regs[args[1]] = int(args[2], 16)
        elif op.startswith('move-object/from16 '):
            regs[args[1]] = regs[args[2]]
        elif op.startswith('move-result '):
            regs[args[1]] = result
        elif op.startswith('iget-object ') and '->mAction:' in op:
            assert regs[args[2]] == 'receiver'
            regs[args[1]] = 'android.intent.action.' + action
        elif op.startswith('if-'):
            condition = {'if-eqz': lambda: not regs[args[1]], 'if-nez': lambda: bool(regs[args[1]]),
                         'if-ne': lambda: regs[args[1]] != regs[args[2]],
                         'if-eq': lambda: regs[args[1]] == regs[args[2]]}[args[0]]
            if condition():
                pc = event.index(args[-1])
        elif op.startswith('invoke-'):
            actual = [regs[x] for x in op.split('{')[1].split('}')[0].split(', ') if x]
            if '->equals(' in op:
                result = actual[0] == actual[1]
            elif '->getBooleanExtra(' in op:
                assert actual == ['intent', 'android.intent.extra.REPLACING', 0]
                result = replacing
            elif '->getMainUserId(' in op:
                assert actual == ['context']
                result = main
            elif '->myUserId(' in op:
                result = user
            elif schedule in op:
                assert actual == ['context', 'receiver']
                return True
            else:
                raise AssertionError(op)
        else:
            raise AssertionError(op)
    raise AssertionError('package event loop')

for action in ('PACKAGE_ADDED', 'PACKAGE_REMOVED'):
    assert dispatch(action) and dispatch(action, user=10, main=10)
    assert not dispatch(action, user=10) and not dispatch(action, user=0, main=10)
assert not dispatch('PACKAGE_REMOVED', replacing=True)
assert dispatch('PACKAGE_ADDED', replacing=True)
for action in ('BOOT_COMPLETED', 'MY_PACKAGE_REPLACED', 'USER_REMOVED', 'LOCALE_CHANGED'):
    assert not dispatch(action), 'unrelated action refreshed twice'
for action, before, after in [('PACKAGE_ADDED', [], ['a']), ('PACKAGE_ADDED', ['a'], ['a', 'b']),
                              ('PACKAGE_REMOVED', ['a', 'b'], ['a']), ('PACKAGE_REMOVED', ['a'], [])]:
    snapshot = after if dispatch(action) else before
    assert query(snapshot, after) == (after, 0)
print('Dual Messenger: cold lookup refreshes once, warm and empty snapshots survive')
PY
out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT
javac -J-XX:ActiveProcessorCount=1 -J-Xmx256m -d "$out" src/PackageRefreshJob.java src/test/*.java src/test/android/*/*.java src/test/android/app/job/*.java
java -XX:ActiveProcessorCount=1 -Xmx128m -cp "$out" RefreshTest
echo 'Dual Messenger: package refresh burst, cancellation and fallback passed'
