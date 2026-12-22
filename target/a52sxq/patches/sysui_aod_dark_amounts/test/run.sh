#!/usr/bin/env bash
# Exercise the real generator on the relevant donor instructions.
set -euo pipefail
cd "$(dirname "$0")/.."
APKTOOL_DIR=$(mktemp -d)
trap 'rm -rf "$APKTOOL_DIR"' EXIT
file="$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk/smali_classes2/com/android/systemui/facewidget/plugin/FaceWidgetContainerWrapper.smali"
mkdir -p "$(dirname "$file")"
C=Lcom/android/systemui/facewidget/plugin/FaceWidgetContainerWrapper\;
P=Lcom/android/systemui/plugins/keyguardstatusview/PluginKeyguardStatusView\;
cat > "$file" <<EOF
.class public final $C
.super Ljava/lang/Object;
.field public mPluginKeyguardStatusView:$P
.method public final initPlugin(${P}Landroid/view/View;Ljava/util/List;)V
    .locals 6

    iput-object p1, p0, ${C}->mPluginKeyguardStatusView:$P
    return-void
.end method
.method public final setDarkAmounts(FF)V
    .locals 1
    iget-object v0, p0, ${C}->mPluginKeyguardStatusView:$P
    :start
    invoke-interface {v0, p1, p2}, ${P}->setDarkAmounts(FF)V
    :end
    .catchall {:start .. :end} :failed
    return-void
    :failed
    iget-object v0, p0, ${C}->mPluginKeyguardStatusView:$P
    invoke-interface {v0, p2}, ${P}->setDarkAmount(F)V
    return-void
.end method
EOF
DECODE_APK() { :; }
ABORT() { exit 1; }
source customize.sh
cp "$file" "$APKTOOL_DIR/once"
source customize.sh
cmp "$file" "$APKTOOL_DIR/once"
python3 - "$file" <<'PY'
from pathlib import Path
import sys
s = Path(sys.argv[1]).read_text()
init, frame = s.split('.method public final setDarkAmounts')
# Link each simulated state transition to the emitted smali.
scoped = 'iput-object v0, p0,' in init and '->mNoDarkAmounts:' in init
def attach(plugin):
    global active, cache
    active = plugin
    if scoped:
        cache = [None]
def draw(error=None, during=None):
    holder, plugin = cache, active
    if plugin is None:
        return ''
    if holder[0] is plugin:
        return 'single'
    if during:
        during()
    if error == 'link':
        (holder if scoped else cache)[0] = plugin
    return 'both then single' if error else 'both'
cache = [None]
a, b = object(), object()
attach(a)
assert draw('link') == 'both then single' and draw() == 'single'
attach(None)
assert cache[0] is None, 'detached plugin retained'
assert draw() == ''
attach(a)
assert draw('link', lambda: attach(b)) == 'both then single'
assert cache[0] is None and draw() == 'both'
assert draw('other') == 'both then single' and draw() == 'both'
assert draw('link', lambda: attach(None)) == 'both then single' and cache[0] is None
attach(a)
assert draw('link', lambda: attach(a)) == 'both then single' and draw() == 'both'
assert draw('link') == 'both then single'
attach(b)
assert cache[0] is None and draw() == 'both'
def ordered(code, *ops):
    for op in ops:
        code = code[code.index(op) + len(op):]
ordered(init, '.field private volatile mNoDarkAmounts:Ljava/util/concurrent/atomic/AtomicReference;',
        'initPlugin(', 'new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;',
        'invoke-direct {v0}', '-><init>()V', 'iput-object p1, p0,', '->mPluginKeyguardStatusView:',
        'iput-object v0, p0,', '->mNoDarkAmounts:')
ordered(frame, 'iget-object v2, p0,', '->mNoDarkAmounts:', 'if-eqz v2, :sec_ext_ret',
        'iget-object v0, p0,', '->mPluginKeyguardStatusView:', 'if-eqz v0, :sec_ext_ret',
        'invoke-virtual {v2}', '->get()Ljava/lang/Object;', 'move-result-object v1',
        'if-eq v1, v0, :sec_ext_single', 'invoke-interface {v0, p1, p2}', '->setDarkAmounts(FF)V',
        '.catchall', 'return-void', 'instance-of v1, v1, Ljava/lang/IncompatibleClassChangeError;',
        'if-eqz v1, :sec_ext_single', 'invoke-virtual {v2, v0}', '->set(Ljava/lang/Object;)V',
        ':sec_ext_single', 'invoke-interface {v0, p2}', '->setDarkAmount(F)V', ':sec_ext_ret')
assert frame.count('->mNoDarkAmounts:') == 1 and 'iput-object' not in frame.split('.end method')[0]
print('PASS attachment lifecycle and late callbacks')
PY
