"""Pass the calculated canvas blur bounds to setSize without a temporary Rect."""
from pathlib import Path
import hashlib, re, sys

path, = Path(sys.argv[1]).glob('smali*/android/view/View.smali')
src = path.read_text()
helper, draw = re.findall(r'^\.method private blacklist (?:calculateClippingRect|drawBlurEffect)\(.*?^\.end method\n', src, re.S | re.M)
# Exact .212 and .218 methods. The offset helper and live registers must match.
digest = hashlib.sha256((helper + draw).encode()).hexdigest()
if digest == 'b769123affab0cd1de42cb4addb9e5b2aa0372c5e01e7f009c70a9d0579682be':
    sys.exit(0)
if digest != '648879721e2bf534e1a435c0552134c4cf2aceb21bf303a82a356a7aa447bfae':
    raise SystemExit('Unknown canvas blur bounds implementation')

a = draw.index('    invoke-direct {v6, v8, v9, v1, v7}, Landroid/view/View;->calculateClippingRect')
b = draw.index('    iget-object v1, v6, Landroid/view/View;->mImageFilter:', a)
# v8/v9 are width/height. Positive offset uses the origin, otherwise
# translate the right and bottom edges by the existing v1/v7 origin.
new = draw[:a] + """    invoke-direct {v6}, Landroid/view/View;->getBlurRadiusOffset()I

    move-result v10

    if-lez v10, :blur_translate_bounds

    const/4 v1, 0x0

    const/4 v7, 0x0

    goto :blur_apply_bounds

    :blur_translate_bounds
    add-int/2addr v8, v1

    add-int/2addr v9, v7

    :blur_apply_bounds
    iget-object v10, v6, Landroid/view/View;->mImageFilter:Lcom/samsung/android/graphics/RenderEffectImageFilter;

    invoke-virtual {v10, v1, v7, v8, v9}, Lcom/samsung/android/graphics/RenderEffectImageFilter;->setSize(IIII)V

""" + draw[b:]
if hashlib.sha256((helper + new).encode()).hexdigest() != 'b769123affab0cd1de42cb4addb9e5b2aa0372c5e01e7f009c70a9d0579682be':
    raise SystemExit('Unexpected canvas blur edit')
path.write_text(src.replace(draw, new))
