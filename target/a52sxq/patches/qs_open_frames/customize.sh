# See module.prop. What was left of a split Quick Settings pull after qs_open_recompose (9.3.138, composition trace +
# simpleperf + sched trace, 250 ms pulls injected at 120 Hz):
#
#   frames 2-3 (~20 and ~15 ms): the four TileService tiles of the panel (Smart View, Modes, Nearby devices, Screen
#     recorder) recomposed and reloaded their icons twice per open. CustomTile.handleUpdateState wraps a newly loaded
#     drawable in a new icon supplier on every refresh (once when the panel starts listening, once when the service
#     answers); QSTile.State.copyTo compares suppliers by identity, so every refresh was a state change.
#   every frame of the drag: QuickSettingTilePanel recomposed because it reads SpannableGridState.boundsInWindow (it
#     only wants the height, for the header clip, but the value moves with the panel), and HeaderContainer recomposed
#     and relaunched an effect because that effect (dismiss tooltips when the panel leaves full expansion) is keyed by
#     the expansion fraction.
#   first frame: six debug log lines with a stack trace each (Debug.getCallers / Log.getStackTraceString) on the main
#     thread: NotificationStackScrollLayout.setAlpha x2, SecPanelSplitHelper.slide, SecQSPanel.setVisibility,
#     SecQSPanelComposeRoot.setVisibility, LightBarControllerImpl.reevaluate, cancelPendingCollapse.
#
# 1. CustomTile: the supplier already stored in the state is kept while it was made from the same icon (same Icon
#    object, or a resource icon with the same package and id), the same default icon, the same user context and an
#    unchanged configuration, and the loaded artwork still matches (helper QsOpenFrames.supplier).
# 2. QuickSettingTilePanel: the height read goes through a remembered derivedStateOf that drops the position.
# 3. HeaderContainer: the effect key is a remembered derivedStateOf "expansion == 1".
# 4. The stack traces are left out of those log lines (the lines themselves stay).
SYSTEMUI="priv-app/SystemUI/SystemUI.apk"
DECODE_APK "system_ext" "$SYSTEMUI" || ABORT "qs_open_frames: failed to decode $SYSTEMUI"
python3 - "$APKTOOL_DIR/system_ext/$SYSTEMUI" << 'PYEOF' || ABORT "qs_open_frames: smali patch failed"
import glob, os, re, sys
root = sys.argv[1]
MARK = "# qs_open_frames"
Q = "com/android/systemui/samsung/quicksetting/"
HP = "L" + Q + "ui/panel/QsOpenFrames;"
STATE = "Landroidx/compose/runtime/State;"
COMPOSER = "Landroidx/compose/runtime/Composer;"
TSTATE = "Lcom/android/systemui/plugins/qs/QSTile$State;"
SUP = "Ljava/util/function/Supplier;"
OBJ = "Ljava/lang/Object;"
RECT = "Landroidx/compose/ui/geometry/Rect;"
SGS = "L" + Q + "ui/base/spannablegrid/SpannableGridState;"
CT = "Lcom/android/systemui/qs/external/CustomTile;"
X = HP + "->x(" + OBJ + OBJ + ")" + OBJ

def one(path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, (path, hits)
    return hits[0]

def has(path, *needles):
    s = open(one(path)).read()
    for n in needles:
        assert n in s, (path, n)

def method(s, sig):
    """(start, end) of the body of the method whose .method line ends with sig"""
    m = re.search(r"^\.method [^\n]*" + re.escape(sig) + r"\n", s, re.M)
    assert m, sig
    return m.end(), s.index("\n.end method", m.end())

# --- 1. CustomTile: icon supplier kept while the icon is the same -------------------------------------------------------
p = one("com/android/systemui/qs/external/CustomTile.smali")
s = open(p).read()
m = re.search(r"    new-instance v3, (Lcom/android/systemui/qs/external/CustomTile\$\$ExternalSyntheticLambda\d+;)\n\n"
              r"    invoke-direct \{v3\}, Ljava/lang/Object;-><init>\(\)V\n\n"
              r"    iput-object p0, v3, \1->f\$0:Lcom/android/systemui/qs/external/CustomTile;\n\n"
              r"    iput-object v1, v3, \1->f\$1:Landroid/graphics/drawable/Drawable;\n\n"
              r"    invoke-static \{\}, Ljava/lang/invoke/VarHandle;->storeStoreFence\(\)V\n\n", s)
assert m and len(re.findall(r"    iput-object v1, v3, Lcom/android/systemui/qs/external/CustomTile\$\$ExternalSyntheticLambda\d+;->f\$1:", s)) == 1, \
    "CustomTile icon supplier site changed"
L4 = m.group(1)
a, b = method(s, "handleUpdateState(%sLjava/lang/Object;)V" % TSTATE)
assert a < m.start() < b, "CustomTile: the icon supplier is no longer built in handleUpdateState"
has(L4[1:-1] + ".smali", ".implements " + SUP, ".field public synthetic f$0:" + CT, ".field public synthetic f$1:Landroid/graphics/drawable/Drawable;")
has("com/android/systemui/plugins/qs/QSTile$State.smali", ".field public iconSupplier:" + SUP, ".method public copyTo(%s)Z" % TSTATE)
has("com/android/systemui/qs/external/CustomTile.smali", ".field public mDefaultIcon:Landroid/graphics/drawable/Icon;",
    ".field public final mTile:Landroid/service/quicksettings/Tile;", ".field public final mUserContext:Landroid/content/Context;")
has("com/android/systemui/qs/tileimpl/QSTileImpl.smali", "->mTmpState:" + TSTATE)
if MARK not in s:
    put = "    iput-object v3, p1, %s->iconSupplier:%s\n" % (TSTATE, SUP)
    assert s[m.end():].startswith(put), "CustomTile: code after the icon supplier changed"
    new = ("    %s: every refresh made a new supplier (QSTile.State.copyTo compares suppliers by identity), so a\n"
           "    # TileService tile counted as changed on every refresh; keep the stored supplier while the icon is the same\n"
           "    invoke-static {p1, v3}, %s\n\n    move-result-object v3\n\n    check-cast v3, %s\n\n" % (MARK, X, SUP))
    s = s[:m.end()] + new + s[m.end():]
    open(p, "w").write(s)
print("  - CustomTile: icon supplier kept while the icon is the same")

# --- helper class ------------------------------------------------------------------------------------------------------
# classes3.dex (tile and panel code) has 5 method ids left: one entry point, and the class goes into the dex that holds
# kotlinx.coroutines (roomy), like the helpers of qs_open_recompose and qs_split_smooth
has("androidx/compose/runtime/Composer.smali", ".method public abstract rememberedValue()" + OBJ,
    ".method public abstract updateRememberedValue(%s)V" % OBJ)
has("androidx/compose/runtime/Composer$Companion.smali", ".method public final getEmpty()" + OBJ)
has("androidx/compose/runtime/SnapshotStateKt.smali", ".method public static final derivedStateOf(Lkotlin/jvm/functions/Function0;)" + STATE)
has("androidx/compose/ui/geometry/Rect.smali", ".method public constructor <init>(FFFF)V", ".field public final bottom:F",
    ".field public final left:F", ".field public final right:F", ".field public final top:F", ".method public final equals(%s)Z" % OBJ)
has(Q + "ui/base/spannablegrid/SpannableGridState.smali", ".method public final getBoundsInWindow()" + RECT)
dexroot = one("kotlinx/coroutines/flow/ReadonlyStateFlow.smali").split("/kotlinx/coroutines/")[0]
os.makedirs(dexroot + "/" + Q + "ui/panel", exist_ok=True)
open(dexroot + "/" + Q + "ui/panel/QsOpenFrames.smali", "w").write(""".class public final %(HP)s
.super Ljava/lang/Object;
.source "QsOpenFrames.java"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# static fields
.field public static final ONE:Ljava/lang/Float;

.field public static final ZERO:Ljava/lang/Float;

.field public static final ICONS:Ljava/util/Map;


# instance fields
.field public final src:%(OBJ)s


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sput-object v0, %(HP)s->ONE:Ljava/lang/Float;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sput-object v0, %(HP)s->ZERO:Ljava/lang/Float;

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, %(HP)s->ICONS:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(%(OBJ)s)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, %(HP)s->src:%(OBJ)s

    return-void
.end method

# The one entry point (the dex that holds the panel code has room for a single new method reference):
#   x(QSTile.State, new CustomTile icon supplier)           -> the supplier to store in the tile state
#   x(Composer, State<Float> expansion)                     -> remembered "fully expanded" key, Float 1.0 / 0.0
#   x(Composer, SpannableGridState)                         -> remembered bounds without the position, Rect(0, 0, w, h)
.method public static x(%(OBJ)s%(OBJ)s)%(OBJ)s
    .locals 3

    instance-of v0, p1, %(L4)s

    if-eqz v0, :other

    check-cast p1, %(L4)s

    invoke-static {p0, p1}, %(HP)s->supplier(%(OBJ)s%(L4)s)%(OBJ)s

    move-result-object p0

    return-object p0

    :other
    instance-of v0, p0, %(COMPOSER)s

    if-eqz v0, :none

    instance-of v0, p1, %(STATE)s

    if-nez v0, :remember

    instance-of v0, p1, %(SGS)s

    if-eqz v0, :none

    :remember
    check-cast p0, %(COMPOSER)s

    invoke-interface {p0}, %(COMPOSER)s->rememberedValue()%(OBJ)s

    move-result-object v0

    sget-object v1, %(COMPOSER)s->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()%(OBJ)s

    move-result-object v1

    if-ne v0, v1, :have

    new-instance v0, %(HP)s

    invoke-direct {v0, p1}, %(HP)s-><init>(%(OBJ)s)V

    invoke-static {v0}, Landroidx/compose/runtime/SnapshotStateKt;->derivedStateOf(Lkotlin/jvm/functions/Function0;)%(STATE)s

    move-result-object v0

    invoke-interface {p0, v0}, %(COMPOSER)s->updateRememberedValue(%(OBJ)s)V

    :have
    check-cast v0, %(STATE)s

    invoke-interface {v0}, %(STATE)s->getValue()%(OBJ)s

    move-result-object p0

    return-object p0

    :none
    return-object p1
.end method

# A TileService tile builds a new icon supplier around a newly loaded drawable on every refresh (every time the panel
# opens, and again when the service answers). The supplier already stored in the state shows the same picture when it
# was made from the same artwork and icon (the same Icon object, or a resource icon with the same package and id), the same
# default icon, the same user context and an unchanged configuration (night mode, density, ...).
# ICONS: tile -> { WeakReference(supplier), icon, default icon, configuration, context }
.method private static supplier(%(OBJ)s%(L4)s)%(OBJ)s
    .locals 9

    instance-of v0, p0, %(TSTATE)s

    if-eqz v0, :plain

    move-object v0, p0

    check-cast v0, %(TSTATE)s

    iget-object v0, v0, %(TSTATE)s->iconSupplier:%(SUP)s

    iget-object v1, p1, %(L4)s->f$0:%(CT)s

    if-eqz v1, :plain

    iget-object v2, v1, %(CT)s->mTile:Landroid/service/quicksettings/Tile;

    invoke-virtual {v2}, Landroid/service/quicksettings/Tile;->getIcon()Landroid/graphics/drawable/Icon;

    move-result-object v2

    iget-object v3, v1, %(CT)s->mDefaultIcon:Landroid/graphics/drawable/Icon;

    iget-object v4, v1, %(CT)s->mUserContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    sget-object v6, %(HP)s->ICONS:Ljava/util/Map;

    if-eqz v0, :record

    instance-of v7, v0, %(L4)s

    if-eqz v7, :record

    invoke-interface {v6, v1}, Ljava/util/Map;->get(%(OBJ)s)%(OBJ)s

    move-result-object v7

    if-eqz v7, :record

    check-cast v7, [%(OBJ)s

    const/4 v8, 0x0

    aget-object v8, v7, v8

    check-cast v8, Ljava/lang/ref/WeakReference;

    invoke-virtual {v8}, Ljava/lang/ref/WeakReference;->get()%(OBJ)s

    move-result-object v8

    if-ne v8, v0, :record


    const/4 v8, 0x4

    aget-object v8, v7, v8

    if-ne v8, v4, :record

    const/4 v8, 0x1

    aget-object v8, v7, v8

    invoke-static {v8, v2}, %(HP)s->sameIcon(%(OBJ)sLandroid/graphics/drawable/Icon;)Z

    move-result v8

    if-eqz v8, :record


    const/4 v8, 0x2

    aget-object v8, v7, v8

    invoke-static {v8, v3}, %(HP)s->sameIcon(%(OBJ)sLandroid/graphics/drawable/Icon;)Z

    move-result v8

    if-eqz v8, :record


    const/4 v8, 0x3

    aget-object v8, v7, v8

    check-cast v8, Landroid/content/res/Configuration;

    invoke-virtual {v5, v8}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v8

    if-nez v8, :record


    # A package update can preserve both the tile service and its resource ID. Compare the artwork
    # already loaded by handleUpdateState before discarding it. The supplier clones this ConstantState.
    # A failed load changes availability, and two unknown states cannot establish a cache hit.
    move-object v7, v0

    check-cast v7, %(L4)s

    iget-object v7, v7, %(L4)s->f$1:Landroid/graphics/drawable/Drawable;

    iget-object v8, p1, %(L4)s->f$1:Landroid/graphics/drawable/Drawable;

    if-eq v7, v8, :reuse

    if-eqz v7, :record

    if-eqz v8, :record

    invoke-virtual {v7}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v7

    if-eqz v7, :record

    invoke-virtual {v8}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v8

    if-ne v7, v8, :record

    :reuse
    return-object v0

    :record
    const/4 v8, 0x5

    new-array v7, v8, [%(OBJ)s

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(%(OBJ)s)V

    const/4 v8, 0x0

    aput-object v0, v7, v8

    const/4 v8, 0x1

    aput-object v2, v7, v8

    const/4 v8, 0x2

    aput-object v3, v7, v8

    new-instance v0, Landroid/content/res/Configuration;

    invoke-direct {v0, v5}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    const/4 v8, 0x3

    aput-object v0, v7, v8

    const/4 v8, 0x4

    aput-object v4, v7, v8

    invoke-interface {v6, v1, v7}, Ljava/util/Map;->put(%(OBJ)s%(OBJ)s)%(OBJ)s

    :plain
    return-object p1
.end method

.method private static sameIcon(%(OBJ)sLandroid/graphics/drawable/Icon;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :differ

    return v0

    :differ
    const/4 v1, 0x0

    if-eqz p0, :no

    if-eqz p1, :no

    check-cast p0, Landroid/graphics/drawable/Icon;

    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v2

    const/4 v0, 0x2

    if-ne v2, v0, :no

    invoke-virtual {p1}, Landroid/graphics/drawable/Icon;->getType()I

    move-result v2

    if-ne v2, v0, :no

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Icon;->sameAs(Landroid/graphics/drawable/Icon;)Z

    move-result v1

    :no
    return v1
.end method


# virtual methods
# derivedStateOf body. Expansion state: the header only needs to know whether the panel is fully expanded.
# Grid state: the tile panel only needs the size of its bounds, not where they are in the window.
.method public final invoke()%(OBJ)s
    .locals 5

    iget-object v0, p0, %(HP)s->src:%(OBJ)s

    instance-of v1, v0, %(SGS)s

    if-eqz v1, :expansion

    check-cast v0, %(SGS)s

    invoke-virtual {v0}, %(SGS)s->getBoundsInWindow()%(RECT)s

    move-result-object v0

    iget v3, v0, %(RECT)s->right:F

    iget v1, v0, %(RECT)s->left:F

    sub-float/2addr v3, v1

    iget v4, v0, %(RECT)s->bottom:F

    iget v1, v0, %(RECT)s->top:F

    sub-float/2addr v4, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v0, %(RECT)s

    invoke-direct {v0, v1, v2, v3, v4}, %(RECT)s-><init>(FFFF)V

    return-object v0

    :expansion
    check-cast v0, %(STATE)s

    invoke-interface {v0}, %(STATE)s->getValue()%(OBJ)s

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :moving

    sget-object v0, %(HP)s->ONE:Ljava/lang/Float;

    return-object v0

    :moving
    sget-object v0, %(HP)s->ZERO:Ljava/lang/Float;

    return-object v0
.end method
""" % dict(HP=HP, STATE=STATE, COMPOSER=COMPOSER, OBJ=OBJ, RECT=RECT, SGS=SGS, TSTATE=TSTATE, SUP=SUP, CT=CT, L4=L4))
print("  - helper QsOpenFrames")

# --- 2. tile panel: height read through a derived state --------------------------------------------------------------------
p = one(Q + "ui/panel/QuickSettingTilePanelKt.smali")
s = open(p).read()
rx = re.compile(r"    invoke-virtual \{(v\d+)\}, " + re.escape(SGS + "->getBoundsInWindow()" + RECT) + r"\n\n"
                r"    move-result-object (v\d+)\n\n(    iget (v\d+), \2, Landroidx/compose/ui/geometry/Rect;->bottom:F\n\n"
                r"    iget (v\d+), \2, Landroidx/compose/ui/geometry/Rect;->top:F\n\n    sub-float/2addr \4, \5\n)")
if X not in s:
    reads = list(rx.finditer(s))
    assert len(reads) == 3 == s.count("getBoundsInWindow()"), "QuickSettingTilePanel: bounds are no longer read for the height only"
    m = reads[0]
    grid, dst, h = m.group(1), m.group(2), m.group(4)
    # the first read feeds a remember key (composer.changed(height)) and runs on every composition, with no label
    # between the two (so it is not inside a conditional block); the other two sit inside the remembered block, run
    # only when that key changed, and stay as they are
    between = s[m.end():reads[1].start()]
    k = re.search(r"    invoke-interface \{(v\d+), %s\}, %s->changed\(F\)Z\n" % (h, re.escape(COMPOSER)), between)
    assert k and int(k.group(1)[1:]) < 16 and int(grid[1:]) < 16, "QuickSettingTilePanel: height key changed"
    assert not re.search(r"^    (?:move\S*|const\S*|[is]get\S*|\S+-float\S*) %s\b" % h, between[:k.start()], re.M), "QuickSettingTilePanel: height register rewritten"
    new = ("    %s: this read is only for the panel height (the remember key of the header clip), but the state holds\n"
           "    # the window position too, so the whole QuickSettingTilePanel recomposed on every frame the panel moved\n"
           "    invoke-static {%s, %s}, %s\n\n    move-result-object %s\n\n    check-cast %s, %s\n\n"
           % (MARK, k.group(1), grid, X, dst, dst, RECT)) + m.group(3)
    s = s[:m.start()] + new + s[m.end():]
    open(p, "w").write(s)
print("  - QuickSettingTilePanel: panel height read through a derived state")

# --- 3. header: expansion fraction read in composition -> fully-expanded flag ------------------------------------------------
p = one(Q + "ui/panel/SecQuickSettingHeaderKt.smali")
s = open(p).read()
a, b = method(s, "HeaderContainer(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/focus/FocusRequester;Landroidx/compose/runtime/Composer;I)V")
body = s[a:b]
EFF = "L" + Q + "ui/panel/SecQuickSettingHeaderKt$HeaderContainer$1$1;"
rx = re.compile(r"    invoke-interface \{(v\d+)\}, " + re.escape(STATE + "->getValue()" + OBJ) + r"\n\n    move-result-object (v\d+)\n\n"
                r"    check-cast \2, Ljava/lang/Number;\n\n    invoke-virtual \{\2\}, Ljava/lang/Number;->floatValue\(\)F\n\n    move-result \2\n\n"
                r"    invoke-static \{\2\}, Ljava/lang/Float;->valueOf\(F\)Ljava/lang/Float;\n\n    move-result-object \2\n\n"
                r"(    invoke-interface \{(v\d+), \1\}, " + re.escape(COMPOSER + "->changed(" + OBJ + ")Z") + r"\n)")
if X not in body:
    m = list(rx.finditer(body))
    assert len(m) == 1, "HeaderContainer: expansion read changed (%d)" % len(m)
    m = m[0]
    st, key, comp = m.group(1), m.group(2), m.group(4)
    assert max(int(st[1:]), int(key[1:]), int(comp[1:])) < 16, (st, key, comp)
    # it is the expansion state: the flow it collects, the effect built right after takes it, and the effect is launched
    # with the key; the effect itself only tests "!= 1.0"
    assert re.search(r"->expansionFraction:Lkotlinx/coroutines/flow/ReadonlyStateFlow;\n", body[:m.start()]), "HeaderContainer: expansion flow"
    tail = body[m.end():m.end() + 2500]
    assert re.search(r"invoke-direct \{v\d+, v\d+, %s, v\d+\}, %s-><init>\(" % (st, re.escape(EFF)), tail), "HeaderContainer: effect changed"
    assert re.search(r"invoke-static \{%s, %s, v\d+\}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect\(" % (comp, key), tail), "HeaderContainer: effect key changed"
    has(Q + "ui/panel/SecQuickSettingHeaderKt$HeaderContainer$1$1.smali", "0x3f800000", "->dismiss()V")
    new = ("    %s: the effect (dismiss tooltips once the panel leaves full expansion) was keyed by the expansion\n"
           "    # fraction, read here, so the header recomposed and relaunched the effect on every frame of a pull\n"
           "    invoke-static {%s, %s}, %s\n\n    move-result-object %s\n\n" % (MARK, comp, st, X, key)) + m.group(3)
    body = body[:m.start()] + new + body[m.end():]
    s = s[:a] + body + s[b:]
    open(p, "w").write(s)
print("  - HeaderContainer: effect keyed by fully-expanded instead of the expansion fraction")

# --- 4. stack traces in debug log lines of the first frame of a pull ---------------------------------------------------------
CALLERS = r"invoke-static \{[^}]*\}, Landroid/os/Debug;->getCallers\((?:I|ILjava/lang/String;)\)Ljava/lang/String;"
TRACE = r"invoke-static \{[^}]*\}, Landroid/util/Log;->getStackTraceString\(Ljava/lang/Throwable;\)Ljava/lang/String;"
SITES = [("com/android/systemui/statusbar/notification/stack/NotificationStackScrollLayout.smali", "setAlpha(F)V", TRACE, 2),
         ("com/android/systemui/shade/SecPanelSplitHelper.smali", "slide$1(I)V", CALLERS, 1),
         ("com/android/systemui/qs/SecQSPanel.smali", "setVisibility(I)V", CALLERS, 1),
         (Q + "view/SecQSPanelComposeRoot.smali", "setVisibility(I)V", CALLERS, 1),
         ("com/android/systemui/statusbar/phone/LightBarControllerImpl.smali", "reevaluate()V", CALLERS, 1),
         ("com/android/systemui/shade/NotificationPanelViewController.smali", "cancelPendingCollapse(Z)V", CALLERS, 2)]
n = 0
for path, sig, call, cnt in SITES:
    p = one(path)
    s = open(p).read()
    a, b = method(s, sig)
    body = s[a:b]
    hits = list(re.finditer(r"    " + call + r"\n\n    move-result-object ([vp]\d+)\n", body))
    if MARK in body:
        assert not hits, (path, sig)
        continue
    assert len(hits) == cnt, "%s %s: %d stack-trace logs, expected %d" % (path, sig, len(hits), cnt)
    for m in reversed(hits):
        body = body[:m.start()] + "    %s: no stack trace in this log line\n    const-string %s, \"\"\n" % (MARK, m.group(1)) + body[m.end():]
        n += 1
    s = s[:a] + body + s[b:]
    open(p, "w").write(s)
print("  - stack traces left out of %d debug log lines (%d sites)" % (n, sum(c for _, _, _, c in SITES)))
PYEOF
LOG "- Quick Settings open: TileService tiles keep their icon supplier, tile panel and header no longer recompose per frame, no stack-trace logs in the first frame"
python3 "$SRC_DIR/target/a52sxq/patches/qs_open_frames/grid_scroll.py" "$APKTOOL_DIR/system_ext/$SYSTEMUI" || ABORT "qs_open_frames: tile grid scroll predicate changed"
unset SYSTEMUI
