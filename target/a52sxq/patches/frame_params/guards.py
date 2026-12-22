"""Defer per-frame log formatting until the relevant tag has DEBUG enabled."""
from pathlib import Path
import re, sys

root = Path(sys.argv[1])
changes = {}

def gate(tag, path, signature, start, end, a, b):
    file, = root.glob('smali*/' + path + '.smali')
    text = changes[file] if file in changes else file.read_text()
    body, = re.findall(r'^\.method [^\n]+ ' + re.escape(signature) + r'\n.*?^\.end method$', text, re.M | re.S)
    guard = f"""    const-string {a}, "{tag}"

    const/4 {b}, 0x3

    invoke-static {{{a}, {b}}}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result {b}

    if-eqz {b}, :skip_frame_message

"""
    label = '    :skip_frame_message\n'
    old = body.replace(guard, '').replace(label, '')
    i = old.index(start)
    if signature.startswith("semSet") and not old[:i].rstrip().endswith("iput-object p2, p0, Landroid/view/View;->mRoundedCornerOffset:Landroid/util/Pair;"):
        raise SystemExit("Corner offset must be saved before logging")
    j = old.index(end, i)
    block = old[i:j]
    calls = re.findall(r'invoke-\w+ \{[^}]*\}, (\S+)', block)
    if (not calls or not calls[-1].startswith('Landroid/util/Log;->')
            or any(not c.startswith('Ljava/lang/StringBuilder;->') for c in calls[:-1])
            or re.search(r'^    (?!new-instance|invoke-|move-result-object|iget|const-string)\S', block, re.M)):
        raise SystemExit('Unexpected frame log in ' + path)
    new = old[:i] + guard + block + label + old[j:]
    if body not in (old, new):
        raise SystemExit('Partial frame log guard in ' + path)
    changes[file] = text.replace(body, new)

for tag in ('ProSatuationFilter', 'BlurFilter', 'CurveFilter'):
    gate(tag, 'com/samsung/android/graphics/imagefilter/filters/' + tag, 'printParams()V',
         '    new-instance v0, Ljava/lang/StringBuilder;', '    return-void', 'v0', 'v1')

# The setter already saved p2 before the message. In the draw path v0
# still holds the message prefix and the drawable load overwrites it.
gate('View', 'android/view/View', 'semDrawRoundedCorner(Landroid/graphics/Canvas;)V',
     '    const-string v1, "View"', '    iget-object v0, p0, Landroid/view/View;->mTopLeftRound:', 'v1', 'v2')
gate('View', 'android/view/View', 'semSetRoundedCorners(ILandroid/util/Pair;)V',
     '    new-instance p1, Ljava/lang/StringBuilder;', '    return-void', 'p1', 'p2')

for file, text in changes.items():
    if file.read_text() != text:
        file.write_text(text)
