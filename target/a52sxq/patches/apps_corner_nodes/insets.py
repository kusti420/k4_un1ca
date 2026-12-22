"""Skip only the inset fill when the helper has no insets."""
import hashlib
from pathlib import Path
import sys

owner = 'androidx/appcompat/util/SeslRoundedCorner'
file, = Path(sys.argv[1]).glob('smali*/'+owner+'.smali')
src = file.read_text()
start = src.index('.method public final drawRoundedCornerInternal$1(Landroid/graphics/Canvas;)V')
end = src.index('.end method', start)
body = src[start:end]
digest = hashlib.sha256(body.encode()).hexdigest()
if digest == '76cbf1567496a2de100d534b3875752a2616003d6f4a5fc873a9b87e713c1839':
    sys.exit(0)
if digest != '5f09679852f2cfea8a080d075020eeaac80c33ad696efccdb566d2e465f85245':
    raise SystemExit('Unknown Settings inset draw method')

# The four drawable calls have completed. Every remaining drawRect requires
# mInsets. The view overload used in Apps leaves that field null.
anchor = '    :cond_7\n'
guard = f"""    iget-object v2, p0, L{owner};->mInsets:Landroidx/core/graphics/Insets;

    if-eqz v2, :cond_b

"""
new = body.replace(anchor, anchor + guard)
file.write_text(src[:start] + new + src[end:])
