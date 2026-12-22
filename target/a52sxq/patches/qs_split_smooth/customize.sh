# See module.prop.
SYSTEMUI="priv-app/SystemUI/SystemUI.apk"
DECODE_APK "system_ext" "$SYSTEMUI" || ABORT "qs_split_smooth: failed to decode $SYSTEMUI"
python3 - "$APKTOOL_DIR/system_ext/$SYSTEMUI" << 'PYEOF' || ABORT "qs_split_smooth: smali patch failed"
import glob, os, sys
root = sys.argv[1]
def one(path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, (path, hits)
    return hits[0]

# 1. The tile panel's fade mask: an offscreen layer + DstIn gradient over the whole panel, re-rendered every frame.
#    Its visible job is to hide tiles that scroll up under the header (clock, edit, power, settings): with the mask
#    simply removed (first version of this patch, 9.3.133-9.3.137) scrolled tiles were drawn over the header. It is
#    replaced by a plain canvas clip at the header's lower edge (class TilePanelClip): no layer, no blending.
CLIP = "Lcom/android/systemui/samsung/common/TilePanelClip;"
MOD = "Landroidx/compose/ui/Modifier;"
BRUSH = "Landroidx/compose/ui/graphics/Brush;"
DC = "Landroidx/compose/ui/graphics/drawscope/CanvasDrawScope$drawContext$1;"
TR = "Landroidx/compose/ui/graphics/drawscope/CanvasDrawScopeKt$asDrawTransform$1;"
LNDS = "Landroidx/compose/ui/node/LayoutNodeDrawScope;"
p = one("com/android/systemui/samsung/quicksetting/ui/panel/QuickSettingTilePanelKt.smali")
s = open(p).read()
fade = ("    invoke-static {v12, v1}, Lcom/android/systemui/samsung/common/FadeMaskKt;->fadingEdge("
        "Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Brush;)Landroidx/compose/ui/Modifier;\n\n"
        "    move-result-object v1\n")
bare = "    move-object/from16 v13, v16\n\n    move-object v1, v12\n"           # what the first version of this patch left
clip = "    invoke-static {v12, v1}, %s->of(%s%s)%s\n\n    move-result-object v1\n" % (CLIP, MOD, BRUSH, MOD)
if clip not in s:
    # the APIs the clip class calls
    for path, needle in (("androidx/compose/ui/graphics/LinearGradient.smali", ".field public final stops:Ljava/util/List;"),
                         ("androidx/compose/ui/node/LayoutNodeDrawScope.smali", ".method public final getDrawContext()" + DC),
                         ("androidx/compose/ui/node/LayoutNodeDrawScope.smali", ".method public final drawContent()V"),
                         ("androidx/compose/ui/graphics/drawscope/CanvasDrawScope$drawContext$1.smali", ".method public final getSize-NH-jbRc()J"),
                         ("androidx/compose/ui/graphics/drawscope/CanvasDrawScope$drawContext$1.smali", ".field public final transform:" + TR),
                         ("androidx/compose/ui/graphics/drawscope/CanvasDrawScopeKt$asDrawTransform$1.smali", "clipRect-N_I0leg(FFFFI)V"),
                         ("androidx/compose/ui/graphics/Canvas.smali", ".method public abstract save()V"),
                         ("androidx/compose/ui/graphics/Canvas.smali", ".method public abstract restore()V"),
                         ("androidx/compose/ui/graphics/ClipOp.smali", "Intersect:I"),
                         ("androidx/compose/ui/draw/DrawModifierKt.smali", "drawWithContent(%sLkotlin/jvm/functions/Function1;)%s" % (MOD, MOD))):
        assert needle in open(one(path)).read(), (path, needle)
    assert "Landroidx/compose/ui/graphics/Brush$Companion;->verticalGradient-8A-3gB4$default(" in s, "QuickSettingTilePanel fade brush changed"
    if s.count(fade) == 1:
        s = s.replace(fade, clip)
    else:
        assert s.count(fade) == 0 and s.count(bare) == 1, "QuickSettingTilePanel fadingEdge call site changed"
        s = s.replace(bare, "    move-object/from16 v13, v16\n\n" + clip)
    open(p, "w").write(s)
    print("  - QuickSettingTilePanel: fade mask replaced by a plain clip below the header")
one("com/android/systemui/samsung/common/FadeMaskKt.smali")
# classes3.dex (the panel code) has 8 method ids left; the class goes into the dex that holds kotlinx.coroutines (roomy)
dexroot = one("kotlinx/coroutines/flow/ReadonlyStateFlow.smali").split("/kotlinx/coroutines/")[0]
os.makedirs(dexroot + "/com/android/systemui/samsung/common", exist_ok=True)
open(dexroot + "/com/android/systemui/samsung/common/TilePanelClip.smali", "w").write(""".class public final %(CLIP)s
.super Ljava/lang/Object;
.source "TilePanelClip.java"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final brush:%(BRUSH)s


# direct methods
.method public constructor <init>(%(BRUSH)s)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, %(CLIP)s->brush:%(BRUSH)s

    return-void
.end method

# Stands in for FadeMaskKt.fadingEdge on the Quick Settings tile panel. The fade was an offscreen layer plus a DstIn
# gradient over the whole panel on every frame; its job was to hide tiles that scroll up under the header (clock, edit,
# power, settings). The same gradient brush tells where the header ends (stop 1 = header height / panel height + 0.01),
# so the panel is clipped there instead: no layer, no blending.
.method public static of(%(MOD)s%(BRUSH)s)%(MOD)s
    .locals 1

    new-instance v0, %(CLIP)s

    invoke-direct {v0, p1}, %(CLIP)s-><init>(%(BRUSH)s)V

    invoke-static {p0, v0}, Landroidx/compose/ui/draw/DrawModifierKt;->drawWithContent(%(MOD)sLkotlin/jvm/functions/Function1;)%(MOD)s

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    check-cast p1, %(LNDS)s

    iget-object v0, p0, %(CLIP)s->brush:%(BRUSH)s

    const/4 v6, 0x0

    instance-of v1, v0, Landroidx/compose/ui/graphics/LinearGradient;

    if-eqz v1, :plain

    check-cast v0, Landroidx/compose/ui/graphics/LinearGradient;

    iget-object v0, v0, Landroidx/compose/ui/graphics/LinearGradient;->stops:Ljava/util/List;

    if-eqz v0, :plain

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :plain

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :plain

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v6

    const v1, 0x3c23d70a    # 0.01f

    sub-float/2addr v6, v1

    invoke-virtual {p1}, %(LNDS)s->getDrawContext()%(DC)s

    move-result-object v0

    invoke-virtual {v0}, %(DC)s->getSize-NH-jbRc()J

    move-result-wide v1

    long-to-int v3, v1

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    const/16 v3, 0x20

    ushr-long/2addr v1, v3

    long-to-int v3, v1

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    mul-float/2addr v6, v8

    const/4 v5, 0x0

    cmpg-float v3, v6, v5

    if-lez v3, :plain

    cmpl-float v3, v6, v8

    if-gez v3, :plain

    sget v9, Landroidx/compose/ui/graphics/ClipOp;->Intersect:I

    invoke-virtual {v0}, %(DC)s->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v3

    invoke-interface {v3}, Landroidx/compose/ui/graphics/Canvas;->save()V

    iget-object v4, v0, %(DC)s->transform:%(TR)s

    invoke-virtual/range {v4 .. v9}, %(TR)s->clipRect-N_I0leg(FFFFI)V

    invoke-virtual {p1}, %(LNDS)s->drawContent()V

    invoke-interface {v3}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    goto :done

    :plain
    invoke-virtual {p1}, %(LNDS)s->drawContent()V

    :done
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
""" % dict(CLIP=CLIP, MOD=MOD, BRUSH=BRUSH, DC=DC, TR=TR, LNDS=LNDS))
print("  - helper TilePanelClip")

# 2. Scene graphicsLayer (alpha, translation): ModulateAlpha instead of the default offscreen compositing.
p = one("com/android/systemui/samsung/quicksetting/ui/SecQuickSettingScene$Content$1$2$2$1.smali")
s = open(p).read()
anchor = "    invoke-virtual {p1, v0}, Landroidx/compose/ui/graphics/ReusableGraphicsLayerScope;->setAlpha(F)V\n"
if "setCompositingStrategy-aDBOjCE" not in s:
    assert s.count(anchor) == 1 and "alphaOfScene" in s, "SecQuickSettingScene layer lambda changed"
    s = s.replace(anchor, anchor +
        "\n    sget v0, Landroidx/compose/ui/graphics/CompositingStrategy;->ModulateAlpha:I\n\n"
        "    invoke-virtual {p1, v0}, Landroidx/compose/ui/graphics/ReusableGraphicsLayerScope;->setCompositingStrategy-aDBOjCE(I)V\n")
    open(p, "w").write(s)
    print("  - SecQuickSettingScene: ModulateAlpha")
PYEOF
LOG "- Split Quick Settings: tile panel clipped below the header instead of an offscreen fade mask, scene layer uses ModulateAlpha"
unset SYSTEMUI
