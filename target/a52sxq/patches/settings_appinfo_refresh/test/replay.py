"""Replay the inserted smali with two independent ApplicationsState sessions."""
from pathlib import Path
from types import SimpleNamespace as Obj
import re
import sys
import tempfile
import subprocess

app = 'com/android/settings/applications/appinfo/'
state = 'com/android/settingslib/applications/ApplicationsState'
button = app + 'AppButtonsPreferenceController'
dashboard = app + 'AppInfoDashboardFragment'
handler = state + '$MainHandler'
call = 'invoke-interface {v0}, L' + state + '$Callbacks;->onPackageListChanged()V'
classes = [button, dashboard, handler, state]

def source(cls):
    # The standalone host test needs only the splice sites. Also replay actual
    # staged classes when passed an apktool SecSettings directory.
    if len(sys.argv) > 1:
        p, = Path(sys.argv[1]).glob('smali*/' + cls + '.smali')
        return p.read_text()
    head = f'.class public L{cls};\n# instance fields\n'
    if cls == state:
        return head + f'.field public final mMainHandler:L{handler};\n'
    if cls == button:
        head += f'.field mState:L{state};\n'
    if cls == handler:
        return head + f""".method public final handleMessage(Landroid/os/Message;)V
    .locals 9
    :pswitch_8
    iget-object p0, p0, L{handler};->this$0:L{state};
    :goto_b
    {call}

    goto :goto_b

    :pswitch_9
.end method
"""
    method, reg = ('onPackageListChanged()V', 'p0') if cls == button else ('refreshUi()Z', 'v0')
    return head + f""".method public {method}
    .locals 1
    invoke-virtual {{{reg}}}, L{button};->refreshUi()Z

    :cond_0
    return-void
.end method
"""

def body(s, name):
    text, = re.findall(r'^\.method [^\n]* ' + name + r'\(.*?\n(.*?)^\.end method',s,re.M|re.S)
    return [l.strip() for l in text.splitlines() if l.strip() and not l.strip().startswith('.')]

def execute(code, r, callback):
    # Only the actual injected instructions run here. System callbacks are stubs.
    pc = 0
    result = None
    for _ in range(60):
        if pc == len(code):
            return
        line = code[pc]
        pc += 1
        op, *a = line.replace(',', '').split()
        if op.startswith(':'):
            continue
        if op in ('iget-object','iput-object'):
            field = a[2].split('->')[1].split(':')[0]
            if op == 'iget-object':
                r[a[0]] = getattr(r[a[1]], field)
            else:
                setattr(r[a[1]], field, r[a[0]])
        elif op in ('if-eqz','if-nez','if-ne','if-eq'):
            match = not r[a[0]] if op.endswith('z') else r[a[0]] is r[a[1]]
            if match == op.startswith('if-eq'):
                pc = code.index(a[-1])
        elif op == 'move-result':
            r[a[0]] = result
        elif op == 'move-object':
            r[a[0]] = r[a[1]]
        elif op == 'new-instance':
            r[a[0]] = object()
        elif op == 'invoke-direct' and 'Ljava/lang/Object;-><init>()V' in line:
            pass
        elif op == 'invoke-virtual' and '->refreshUi()Z' in line:
            result = callback()
        elif line == call:
            try:
                callback()
            except RuntimeError as err:
                r['exception'] = err
                pc = code.index(':k4_throw')
        elif op == 'move-exception':
            r[a[0]] = r['exception']
        elif op == 'throw':
            raise r[a[0]]
        elif op in ('goto','goto/16'):
            if a[0] == ':goto_b':
                return
            pc = code.index(a[0])
        elif op == 'return-void':
            return
        else:
            raise AssertionError(line)
    raise AssertionError('unexpected loop')

def replay(src):
    b,d,h = src[button],src[dashboard],src[handler]
    sites = [body(b, 'onPackageListChanged'), body(d, 'refreshUi')]
    code = body(h, 'handleMessage')
    start = code.index(':pswitch_8') + 1
    end = code.index(':pswitch_9')
    setup = code[start:next(i for i in range(start,end) if '->this$0:' in code[i])]
    loop = code[code.index(call):end]
    if 'k4List' in h:
        loop = code[next(i for i in range(start,end) if '->k4List' in code[i]):end]
    main = Obj(k4ListToken=None, k4ListReceiver=None)
    def controller():
        return Obj(mState=Obj(mMainHandler=main), k4LastListToken=None, calls=0)
    owner, work = controller(), controller()
    page, other = object(), object()
    def event(sequence, failures=0, direct=False):
        r = {'p0':main}
        execute(setup, r, None)
        visits = []
        def visit():
            visits.append(receiver)
            def refresh():
                nonlocal failures
                target.calls += 1
                if failures:
                    failures -= 1
                    return False
                return True
            site = sites[receiver is not target]
            if any('->k4RefreshForList(' in l for l in site):
                reg = 'p0' if target is receiver else 'v0'
                assert f'invoke-virtual {{{reg}, p0}}, L{button};->k4RefreshForList(Ljava/lang/Object;)V' in site
                execute(body(b,'k4RefreshForList'), {'p0':target, 'p1':receiver}, refresh)
            else:
                assert any('AppButtonsPreferenceController;->refreshUi()Z' in l for l in site)
                refresh()
        for receiver,target in sequence:
            if direct:
                visit()
            else:
                r['v0'] = receiver
                execute(loop, r, visit)
            assert main.k4ListToken is main.k4ListReceiver is None
        assert visits == [s[0] for s in sequence]
    both = [(page,owner),(owner,owner)]
    event(both)
    assert owner.calls == 1, f'{owner.calls} button refreshes in one package change'
    event(both[::-1])
    assert owner.calls == 2
    event(both[:1])
    event(both[1:])
    assert owner.calls == 4
    event(both, failures=1)
    assert owner.calls == 6
    event(both, direct=True)
    assert owner.calls == 8
    event([both[0],(work,work),both[1],(other,work)])
    assert (owner.calls, work.calls) == (9,1)
    # Callback failure must restore the outer dispatch, then rethrow.
    assert '.catchall {:k4_start .. :k4_end} :k4_throw' in h
    outer = object()
    main.k4ListToken, main.k4ListReceiver = outer, other
    r = {'p0':main,'v0':page}
    execute(setup, r, None)
    def fail():
        raise RuntimeError('callback failure')
    try:
        execute(loop, r, fail)
    except RuntimeError as err:
        assert str(err) == 'callback failure'
    else:
        raise AssertionError('swallowed callback error')
    assert main.k4ListToken is outer and main.k4ListReceiver is other
    print('PASS exception restoration and rethrow')
    print('PASS both orders, consecutive events, standalone, failed retry, direct calls, separate profiles')

with tempfile.TemporaryDirectory() as tmp:
    files = {k:Path(tmp)/'smali'/(k+'.smali') for k in classes}
    original = {k:source(k) for k in classes}
    for k,p in files.items():
        p.parent.mkdir(parents=True,exist_ok=True)
        p.write_text(original[k])
    if '--before' not in sys.argv:
        cmd = [sys.executable,'refresh.py',tmp]
        subprocess.run(cmd, check=True)
        after = {k:p.read_text() for k,p in files.items()}
        subprocess.run(cmd, check=True)
        assert after == {k:p.read_text() for k,p in files.items()}
        replay(after)
        # Reject a donor that now uses one of our local registers.
        files[handler].write_text(original[handler].replace(':goto_b\n', ':goto_b\n    const/4 v4, 0x0\n', 1))
        assert subprocess.run(cmd, capture_output=True).returncode != 0
        files[handler].write_text(after[handler].replace(call, 'nop'))
        assert subprocess.run(cmd, capture_output=True).returncode != 0
        print('PASS repeat and missing dispatch rejection')
    else:
        replay(original)
