# Home screen depth clock inside Wallpaper & style (DressRoom): the Home "Set as wallpaper" editor shows Samsung's own
# lock clock item (guide box, drag, resize, tap -> clock panel) behind the cut-out subject, with a "Clock" entry in the
# editor's menu. See dressroom/src/com/samsung/android/app/dressroom/homeclock/HomeClock.java for what each hook does. Sourced from customize.sh.
# Built on the DressRoom the phone runs from the Galaxy Store (3.0.10.38, prebuilts/samsung_store_apps): a Store copy
# in /data/app would shadow a patched system APK, so the patched one ships as the system priv-app with a versionCode
# above the Store's (DRESSROOM_VERSION_CODE); PackageManager drops the /data update at boot (same version line, no
# downgrade of its data) and the Store stops offering updates. Classes are found by log text, every member asserted.
DRESSROOM="system/priv-app/DressRoom/DressRoom.apk"
DRESSROOM_SRC="$SRC_DIR/target/a52sxq/patches/home_depth_clock/dressroom"
DRESSROOM_VERSION_CODE="1301038000"
# The Galaxy Store build the phone runs, Samsung-signed, stored like the other Store APKs we ship
DRESSROOM_APK="$SRC_DIR/prebuilts/samsung_store_apps/DressRoom_3.0.10.38.apk"
DRESSROOM_SHA="f493af985544c1f08b6146a0d3d71c40b9e2c7e5161e102f9b8619f712a90600"
[ -f "$DRESSROOM_APK" ] || ABORT "home_depth_clock: $DRESSROOM_APK not found"
[ "$(sha256sum "$DRESSROOM_APK" | cut -d " " -f 1)" = "$DRESSROOM_SHA" ] || ABORT "home_depth_clock: sha256 mismatch for $DRESSROOM_APK"
[ -f "$WORK_DIR/system/$DRESSROOM" ] || ABORT "home_depth_clock: no $DRESSROOM in this base"
EVAL "cp -f \"$DRESSROOM_APK\" \"$WORK_DIR/system/$DRESSROOM\""
DECODE_APK "system" "$DRESSROOM" || ABORT "Failed to decode $DRESSROOM"
# Stored dex, as in the source firmware's DressRoom: otherwise the odex in /system and the one in /data each hold a 27 MB copy
python3 "$DRESSROOM_SRC/dex_stored.py" "$APKTOOL_DIR/system/${DRESSROOM//system\//}/apktool.yml" \
    || ABORT "home_depth_clock: cannot store the dex files of $DRESSROOM"
LOG "- Clock in the Home screen wallpaper editor (DressRoom)"
python3 - "$APKTOOL_DIR/system/${DRESSROOM//system\//}" "$DRESSROOM_SRC/smali" "$DRESSROOM_SRC/res" \
    "$DRESSROOM_VERSION_CODE" << 'PYEOF' || ABORT "Failed to add the home clock to DressRoom"
import glob, os, re, shutil, sys
root, helpers, res, version_code = sys.argv[1:5]
HC = "Lcom/samsung/android/app/dressroom/homeclock/HomeClock;"

def by_text(text, sub="smali*"):
    hits = [f for f in glob.glob(root + "/%s/**/*.smali" % sub, recursive=True) if text in open(f).read()]
    assert len(hits) == 1, "%r: %d classes" % (text, len(hits))
    return hits[0]

def cls(f):
    return re.match(r"\.class [^\n]*?(L[^;\s]+;)", open(f).read()).group(1)

def method(s, sig):
    m = re.search(r"^\.method %s\n.*?^\.end method\n" % re.escape(sig), s, re.M | re.S)
    assert m, sig
    return m.group(0)

def nlocals(body):
    return int(re.search(r"^    \.locals (\d+)$", body, re.M).group(1))

def low(body, reg):
    return int(reg[1:]) + (nlocals(body) if reg[0] == "p" else 0) < 16

def patch(f, sig, fn, what):
    s = open(f).read()
    body = method(s, sig)
    if HC in body:
        print("  - %s already hooked" % what)
        return
    new = fn(body)
    assert new != body and HC in new, what
    open(f, "w").write(s.replace(body, new, 1))
    print("  - %s" % what)

def call_after(body, anchor_re, call, what):
    hits = re.findall(anchor_re, body)
    assert len(hits) == 1, "%s: anchor %d" % (what, len(hits))
    return re.sub(anchor_re, lambda m: m.group(0) + "\n" + call, body, 1)

# 1. ComponentMediator.<init>: which (h) / isCover (j) are parsed before the "parseIntent:  Which: " log
f = by_text('"generateComponents: Generate Lockscreen and Homescreen components."')
med = cls(f)
s = open(f).read()
for fld in (".field public f:Landroid/view/View;", ".field public g:Landroid/view/View;", ".field public final h:I", ".field public final j:Z"):
    assert fld in s, "ComponentMediator " + fld
sig = re.search(r"^\.method public constructor (<init>\(Lcom/samsung/android/app/dressroom/presentation/preview/activity/EditBaseActivity;\)V)$", s, re.M)
assert sig, "ComponentMediator.<init>(EditBaseActivity)"
def h1(body):
    a = '    const-string v6, "parseIntent:  Which: "\n'
    assert body.count(a) == 1 and low(body, "p0"), "parseIntent log"
    return body.replace(a, "    invoke-static {p0}, %s->begin(%s)V\n\n" % (HC, med) + a, 1)
patch(f, "public constructor " + sig.group(1), h1, "ComponentMediator.<init> -> HomeClock.begin")
# ... and at the end of w(Bundle), once every component is set up
def h2(body):
    # p0 is reused as a scratch register inside w(): keep `this` in one extra local for the call at the end
    rets = body.count("    return-void\n")
    n = nlocals(body)
    assert rets == 1 and n + 2 <= 16, "ComponentMediator.w: %d returns, %d locals" % (rets, n)
    body = body.replace("    .locals %d\n\n" % n, "    .locals %d\n\n    move-object v%d, p0\n\n" % (n + 1, n), 1)
    return body.replace("    return-void\n", "    invoke-static {v%d}, %s->afterComponents(%s)V\n\n    return-void\n" % (n, HC, med))
patch(f, "public final w(Landroid/os/Bundle;)V", h2, "ComponentMediator.w -> HomeClock.afterComponents")
# ... and at its onDestroy, which releases the pictures the editor's drawing kept
def h3(body):
    n = nlocals(body)
    hdr = "    .locals %d\n\n" % n
    assert body.count(hdr) == 1 and low(body, "p0"), "ComponentMediator.onDestroy"
    return body.replace(hdr, hdr + "    invoke-static {p0}, %s->end(%s)V\n\n" % (HC, med), 1)
patch(f, "public final onDestroy()V", h3, "ComponentMediator.onDestroy -> HomeClock.end")

# 2. ItemEditorController / BlurItemController: their item set (Set) goes through HomeClock.filter
for text, what in (('"inflateEditor: "', "ItemEditorController"), ('"BlurItemController"', "BlurItemController")):
    f = by_text(text)
    c = cls(f)
    s = open(f).read()
    sig = re.findall(r"^\.method public constructor (<init>\([^)]*Ljava/util/Set;[^)]*\)V)$", s, re.M)
    assert len(sig) == 1, what + " constructor"
    def hs(body, c=c, what=what):
        m = re.findall(r"    iput-object (\w+), \w+, %s->\w+:Ljava/util/Set;\n" % re.escape(c), body)
        assert len(m) == 1 and low(body, m[0]), what + ": Set store"
        reg = m[0]
        store = re.search(r"    iput-object %s, \w+, %s->\w+:Ljava/util/Set;\n" % (reg, re.escape(c)), body).group(0)
        call = "    invoke-static {%s}, %s->filter(Ljava/util/Set;)Ljava/util/Set;\n\n    move-result-object %s\n\n" % (reg, HC, reg)
        return body.replace(store, call + store, 1)
    patch(f, "public constructor " + sig[0], hs, "%s.<init> -> HomeClock.filter" % what)
assert any("Lmf/o0;" in l for l in open(by_text('"inflateEditor: "')).read().splitlines()) or glob.glob(root + "/smali*/mf/o0.smali"), "mf.o0 (clock item data)"

# 3. WALLPAPER menu: one more slot (DesignPreviewController.V1) and the Clock entry in it (EffectPreviewController.U1)
f = by_text('"getEffectMenuItemsCount: "')
eff = cls(f)
def hu(body):
    a = "    :goto_4\n    iget-object p0, p0, Lo6/e0;->T0:Lp8/i;\n"
    if body.count(a) != 1:
        raise AssertionError("U1: menu hand-off")
    return body.replace(a, "    :goto_4\n    invoke-static {p0, v0}, %s->addMenu(Lo6/e0;[Lk6/m;)V\n\n    iget-object p0, p0, Lo6/e0;->T0:Lp8/i;\n" % HC, 1)
patch(f, "public final U1()[Lk6/m;", hu, "EffectPreviewController.U1 -> HomeClock.addMenu")
f = [x for x in glob.glob(root + "/smali*/e7/*.smali") if re.search(r"^\.method public final V1\(\)I$", open(x).read(), re.M)]
assert len(f) == 1, "V1: %d" % len(f)
def hv(body):
    rets = re.findall(r"    return (\w+)\n", body)
    assert len(rets) == 2 and rets[0] == "p0", "V1 returns %s" % rets
    r = rets[1]
    return body.replace("    return %s\n" % r, "    invoke-static {%s}, %s->menuSize(I)I\n\n    move-result %s\n\n    return %s\n" % (r, HC, r, r), 1)
patch(f[0], "public final V1()I", hv, "DesignPreviewController.V1 -> HomeClock.menuSize")
s = open(glob.glob(root + "/smali*/o6/e0.smali")[0]).read()
assert ".field public final M:Landroid/app/Activity;" in s and ".field public T0:Lp8/i;" in s, "o6.e0 fields"
s = open(by_text('"setMenuItemActivated: null menu"')).read()
assert cls(by_text('"setMenuItemActivated: null menu"')) == "Lp8/i;" and ".method public final g(Ljava/lang/String;Z)V" in s, "EditorMenuMediator.g"
km = open(glob.glob(root + "/smali*/k6/m.smali")[0]).read()
assert ".field public j:Z" in km and ".method public constructor <init>(IILjava/lang/Runnable;Ljava/lang/String;)V" in km, "k6.m"

# 3b. Menu bar scroll mode (v8.y.a: phone + more than 4 entries -> scrolling bar): not for the Home editor's 5 entries
f = [x for x in glob.glob(root + "/smali*/v8/*.smali") if "edit_button_container_width" in open(x).read() and re.search(r"^\.method public a\(\)Z$", open(x).read(), re.M)]
assert len(f) == 1, "menu bar class: %d" % len(f)
def hm(body):
    a_ = "    const/4 v0, 0x4\n\n    if-le p0, v0, :cond_1\n\n    const/4 p0, 0x1\n\n    return p0\n"
    assert body.count(a_) == 1, "menu bar a(): more-than-4 branch"
    return body.replace(a_, "    const/4 v0, 0x4\n\n    if-le p0, v0, :cond_1\n\n    invoke-static {}, %s->menuScrolls()Z\n\n    move-result p0\n\n    return p0\n" % HC, 1)
patch(f[0], "public a()Z", hm, "menu bar a() -> HomeClock.menuScrolls")
assert ".field public b:I" in km, "k6.m.b (icon)"

# 4. NotifyObjectFinish (y7.d.c): Samsung's subject segmentation result -> subject above the clock
f = by_text('"intersect result is empty"')
s = open(f).read()
sig = re.findall(r"^\.method public static (c\(Lcom/samsung/android/app/dressroom/presentation/preview/widget/CropImageView;L[^;]+;Landroid/graphics/Bitmap;\)V)$", s, re.M)
assert len(sig) == 1, "NotifyObjectFinish.c"
def ho(body):
    # at the start, while p0..p2 (CropImageView, result, bitmap) are still the parameters
    n = nlocals(body)
    assert n + 3 <= 16, "NotifyObjectFinish.c locals"
    hdr = "    .locals %d\n\n" % n
    assert body.count(hdr) == 1
    return body.replace(hdr, hdr + "    invoke-static {p0, p1, p2}, %s->onObject(Landroid/view/View;Ljava/lang/Object;Landroid/graphics/Bitmap;)V\n\n" % HC, 1)
patch(f, "public static " + sig[0], ho, "NotifyObjectFinish.c -> HomeClock.onObject")
assert re.search(r"^\.method public final a\(Ljava/lang/Boolean;\)Z$", open(glob.glob(root + "/smali*/d7/m.smali")[0]).read(), re.M), "d7.m.a(Boolean) (object saved?)"
m8 = open(glob.glob(root + "/smali*/m8/c.smali")[0]).read()
for fld in (".field public h:Landroid/graphics/RectF;", ".field public i:Landroid/graphics/Bitmap;", ".field public j:Landroid/graphics/Rect;"):
    assert fld in m8, "m8.c " + fld
assert ".field public static c:Lm8/c;" in open(glob.glob(root + "/smali*/q8/m.smali")[0]).read(), "q8.m.c"

# 5. LockScreenComponent.Y: the lock save is skipped for a Home-only apply -> HomeClock.onHomeSave
f = by_text('"save skipped isLockPreviewScreenExists:"')
s = open(f).read()
assert re.search(r"^\.field public g0:Lmf/o0;$", s, re.M), "LockScreenComponent.g0"
def hsave(body):
    a = r"    invoke-static \{(v\d+), v\d+, v\d+\}, Loc/d;->k\(Loc/c;Ljava/lang/String;Ljava/lang/String;\)V\n"
    i = body.index('"save skipped isLockPreviewScreenExists:"')
    m = re.compile(a).search(body, i)
    assert m and m.start() - i < 400 and int(m.group(1)[1:]) < 16, "save skip log"
    return body[:m.end()] + "\n    invoke-static {%s}, %s->onHomeSave(Ljava/lang/Object;)V\n" % (m.group(1), HC) + body[m.end():]
patch(f, "public final Y(Lk6/s;Lj6/d;)V", hsave, "LockScreenComponent.Y -> HomeClock.onHomeSave")

# 5b. ClockStoreRepositoryImpl.c(String) (the clock item the clock editor starts from): remember the store at the
#     start (p0 is reused later), and pass every returned item through HomeClock.seedItem (saved home clock)
f = by_text('"ClockStoreRepositoryImpl"')
s = open(f).read()
for fld in (".field public final a:Landroid/content/Context;", ".field public final c:Ljavax/inject/Provider;"):
    assert fld in s, "ClockStoreRepositoryImpl " + fld
CI = "Lcom/samsung/android/sdk/aodservice/entities/item/ClockItem;"
assert re.search(r"^\.method public final d\(Lcom/samsung/android/lockscreen/editor/item/domain/entity/item/common/LockScreenItemData;Ljava/lang/String;Landroid/os/Bundle;\)Lcom/samsung/android/sdk/aodservice/entities/item/LockScreenItem;$", s, re.M), "makeLockScreenItem"
def hc(body):
    n = nlocals(body)
    assert n + 2 <= 16
    hdr = "    .locals %d\n\n" % n
    body = body.replace(hdr, hdr + "    invoke-static {p0}, %s->storeSeen(Ljava/lang/Object;)V\n\n" % HC, 1)
    def ret(m):
        r = m.group(1)
        return ("    invoke-static {%s}, %s->seedItem(Ljava/lang/Object;)Ljava/lang/Object;\n\n    move-result-object %s\n\n"
                "    check-cast %s, %s\n\n    return-object %s\n") % (r, HC, r, r, CI, r)
    new, k = re.subn(r"    return-object (\w+)\n", ret, body)
    assert k >= 1
    return new
patch(f, "public final c(Ljava/lang/String;)" + CI, hc, "ClockStoreRepositoryImpl.c -> HomeClock.storeSeen/seedItem")
# the item JSON goes through the lock editor's own serializer: LockScreenRemoteItemStoreImpl.b -> .c -> serializer.b (Gson)
q = open(by_text('"LockScreenRemoteItemStoreImpl"')).read()
assert re.search(r"^\.field public final b:Lji/d;$", q, re.M), "LockScreenRemoteItemStoreImpl.b"

# 5d. the saved home clock's place and stretch heights (Samsung keeps them per wallpaper in a WallpaperClockBundle):
#     WallpaperClockBundleRepository get/put (cd.c.o / cd.c.l) -> HomeClock.bundle / bundlePut, and the not-reedit stretch
#     reset of ManageLifeCycleClockDataUseCase (mf.t1, r = !isReeditCase()) -> HomeClock.reedit
WCB = "Lcom/samsung/android/lockscreen/editor/item/domain/entity/item/clock/wallpaperbundle/WallpaperClockBundle;"
f = by_text('"] get: id="')
def hb(body):
    n = nlocals(body)
    hdr = "    .locals %d\n\n" % n
    a = "    invoke-static {p0, p1}, Loc/d;->b(Loc/c;Ljava/lang/String;)V\n\n    return-object v0\n"
    assert n + 1 + 2 <= 16 and body.count(hdr) == 1 and body.count(a) == 1 and body.count("return-object") == 1, "bundle get"
    # the id (p1 is reused for the log text): kept in one extra local from the start
    body = body.replace(hdr, "    .locals %d\n\n    move-object v%d, p1\n\n" % (n + 1, n), 1)
    return body.replace(a, a.replace("    return-object v0\n", "    invoke-static {p0, v%d, v0}, %s->bundle(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;\n\n"
                                     "    move-result-object v0\n\n    check-cast v0, %s\n\n    return-object v0\n" % (n, HC, WCB)), 1)
patch(f, "public final o(Ljava/lang/String;)" + WCB, hb, "WallpaperClockBundleRepository.o -> HomeClock.bundle")
def hp(body):
    hdr = "    .locals %d\n\n" % nlocals(body)
    assert body.count(hdr) == 1
    return body.replace(hdr, hdr + "    invoke-static {p0, p1}, %s->bundlePut(Ljava/lang/Object;Ljava/lang/String;)V\n\n" % HC, 1)
patch(f, "public final l(Ljava/lang/String;%s)V" % WCB, hp, "WallpaperClockBundleRepository.l -> HomeClock.bundlePut")
f = by_text('"ManageLifeCycleClockDataUseCase"')
def hr(body):
    a = ("    invoke-virtual {v1}, Lcom/samsung/android/lockscreen/editor/item/domain/entity/preview/EntryInfo;->isReeditCase()Z\n\n"
         "    move-result v1\n\n    xor-int/lit8 v1, v1, 0x1\n\n    iput-boolean v1, v0, Lmf/t1;->r:Z\n")
    assert body.count(a) == 1, "ManageLifeCycleClockData: r = !isReeditCase()"
    return body.replace(a, a.replace("    move-result v1\n\n", "    move-result v1\n\n    invoke-static {v1}, %s->reedit(Z)Z\n\n    move-result v1\n\n" % HC), 1)
patch(f, "public final c(Lgf/c;)V", hr, "ManageLifeCycleClockDataUseCase.c -> HomeClock.reedit")
# ... and the automatic clock place / stretch suggestion for a new picture (ClockPositionSuggestion, "not reedit case")
f = by_text('"not reedit case"')
def hq(body):
    a = "    invoke-virtual {v7}, Lcom/samsung/android/lockscreen/editor/item/domain/entity/preview/EntryInfo;->isReeditCase()Z\n\n    move-result v7\n"
    assert body.count(a) == 1, "suggestion policy: isReeditCase"
    return body.replace(a, a + "\n    invoke-static {v7}, %s->reedit(Z)Z\n\n    move-result v7\n" % HC, 1)
patch(f, "public final a(Lke/e;)V", hq, "ClockPositionSuggestion reedit check -> HomeClock.reedit")
# ... and the stretch on/off Samsung's subject detection sets ~2 s after the editor opens: the WallpaperObjectData
#     collector's EnableClockStretchedUseCase.r(isStretchableWallpaper == true) -> HomeClock.stretchable (the restored
#     home clock keeps its saved stretch on/off), released at the first ResetStretchDataUseCase.a (mf.c2, clock changed)
ecs = cls(by_text('"EnableClockStretchedUseCase"'))
assert re.search(r"^\.method public r\(Z\)V$", open(by_text('"EnableClockStretchedUseCase"')).read(), re.M), "EnableClockStretchedUseCase.r(Z)"
assert re.search(r"^\.method public final setSupportStretch\(Z\)V$", open(glob.glob(root + "/smali*/com/samsung/android/lockscreen/editor/item/domain/entity/item/clock/ClockData.smali")[0]).read(), re.M), "ClockData.setSupportStretch"
ANCH = (r"    invoke-virtual \{\w+\}, Lcom/samsung/android/lockscreen/editor/item/domain/entity/wallpaper/WallpaperObjectData;->isStretchableWallpaper\(\)Ljava/lang/Boolean;\n"
        r"(?:\n|    [^\n]*\n){1,12}?"
        r"    invoke-static \{\w+, \w+\}, Lkotlin/jvm/internal/Intrinsics;->areEqual\(Ljava/lang/Object;Ljava/lang/Object;\)Z\n\n"
        r"    move-result (\w+)\n\n"
        r"    invoke-virtual \{(\w+), \1\}, %s->r\(Z\)V\n" % re.escape(ecs))
done = [x for x in glob.glob(root + "/smali*/**/*.smali", recursive=True) if HC + "->stretchable(Z)Z" in open(x).read()]
hits = done or [x for x in glob.glob(root + "/smali*/**/*.smali", recursive=True) if re.search(ANCH, open(x).read())]
assert len(hits) == 1, "WallpaperObjectData collector -> EnableClockStretchedUseCase.r: %d" % len(hits)
def hst(body):
    m = re.search(ANCH, body)
    assert m and len(re.findall(ANCH, body)) == 1 and low(body, m.group(1)), "stretch collector call"
    call = "    invoke-virtual {%s, %s}, %s->r(Z)V\n" % (m.group(2), m.group(1), ecs)
    i = m.end() - len(call)
    assert body[i:m.end()] == call
    return body[:i] + "    invoke-static {%s}, %s->stretchable(Z)Z\n\n    move-result %s\n\n" % (m.group(1), HC, m.group(1)) + body[i:]
if done:
    print("  - %s collector already hooked" % cls(hits[0]))
else:
    s_ = open(hits[0]).read()
    sig = [mm.group(1) for mm in re.finditer(r"^\.method (.*)\n", s_, re.M) if re.search(ANCH, method(s_, mm.group(1)))]
    assert len(sig) == 1, "stretch collector method: %d" % len(sig)
    patch(hits[0], sig[0], hst, "%s collector -> HomeClock.stretchable" % cls(hits[0]))
f = by_text('"ResetStretchDataUseCase"')
def hrs(body):
    n = nlocals(body)
    hdr = "    .locals %d\n\n" % n
    assert body.count(hdr) == 1 and n + 1 <= 16, "ResetStretchDataUseCase.a locals"
    return body.replace(hdr, hdr + "    invoke-static {p0}, %s->stretchReset(Ljava/lang/Object;)V\n\n" % HC, 1)
assert re.search(r"^\.field public final a:Lpe/d;$", open(f).read(), re.M), "ResetStretchDataUseCase.a (clock data repository)"
patch(f, "public final a(Lcom/samsung/android/lockscreen/editor/item/domain/entity/item/clock/positionsuggestion/SuggestionState;)V", hrs,
      "ResetStretchDataUseCase.a -> HomeClock.stretchReset")
# ... and the stretch heights Samsung fits to the subject (ApplyStretchResultUseCase, the vo.t coroutine of the stretch
#     area listener): fontHeight = calculateStretchHeightList(...) goes through HomeClock.stretchHeights (the restored
#     home clock keeps its saved heights until it is moved, resized or changed)
f = by_text('"apply fontHeight="')
CDP = "Lcom/samsung/android/lockscreen/editor/item/domain/entity/item/clock/"
SH = (r"(    :goto_\d+\n)"
      r"    invoke-virtual \{(\w+)\}, {cd}ClockData;->getClockFontData\(\){cd}ClockFontData;\n\n"
      r"    move-result-object (\w+)\n\n"
      r"    invoke-virtual \{\3\}, {cd}ClockFontData;->getClockStretchData\(\){cd}ClockStretchData;\n\n"
      r"    move-result-object \3\n\n"
      r"    invoke-virtual \{\3\}, {cd}ClockStretchData;->getFontHeight\(\)Ljava/util/List;\n\n"
      r"    move-result-object \3\n\n"
      r"    invoke-static \{\3, (\w+)\}, Lkotlin/jvm/internal/Intrinsics;->areEqual\(Ljava/lang/Object;Ljava/lang/Object;\)Z\n\n"
      r"    move-result \3\n\n"
      r"    if-eqz \3, :\w+\n\n"
      r"    const-string(?:/jumbo)? \w+, \"skip update fontHeight because it\\'s same with previous\"\n").replace("{cd}", re.escape(CDP))
def hsh(body):
    m = re.findall(SH, body)
    assert len(m) == 1, "ApplyStretchResult: fontHeight compare %d" % len(m)
    label, data, tmp, fit = m[0]
    assert low(body, data) and low(body, fit), "ApplyStretchResult registers"
    assert re.search(r"    invoke-virtual \{\w+, %s\}, %sClockStretchData;->setFontHeight\(Ljava/util/List;\)V\n" % (fit, re.escape(CDP)), body), "ApplyStretchResult: setFontHeight(fit)"
    call = ("    invoke-static {%s, %s}, %s->stretchHeights(Ljava/lang/Object;Ljava/util/List;)Ljava/util/List;\n\n"
            "    move-result-object %s\n\n") % (data, fit, HC, fit)
    return re.sub(SH, lambda mm: mm.group(1) + call + mm.group(0)[len(mm.group(1)):], body, count=1)
patch(f, "public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;", hsh, "ApplyStretchResult (%s) -> HomeClock.stretchHeights" % cls(f))
yb = open(glob.glob(root + "/smali*/yc/b0.smali")[0]).read()
assert re.search(r"^\.method public static b\(Lcom/samsung/android/lockscreen/editor/item/domain/entity/item/clock/ClockData;\)%s$" % re.escape(WCB), yb, re.M), "yc.b0.b (bundle from ClockData)"

# 5c. Home editor zoom-out + rotation (EditXf): CropImageView touch / pinch, MaskImageView draw, SaveImageMaker save
XF = "Lcom/samsung/android/app/dressroom/homeclock/EditXf;"
W = "com/samsung/android/app/dressroom/presentation/preview/widget/"
def one(path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, "%s: %d" % (path, len(hits))
    return hits[0]
def xpatch(f, sig, fn, what):
    s = open(f).read()
    body = method(s, sig)
    if XF in body:
        print("  - %s already hooked" % what)
        return
    new = fn(body)
    assert new != body and XF in new, what
    open(f, "w").write(s.replace(body, new, 1))
    print("  - %s" % what)
def at_start(call, regs_max):
    def fn(body):
        n = nlocals(body)
        assert n + regs_max <= 16, "locals %d" % n
        hdr = "    .locals %d\n\n" % n
        assert body.count(hdr) == 1
        return body.replace(hdr, hdr + call, 1)
    return fn
f = one(W + "CropImageView.smali")
s = open(f).read()
for fld in (".field public C:Z", ".field public D:Z", ".field public E:Z", ".field public x:F", ".field public R:Lv9/i;", ".field public k:Ld7/w;"):
    assert fld in s, "CropImageView " + fld
# view types (EditXf.viewType: the main picture is NONE, frame layouts show FRAME_* views)
dw = open(one("d7/w.smali")).read()
for e_ in ("NONE", "OBJECT", "FRAME_BACKGROUND", "FRAME_BASE", "FRAME_BOTTOM"):
    assert ".field public static final enum %s:Ld7/w;" % e_ in dw, "d7.w." + e_
# the Effect of the picture (HomeClock.styleName / styledSubject): e7.h0.f2 (h7.x) .N (h7.i), d7.m subject variants
assert re.search(r"^\.field public f2:Lh7/x;$", open(one("e7/h0.smali")).read(), re.M), "e7.h0.f2"
assert re.search(r"^\.field public N:Lh7/i;$", open(one("h7/x.smali")).read(), re.M), "h7.x.N"
hi = open(one("h7/i.smali")).read()
for e_ in ("GrayScale", "Shadow", "BlurAll"):
    assert ".field public static final enum %s:Lh7/i;" % e_ in hi, "h7.i." + e_
dm = open(one("d7/m.smali")).read()
for fld in ("k", "l", "m"):
    assert ".field public %s:Landroid/graphics/Bitmap;" % fld in dm, "d7.m." + fld
for m in ("public final getDrawableInner()Landroid/graphics/drawable/Drawable;", "public final getDrawableBounds()Landroid/graphics/RectF;",
          "public final getDrawableOriginScaledBounds()Landroid/graphics/RectF;", "public final getMFrameBounds()Landroid/graphics/RectF;"):
    assert re.search(r"^\.method %s$" % re.escape(m), s, re.M), "CropImageView." + m
xpatch(f, "public final onTouchEvent(Landroid/view/MotionEvent;)Z", at_start(
    "    invoke-static {p0, p1}, %s->touch(Landroid/view/View;Landroid/view/MotionEvent;)Landroid/view/MotionEvent;\n\n    move-result-object p1\n\n" % XF, 2),
    "CropImageView.onTouchEvent -> EditXf.touch")
xpatch(f, "public final N(F)V", at_start(
    "    invoke-static {p0, p1}, %s->scale(Landroid/view/View;F)F\n\n    move-result p1\n\n" % XF, 2), "CropImageView.N -> EditXf.scale")
f = one(W + "MaskImageView.smali")
def hdraw(body):
    a = "    :try_start_0\n    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V\n    :try_end_0\n"
    assert body.count(a) == 1 and "    :goto_0\n    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V\n\n    sget-boolean v0," in body, "MaskImageView.onDraw: super call"
    return body.replace(a, "    :try_start_0\n    invoke-static {p0, p1}, %s->draw(Landroid/view/View;Landroid/graphics/Canvas;)Z\n\n    move-result v0\n\n"
                        "    if-nez v0, :sec_ext_drawn\n\n    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V\n\n    :sec_ext_drawn\n    :try_end_0\n" % XF, 1)
xpatch(f, "public onDraw(Landroid/graphics/Canvas;)V", hdraw, "MaskImageView.onDraw -> EditXf.draw")
f = by_text('"makeBackgroundImage"')
s = open(f).read()
for fld in (".field public final f:Landroid/util/Size;", ".field public h:Landroid/graphics/Bitmap;", ".field public o:F", ".field public p:F",
            ".field public final c:J", ".field public q:F", ".field public r:F", ".field public s:F", ".field public t:F",
            ".field public final v:Landroid/graphics/RectF;", ".field public w:Landroid/graphics/RectF;"):
    assert fld in s, "SaveImageMaker " + fld
assert re.search(r"^\.field private a:Ljava/util/ArrayList;$", open(one("c7/c0.smali")).read(), re.M), "c7.c0.a (expand offsets)"
# the frame edit kept for a re-edit (SavedFrame, from bakeBackground): next to Samsung's layer files, the directory
# SaveImageMaker.a() creates and returns; a re-edit names that wallpaper's bg_region there in its intent (f6.d)
assert '"createDirectory "' in method(s, "public final a()Ljava/lang/String;"), "SaveImageMaker.a (layer directory)"
hits = []
for x in glob.glob(root + "/smali*/**/*.smali", recursive=True):
    t = open(x).read()
    if '"saved_bg_region_path_list"' in t and '"re_edit_screen"' in t and '"bg_region"' in t and "Landroid/content/Intent;->putStringArrayListExtra(" in t:
        hits.append(x)
assert len(hits) == 1, "re-edit intent with saved_bg_region_path_list: %d classes" % len(hits)
for name, typ in (("preview_switch_title_layout", "id"), ("set_wallpaper_btn_bg", "drawable"), ("preview_selector_text_set", "drawable"),
                  ("edit_switch_preview_title_text_size", "dimen"), ("tab_color", "string"), ("style_item_blur", "string"),
                  ("align_assist_line", "drawable"), ("guide_box_white", "color"), ("align_assist_line_width", "dimen")):
    assert re.search(r'<public type="%s" name="%s" ' % (typ, name), open(root + "/res/values/public.xml").read()), "resource %s/%s" % (typ, name)
xpatch(f, "public final f(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Ljava/lang/String;)V", at_start(
    "    invoke-static {p0, p1, p2, p3}, %s->bakeBackground(Ljava/lang/Object;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;)V\n\n" % XF, 0),
    "SaveImageMaker.f -> EditXf.bakeBackground")
def hobj(body):
    hdr = "    .locals %d\n\n" % nlocals(body)
    assert body.count(hdr) == 1
    return body.replace(hdr, hdr + "    invoke-static/range {p0 .. p3}, %s->bakeObject(Ljava/lang/Object;Landroid/graphics/Bitmap;Landroid/graphics/Rect;F)Landroid/graphics/Bitmap;\n\n"
                        "    move-result-object p1\n\n    invoke-static/range {p3 .. p3}, %s->objectScale(F)F\n\n    move-result p3\n\n" % (XF, XF), 1)
xpatch(f, "public final h(Landroid/graphics/Bitmap;Landroid/graphics/Rect;FLjava/lang/String;)Landroid/graphics/Bitmap;", hobj, "SaveImageMaker.h -> EditXf.bakeObject")
def hthumb(body):
    hdr = "    .locals %d\n\n" % nlocals(body)
    assert body.count(hdr) == 1 and nlocals(body) + 2 <= 16
    return body.replace(hdr, hdr + "    invoke-static {p0, p1}, %s->thumbnail(Ljava/lang/Object;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;\n\n    move-result-object p1\n\n" % XF, 1)
xpatch(f, "public final o(Landroid/graphics/Bitmap;)Ljava/lang/String;", hthumb, "SaveImageMaker.o -> EditXf.thumbnail")
def hxml(body):
    hdr = "    .locals %d\n\n" % nlocals(body)
    assert body.count(hdr) == 1
    return body.replace(hdr, hdr + "    invoke-static/range {p0 .. p2}, %s->beforeXml(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/lang/Object;)V\n\n" % XF, 1)
xpatch(f, "public final i(Ljava/util/ArrayList;Lc7/c0;)V", hxml, "SaveImageMaker.i -> EditXf.beforeXml")
# clock fit: the subject region of the stretch pipeline (ql.h WallpaperDrawingSizeProcess, the stage before
# frameHideObjectProcess) through T; EditorStretchAreaMediatorImpl.setObjectRegion (p8.h0.j) remembered to re-send it
qc = open(one("ql/c.smali")).read()
assert ".field public final a:Ljava/lang/String;" in qc and ".field public final b:Lql/c;" in qc, "ql.c tag / next"
assert '"WallpaperDrawingSizeProcess"' in open(one("ql/h.smali")).read(), "ql.h tag"
md = open(one("mb/d.smali")).read()
assert '"frameHideObjectProcess"' in md and ".field public k:Lmb/b;" in md, "mb.d frameHideObjectProcess / first stage k"
assert ".field public e:Ljava/lang/Object;" in qc, "ql.c last output e"
assert ".field public final g:Lmb/d;" in open(one("p8/h0.smali")).read(), "p8.h0 detector g"
def hregion(body):
    a = ("    invoke-virtual {p0, p1, p2}, Lql/h;->h(Landroid/graphics/Region;Landroid/util/Size;)Landroid/graphics/Region;\n\n"
         "    move-result-object p0\n\n    return-object p0\n")
    assert body.count(a) == 1, "ql.h.d bridge"
    return body.replace(a, "    invoke-virtual {p0, p1, p2}, Lql/h;->h(Landroid/graphics/Region;Landroid/util/Size;)Landroid/graphics/Region;\n\n"
                        "    move-result-object p1\n\n    invoke-static {p0, p1, p2}, %s->stretchRegion(Ljava/lang/Object;Landroid/graphics/Region;Landroid/util/Size;)Landroid/graphics/Region;\n\n"
                        "    move-result-object p0\n\n    return-object p0\n" % XF, 1)
xpatch(one("ql/h.smali"), "public final bridge synthetic d(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;", hregion,
       "WallpaperDrawingSizeProcess.d -> EditXf.stretchRegion")
f = one("p8/h0.smali")
assert '"EditorStretchAreaMediatorImpl"' in open(f).read() and '"setObjectRegion: "' in open(f).read(), "p8.h0 setObjectRegion"
xpatch(f, "public final j(Landroid/graphics/Region;)V", at_start(
    "    invoke-static {p0, p1}, %s->objectRegion(Ljava/lang/Object;Landroid/graphics/Region;)V\n\n" % XF, 0),
    "EditorStretchAreaMediatorImpl.setObjectRegion -> EditXf.objectRegion")

# 5d. frame size (FrameSize): the save's frame layer crops (SaveImageMaker.g(plate, (port, land) margins)) for the
# kept frame size; the hole / minimum zoom / picture bounds of the frame views are set through CropImageView's own setters
FS = "Lcom/samsung/android/app/dressroom/homeclock/FrameSize;"
f = by_text('"makeBackgroundImage"')
def xpatch_fs(body):
    body = body.replace("    .locals %d\n\n" % nlocals(body), "    .locals %d\n\n    invoke-static {p2}, %s->saveRatios(Ljava/lang/Object;)Ljava/lang/Object;\n\n"
                        "    move-result-object p2\n\n    check-cast p2, Lva/p;\n\n" % (nlocals(body), FS), 1)
    # the result too: a frame smaller than the plate covers gets its plate bitmap padded (FrameSize.saveResult)
    ret = "    invoke-direct {p2, p1, p0}, Lva/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V\n\n    return-object p2\n"
    assert body.count(ret) == 1, "SaveImageMaker.g: result"
    return body.replace(ret, ret.replace("    return-object p2\n", "    invoke-static {p2}, %s->saveResult(Ljava/lang/Object;)Ljava/lang/Object;\n\n"
                                         "    move-result-object p2\n\n    check-cast p2, Lva/p;\n\n    return-object p2\n" % FS), 1)
s5 = open(f).read()
b5 = method(s5, "public final g(Landroid/graphics/drawable/Drawable;Lva/p;)Lva/p;")
if FS in b5:
    print("  - SaveImageMaker.g already hooked")
else:
    assert b5.count("    .locals %d\n\n" % nlocals(b5)) == 1
    open(f, "w").write(s5.replace(b5, xpatch_fs(b5), 1))
    print("  - SaveImageMaker.g -> FrameSize.saveRatios")
# the saved front plate (FRAME_BOTTOM task: the plate copy just before SaveImageMaker.g) below Samsung's size: the faded
# base plate (FrameSize.saveFront), so the pop-out fades into the frame on the home screen as in the editor
gcall = "    invoke-virtual {v0, v1, p0}, Ld7/z;->g(Landroid/graphics/drawable/Drawable;Lva/p;)Lva/p;\n"
# "frame_bottom.png" is in 6 classes (SaveImageMaker, the editor, loaders): the task is the Runnable that saves both plates via g
hits = [f for f in glob.glob(root + "/smali*/**/*.smali", recursive=True)
        if all(t in open(f).read() for t in ('"frame_bottom.png"', '"frame_base.png"', ".implements Ljava/lang/Runnable;", gcall))]
assert len(hits) == 1, "frame plate save task: %d classes" % len(hits)
f = hits[0]
s6 = open(f).read()
b6 = method(s6, "public final run()V")
if FS + "->saveFront" in b6:
    print("  - frame_bottom save already hooked")
else:
    i = b6.index(gcall)
    assert i < b6.index('"frame_bottom.png"') < b6.index('"frame_base.png"'), "frame plate save task: branch order"
    hook = ("    invoke-static {v1, p0}, %s->saveFront(Landroid/graphics/drawable/Drawable;Ljava/lang/Object;)Landroid/graphics/drawable/Drawable;\n\n"
            "    move-result-object v1\n\n" % FS)
    nb = b6[:i] + hook + b6[i:]
    open(f, "w").write(s6.replace(b6, nb, 1))
    print("  - frame_bottom save -> FrameSize.saveFront")
# the frame paths of the clock fit (EditorStretchAreaMediatorImpl.updateCroppedFramePath, p8.h0.o) at the frame size
f = one("p8/h0.smali")
assert '"updateCroppedFramePath: "' in open(f).read(), "p8.h0 updateCroppedFramePath"
assert re.search(r"^\.method public final n\(Lcom/samsung/android/app/dressroom/presentation/preview/widget/CropImageView;\)V$", open(f).read(), re.M) and '"updateCropRect: null drawable"' in open(f).read(), "p8.h0.n updateCropRect"
def hpaths(body):
    n = nlocals(body)
    assert n >= 1
    hdr = "    .locals %d\n\n" % n
    assert body.count(hdr) == 1
    call = ("    const/4 v0, 0x0\n\n    invoke-static {p0, p1, v0}, %s->framePath(Ljava/lang/Object;Landroid/graphics/Path;I)Landroid/graphics/Path;\n\n"
            "    move-result-object p1\n\n    const/4 v0, 0x1\n\n    invoke-static {p0, p2, v0}, %s->framePath(Ljava/lang/Object;Landroid/graphics/Path;I)Landroid/graphics/Path;\n\n"
            "    move-result-object p2\n\n") % (FS, FS)
    return body.replace(hdr, hdr + call, 1)
s5 = open(f).read()
b5 = method(s5, "public final o(Landroid/graphics/Path;Landroid/graphics/Path;)V")
if FS in b5:
    print("  - updateCroppedFramePath already hooked")
else:
    open(f, "w").write(s5.replace(b5, hpaths(b5), 1))
    print("  - updateCroppedFramePath -> FrameSize.framePath")
vp = open(one("va/p.smali")).read()
assert ".field public final a:Ljava/lang/Object;" in vp and ".field public final b:Ljava/lang/Object;" in vp and ".method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V" in vp, "va.p"
ci = open(one(W + "CropImageView.smali")).read()
for sig in ("public final setMFrameBounds(Landroid/graphics/RectF;)V", "public final setMinScale(F)V",
            "public final setDrawableBoundsExternal(Landroid/graphics/RectF;)V", "public final getMFrameBounds()Landroid/graphics/RectF;"):
    assert re.search(r"^\.method %s$" % re.escape(sig), ci, re.M), "CropImageView " + sig

# 6. helper classes into the last dex, menu icon resources
for old in glob.glob(root + "/smali*/com/samsung/android/app/dressroom/homeclock"):
    shutil.rmtree(old)
dirs = sorted((d for d in glob.glob(root + "/smali_classes*") if re.fullmatch(r"smali_classes\d+", os.path.basename(d))),
              key=lambda d: int(os.path.basename(d)[len("smali_classes"):]))
dst = os.path.join(dirs[-1] if dirs else root + "/smali", "com/samsung/android/app/dressroom/homeclock")
shutil.copytree(os.path.join(helpers, "com/samsung/android/app/dressroom/homeclock"), dst)
print("  - %d helper classes -> %s" % (len(os.listdir(dst)), os.path.relpath(dst, root)))
for name in os.listdir(os.path.join(res, "drawable")):
    shutil.copyfile(os.path.join(res, "drawable", name), os.path.join(root, "res/drawable", name))
assert os.path.exists(root + "/res/drawable/preview_selector_icon_frame.xml") and 'name="clock_item_name"' in open(root + "/res/values/strings.xml").read()

# 7. versionCode above the Galaxy Store builds
if version_code:
    y = root + "/apktool.yml"
    t = open(y).read()
    m = re.search(r"^(\s*versionCode: )'?(\d+)'?$", t, re.M)
    assert m, "apktool.yml versionCode"
    if m.group(2) != version_code:
        assert int(version_code) > int(m.group(2)), "versionCode would go down"
        open(y, "w").write(t[:m.start()] + m.group(1) + version_code + t[m.end():])
        print("  - versionCode %s -> %s" % (m.group(2), version_code))
PYEOF
unset DRESSROOM DRESSROOM_SRC DRESSROOM_VERSION_CODE DRESSROOM_APK DRESSROOM_SHA
