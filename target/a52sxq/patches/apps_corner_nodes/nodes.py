"""Reuse the constant parsed path only when first selecting normal geometry."""
from pathlib import Path
import hashlib,sys
owner = 'androidx/appcompat/util/SeslRoundedCorner$SeslRoundedChunkingDrawable'
nodes = '[Landroidx/core/graphics/PathParser$PathDataNode;'
file, = Path(sys.argv[1]).glob('smali*/'+owner+'.smali')
text = file.read_text()
if text.count('# instance fields') != 1:
    raise SystemExit('Unknown corner field layout')
a = text.index('.method public final draw(Landroid/graphics/Canvas;)V')
b = text.index('.end method',a)
draw = text[a:b]
digest = lambda body: hashlib.sha256(body.encode()).hexdigest()
field = '.field private static volatile sNormalCornerNodes:'+nodes
hashes = {
    '63505ed21cc2851e28c026167805ff6d46357482ef085f88a1cf938815b5ccf8':'ceb476643419924a41e612057baef66ad70bc3ff1e7f1139d420d373754b9a8e',
    'b63d6202750f93a6542704e9a42f9635078a6ad5b401db45ec0db379b9da3a56':'26248f357253484fb588d4223490c3ccade18d95fb6650828a15a6637cf10b86',
}
# Only this drawable uses its instance nodes. Keep both references private.
# The verified nodesToPath implementation writes scratch storage only.
node, = Path(sys.argv[1]).glob('smali*/androidx/core/graphics/PathParser$PathDataNode.smali')
if hashlib.sha256(node.read_bytes()).hexdigest() != '079e3a4167e394db652c47f095f65c3d65cb23e60e5567ab8d7bf4446f1586a9':
    raise SystemExit('Unknown Settings path node reader')
shared = {'ceb476643419924a41e612057baef66ad70bc3ff1e7f1139d420d373754b9a8e': '94e15cd0e75743b1620d584b39e179433a9b6eed5f65b074bdd8db1b5fa97d90', '26248f357253484fb588d4223490c3ccade18d95fb6650828a15a6637cf10b86': 'd3f9710d36f51c1e18dfaca50f7e5651155e71e8514f9451d770d0856ce63809'}
instance = 'mPathDataNodes:'+nodes
if digest(draw) in shared.values() and text.count(field)==1 and '.field private '+instance in text:
    sys.exit(0)
if text.count('.field public '+instance)!=1:
    raise SystemExit('Unknown instance field')
if digest(draw) not in hashes and digest(draw) not in shared:
    raise SystemExit('Unknown Settings corner path implementation')
# v8 compares clamped radius / half the shorter canvas dimension with .5.
# At or below .5 both curve factors are 1 and both spans clamp to
# 128.19. Prefer the original per-instance nodes even after a resize.
# v25 is local. The two parameters use /from16 and /range.
anchor = '    cmpl-float v8, v5, v7\n'
lookup = f"""
    iget-object v10, v0, L{owner};->mPathDataNodes:{nodes}

    if-nez v10, :corner_ready

    const/16 v25, 0x0

    if-gtz v8, :corner_build

    cmpl-float v10, v1, v6

    if-lez v10, :corner_build

    const/16 v25, 0x1

    sget-object v10, L{owner};->sNormalCornerNodes:{nodes}

    if-eqz v10, :corner_build

    iput-object v10, v0, L{owner};->mPathDataNodes:{nodes}

    :corner_ready
    move/from16 v22, v4

    const/high16 v23, 0x42c80000    # 100.0f

    goto/16 :goto_1

    :corner_build
"""
assign = f'    iput-object v2, v0, L{owner};->mPathDataNodes:{nodes}\n'
# Publish only after parsing is complete. Paths and transforms stay local.
publish = f"""
    if-eqz v25, :corner_assign

    sput-object v2, L{owner};->sNormalCornerNodes:{nodes}

    :corner_assign
"""
if digest(draw) in shared:
    # Upgrade a staged .219 drawable that already copies in both directions.
    if text.count(field)!=1:
        raise SystemExit('Missing Settings corner cache')
    new = draw
    for reg, result in [('v10','v10'), ('v2','v3')]:
        copy = f'    invoke-static {{{reg}}}, Landroidx/core/graphics/PathParser;->deepCopyNodes({nodes}){nodes}\n\n    move-result-object {result}\n\n'
        new = new.replace(copy,'')
    new = new.replace('sput-object v3,','sput-object v2,')
    expected = shared[digest(draw)]
else:
    if 'sNormalCornerNodes' in text:
        raise SystemExit('Unexpected cache field')
    new = draw.replace('.locals 25','.locals 26').replace(anchor,anchor+lookup).replace(assign,publish+assign)
    expected = shared[hashes[digest(draw)]]
    text = text.replace('# instance fields','# static fields\n'+field+'\n\n# instance fields',1)
if digest(new)!=expected:
    raise SystemExit('Unexpected generated Settings corner code')
file.write_text(text.replace(draw,new).replace('.field public '+instance,'.field private '+instance))
