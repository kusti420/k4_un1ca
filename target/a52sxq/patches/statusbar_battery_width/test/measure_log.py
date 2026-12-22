"""Replay the emitted width log gate, including Samsung's two-pass status row."""
from pathlib import Path
import subprocess
import tempfile

if not __debug__:
    raise RuntimeError("run without -O")

MODULE = Path(__file__).resolve().parents[1]
ROW = 'com/android/systemui/statusbar/phone/K4BatteryAwareLinearLayout'
AT, EXACT = 0x80000000, 0x40000000


def generate(root):
    env = 'DECODE_APK(){ :; }; ABORT(){ exit 1; }; APKTOOL_DIR=$1; source "$2"'
    subprocess.run(['bash', '-ec', env, 'test', str(root), str(MODULE / 'customize.sh')],
                   stdout=subprocess.PIPE, stderr=subprocess.PIPE, check=True)


def log_gate(body):
    """Count entries to the StringBuilder using actual branches and fields."""
    start = body.index('iget v5, p0, L' + ROW + ';->k4LastW:I')
    end = body.index('new-instance v5, Ljava/lang/StringBuilder;', start)
    code = [x.strip().replace(',', '').split() for x in body[start:end].splitlines()
            if x.strip() and not x.strip().startswith('#')]
    labels = {row[0]: i for i, row in enumerate(code) if row[0].startswith(':')}
    fields = {}

    def run(spec, width=207, pill=64, icons=143, net=0):
        hashed = (((width * 1009 + pill) * 1009 + icons) * 1009 + net) & 0xffffffff
        reg = dict(v3=width, v4=hashed, p1=spec)
        pc = 0
        for _ in range(60):
            if pc == len(code):
                return 1
            op, *a = code[pc]
            pc += 1
            if op.startswith(':'):
                continue
            if op == 'iget':
                reg[a[0]] = fields.get(a[2], 0)
            elif op == 'iput':
                fields[a[2]] = reg[a[0]]
            elif op in ('if-eq', 'if-ne'):
                if (reg[a[0]] == reg[a[1]]) == (op == 'if-eq'):
                    pc = labels[a[2]]
            elif op == 'goto':
                pc = labels[a[0]]
            elif op == 'const/high16':
                reg[a[0]] = int(a[1], 0) & 0xffffffff
            elif op == 'or-int':
                reg[a[0]] = reg[a[1]] | reg[a[2]]
            elif op == 'invoke-static' and a[1] == 'Landroid/view/View$MeasureSpec;->getMode(I)I':
                reg['mode'] = reg[a[0].strip('{}')] & 0xc0000000
            elif op == 'move-result':
                reg[a[0]] = reg['mode']
            elif op == 'return-void':
                return 0
            else:
                raise ValueError((op, a))
        raise ValueError("gate loop")

    return run


def check(body):
    row = log_gate(body)
    wide, fit = AT | 404, AT | 207
    assert [row(x) for x in [wide, fit] * 4] == [1, 1, 0, 0, 0, 0, 0, 0], 'alternating widths'
    assert row(AT | 420) and row(fit) and not row(AT | 420), 'new offer'
    assert row(fit, pill=60, icons=147) and row(AT | 420, pill=60, icons=147)
    assert row(fit) and not row(fit), 'restored widths'
    for pair in ((EXACT | 404, fit), (wide, EXACT | 207), (wide, AT | 310), (404, fit)):
        other = log_gate(body)
        assert [other(x) for x in pair * 3] == [1] * 6, pair
    assert log_gate(body)(wide), 'row-local history'
    assert row(fit, pill=60) and row(fit, icons=147)
    assert row(fit, net=12) and row(fit, width=206, net=12)


if __name__ == '__main__':
    with tempfile.TemporaryDirectory() as temp:
        root = Path(temp)
        app = root / 'system_ext/priv-app/SystemUI/SystemUI.apk'
        dex = app / 'smali_classes7'
        host = dex / 'androidx/compose/ui/platform/AbstractComposeView.smali'
        host.parent.mkdir(parents=True)
        host.touch()
        layouts = app / 'res/layout'
        layouts.mkdir(parents=True)
        (layouts / 'system_icons.xml').write_text('<LinearLayout android:gravity="end|center" android:id="@id/system_icons"></LinearLayout>')
        (layouts / 'combined_qs_header.xml').write_text('<LinearLayout android:gravity="center_vertical" android:layout_gravity="end|center" android:id="@id/hover_system_icons_container"></LinearLayout>')
        generate(root)
        row = dex / (ROW + '.smali')
        body = row.read_text()
        check(body)
        generate(root)
        assert body == row.read_text()

        # Reused v7 classes can have trace hooks supplied by another patch.
        marker = '# later diagnostics\n'
        start = body.index('    if-ne v5, v4, :k4g_reset')
        end = body.index('    :k4g_log\n', start)
        old = body[:start] + f"""    if-ne v5, v4, :k4g_log
    iget v5, p0, L{ROW};->k4LastSpec:I
    if-ne v5, p1, :k4g_log
    return-void
""" + body[end:] + marker
        old = old.replace('.field private k4ParentSpec:I\n', '')
        row.write_text(old)
        generate(root)
        assert row.read_text() == body + marker
        broken = old.replace('if-ne v5, p1, :k4g_log', 'if-eq v5, p1, :k4g_log')
        row.write_text(broken)
        try:
            generate(root)
        except subprocess.CalledProcessError as error:
            assert b'unexpected v7 log gate' in error.stderr
            assert row.read_text() == broken
        else:
            raise AssertionError('unexpected v7 accepted')
    print('PASS status row measure logging, alternating offers and changed widths')
