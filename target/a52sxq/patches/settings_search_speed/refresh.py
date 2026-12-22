"""Refresh a visible query after the separate exclusion update commits."""
from pathlib import Path
import hashlib,sys
root=Path(sys.argv[1])
owner='com/android/settings/intelligence/search/SearchFragment'
task='com/android/settings/intelligence/search/indexing/DatabaseIndexingManager$AsyncNonIndexableIndexingTask'
def source(name):
    path,=root.glob('smali*/'+name+'.smali')
    return path
path=source(task)
text=path.read_text()
fragment=source(owner).read_text()
helper = f"""
.method public final refreshSearchAfterExclusions()V
    .locals 2

    iget-object v0, p0, L{owner};->mQuery:Ljava/lang/String;

    invoke-static {{v0}}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :done

    iget-object v0, p0, L{owner};->mSearchFeatureProvider:Lcom/android/settings/intelligence/search/SearchFeatureProvider;

    invoke-virtual {{p0}}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {{v0, v1}}, Lcom/android/settings/intelligence/search/indexing/IndexingThrottle;->isIndexingComplete(Lcom/android/settings/intelligence/search/SearchFeatureProvider;Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :done

    iget-object v0, p0, L{owner};->mQuery:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-virtual {{p0, v0, v1}}, L{owner};->restartLoaders(Ljava/lang/String;Z)V

    :done
    return-void
.end method
"""
for required in ('.method public final restartLoaders(Ljava/lang/String;Z)V',
                 '->mQuery:Ljava/lang/String;', '->mSearchFeatureProvider:',
                 'IndexingThrottle;->isIndexingComplete('):
    if required not in fragment:
        raise SystemExit('Missing Settings search dependency: '+required)
if 'refreshSearchAfterExclusions' in fragment and not fragment.endswith(helper):
    raise SystemExit('Unexpected Settings refresh helper')
start=text.index('.method public onPostExecute(Ljava/lang/Void;)V')
end=text.index('.end method',start)
method=text[start:end]
digest=hashlib.sha256(method.encode()).hexdigest()
if digest=='22d67210290cf3b2785444474e48d013d332bdc99b4b8c05709c46350679cd4a' and fragment.endswith(helper):
    sys.exit(0)
if digest!='f22aa957eeb018c19e813ea0646e39c9d3e36498061fa98790129cc916f43a7c':
    raise SystemExit('Unexpected exclusion task callback')

# The original weak callback is still in p0 on successful delivery.
# Leave its exception handler and all other indexing callbacks alone.
# Reload without synthesizing a keystroke or resetting the typing timestamp.
anchor='    return-void\n\n    :goto_0'
refresh=f"""    instance-of v0, p0, L{owner};

    if-eqz v0, :refresh_done

    check-cast p0, L{owner};

    invoke-virtual {{p0}}, Landroidx/fragment/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :refresh_done

    invoke-virtual {{p0}}, Landroidx/fragment/app/Fragment;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :refresh_done

    invoke-virtual {{v0}}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :refresh_done

    invoke-virtual {{p0}}, L{owner};->refreshSearchAfterExclusions()V

    :refresh_done
"""
if method.count(anchor)!=1:
    raise SystemExit('Missing successful return')
if not fragment.endswith(helper):
    source(owner).write_text(fragment+helper)
updated=method.replace(anchor,refresh+anchor)
path.write_text(text[:start]+updated+text[end:])
