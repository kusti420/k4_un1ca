"""Gate only Samsung's local final factory-reset action."""
from pathlib import Path
import sys

mod = Path(__file__).parent
apk = Path(sys.argv[1])
layout, = (apk/'res').glob('layout*/sec_main_clear_confirm.xml')
code, = apk.glob('smali*/com/android/settings/MainClearConfirm.smali')
xml, sm = layout.read_text(), code.read_text()
choice = (mod/'choice.xml').read_text()
helper = (mod/'choice.inc').read_text()
call = 'invoke-direct {p0, v0}, Lcom/android/settings/MainClearConfirm;->consumeRecoveryChoice(Z)Z'

def splice(text, anchor, replacement):
    if text.count(replacement) == 1:
        return text
    if text.count(anchor) != 1:
        raise ValueError(anchor)
    return text.replace(anchor, replacement)

end = '        </LinearLayout>\n'
if xml.count('@id/text_container_parent') != 1:
    raise ValueError('Missing confirmation text')
xml = splice(xml, end, choice + end)
pause = '.method public final onPause()V\n    .locals 1\n'
sm = splice(sm, pause, pause + f'\n    const/4 v0, 0x0\n    {call}\n')
head = '.method public final onResetButtonClick()V\n    .locals 7'
before, body = sm.split(head)
body, after = body.split('.end method', 1)
join = '    :cond_3\n    :goto_0\n'
audit = '    invoke-virtual {p0}, Lcom/android/settings/MainClearConfirm;->sendAuditLog()V'
body = splice(body, join + audit, join + f'''    const/4 v0, 0x1
    {call}
    move-result v0
    if-nez v0, :recovery_ok
    return-void
    :recovery_ok
''' + audit)
sm = before + head + body + '.end method' + after
if helper not in sm:
    if 'private consumeRecoveryChoice' in sm:
        raise ValueError('Conflicting reset guard')
    sm += helper
for src in (mod/'res').glob('values*/a52sxq_reset.xml'):
    dst = apk/src.relative_to(mod)
    dst.parent.mkdir(exist_ok=True)
    if dst.exists() and dst.read_bytes() != src.read_bytes():
        raise ValueError(dst)
    dst.write_bytes(src.read_bytes())
layout.write_text(xml)
code.write_text(sm)
