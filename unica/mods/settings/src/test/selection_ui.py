from pathlib import Path
import sys
root=Path(__file__).resolve().parents[5]
p=root/'unica/mods/settings/SecSettings.apk/smali_classes3/com/samsung/android/settings/extended'
errors=[]
for path,helper in [('hma/HideMyApplistFragment','HideAppListUtils;->updateSelection('),('spoof/HideDeveloperStatusFragment','SelectionSave;->update(')]:
    f=(p/(path+'.smali')).read_text()
    cb=(p/(path+'$1.smali')).read_text().split('.method public final onStateChanged(')[1].split('.end method')[0]
    attach=f.split('.method public final onAttach(')[1].split('.end method')[0]
    if '->setApps(' in attach:errors.append(path+' writes unchecked on attach')
    if helper not in cb:errors.append(path+' ignores persistence results');continue
    for submitting,success in [(True,False),(False,False),(False,True)]:
        pc=0
        lines=[l.strip() for l in cb.splitlines() if l.strip()]
        effects=[]
        v={}
        for _ in range(len(lines)*2):
            l=lines[pc];pc+=1
            if '->mSubmitting:Z' in l: v[l.split()[1].rstrip(',')]=submitting
            if helper in l:effects.append('write')
            if l.startswith('move-result '):v[l.split()[1]]=success
            if l.startswith('if-nez ') and v[l.split()[1].rstrip(',')]:pc=lines.index(l.split()[-1])
            if '->saveFailed()V' in l:effects.append('failure')
            if '->reloadSelections()V' in l:effects.append('reload')
            if l=='return-void':break
        else:raise AssertionError(path)
        assert effects==([] if submitting else ['write'] if success else ['write','failure','reload']),(path,effects)
    assert '->mUserManager:' not in f+cb
    assert 'ExternalSyntheticLambda0;' in f.split(' reloadSelections()V')[1].split('.end method')[0]
    load=(p/(path+'$$ExternalSyntheticLambda0.smali')).read_text()
    assert ('->loadSelection()' if 'hma/' in path else 'SelectionSave;->load(') in load
    assert '.catch Ljava/lang/RuntimeException;' in load and '->getApps(' not in load
    assert '->mCurrentLoad:' in f.split(' onPause()V')[1].split('.end method')[0]
    submit=(p/(path+'$$ExternalSyntheticLambda1.smali')).read_text()
    assert submit.index("->mLoadToken:",submit.index(" run()V")) < submit.index("if-ne v1, v2, :stale") < submit.index("if-nez p0, :loaded") < submit.index("->saveFailed()V") < submit.index("->finishFragment()V") < submit.index("->submitList(")
    assert submit.index('->mSubmitting:Z')<submit.index('->submitList(')<submit.rindex('->mSubmitting:Z')
    assert '->show()V' in f.split(' saveFailed()V')[1].split('.end method')[0]
    if 'spoof' in path:assert helper in attach and '->saveFailed()V' in attach
if errors:sys.exit('; '.join(errors))
patch=next((root/'unica/mods/hma/smali/system/framework/framework.jar').glob('0002-*.patch'))
assert 'updateSelection(Ljava/lang/String;Z)Z' in patch.read_text()
