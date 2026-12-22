"""Defer FaceWidget preview notification until editor entry for expanded cards."""
from pathlib import Path
import sys

base = 'com/android/systemui/facewidget/plugin/PluginFaceWidgetManager'
listener = 'L' + base + '$1;'
owner = 'L' + base + ';'
path, = Path(sys.argv[1]).glob('smali*/' + base + '$1.smali')
src = path.read_text()
field = 'k4PendingEditorPreview:Z'
if field in src:
    if src.count(field) != 6:
        raise ValueError('Incomplete editor guard')
    sys.exit(0)

def inject(method, code):
    global src
    anchor = '.method public final ' + method + 'V\n    .locals 0\n'
    if src.count(anchor) != 1:
        raise ValueError(method)
    src = src.replace(anchor, anchor.replace('.locals 0', '.locals 1') + code)

anchor = '.field public final synthetic this$0:' + owner
if src.count(anchor) != 1:
    raise ValueError('Unexpected FaceWidget listener')
src = src.replace(anchor, '.field private ' + field + '\n\n' + anchor)
inject('onTouchDownStarted()', f'''
    iget-object v0, p0, {listener}->this$0:{owner}
    iget-object v0, v0, {owner}->mKeyguardUpdateMonitorLazy:Ldagger/Lazy;
    invoke-interface {{v0}}, Ldagger/Lazy;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/android/keyguard/KeyguardUpdateMonitor;
    invoke-virtual {{v0}}, Lcom/android/keyguard/KeyguardUpdateMonitor;->isNowBarExpandMode()Z
    move-result v0
    iput-boolean v0, p0, {listener}->{field}
    if-eqz v0, :k4_normal
    return-void
    :k4_normal
''')
inject('onTouchDownCanceled()', f'''
    iget-boolean v0, p0, {listener}->{field}
    if-eqz v0, :k4_normal
    const/4 v0, 0x0
    iput-boolean v0, p0, {listener}->{field}
    return-void
    :k4_normal
''')
inject('onAnimationStarted(Z)', f'''
    iget-boolean v0, p0, {listener}->{field}
    if-eqz v0, :k4_normal
    const/4 v0, 0x0
    iput-boolean v0, p0, {listener}->{field}
    if-eqz p1, :k4_normal
    iget-object v0, p0, {listener}->this$0:{owner}
    iget-object v0, v0, {owner}->mFaceWidgetPlugin:Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView;
    if-eqz v0, :k4_normal
    invoke-interface {{v0}}, Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView;->onStartingEditModeTouchDownStarted()V
    :k4_normal
''')
path.write_text(src)
