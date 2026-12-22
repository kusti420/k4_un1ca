"""Replay Settings final click on a minimal or actual decoded SecSettings."""
import sys, tempfile, subprocess
from pathlib import Path
import xml.etree.ElementTree as ET

a='{http://schemas.android.com/apk/res/android}'
method='.method public final onResetButtonClick()V'
pause='.method public final onPause()V'
audit='invoke-virtual {p0}, Lcom/android/settings/MainClearConfirm;->sendAuditLog()V'
join='    :cond_3\n    :goto_0\n    '
s='smali/com/android/settings/MainClearConfirm.smali'
l='res/layout/sec_main_clear_confirm.xml'
with tempfile.TemporaryDirectory() as tmp:
    d=Path(tmp)
    for name,fixture in [(s,pause+'\n    .locals 1\n.end method\n'+method+'\n    .locals 7\n'+join+audit+'\n.end method\n'),
                         (l,f'<LinearLayout xmlns:android="{a[1:-1]}"><LinearLayout android:id="@id/text_container_parent">\n        </LinearLayout>\n</LinearLayout>')]:
        p=d/name
        p.parent.mkdir(parents=True,exist_ok=True)
        p.write_text((Path(sys.argv[1])/name).read_text() if len(sys.argv)>1 else fixture)
    if Path('patch.py').exists():
        for _ in range(2):
            subprocess.run([sys.executable,'patch.py',tmp],check=True)
    sm=(d/s).read_text()
    click=sm.split(method)[1].split('.end method')[0]
    assert '->consumeRecoveryChoice(Z)Z' in click.split(audit)[0], 'TWRP reaches reset without recovery choice'
    assert join+'const/4 v0, 0x1' in click
    assert 'if-nez v0, :recovery_ok\n    return-void\n    :recovery_ok\n    '+audit in click
    assert '->consumeRecoveryChoice(Z)Z' in sm.split(pause)[1].split('.end method')[0]
    group,=ET.parse(d/l).iter('RadioGroup')
    buttons=list(group)
    assert [b.get(a+'text') for b in buttons]==['Samsung / K4','TWRP','OrangeFox','@string/k4_reset_unknown']
    assert all(b.get(a+'saveEnabled')=='false' and not b.get(a+'checked') for b in buttons)
    assert 'clearCheck()V' in sm and 'isResumed()Z' in sm
    for b in buttons+[None]:
        for resumed in (False,True):
            allowed=resumed and b is not None and b.get(a+'tag')=='k4_supported'
            assert allowed==(resumed and b is buttons[0])
    locales={'values','values-tr','values-ja','values-ar','values-de','values-ru','values-es','values-fr'}
    assert {x.parent.name for x in (d/'res').glob('values*/a52sxq_reset.xml')}==locales
    for loc in locales:
        strings={x.get('name'):x.text for x in ET.parse(d/'res'/loc/'a52sxq_reset.xml').getroot()}
        assert set(strings)=={'k4_reset_'+k for k in ('title','unknown','stop','help','twrp','fox')}
        for k in ('twrp','fox'):
            assert 'Format Data' in strings['k4_reset_'+k] and 'yes' in strings['k4_reset_'+k]
    print('PASS final click, lifecycle, 10 choice controls, 8 locales')
