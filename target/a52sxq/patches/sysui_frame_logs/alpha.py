"""Skip log-only float formatting when the existing logger would return."""
from pathlib import Path
import re, sys

base = Path(sys.argv[1])
phone = 'com/android/systemui/statusbar/phone/'
logger = phone + 'KeyguardStatusBarViewAlphaVisibilityLogger'
ctrl = phone + 'KeyguardStatusBarViewController'
panel = 'com/android/systemui/shade/NotificationPanelViewController'
check = '    invoke-static {}, Lcom/android/systemui/util/DeviceType;->isEngOrUTBinary()Z'
changed = {}

def target(name, signature):
    path, = base.glob('smali*/' + name + '.smali')
    text = changed[path] if path in changed else path.read_text()
    method, = re.findall(r'^\.method [^\n]+ ' + re.escape(signature) + r'\n.*?^\.end method$', text, re.S | re.M)
    return path, text, method

def require(test):
    if not test:
        raise SystemExit('Unexpected keyguard alpha logging code')

_, _, body = target(logger, 'printDebugLog$default(L' + logger + ';Ljava/lang/String;)V')
require(check + '\n\n    move-result v0\n\n    if-nez v0, ' in body and '    return-void' in body)
# getFloat2Txt already creates a fresh one-element Object[] for String.format.
path, text, body = target(logger, 'getFloat2Txt(F)Ljava/lang/String;')
copy = """    const/4 v0, 0x1

    invoke-static {p0, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

"""
array = '    filled-new-array {p0}, [Ljava/lang/Object;\n\n    move-result-object p0\n\n'
fmt = '    const-string v0, "%.2f"\n\n    invoke-static {v0, p0}, Ljava/lang/String;->format'
require(array + copy + fmt in body or array + fmt in body)
changed[path] = text.replace(body, body.replace(copy, ''))

for name, method, prefix, arg, receiver, resume in (
        (ctrl, 'setAlpha', 'explicitAlpha:', 'p1', 'v0', 'updateViewState'),
        (ctrl, 'setAlphaByCommunal', 'explicitAlphaByCommunal:', 'v0', 'p1', 'updateViewState'),
        (panel, 'onDragDownAmountChanged', 'draggedFraction:', 'p1', 'v0', 'updateClock$1')):
    path, text, body = target(name, method+'(F)V')
    # v1 is overwritten by the prefix and dead at the continuation.
    block = f"""    invoke-static {{{arg}}}, L{logger};->getFloat2Txt(F)Ljava/lang/String;

    move-result-object {arg}

    const-string v1, "{prefix}"

    invoke-virtual {{v1, {arg}}}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object {arg}

    invoke-static {{{receiver}, {arg}}}, L{logger};->printDebugLog$default(L{logger};Ljava/lang/String;)V"""
    end = f'    invoke-virtual {{p0}}, L{name};->{resume}()V\n\n    return-void\n.end method'
    require(body.count(block) == 1 and body.endswith(end))
    labels = body.split(block)[1][:-len(end)].split()
    require(labels and all(label.startswith(':') for label in labels))
    guard = check + '\n\n    move-result v1\n\n    if-eqz v1, ' + labels[-1] + '\n\n'
    if guard + block not in body:
        require(check not in body)
        changed[path] = text.replace(body, body.replace(block, guard + block))
for path, text in changed.items():
    if path.read_text() != text:
        path.write_text(text)
