# See module.prop. Compose tile panel of the S26 Ultra SystemUI: what recomposed on every Quick Settings open, and why
# (composition trace on 9.3.137, `cmd statusbar composition-tracing enable` + atrace view, split layout, 250 ms pull):
#
#   frame 2 of the pull (~50 ms): the scene's isPresenting flips to true. SpannableGridTile copies it into the tile
#     scope (a plain boolean), QuickTileBoxItem collects it, and QuickTile / QuickTileBoxItemLayout use it as a remember
#     key and return a null icon while it is false: all 9 tiles + 15 tile-box items recomposed and loaded their icons
#     again. In the same frame SeeThroughContainer recomposed because it reads `collapsed`; its content lambda is a new
#     object on every run, so ComposableLambdaImpl.update invalidated the whole scene under it.
#   ~+100 ms: the tiles' state collection (collectAsStateWithControl, gated by isPresenting) restarts; the state flow
#     re-registers the QSTile callback, which answers with `state.copy()`. QSTile.State has no equals(), so every copy
#     counted as a change: every tile recomposed again, unchanged or not.
#   expansion 1.0: QuickTile's derived "fully expanded" flag is a remember key of the icon (static picture while the
#     panel moves, Lottie/animated drawable once it is open): all 9 tiles recomposed and loaded icons a third time,
#     although only Lottie/animated icons have a second picture.
#
# 1. Tile scope / tile-box item: the icon's "presenting" input is constant true (helper QuickTilePresenting.of). Icons
#    stay loaded while the panel is closed. The gate of the state collection is NOT touched: a first version made it
#    constant too and the tiles then stayed listening with the panel closed (CustomTile services bound for good).
# 2. collectAsStateWithControl: a QSTile.State that equals the one already shown (State.copyTo's own change test, the
#    one QSTileImpl uses before it notifies) is not written to the Compose state.
# 3. QuickTile: the fully-expanded flag is read only for icons that have two pictures (anything but a plain
#    ResourceIcon / DrawableIcon, directly or from the state's icon supplier).
# 4. SeeThroughContainer: the content lambda is remembered per (content, scope).
SYSTEMUI="priv-app/SystemUI/SystemUI.apk"
DECODE_APK "system_ext" "$SYSTEMUI" || ABORT "qs_open_recompose: failed to decode $SYSTEMUI"
python3 - "$APKTOOL_DIR/system_ext/$SYSTEMUI" << 'PYEOF' || ABORT "qs_open_recompose: smali patch failed"
import glob, os, re, sys
root = sys.argv[1]
MARK = "# qs_open_recompose"
Q = "com/android/systemui/samsung/quicksetting/"
VM = "L" + Q + "ui/panel/QuickSettingSceneViewModel;"
RSF = "Lkotlinx/coroutines/flow/ReadonlyStateFlow;"
HP = "L" + Q + "ui/tiles/QuickTilePresenting;"
STATE = "Landroidx/compose/runtime/State;"
COMPOSER = "Landroidx/compose/runtime/Composer;"
TSTATE = "Lcom/android/systemui/plugins/qs/QSTile$State;"
ICON = "Lcom/android/systemui/qs/tileimpl/QSTileImpl$"

def one(path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, (path, hits)
    return hits[0]

def has(path, *needles):
    s = open(one(path)).read()
    for n in needles:
        assert n in s, (path, n)

# --- helper class ----------------------------------------------------------------------------------------------------
for c in ("ResourceIcon", "DrawableIcon", "DrawableIconWithRes"):
    one("com/android/systemui/qs/tileimpl/QSTileImpl$%s.smali" % c)
has("com/android/systemui/plugins/qs/QSTile$State.smali",
    ".field public icon:Lcom/android/systemui/plugins/qs/QSTile$Icon;", ".field public iconSupplier:Ljava/util/function/Supplier;",
    ".method public copyTo(%s)Z" % TSTATE)
has("kotlinx/coroutines/flow/ReadonlyStateFlow.smali", ".method public constructor <init>(Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/Job;)V")
has("kotlinx/coroutines/flow/StateFlowKt.smali", ".method public static final MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlowImpl;")
has(Q + "ui/panel/QuickSettingSceneViewModel.smali", ".field public final isPresenting:" + RSF)
# classes3.dex (the tile code) has 8 method ids left: the helper goes into the dex that holds kotlinx.coroutines (roomy)
dexroot = one("kotlinx/coroutines/flow/ReadonlyStateFlow.smali").split("/kotlinx/coroutines/")[0]
os.makedirs(dexroot + "/" + Q + "ui/tiles", exist_ok=True)
open(dexroot + "/" + Q + "ui/tiles/QuickTilePresenting.smali", "w").write(""".class public final %(HP)s
.super Ljava/lang/Object;
.source "QuickTilePresenting.java"


# static fields
.field public static final ALWAYS:%(RSF)s


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlowImpl;

    move-result-object v0

    new-instance v1, %(RSF)s

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, %(RSF)s-><init>(Lkotlinx/coroutines/flow/StateFlow;Lkotlinx/coroutines/Job;)V

    sput-object v1, %(HP)s->ALWAYS:%(RSF)s

    return-void
.end method

# The "presenting" input of a tile's icon. The scene's isPresenting flips false -> true when a pull starts; with it
# every tile dropped its icon while the panel was closed and loaded it again inside the first frames of the pull.
.method public static of(%(VM)s)%(RSF)s
    .locals 0

    sget-object p0, %(HP)s->ALWAYS:%(RSF)s

    return-object p0
.end method

# True when the tile icon gives the same picture from getDrawable and getInvisibleDrawable (plain resource or
# drawable icon, also when it comes from the state's icon supplier): such a tile has nothing to swap when the panel
# reaches full expansion. Lottie and animated icons do (they play once the panel is open).
.method public static plainIcon(%(STATE)s)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :no

    invoke-interface {p0}, %(STATE)s->getValue()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, %(TSTATE)s

    if-eqz v2, :no

    check-cast v1, %(TSTATE)s

    iget-object v2, v1, %(TSTATE)s->iconSupplier:Ljava/util/function/Supplier;

    if-eqz v2, :state_icon

    invoke-interface {v2}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :state_icon

    move-object v1, v2

    goto :have_icon

    :state_icon
    iget-object v1, v1, %(TSTATE)s->icon:Lcom/android/systemui/plugins/qs/QSTile$Icon;

    if-eqz v1, :no

    :have_icon
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-class v2, %(ICON)sResourceIcon;

    if-eq v1, v2, :yes

    const-class v2, %(ICON)sDrawableIcon;

    if-eq v1, v2, :yes

    const-class v2, %(ICON)sDrawableIconWithRes;

    if-ne v1, v2, :no

    :yes
    const/4 v0, 0x1

    :no
    return v0
.end method
""" % dict(HP=HP, RSF=RSF, VM=VM, STATE=STATE, ICON=ICON, TSTATE=TSTATE))
print("  - helper QuickTilePresenting")

# --- 1. tile icons always presenting ---------------------------------------------------------------------------------
SITES = ["ui/base/spannablegrid/SpannableGridTileKt.smali", "ui/tilebox/QuickTileBoxItemKt.smali"]
# these gate the tile state collection (= QSTile listening) and must keep the real flow
GATES = ["ui/panel/QuickSettingTileGridKt.smali", "ui/tilebox/QuickTileBoxItemLayoutKt.smali",
         "ui/tiles/QuickTileKt.smali", "ui/tiles/CompanionQuickTileKt.smali"]
rx = re.compile(r"    iget-object (v\d+), (v\d+), " + re.escape(VM + "->isPresenting:" + RSF) + "\n")
call = HP + "->of(" + VM + ")" + RSF
collect = ("Landroidx/lifecycle/compose/FlowExtKt;->collectAsStateWithLifecycle(Lkotlinx/coroutines/flow/StateFlow;"
           "Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/MutableState;")
for site in SITES:
    p = one(Q + site)
    s = open(p).read()
    if call in s:
        assert not rx.search(s), site
        continue
    m = list(rx.finditer(s))
    assert len(m) == 1, (site, len(m))
    a, b = m[0].groups()
    assert int(b[1:]) < 16, (site, a, b)
    # the flow must go straight into collectAsStateWithLifecycle (a plain boolean for the icon), nothing else
    nxt = s[m[0].end():m[0].end() + 400]
    assert re.search(r"invoke-static \{%s, v\d+, v\d+\}, %s" % (a, re.escape(collect)), nxt), site
    s = s[:m[0].start()] + "    invoke-static {%s}, %s\n\n    move-result-object %s\n" % (b, call, a) + s[m[0].end():]
    open(p, "w").write(s)
for site in GATES:
    s = open(one(Q + site)).read()
    assert len(rx.findall(s)) == 1 and call not in s, site
print("  - tile icons: presenting input constant (%d sites)" % len(SITES))

# --- 2. collectAsStateWithControl: unchanged QSTile.State is not a change ---------------------------------------------
p = one("com/android/systemui/samsung/common/CollectStateKt$collectAsStateWithControl$1$1$1$1$1.smali")
s = open(p).read()
C5 = "Lcom/android/systemui/samsung/common/CollectStateKt$collectAsStateWithControl$1$1$1$1$1;"
old = (".method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;\n"
       "    .locals 0\n\n"
       "    iget-object p0, p0, %s->$state:Landroidx/compose/runtime/MutableState;\n\n"
       "    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V\n\n"
       "    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;\n\n"
       "    return-object p0\n"
       ".end method\n") % C5
if MARK not in s:
    assert s.count(old) == 1, "collectAsStateWithControl collector changed"
    new = (".method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;\n"
           "    .locals 2\n\n"
           "    iget-object p0, p0, %(C)s->$state:Landroidx/compose/runtime/MutableState;\n\n"
           "    %(M)s: the tile state flow re-sends state.copy() whenever it is collected again (every panel open) and\n"
           "    # QSTile.State has no equals(); State.copyTo reports whether anything differs (it also copies, a no-op then)\n"
           "    instance-of v0, p1, %(T)s\n\n    if-eqz v0, :set\n\n"
           "    invoke-interface {p0}, %(S)s->getValue()Ljava/lang/Object;\n\n    move-result-object v0\n\n"
           "    instance-of v1, v0, %(T)s\n\n    if-eqz v1, :set\n\n"
           "    if-eq v0, p1, :set\n\n"
           "    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;\n\n    move-result-object v1\n\n"
           "    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;\n\n    move-result-object p2\n\n"
           "    if-ne v1, p2, :set\n\n"
           "    check-cast v0, %(T)s\n\n"
           "    move-object v1, p1\n\n    check-cast v1, %(T)s\n\n"
           "    invoke-virtual {v1, v0}, %(T)s->copyTo(%(T)s)Z\n\n    move-result v0\n\n"
           "    if-nez v0, :set\n\n"
           "    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;\n\n    return-object p0\n\n"
           "    :set\n"
           "    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V\n\n"
           "    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;\n\n"
           "    return-object p0\n"
           ".end method\n") % dict(C=C5, M=MARK, T=TSTATE, S=STATE)
    s = s.replace(old, new)
    open(p, "w").write(s)
print("  - collectAsStateWithControl: unchanged tile state dropped")

# --- 3. QuickTile: fully-expanded flag only for icons with two pictures -----------------------------------------------
L0 = "L" + Q + "ui/tiles/QuickTileKt$$ExternalSyntheticLambda0;"
p = one(Q + "ui/tiles/QuickTileKt$$ExternalSyntheticLambda0.smali")
s = open(p).read()
if "f$1:" not in s:
    fld = ".field public synthetic f$0:%s\n" % STATE
    head = ("    iget-object p0, p0, %s->f$0:%s\n\n    invoke-interface {p0}, %s->getValue()Ljava/lang/Object;\n\n"
            "    move-result-object p0\n\n    check-cast p0, Ljava/lang/Number;\n" % (L0, STATE, STATE))
    assert (s.count(fld) == 1 and s.count(head) == 1 and s.count("    .locals 1\n") == 1
            and "cmpl-float p0, p0, v0" in s and "0x3f800000" in s), "QuickTile fully-expanded lambda changed"
    s = s.replace(fld, fld + "\n.field public synthetic f$1:%s\n" % STATE)
    s = s.replace(head, ("    iget-object v0, p0, %s->f$1:%s\n\n    invoke-static {v0}, %s->plainIcon(%s)Z\n\n    move-result v0\n\n"
                         "    if-eqz v0, :read_expansion\n\n    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;\n\n    return-object p0\n\n"
                         "    :read_expansion\n" % (L0, STATE, HP, STATE)) + head)
    open(p, "w").write(s)
p = one(Q + "ui/tiles/QuickTileKt.smali")
s = open(p).read()
put0 = "    iput-object v6, v2, %s->f$0:%s\n" % (L0, STATE)
put1 = "    iput-object v0, v2, %s->f$1:%s\n" % (L0, STATE)
if put1 not in s:
    assert s.count(put0) == 1, "QuickTile fully-expanded lambda site changed"
    i = s.index(put0)
    # v0 must be the tile's State<QSTile.State> here: the next use of v0 reads a QSTile$State from it, and nothing
    # writes v0 between the last join point before the site and that use
    use = ("    invoke-interface {v0}, %s->getValue()Ljava/lang/Object;\n\n    move-result-object v4\n\n"
           "    check-cast v4, %s\n" % (STATE, TSTATE))
    j = s.index(use, i)
    k = s.rindex("\n    :goto_", 0, i)
    assert j - i < 4000 and i - k < 20000, "QuickTile: tile state register not provable"
    wr = re.search(r"^    (?:move[\w/-]*|const[\w/-]*|[is]get[\w-]*|new-instance|check-cast|[\w-]+-(?:int|long|float|double)[\w/-]*|"
                   r"array-length|instance-of|a?get[\w-]*|new-array) v0\b", s[k:j], re.M)
    assert not wr, "QuickTile: v0 rewritten near the lambda site: " + wr.group(0)
    s = s.replace(put0, put0 + "\n" + put1)
    open(p, "w").write(s)
print("  - QuickTile: fully-expanded flag read only for Lottie/animated icons")

# --- 4. SeeThroughContainer: content lambda remembered ----------------------------------------------------------------
p = one(Q + "ui/base/seethrough/SeeThroughKt.smali")
s = open(p).read()
L3 = "L" + Q + "ui/base/seethrough/SeeThroughKt$$ExternalSyntheticLambda3;"
make = ("    new-instance %(R)s, %(L)s\n\n    invoke-direct {%(R)s}, Ljava/lang/Object;-><init>()V\n\n"
        "    iput-object v3, %(R)s, %(L)s->f$0:Lkotlin/jvm/functions/Function3;\n\n"
        "    iput-object v0, %(R)s, %(L)s->f$1:Lcom/android/compose/animation/scene/ContentScope;\n\n"
        "    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V\n\n")
tail = ("    const/16 v7, 0x36\n\n    const v8, 0x5444b33c\n\n"
        "    invoke-static {v8, v14, v6, v10, v7}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(")
old = make % dict(R="v6", L=L3) + tail
if MARK not in s:
    assert s.count(old) == 1, "SeeThroughContainer content lambda site changed"
    assert ("    move-object/from16 v0, p0\n" in s and "    move-object/from16 v3, p3\n" in s
            and "Landroidx/compose/runtime/Composer;->startRestartGroup(I)Landroidx/compose/runtime/Composer;\n\n    move-result-object v10\n" in s
            and s.count("    .locals 18\n") == 1), "SeeThroughContainer registers changed"
    has("androidx/compose/runtime/Composer.smali", ".method public changedInstance(Ljava/lang/Object;)Z")
    new = ("    %(M)s: one content lambda per (content, scope). It was a new object on every run, so every\n"
           "    # recomposition of this container alone (collapsed / edit mode / detail / bright bar) recomposed the whole scene\n"
           "    invoke-interface {v10, v3}, %(C)s->changedInstance(Ljava/lang/Object;)Z\n\n    move-result v6\n\n"
           "    invoke-interface {v10, v0}, %(C)s->changed(Ljava/lang/Object;)Z\n\n    move-result v7\n\n    or-int/2addr v6, v7\n\n"
           "    invoke-interface {v10}, %(C)s->rememberedValue()Ljava/lang/Object;\n\n    move-result-object v7\n\n"
           "    if-nez v6, :content_new\n\n"
           "    sget-object v6, %(C)s->Companion:Landroidx/compose/runtime/Composer$Companion;\n\n"
           "    invoke-virtual {v6}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;\n\n    move-result-object v6\n\n"
           "    if-ne v7, v6, :content_kept\n\n"
           "    :content_new\n" % dict(M=MARK, C=COMPOSER)
           + make % dict(R="v7", L=L3) +
           "    invoke-interface {v10, v7}, %s->updateRememberedValue(Ljava/lang/Object;)V\n\n"
           "    :content_kept\n    move-object v6, v7\n\n" % COMPOSER + tail)
    s = s.replace(old, new)
    open(p, "w").write(s)
print("  - SeeThroughContainer: content lambda remembered")
PYEOF
LOG "- Quick Settings open: tile icons stay loaded, unchanged tile states and the full-expansion flag no longer recompose the tile panel"
unset SYSTEMUI
