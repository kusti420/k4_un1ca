# See module.prop. OFF by default twice over: the file `disable` keeps this module out of the build until it has been
# tried on a phone, and with the module built in the panel only shows while persist.sys.qs_panel_style is "shoal".
#
# Seam: SecQSPanelCompose (the ViewController of SecQSPanelComposeRoot, id sec_quick_panel_compose_root in qs_panel.xml).
# attachComposeView() (from onViewAttached) builds Samsung's ComposeView and adds it to the root. It now first calls
# ShoalQs.attach(this): false (property not "shoal", or anything failed) = the original code runs untouched; true = a
# plain-View ShoalPanelView was added instead and the method returns. onViewDetached() first calls ShoalQs.detach(this)
# (no-op without a Shoal panel); the rest of it already null-checks composeView / composeAttachDisposable.
# The panel classes (smali/, generated from src/ by src/build.sh: javac + d8 + baksmali against src/stubs) go into a
# dex of their own: classes3.dex (the Quick Settings code) is short of method ids.
#
# What the shade expects from the panel (read from NotificationPanelViewController$TouchHandler.onInterceptTouchEvent,
# QuickSettingsControllerImpl.onIntercept, PanelSlideEventHandler.initiateSlide), all through SecQSPanelComposeAdapter:
#   - isCollapsible (state flow, default false; Samsung's tile grid sets it): with Quick Settings fully open the
#     shade's own intercept logic (pull up to close) only runs while it is true.
#   - collapsibleAreas (window coordinates, Samsung's key "LandscapeHeader"): a touch that goes down in one takes the
#     normal down path when collapsible, and is taken from the panel at once when not.
#   - slidableAreas: rects of SLIDERS (brightness, volume, media seek), keyed by each slider's own id; a drag that
#     goes down in one along the rect's long side neither slides the split panel (PanelSlideEventHandler) nor starts
#     the shade's collapse (TouchHandler, isInSlidableAreaWithDelta). The Shoal brightness slider registers its
#     visible window rect under "ShoalBrightness" while the panel is open (removed when closed, under a detail,
#     scrolled away, released). nonCollapsibleAreas: the tile box expand button; stays empty here.
#     With more than one tile page the pager's visible rect goes in too, as "ShoalPager0".."ShoalPagerN": horizontal
#     bands each strictly wider than tall, because isInSlidableAreaWithDelta only counts a drag along a rect's long
#     side; so a sideways swipe turns the page (no split slide, no collapse) and a vertical drag still closes the panel.
#
# == GUARD ==
# Crash-loop breaker (ShoalGuard / ShoalStrikes): ShoalQs.attach counts SystemUI starts that died before 20 s of uptime
# (consecutive, within one boot) and uncaught exceptions with a Shoal frame (within 10 minutes), in the file
# files/shoal_guard of SystemUI's device-protected data dir. At three of either the next start leaves Samsung's panel,
# writes Settings.Global k4_shoal_forced_off=1 (read by ShoalQs and by the Settings switch as "off"; the switch deletes
# it), puts split_quick_panel back as the switch does and logs "IchthysOS quick panel turned off after repeated SystemUI
# crashes". Boots and the switch's own restart (k4_qs_style_restart) are not counted. No SystemUI class is patched for it.
# == /GUARD ==
#
# == SPLIT ==
# Shade mode keeper (ShoalSplit): while the Shoal panel is attached Settings.Secure split_quick_panel is put back to 0
# when something sets it (Reset all settings, Smart Switch restore, Good Lock QuickStar, adb); see ShoalSplit.java for
# who can and cannot. Samsung's own panel settings screen stays unreachable, which is checked below.
# == /SPLIT ==
#
# == CLOCK ==
# Collapsed shade clock (ShoalCollapsedClock, only with persist.sys.qs_panel_clock=1, default off, never on a phone
# yet): the clock in the collapsed shade is Samsung's own (header_clock + header_date in quick_qs_date_buttons, one
# line, 23 / 15 dp), not Shoal's; with the property set a collapsed ShoalHeader (IchthysOS ShoalShadeHeader with
# showRinger = false: 30 sp clock with accent seconds over the date, weather) takes their place and the row's fixed
# height becomes wrap-content. The layout it relies on is checked below.
# == /CLOCK ==
#
# == EDITOR ==
# Edit: ShoalEditor opens the Shoal tile editor (ShoalEditView, a plain-View port of IchthysOS ShoalEditTileGrid.kt) over
# the panel. It writes tiles only through QSHost (ShoalTileStore) and the k4_shoal_* keys; checked below.
# == /EDITOR ==
#
# == FLASHLIGHT ==
# Flashlight long press: ShoalFlashlightPopup, the IchthysOS flashlight strength dialog (FlashlightDialogDelegate.kt /
# FlashlightSlider.kt) as a card in the panel's own view tree (no window, the shade stays open): on/off and a 0..5
# slider, live while dragging. The levels and their storage are Samsung's: SecFlashlightControllerImpl
# .setFlashlightLevel(level, persist), what One UI's own flashlight detail calls; checked below.
# == /FLASHLIGHT ==
#
# Brightness (ShoalBrightnessController) follows Samsung's slider: SecBrightBarViewModel level (0..1) ->
# BrightnessUtils.convertLinearToGammaFloat(level, 0, 1) -> ScreenBrightnessInteractorImpl.toLinearBrightness
# (convertGammaToLinearFloat(min, max, gamma), min/max from BrightnessInfo) -> ScreenBrightnessDisplayManagerRepository:
# DisplayManager.setTemporaryBrightness(IF) while dragging, DisplayManager.setBrightness(IF) on release (the framework
# persists it), the same in auto brightness. The level shown and dragged is IchthysOS's gamma-space position,
# convertLinearToGammaFloat(brightness, min, max) / 65535 (ShoalBrightnessMath; One UI's own slider shows the linear
# normalisation instead), and back with convertGammaToLinearFloat(min, max, level x 65535). SystemUI's BrightnessUtils
# is linked (checked below); the framework calls (hidden) are made by reflection and checked against nothing here.
# The auto-brightness floor (Settings.System auto_brightness_min_floor / _enabled, IchthysOS's keys) is drawn and
# dragged here and enforced by services.jar (services/services.sh, == FLOOR ==).
SYSTEMUI="priv-app/SystemUI/SystemUI.apk"
DECODE_APK "system_ext" "$SYSTEMUI" || ABORT "qs_ichthys_style: failed to decode $SYSTEMUI"
python3 - "$APKTOOL_DIR/system_ext/$SYSTEMUI" "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/smali" << 'PYEOF' || ABORT "qs_ichthys_style: smali patch failed"
import glob, os, re, shutil, sys
root, helpers = sys.argv[1], sys.argv[2]
MARK = "# qs_ichthys_style"
SUI = "com/android/systemui/"
Q = SUI + "samsung/quicksetting/"
PKG = Q + "shoal"
SHOAL = "L" + PKG + "/ShoalQs;"
PANEL = "L" + Q + "SecQSPanelCompose;"
ADAPTER = "L" + Q + "SecQSPanelComposeAdapter;"
ROOT = "L" + Q + "view/SecQSPanelComposeRoot;"
RSF = "Lkotlinx/coroutines/flow/ReadonlyStateFlow;"
HOST = "L" + SUI + "qs/QSHost;"
TILE = "L" + SUI + "plugins/qs/QSTile"
EXP = "L" + SUI + "animation/Expandable;"

def one(path):
    hits = glob.glob(root + "/smali*/" + path)
    assert len(hits) == 1, (path, hits)
    return hits[0]

def has(path, *needles):
    s = open(one(path)).read()
    for n in needles:
        assert n in s, (path, n)
    return s

def method(s, sig):
    """(start, end) of the body of the method whose .method line ends with sig"""
    m = re.search(r"^\.method [^\n]*" + re.escape(sig) + r"\n", s, re.M)
    assert m, sig
    return m.end(), s.index("\n.end method", m.end())

def abstract_methods(s):
    return re.findall(r"^\.method public abstract (\S+)$", s, re.M)

# --- everything the panel classes link against (src/stubs mirrors exactly these) ---------------------------------------
has(Q + "SecQSPanelCompose.smali",
    ".super L" + SUI + "util/ViewController;",
    ".field public final composeAdapter:" + ADAPTER, ".field public final qsSceneProvider:Ljavax/inject/Provider;",
    ".field public final scope:Lkotlinx/coroutines/CoroutineScope;", ".field public final view:" + ROOT)
has(Q + "view/SecQSPanelComposeRoot.smali", ".super Landroid/widget/FrameLayout;")
has(Q + "SecQSPanelComposeAdapter.smali",
    ".field public final _isCollapsible:Lkotlinx/coroutines/flow/StateFlowImpl;", ".field public final collapsibleAreas:Ljava/util/Map;",
    ".field public final detailVisible:" + RSF, ".field public final expansionFraction:" + RSF,
    ".field public final legacyDetailVisible:" + RSF, ".field public final slidableAreas:Ljava/util/Map;",
    ".field public final nonCollapsibleAreas:Ljava/util/Map;",
    ".method public final isInCollapsibleArea(FF)Z", "check-cast v0, Landroidx/compose/ui/geometry/Rect;",
    ".method public final isInSlidableAreaWithDelta(FFFF)Z")
# == MOTION == the panel follows two fractions (ShoalMotion): the Quick Settings expansion (expansionFraction, and while
# the notification stack is overscrolled ShadeRepositoryImpl.qsExpansion, which LegacyQsExpandAnimator does not pass
# on then) and the shade expansion (qqsExpansionFraction, from every ShadeExpansionChangeEvent).
s = has(Q + "SecQSPanelComposeAdapter.smali", ".field public final qqsExpansionFraction:" + RSF)
s = has(SUI + "qs/animator/QsTransitionAnimator.smali")
a, b = method(s, "onPanelExpansionChanged(L" + SUI + "shade/ShadeExpansionChangeEvent;)V")
assert ADAPTER + "->_qqsExpansionFraction:Lkotlinx/coroutines/flow/StateFlowImpl;" in s[a:b] \
    and "L" + SUI + "shade/ShadeExpansionChangeEvent;->fraction:F" in s[a:b], \
    "QsTransitionAnimator.onPanelExpansionChanged no longer feeds qqsExpansionFraction with the shade fraction"
has(SUI + "qs/animator/SecQSImplAnimatorManager.smali",
    ".field public final mTransitionAnimator:L" + SUI + "qs/animator/QsTransitionAnimator;",
    "L" + SUI + "shade/ShadeExpansionStateManager;->addExpansionListener(")
has(SUI + "qs/animator/QsAnimatorState.smali", ".field public static expandedByNotiOverScroll:Z")
s = has(SUI + "qs/animator/LegacyQsExpandAnimator.smali")
a, b = method(s, "setQsExpansionPosition(F)V")
assert "L" + SUI + "qs/animator/QsAnimatorState;->expandedByNotiOverScroll:Z" in s[a:b], \
    "LegacyQsExpandAnimator.setQsExpansionPosition no longer skips overscroll (ShoalPanelView.readExpansion)"
has(SUI + "shade/SecPanelSplitHelper.smali", ".field public static isEnabled:Z")
has(SUI + "shade/data/repository/ShadeRepository.smali",
    ".class public interface abstract L" + SUI + "shade/data/repository/ShadeRepository;")
has(SUI + "shade/data/repository/ShadeRepositoryImpl.smali",
    ".class public final L" + SUI + "shade/data/repository/ShadeRepositoryImpl;",
    ".implements L" + SUI + "shade/data/repository/ShadeRepository;", ".field public final qsExpansion:" + RSF,
    ".field public final legacyExpandImmediate:" + RSF)
s = has(SUI + "shade/QuickSettingsControllerImpl.smali")
a, b = method(s, "setExpandImmediate(Z)V")
assert "L" + SUI + "shade/data/repository/ShadeRepositoryImpl;->_legacyExpandImmediate:" in s[a:b], \
    "QuickSettingsControllerImpl.setExpandImmediate no longer stores the flag in ShadeRepositoryImpl"
s = has(SUI + "shade/NotificationPanelViewController.smali")
a, b = method(s, "collapse(FZ)V")
assert "L" + SUI + "shade/QuickSettingsControllerImpl;->setExpandImmediate(Z)V" in s[a:b], \
    "NotificationPanelViewController.collapse no longer collapses Quick Settings with the shade (expand immediate)"
# The collapsed row follows the shade like Samsung's own collapsed tiles (ShoalCollapsedRow.openProgress): the curve
# of LegacyQsOpenAnimator.mQQSAnimator on SecHeaderTileLayout ("open_anim", inside the "qqs_expand_anim" container the
# row replaces), D = NotificationPanelViewController.getMaxPanelHeight reached through SecPanelSplitHelper.
s = has(SUI + "qs/animator/LegacyQsOpenAnimator.smali",
        ".field public mQQSAnimator:L" + SUI + "qs/TouchAnimator;",
        "new-instance v0, Landroid/view/animation/PathInterpolator;", "const v1, 0x3ed70a3d    # 0.42f",
        "const v3, 0x3f147ae1    # 0.58f", "instance-of v0, p0, L" + SUI + "shade/NotificationsQuickSettingsContainer;",
        "const p1, 0x3dcccccd    # 0.1f", "mul-int/lit8 v1, v1, 0x3", "L" + SUI + "QpRune;->QUICK_PANEL_BLUR_MASSIVE:Z",
        "invoke-virtual {v0}, L" + SUI + "shade/NotificationPanelViewController;->getMaxPanelHeight()I")
a, b = method(s, "updateAnimators()V")
assert "QSAnimViewProvider$ViewType;->QS_HEADER_QQS_TILE_OPEN_ANIM:" in s[a:b] \
    and "L" + SUI + "qs/animator/LegacyQsOpenAnimator;->mQQSAnimator:" in s[a:b], \
    "LegacyQsOpenAnimator.updateAnimators no longer builds the collapsed-tile animator"
a, b = method(s, "onQsClipBoundChanged(F)V")
assert "L" + SUI + "qs/animator/LegacyQsOpenAnimator;->mQQSAnimator:" in s[a:b] \
    and "L" + SUI + "shade/NotificationPanelViewController;->isExpanded()Z" in s[a:b], \
    "LegacyQsOpenAnimator.onQsClipBoundChanged no longer drives the collapsed tiles from the shade fraction"
s = has(SUI + "qs/SecHeaderTileLayout.smali", 'const-string v1, "open_anim"')
has(SUI + "qs/animator/QsAnimatorState.smali", ".field public static state:I")
has(SUI + "QpRune.smali", ".field public static final QUICK_PANEL_BLUR_MASSIVE:Z")
has(SUI + "shade/SecPanelSplitHelper.smali",
    ".field public final quickSettingsControllerImpl:L" + SUI + "shade/QuickSettingsControllerImpl;")
has(SUI + "Dependency.smali", "const-class v3, L" + SUI + "shade/SecPanelSplitHelper;",
    "const-class v3, L" + SUI + "qs/SecQSPanelResourcePicker;")
has(SUI + "shade/QuickSettingsControllerImpl.smali", ".field public final mPanelViewControllerLazy:Ldagger/Lazy;")
has(SUI + "shade/NotificationPanelViewController.smali",
    ".class public final L" + SUI + "shade/NotificationPanelViewController;",
    ".method public final getMaxPanelHeight()I", ".method public final isExpanded()Z")
has(SUI + "shade/NotificationsQuickSettingsContainer.smali",
    ".class public L" + SUI + "shade/NotificationsQuickSettingsContainer;")
has(SUI + "qs/SecQSPanelResourcePicker.smali", ".class public final L" + SUI + "qs/SecQSPanelResourcePicker;",
    ".method public final getTileIconSize(Landroid/content/Context;)I")
has(SUI + "Dependency.smali", "const-class v3, L" + SUI + "shade/data/repository/ShadeRepository;")
s = has(SUI + "shade/QuickSettingsControllerImpl.smali")
a, b = method(s, "updateExpansion()V")
assert "L" + SUI + "shade/data/repository/ShadeRepositoryImpl;->_qsExpansion:Lkotlinx/coroutines/flow/StateFlowImpl;" in s[a:b] \
    and "L" + SUI + "plugins/qs/QS;->setQsExpansion(FFFF)V" in s[a:b], \
    "QuickSettingsControllerImpl.updateExpansion no longer stores the QS expansion in ShadeRepositoryImpl"
# == /MOTION ==
has("kotlinx/coroutines/flow/ReadonlyStateFlow.smali", ".implements Lkotlinx/coroutines/flow/StateFlow;",
    ".method public final getValue()Ljava/lang/Object;")
has("kotlinx/coroutines/flow/StateFlowImpl.smali", ".method public final getValue()Ljava/lang/Object;",
    ".method public final setValue(Ljava/lang/Object;)V")
has("kotlinx/coroutines/Job.smali", ".method public abstract cancel(Ljava/util/concurrent/CancellationException;)V")
has(SUI + "util/kotlin/JavaAdapterKt.smali",
    ".method public static final collectFlow(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/Flow;Ljava/util/function/Consumer;)Lkotlinx/coroutines/Job;")
has("androidx/compose/ui/geometry/Rect.smali", ".method public constructor <init>(FFFF)V", ".field public final left:F")
has(SUI + "Dependency.smali", ".field public static sDependency:L" + SUI + "Dependency;",
    "getDependencyInner(Ljava/lang/Object;)Ljava/lang/Object;", "const-class v1, L" + SUI + "statusbar/phone/CentralSurfaces;")
has(SUI + "statusbar/phone/CentralSurfacesImpl.smali", ".implements L" + SUI + "statusbar/phone/CentralSurfaces;",
    ".field public mCommandQueueCallbacks:L" + SUI + "statusbar/phone/CentralSurfacesCommandQueueCallbacks;",
    ".field public final mCommandQueueCallbacksLazy:Ldagger/Lazy;")
has(SUI + "statusbar/phone/CentralSurfacesCommandQueueCallbacks.smali", ".field public final mQSHost:" + HOST)
# media dock (ShoalMediaDock): opens the session activity through ActivityStarter, as Samsung's QS media page does
has(SUI + "Dependency.smali", "const-class v3, L" + SUI + "plugins/ActivityStarter;")
has(SUI + "plugins/ActivityStarter.smali", ".class public interface abstract L" + SUI + "plugins/ActivityStarter;",
    ".method public abstract postStartActivityDismissingKeyguard(Landroid/app/PendingIntent;Z)V",
    ".method public abstract postStartActivityDismissingKeyguard(Landroid/content/Intent;I)V")
has(SUI + "samsung/quicksetting/ui/media/components/OneUI90MediaPlayerPageKt$$ExternalSyntheticLambda0.smali",
    "L" + SUI + "plugins/ActivityStarter;->postStartActivityDismissingKeyguard(Landroid/app/PendingIntent;Z)V")
has("dagger/Lazy.smali",".method public abstract get()Ljava/lang/Object;")
has("javax/inject/Provider.smali", ".method public abstract get()Ljava/lang/Object;")
has(Q + "ui/SecQuickSettingScene.smali", ".field public final viewModel:L" + Q + "ui/panel/QuickSettingSceneViewModel;")
has(Q + "ui/panel/QuickSettingSceneViewModel.smali", ".field public final qsHost:" + HOST)
# Both Shoal clocks subscribe to the status bar's current user.
USER_CB = "L" + SUI + "settings/UserTracker$Callback;"
has(SUI + "settings/UserTracker.smali", ".class public interface abstract")
callback = has(SUI + "settings/UserTracker$Callback.smali", ".method public onUserChanged(ILandroid/content/Context;)V")
assert not abstract_methods(callback), "UserTracker.Callback acquired a required method"
has(SUI + "settings/UserTrackerImpl.smali", ".method public final getUserContext()Landroid/content/Context;",
    ".method public final addCallback(" + USER_CB + "Ljava/util/concurrent/Executor;)V",
    ".method public final removeCallback(" + USER_CB + ")V")
has(SUI + "qs/QSHost.smali", ".method public abstract addCallback(" + HOST[:-1] + "$Callback;)V",
    ".method public abstract removeCallback(" + HOST[:-1] + "$Callback;)V", ".method public abstract getTiles()Ljava/util/Collection;")
assert abstract_methods(has(SUI + "qs/QSHost$Callback.smali")) == ["onTilesChanged()V"], "QSHost.Callback changed"
has(SUI + "plugins/qs/QSTile.smali",
    ".method public abstract addCallback(" + TILE + "$Callback;)V", ".method public abstract removeCallback(" + TILE + "$Callback;)V",
    ".method public abstract click(" + EXP + ")V", ".method public abstract secondaryClick(" + EXP + ")V",
    ".method public abstract longClick(" + EXP + ")V", ".method public abstract getState()" + TILE + "$State;",
    ".method public abstract getTileLabel()Ljava/lang/CharSequence;", ".method public abstract getTileSpec()Ljava/lang/String;",
    ".method public abstract setListening(Ljava/lang/Object;Z)V")
assert abstract_methods(has(SUI + "plugins/qs/QSTile$Callback.smali")) == ["onStateChanged(" + TILE + "$State;)V"], "QSTile.Callback changed"
has(SUI + "plugins/qs/QSTile$Icon.smali", ".method public abstract getDrawable(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;")
has(SUI + "plugins/qs/QSTile$State.smali",
    ".field public contentDescription:Ljava/lang/CharSequence;", ".field public expandedAccessibilityClassName:Ljava/lang/String;",
    ".field public icon:" + TILE + "$Icon;", ".field public iconSupplier:Ljava/util/function/Supplier;",
    ".field public label:Ljava/lang/CharSequence;", ".field public secondaryLabel:Ljava/lang/CharSequence;",
    ".field public state:I", ".field public stateDescription:Ljava/lang/CharSequence;", ".method public copy()" + TILE + "$State;")
has(SUI + "animation/Expandable$Companion.smali", ".method public static fromView(Landroid/view/View;)" + EXP)
assert abstract_methods(has(SUI + "animation/LaunchableView.smali")) == ["setShouldBlockVisibilityChanges(Z)V"], "LaunchableView changed"
# the tile's own secondary click falls back to its click (body tap on a pill without details)
s = has(SUI + "qs/tileimpl/QSTileImpl.smali", ".class public abstract L" + SUI + "qs/tileimpl/QSTileImpl;",
        ".field public final mActivityStarter:L" + SUI + "plugins/ActivityStarter;",
        ".method public abstract getLongClickIntent()Landroid/content/Intent;")
a, b = method(s, "handleSecondaryClick(" + EXP + ")V")
assert "->handleClick(" + EXP + ")V" in s[a:b], "QSTileImpl.handleSecondaryClick changed"
# tile interactions (ShoalTileActions): details -> settings screen through ActivityStarter, Samsung's detail tile test
CTRL = "L" + SUI + "animation/ActivityTransitionAnimator$Controller;"
has(SUI + "plugins/qs/QSTile.smali", ".method public getDetailAdapter()L" + SUI + "plugins/qs/DetailAdapter;",
    ".method public isDetailAvailable()Z", ".method public doDetailUnavailableAction()V")
has(SUI + "plugins/qs/QSTile$State.smali", ".method public getStateText(ILandroid/content/res/Resources;)Ljava/lang/CharSequence;")
has(SUI + "plugins/qs/DetailAdapter.smali", ".class public interface abstract",
    ".method public abstract getSettingsIntent()Landroid/content/Intent;")
has(SUI + "plugins/ActivityStarter.smali", ".class public interface abstract",
    ".method public abstract postStartActivityDismissingKeyguard(Landroid/content/Intent;I" + CTRL + ")V")
has(SUI + "animation/ActivityTransitionAnimator$Controller.smali", ".class public interface abstract")
has(SUI + "animation/Expandable.smali", ".class public final " + EXP,
    ".method public final activityTransitionController(Ljava/lang/Integer;)" + CTRL)
has(Q + "ui/details/DetailComposeRune.smali", ".field public static final tilesList:Ljava/util/List;")
# == GRID ==
# Tile icons (ShoalTileView.drawIcon / startIcon). Wi-Fi and auto rotate are QSTileImpl$LottieIcon -> LottieDrawable,
# whose drawDirectlyToCanvas scales bounds.left/top with the composition (preScale, then preTranslate) and whose
# setColorFilter does nothing: the panel gives icons bounds at the origin, moves the canvas, tints with a SrcIn layer,
# and shows a Lottie icon's last frame with setProgress(1f) (start() when a state change brings a new one).
LD = "Lcom/airbnb/lottie/LottieDrawable;"
s = has("com/airbnb/lottie/LottieDrawable.smali", ".class public " + LD, ".super Landroid/graphics/drawable/Drawable;",
        ".implements Landroid/graphics/drawable/Animatable;", ".method public final setProgress(F)V",
        ".method public final start()V", ".method public final setColorFilter(Landroid/graphics/ColorFilter;)V")
a, b = method(s, "drawDirectlyToCanvas(Landroid/graphics/Canvas;)V")
assert "Landroid/graphics/Matrix;->preTranslate(FF)Z" in s[a:b], "LottieDrawable.drawDirectlyToCanvas changed"
has(SUI + "qs/tileimpl/QSTileImpl$LottieIcon.smali", "new-instance p0, " + LD)
# Long press only while the tile handles it (TileUiState.handlesSettingsClick = State.handlesLongClick)
has(SUI + "plugins/qs/QSTile$State.smali", ".field public handlesLongClick:Z")
# == /GRID ==
has(SUI + "Dependency.smali", ", L" + SUI + "plugins/ActivityStarter;\n")
# the shade side this panel is written against (see the header)
has(SUI + "shade/NotificationPanelViewController$TouchHandler.smali",
    ADAPTER + "->isCollapsible:" + RSF, ADAPTER + "->isInCollapsibleArea(FF)Z", "QUICK PANEL COMPOSE, but collapsible area!")
has(SUI + "shade/PanelSlideEventHandler.smali", ADAPTER + "->slidableAreas:Ljava/util/Map;", "->isInSlidableAreaOnDown:Z")
has(SUI + "shade/NotificationPanelViewController$TouchHandler.smali", ADAPTER + "->isInSlidableAreaWithDelta(FFFF)Z")
# the brightness path the Shoal slider copies (see the header): if Samsung's slider moves to other calls, stop here
BU = "Lcom/android/settingslib/display/BrightnessUtils;"
G2L, L2G = BU + "->convertGammaToLinearFloat(FFI)F", BU + "->convertLinearToGammaFloat(FFF)I"
has("com/android/settingslib/display/BrightnessUtils.smali", ".class public " + BU,
    ".method public static final convertGammaToLinearFloat(FFI)F", ".method public static final convertLinearToGammaFloat(FFF)I")
BB = Q + "ui/panel/SecBrightBarViewModel"
BI = "L" + SUI + "brightness/domain/interactor/ScreenBrightnessInteractorImpl;"
has(BB + ".smali", "->_brightLevel:Lkotlinx/coroutines/flow/StateFlowImpl;")
has(BB + "$3.smali", G2L, "->_brightLevel:Lkotlinx/coroutines/flow/StateFlowImpl;")
has(BB + "$onUserChangedBrightness$1.smali", L2G, BI + "->setTemporaryBrightness-mbjqfMo(I")
has(BB + "$updateBrightLevel$1.smali", L2G, BI + "->setBrightness-mbjqfMo(I")
has(SUI + "brightness/domain/interactor/ScreenBrightnessInteractorImpl.smali", G2L, "const v2, 0xffff")
has(SUI + "brightness/data/repository/ScreenBrightnessDisplayManagerRepository$1.smali",
    "Landroid/hardware/display/DisplayManager;->setTemporaryBrightness(IF)V", "Landroid/hardware/display/DisplayManager;->setBrightness(IF)V")
has(SUI + "brightness/data/repository/ScreenBrightnessDisplayManagerRepository$brightnessInfo$1.smali", "const-wide/16 v5, 0x20",
    "Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;J)V")
has(SUI + "brightness/data/repository/ScreenBrightnessDisplayManagerRepository$brightnessInfoValue$2.smali",
    "Landroid/view/Display;->getBrightnessInfo()Landroid/hardware/display/BrightnessInfo;")
# --- Shoal header (ShoalHeader): Samsung's header-button paths it calls by reflection -----------------------------------
# Settings = launchSettings (ActivityStarter.startActivityDismissingKeyguard, 6 args); Power = launchPowerMenu. If Samsung
# moves these, stop here instead of shipping a header whose buttons only log.
HB = Q + "ui/panel/QuickSettingSceneViewModel"
AS = "L" + SUI + "plugins/ActivityStarter;"
AS_START = ("startActivityDismissingKeyguard(Landroid/content/Intent;ZZLjava/lang/String;Landroid/app/ActivityOptions;"
            "L" + SUI + "plugins/ActivityStarter$Callback;)V")
s = has(HB + ".smali")
a, b = method(s, "launchSettings()V")
assert AS + "->" + AS_START in s[a:b] and '"android.settings.SETTINGS"' in s[a:b], "launchSettings changed"
a, b = method(s, "launchPowerMenu()V")
for n in ("L" + SUI + "globalactions/presentation/view/SamsungGlobalActionsDialog;->$r8$clinit:I",
          "L" + SUI + "shade/QuickSettingsController;->setIgnoreNSSLVisible()V",
          "L" + SUI + "globalactions/GlobalActionsComponent;->handleShowGlobalActionsMenu(I)V",
          "L" + SUI + "BasicRune;->GLOBALACTIONS_BLUR:Z",
          "L" + SUI + "plugins/statusbar/StatusBarStateController;->getState()I",
          "L" + SUI + "statusbar/phone/CentralSurfacesImpl;->mShadeSurface:L" + SUI + "shade/ShadeSurface;",
          "L" + SUI + "shade/ShadeViewController;->closeQsIfPossible()V",
          "L" + SUI + "shade/ShadeController;->animateCollapseShadeForcedDelayed()V"):
    assert n in s[a:b], ("launchPowerMenu changed", n)
has(SUI + "plugins/ActivityStarter.smali", ".method public abstract " + AS_START)
has(SUI + "globalactions/GlobalActionsComponent.smali", ".method public final handleShowGlobalActionsMenu(I)V")
has(SUI + "shade/QuickSettingsController.smali", ".method public abstract setIgnoreNSSLVisible()V")
has(SUI + "BasicRune.smali", ".field public static final GLOBALACTIONS_BLUR:Z")
has(SUI + "plugins/statusbar/StatusBarStateController.smali", ".method public abstract getState()I")
has(SUI + "statusbar/phone/CentralSurfacesImpl.smali", ".field public final mShadeSurface:L" + SUI + "shade/ShadeSurface;")
has(SUI + "shade/ShadeSurface.smali", ".implements L" + SUI + "shade/ShadeViewController;")
has(SUI + "shade/ShadeViewController.smali", ".method public abstract closeQsIfPossible()V")
has(SUI + "shade/ShadeController.smali", ".method public animateCollapseShadeForcedDelayed()V")
has(SUI + "globalactions/presentation/view/SamsungGlobalActionsDialog.smali")
has(SUI + "Dependency.smali", "const-class v3, L" + SUI + "plugins/ActivityStarter;",
    "const-class v3, L" + SUI + "globalactions/GlobalActionsComponent;")
for d in ("ic_settings", "ic_qs_footer_power", "ic_volume_ringer_mute", "ic_volume_ringer_vibrate", "ic_volume_ringer"):
    assert os.path.isfile(root + "/res/drawable/" + d + ".xml"), "header icon gone: " + d    # (drawn without it)
# == CHROME ==
# Shoal theme / header / brightness block / footer (ShoalTheme, ShoalHeader, ShoalBrightnessSlider). The colours are
# One UI's own Quick Settings resources (checked in the COLORS block below); the Material system_* roles, which One UI's
# ThemeOverlayController writes from its colour palette as a fabricated "android:color/system_<role>_light/_dark"
# overlay, are only ShoalTheme's fallback for a missing name.
s = has(SUI + "theme/ThemeOverlayController.smali", '"wallpapertheme_state"', '"android.theme.customization.system_palette"')
# (the writer is an R8 lambda whose number moves between drops: find it by what it does, not by its name)
writers = [f for f in glob.glob(root + "/smali*/" + SUI + "theme/ThemeOverlayController*.smali")
           if all(n in open(f).read() for n in ('"android:color/system_"', '"_light"', '"_dark"',
                  "Landroid/content/om/FabricatedOverlay;->setResourceValue(Ljava/lang/String;IILjava/lang/String;)V"))]
assert writers, "ThemeOverlayController no longer writes android:color/system_<role>_light/_dark"
# the brightness row's Night Light pill binds Samsung's Eye comfort shield tile by its spec
has(SUI + "qs/tiles/module/SPolicyModule_Companion_ProvideBlueLightFilterTileConfigFactory.smali", '"BlueLightFilter"')
# the strings the header / footer / brightness row look up by name (each has an English fallback; a gone name only
# loses the translation, so a miss stops here rather than shipping English)
strings = open(root + "/res/values/strings.xml").read()
for n in ("quick_settings_brightness_dialog_title", "accessibility_brightness", "sec_brightness_auto_brightness_title",
          "volume_ringer_status_silent", "volume_ringer_status_vibrate", "volume_ringer_status_normal",
          "accessibility_quick_settings_settings", "accessibility_quick_settings_power_menu",
          "quick_settings_night_display_label"):
    assert '<string name="%s">' % n in strings, "string gone: " + n
# == /CHROME ==
# == COLORS ==
# ShoalTheme reads Samsung's own Quick Settings colours by name (scratch/shoal_port/ONEUI_COLORS.md); a name that is gone
# would silently fall back to the old Material look, so every one is checked here, taken from ShoalTheme.NAMES itself.
theme_src = open(os.path.join(os.path.dirname(helpers), "src", PKG, "ShoalTheme.java")).read()
m = re.search(r"static final String\[\] NAMES = \{(.*?)\};", theme_src, re.S)
assert m, "ShoalTheme.NAMES not found"
color_names = re.findall(r'"([a-z0-9_]+)"', m.group(1))
assert len(color_names) >= 20, color_names
public = open(root + "/res/values/public.xml").read()
colors_xml = open(root + "/res/values/colors.xml").read()
def color_id(n):
    mm = re.search(r'<public type="color" name="%s" id="(0x[0-9a-f]+)" />' % re.escape(n), public)
    assert mm, "SystemUI colour gone: " + n
    assert ('<color name="%s">' % n) in colors_xml or os.path.isfile(root + "/res/color/%s.xml" % n), \
        "SystemUI colour has no value: " + n
    return mm.group(1)
cid = {n: color_id(n) for n in color_names}
# ...and Samsung's panel still uses them the way ShoalTheme mirrors (ResourceColorPickerImpl: circle / glyph by state;
# BaseResourceColorPicker: strokes, labels, base white; BidirectionalBar: the slider fill)
s = open(one(SUI + "samsung/common/resources/ResourceColorPickerImpl.smali")).read()
for n in ("qs_tile_round_background_on", "qs_tile_round_background_off", "qs_tile_round_background_dim",
          "qs_tile_icon_on_dim_tint_color", "qs_tile_icon_off_tint_color"):
    assert cid[n] in s, "ResourceColorPickerImpl no longer uses " + n
s = open(one(SUI + "samsung/common/resources/BaseResourceColorPicker.smali")).read()
for n in ("qs_tile_round_background_on_stroke", "qs_tile_round_background_off_stroke", "qs_tile_label",
          "qs_tile_sub_label", "sec_qs_base_white_color"):
    assert cid[n] in s, "BaseResourceColorPicker no longer uses " + n
assert cid["tw_progress_color_control_activated"] in open(one(Q + "ui/tiles/BidirectionalBarKt.smali")).read(), \
    "BidirectionalBar no longer fills with tw_progress_color_control_activated"
# The frosted container colour is Samsung's live flow: Dependency -> ColoredBGHelper.coloredBackgroundInteractor
# .backgroundColor (src/stubs/com/android/systemui/blur mirror exactly these), the same flow its tile box collects.
has(SUI + "Dependency.smali", ".field public mColoredBGHelper:Ldagger/Lazy;",
    "const-class v3, L" + SUI + "blur/ColoredBGHelper;")
has(SUI + "blur/ColoredBGHelper.smali", ".class public final L" + SUI + "blur/ColoredBGHelper;",
    ".field public final coloredBackgroundInteractor:L" + SUI + "blur/domain/interactor/ColoredBackgroundInteractor;")
has(SUI + "blur/domain/interactor/ColoredBackgroundInteractor.smali",
    ".class public final L" + SUI + "blur/domain/interactor/ColoredBackgroundInteractor;",
    ".field public final backgroundColor:" + RSF)
has(Q + "ui/panel/QuickSettingSceneViewModel.smali",
    "L" + SUI + "blur/domain/interactor/ColoredBackgroundInteractor;->backgroundColor:" + RSF,
    "->backgroundColor:" + RSF)
# == /COLORS ==
# == FLASHLIGHT ==
# ShoalFlashlightPopup (the flashlight tile's long press) sets the torch level through Samsung's own controller, reached
# as its FlashlightTile reaches it: Dependency -> FlashlightController (the Impl) -> mSecFlashlightController
# (src/stubs/com/android/systemui/statusbar/policy mirror exactly these). Read only: no class of this dex is patched.
FC = "L" + SUI + "statusbar/policy/FlashlightController;"
FCI = "L" + SUI + "statusbar/policy/FlashlightControllerImpl;"
SFC = "L" + SUI + "statusbar/policy/SecFlashlightControllerImpl;"
assert re.search(r"const-class \w+, " + re.escape(FC), has(SUI + "Dependency.smali")), \
    "Dependency no longer provides FlashlightController"
has(SUI + "statusbar/policy/FlashlightController.smali", ".class public interface abstract " + FC)
s = has(SUI + "statusbar/policy/FlashlightControllerImpl.smali",
        ".class public " + FCI, ".implements " + FC,
        ".field public final mSecFlashlightController:" + SFC,
        ".method public final ensureCameraID()Ljava/lang/String;")
s = has(SUI + "statusbar/policy/SecFlashlightControllerImpl.smali",
        ".class public " + SFC, ".field public static final FLASHLIGHT_VALUE:[I", ".field public mFlashlightLevel:I",
        ".method public final isTorchStrengthControllable()Z", ".method public final setFlashlightLevel(IZ)V")
# setFlashlightLevel(level, persist) is still "torch on at this strength, and save it when persist": the level is
# 1-based into FLASHLIGHT_VALUE and saved through SettingsHelper (Settings.System Flashlight_brightness_level)
a, b = method(s, "setFlashlightLevel(IZ)V")
for n in ("Landroid/hardware/camera2/CameraManager;->turnOnTorchWithStrengthLevel(Ljava/lang/String;I)V",
          "add-int/lit8 p1, p1, -0x1", SFC + "->FLASHLIGHT_VALUE:[I",
          "L" + SUI + "util/SettingsHelper;->setFlashLightLevel(I)V"):
    assert n in s[a:b], "SecFlashlightControllerImpl.setFlashlightLevel changed: " + n
a, b = method(s, "isTorchStrengthControllable()Z")
assert "FLASH_INFO_STRENGTH_MAXIMUM_LEVEL" in s[a:b], "isTorchStrengthControllable no longer asks the camera"
s = has(SUI + "util/SettingsHelper.smali", ".method public setFlashLightLevel(I)V")
a, b = method(s, "setFlashLightLevel(I)V")
assert '"Flashlight_brightness_level"' in s[a:b], "SettingsHelper.setFlashLightLevel no longer writes the level"
# ...and mFlashlightLevel is the 0-based saved index the tile's own turn-on uses (setFlashlightLevel(index + 1, false))
users = [f for f in glob.glob(root + "/smali*/" + SUI + "statusbar/policy/FlashlightControllerImpl*.smali")
         if SFC + "->mFlashlightLevel:I" in open(f).read() and SFC + "->setFlashlightLevel(IZ)V" in open(f).read()]
assert users, "FlashlightControllerImpl no longer turns the torch on at mFlashlightLevel"
# the tile it belongs to, and that Samsung's panel still calls it a detail tile of the legacy FlashlightTile
has(SUI + "qs/tiles/FlashlightTile.smali", ".field public final mSecFlashlightController:" + SFC,
    ".method public final isDetailAvailable()Z", ".method public final doDetailUnavailableAction()V")
m = re.search(r'<string name="sec_quick_settings_tiles_default">([^<]*)</string>', strings)
assert m and "Flashlight" in m.group(1).split(","), "no Flashlight spec in sec_quick_settings_tiles_default"
for n in ("quick_settings_flashlight_detail_title", "quick_settings_flashlight_detail_warning",
          "quick_settings_flashlight_label", "switch_bar_on", "switch_bar_off"):
    assert '<string name="%s">' % n in strings, "string gone: " + n
# == /FLASHLIGHT ==
# == EDITOR ==
# The Edit entry opens the Shoal tile editor (ShoalEditView, IchthysOS ShoalEditTileGrid.kt) inside the panel. Tiles go
# through QSHost only (ShoalTileStore): changeTilesByUser(old, new, false) to save, (..., getDefaultTileList(), true) to
# reset, as Samsung's own panel editor and panel-settings reset do; the catalog is Samsung's (sec_quick_settings_tiles_stock
# + installed TileServices, filtered as SecTileQueryHelper does; stock tiles created, read, destroyed like its
# TileCollector). If any of that moves, stop here.
QSH = SUI + "qs/QSHost;"
s = has(SUI + "qs/QSHost.smali", ".method public abstract getSpecs()Ljava/util/List;",
    ".method public abstract changeTilesByUser(Ljava/util/List;Ljava/util/List;Z)V",
    ".method public abstract createTile(Ljava/lang/String;)" + TILE + ";",
    ".method public abstract getDefaultTileList()Ljava/util/List;",
    ".method public abstract isUnsupportedTile(Ljava/lang/String;)Z",
    ".method public abstract isAvailableCustomTile(Ljava/lang/String;)Z",
    ".method public shouldBeHiddenByKnox(Ljava/lang/String;)Z",
    ".method public abstract getUserContext()Landroid/content/Context;", ".method public abstract getUserId()I")
has(SUI + "plugins/qs/QSTile.smali", ".method public abstract destroy()V", ".method public abstract isAvailable()Z",
    ".method public isTileReady()Z", ".method public abstract refreshState()V")
# QSHostAdapter.changeTilesByUser(old, new, Z): Z = reset (resetTiles, lists ignored), else setChangedTiles + setTiles
s = has(SUI + "qs/QSHostAdapter.smali")
a, b = method(s, "changeTilesByUser(Ljava/util/List;Ljava/util/List;Z)V")
body = s[a:b]
assert body.index("if-eqz p3, :cond_0") < body.index("->resetTiles()V") < body.index("\n    :cond_0\n"), "changeTilesByUser reset branch changed"
assert "->setChangedTiles(" in body and "CurrentTilesInteractor;->setTiles(Ljava/util/List;)V" in body, "changeTilesByUser save path changed"
s = has(Q + "domain/interactor/TileServiceInteractor.smali")
a, b = method(s, "notifyExistGridTileChangedToService(Ljava/util/List;)V")
assert "const/4 v1, 0x0" in s[a:b] and "->changeTilesByUser(Ljava/util/List;Ljava/util/List;Z)V" in s[a:b], "Samsung's panel editor save changed"
s = has(Q + "ui/settings/SecPanelSettingsViewModel$showResetPanelPopup$1$1.smali", QSH[:-1] + ";->getDefaultTileList()Ljava/util/List;",
    "const/4 v0, 0x1", QSH[:-1] + ";->changeTilesByUser(Ljava/util/List;Ljava/util/List;Z)V")
# grid_quick_panel_specs: only Samsung's grid writes it (a diagnostic mirror); nothing reads it back for layout
users = [f for f in glob.glob(root + "/smali*/**/*.smali", recursive=True)
         if "SettingsHelper;->setGridPanelSpecs(" in open(f).read() or "SettingsHelper;->getGridPanelSpecs(" in open(f).read()]
assert users and all("PreferenceDataSourceImpl" in os.path.basename(f) for f in users), ("grid_quick_panel_specs users changed", users)
# custom tile specs and the catalog filters
s = has(SUI + "qs/external/CustomTile.smali")
a, b = method(s, "toSpec(Landroid/content/ComponentName;)Ljava/lang/String;")
assert '"custom("' in s[a:b] and "->flattenToShortString()" in s[a:b] and '")"' in s[a:b], "CustomTile.toSpec changed"
has(SUI + "qs/customize/SecTileQueryHelper$$ExternalSyntheticLambda0.smali", "android.service.quicksettings.action.QS_TILE",
    '"android.service.quicksettings.SEM_DEFAULT_TILE_USER_POLICY"', '"OWNER"',
    '"android.service.quicksettings.SEM_DEFAULT_TILE_DEXMODE_ONLY"', '"com.sec.unifiedwfc.ux.quicksettings.WFCQSTileService"',
    "->getVoWifiEnableState(Landroid/content/Context;)I", "->isUnsupportedTile(Ljava/lang/String;)Z",
    "->isAvailableCustomTile(Ljava/lang/String;)Z", "->shouldBeHiddenByKnox(Ljava/lang/String;)Z")
has(SUI + "qs/customize/SecTileQueryHelper$TileCollector.smali", "->isTileReady()Z", "->getTileLabel()Ljava/lang/CharSequence;",
    "->destroy()V", "->setListening(Ljava/lang/Object;Z)V")
has(SUI + "util/DeviceState.smali", ".method public static getVoWifiEnableState(Landroid/content/Context;)I")
has(SUI + "statusbar/phone/SystemUIDialog.smali", ".method public static applyFlags(Landroid/app/AlertDialog;Z)V")
# resources read by name (a missing one falls back to English / no catalog, so these are checks, not hooks)
strings = open(root + "/res/values/strings.xml").read()
for n in ("sec_quick_settings_tiles_stock", "qs_edit_tiles", "qs_customize_remove", "qs_edit_mode_reset_dialog_title",
          "qs_edit_mode_reset_dialog_content", "accessibility_qs_edit_named_tile_add_action",
          "qs_edit_mode_category_connectivity", "qs_edit_mode_category_utilities", "qs_edit_mode_category_display",
          "qs_edit_mode_category_privacy", "qs_edit_mode_category_accessibility", "qs_edit_mode_category_providedBySystemApps",
          "qs_edit_mode_category_providedByApps", "qs_edit_mode_category_unknown"):
    assert '<string name="%s">' % n in strings, "editor string gone: " + n
assert 'name="Theme.SystemUI.Dialog"' in open(root + "/res/values/public.xml").read(), "Theme.SystemUI.Dialog gone"
# the Edit button: false taps ignored as EditModeButtonViewModel.onButtonClick (FalsingManager.isFalseTap(LOW_PENALTY));
# locked: the unlock first (postQSRunnableDismissingKeyguard, checked with the dialogs); its first-run tooltip string
has(SUI + "Dependency.smali", "const-class v3, L" + SUI + "plugins/FalsingManager;")
has(SUI + "plugins/FalsingManager.smali", ".method public abstract isFalseTap(I)Z", ".field public static final LOW_PENALTY:I = 0x1")
assert '<string name="qs_edit_mode_tooltip">' in strings, "editor string gone: qs_edit_mode_tooltip"
# the default big tiles (ShoalTileRules.DEFAULT_BIG) are Samsung specs of its default list
m = re.search(r'<string name="sec_quick_settings_tiles_default">([^<]*)<', strings)
assert m and all(x in m.group(1).split(",") for x in ("Wifi", "Bluetooth", "MobileData")), "default big tile specs changed"
# the tray's categories (ShoalTileRules.STOCK) are what Samsung's own tile configs say; Samsung's extra categories
# (SOUND, MODE, CONNECTED_DEVICES, CAPTURE, ...) are labelled "Unknown" by Samsung itself
SHOAL_CAT = {"CONNECTIVITY": ("AirplaneMode airplane Bluetooth bt cast saver Hotspot hotspot internet MobileData cell Wifi "
                              "wifi").split(),
             "UTILITIES": "alarm battery demo controls modes_dnd Flashlight flashlight dnd notes qr_code_scanner wallet record_issue".split(),
             "DISPLAY": "BlueLightFilter font_scaling night reduce_brightness rotation RotationLock ScreenPrivacy screenrecord dark UiModeNight".split(),
             "PRIVACY": "CameraToggle cameratoggle Location location MicrophoneToggle mictoggle Sync work WorkMode".split(),
             "ACCESSIBILITY": ("ColorAdjustment color_correction ColorCorrection ColorInversion inversion ColorLens "
                               "HearingAidSupport hearing_devices HighContrastFont onehanded ReduceBrightColors").split()}
ours = {spec: cat for cat, specs in SHOAL_CAT.items() for spec in specs}
TC = "Lcom/android/systemui/qs/shared/model/TileCategory;->"
seen = {}
for f in glob.glob(root + "/smali*/**/*TileConfigFactory.smali", recursive=True):
    t = open(f).read()
    cats = re.findall(re.escape(TC) + r"([A-Z_]+):", t)
    if not cats:
        continue
    for spec in re.findall(r'const-string [vp]\d+, "([^"]+)"', t):
        seen.setdefault(spec, set()).add(cats[0])
for spec, cat in ours.items():
    if spec in seen:
        assert seen[spec] == {cat}, ("tile category changed", spec, seen[spec], cat)
for spec, cats in seen.items():
    for c in cats:
        if c in SHOAL_CAT and spec not in ours and not spec.startswith(("no_", "disallow_")):
            raise AssertionError(("Samsung tile config not in ShoalTileRules.STOCK", spec, c))
# == /EDITOR ==
# == SPLIT ==
# ShoalSplit reads split_quick_panel as SettingsHelper.isPanelSplit does (int, default 1, current user) ...
s = has(SUI + "util/SettingsHelper.smali")
a, b = method(s, "isPanelSplit()Z")
for n in ('const-string v1, "split_quick_panel"', "const/4 v0, -0x2", "const/4 v2, 0x1",
          "Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I"):
    assert n in s[a:b], ("SettingsHelper.isPanelSplit changed", n)
# ... and its notes on who writes the key hold: Samsung's writers are the panel settings scene (Compose, not built
# under Shoal), the two reset appliers and the backup restore; a new one stops here to be looked at
writers = sorted(os.path.basename(f) for f in glob.glob(root + "/smali*/" + SUI + "**/*.smali", recursive=True)
                 if "SettingsHelper;->setPanelSplit(Z)V" in open(f).read() and not f.endswith("/util/SettingsHelper.smali"))
assert writers == ["QSPanelHost$$ExternalSyntheticLambda0.smali", "QSPanelHost$$ExternalSyntheticLambda1.smali",
                   "QuickSettingBackUpRestoreInteractor.smali", "QuickSettingSceneViewModel.smali"], ("split_quick_panel writers changed", writers)
# the panel settings screen: the search entry only asks the adapter, whose request only the Compose scene collects
s = has(SUI + "qs/customize/PanelSettingsLaunchActivity.smali", ADAPTER + "->goToPanelSettingScene()V")
assert "startActivity" not in s, "PanelSettingsLaunchActivity now starts something itself"
users = [f for f in glob.glob(root + "/smali*/" + SUI + "**/*.smali", recursive=True)
         if "hangeSceneToPanelSetting:" in open(f).read()]
assert users and all(os.path.basename(f).startswith(("SecQSPanelComposeAdapter", "QuickSettingSceneViewModel")) for f in users), \
    ("the panel settings request has a new listener", users)
# == /SPLIT ==
# == CLOCK ==
# ShoalCollapsedClock finds Samsung's collapsed header row by these names: quick_qs_date_buttons is quick_qs_panel's
# sibling in qs_container, a row of fixed height holding container_for_immersive_pop_over = [clock, date]
def layout(name):
    return open(root + "/res/layout/" + name + ".xml").read()
t = layout("sec_quick_status_bar_expanded_header")
i, j, k = t.find('android:id="@id/qs_container"'), t.find('<include layout="@layout/sec_qqs_date_buttons" />'), t.find('android:id="@id/quick_qs_panel"')
assert 0 <= i < j < k, "sec_quick_status_bar_expanded_header: quick_qs_date_buttons is no longer quick_qs_panel's sibling"
t = layout("sec_qqs_date_buttons")
assert re.match(r'<\?xml[^>]*>\s*<LinearLayout [^>]*android:id="@id/quick_qs_date_buttons"[^>]*android:layout_height="@dimen/sec_qs_buttons_container_height"', t), \
    "sec_qqs_date_buttons: the row changed"
assert re.search(r'<LinearLayout [^>]*android:id="@id/container_for_immersive_pop_over"[^>]*>\s*<include layout="@layout/sec_qs_clock" />\s*'
                 r'<include layout="@layout/sec_qs_date" />\s*</LinearLayout>', t), "sec_qqs_date_buttons: the clock / date container changed"
assert 'android:id="@id/header_clock"' in layout("sec_qs_clock") and 'android:id="@id/header_date"' in layout("sec_qs_date"), \
    "Samsung's header clock / date ids changed"
# == /CLOCK ==
# == DIALOGS ==
# Long press opens IchthysOS's in-shade dialogs (ShoalDialogs): the AOSP Internet dialog (Wi-Fi, mobile data) and
# Modes dialog (Do not disturb) from SystemUI's Dagger component (reflection, names checked here); Samsung's own
# Bluetooth detail view in a SystemUIDialog (ShoalDetailDialog); the Night Light / Extra dim slider dialogs on One UI's
# Eye comfort / AOSP Extra dim settings (ShoalColorDialogs). Locked: One UI's unlock-first rule for its detail popups.
COMP = SUI + "dagger/DaggerReferenceGlobalRootComponent$ReferenceSysUIComponentImpl"
has("com/android/systemui/SystemUIAppComponentFactoryBase.smali",
    ".field public static systemUIInitializer:L" + SUI + "SystemUIInitializer;")
has(SUI + "SystemUIInitializer.smali", ".class public abstract L" + SUI + "SystemUIInitializer;",
    ".method public getSysUIComponent()L" + SUI + "dagger/SysUIComponent;")
has(COMP + ".smali", ".class public final L" + COMP + ";", ".field public internetDialogManagerProvider:Ldagger/internal/Provider;",
    ".field public provideAccessPointControllerImplProvider:Ldagger/internal/Provider;",
    ".field public modesDialogDelegateProvider:Ldagger/internal/Provider;")
has(SUI + "statusbar/connectivity/AccessPointControllerImpl.smali",
    ".class public L" + SUI + "statusbar/connectivity/AccessPointControllerImpl;",
    ".method public final canConfigMobileData()Z", ".method public final canConfigWifi()Z")
has("dagger/internal/Provider.smali", ".class public interface abstract Ldagger/internal/Provider;", ".implements Ljavax/inject/Provider;")
s = has(SUI + "qs/tiles/dialog/InternetDialogManager.smali", ".class public final L" + SUI + "qs/tiles/dialog/InternetDialogManager;",
        ".method public final create(ZZ" + EXP + ")V")
# ...and the component really hands out InternetDialogManager / ModesDialogDelegate from those fields
for cls in (SUI + "qs/tiles/dialog/InternetDialogManager", SUI + "statusbar/policy/ui/dialog/ModesDialogDelegate"):
    users = [f for f in glob.glob(root + "/smali*/" + SUI + "dagger/DaggerReferenceGlobalRootComponent*.smali")
             if ("new-instance v0, L" + cls + ";") in open(f).read() or ("L" + cls + ";-><init>(") in open(f).read()]
    assert users, "SystemUI's component no longer builds " + cls
has(SUI + "statusbar/policy/ui/dialog/ModesDialogDelegate.smali",
    ".class public final L" + SUI + "statusbar/policy/ui/dialog/ModesDialogDelegate;",
    ".method public final createDialog()L" + SUI + "statusbar/phone/SystemUIDialog;")
has(SUI + "statusbar/phone/SystemUIDialog.smali", ".class public L" + SUI + "statusbar/phone/SystemUIDialog;",
    ".super Landroid/app/AlertDialog;", ".method public constructor <init>(Landroid/content/Context;IZ)V")
assert abstract_methods(has(SUI + "plugins/qs/DetailAdapter.smali")) == [
    "createDetailView(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;",
    "getMetricsCategory()I", "getSettingsIntent()Landroid/content/Intent;", "getTitle()Ljava/lang/CharSequence;",
    "getToggleState()Ljava/lang/Boolean;", "setToggleState(Z)V"], "DetailAdapter changed"
has(SUI + "plugins/qs/DetailAdapter.smali", ".method public getToggleEnabled()Z", ".method public getDoneText()I",
    ".method public getSettingsText()I")
has(SUI + "plugins/qs/QSTile.smali", ".method public abstract setDetailListening(Z)V")
has(SUI + "plugins/ActivityStarter.smali", ".method public abstract postQSRunnableDismissingKeyguard(Ljava/lang/Runnable;)V")
has(SUI + "Dependency.smali", "const-class v3, L" + SUI + "util/SettingsHelper;")
s = has(SUI + "util/SettingsHelper.smali", ".class public L" + SUI + "util/SettingsHelper;", ".method public isLockFunctionsEnabled()Z")
a, b = method(s, "isLockFunctionsEnabled()Z")
assert '"lock_function_val"' in s[a:b], "SettingsHelper.isLockFunctionsEnabled changed"
# Bluetooth: Samsung's tile still has a View detail adapter
has(SUI + "qs/tiles/SBluetoothTile.smali", ".field public final mDetailAdapter:L" + SUI + "qs/tiles/detail/BluetoothDetailAdapter;")
has(SUI + "qs/tiles/detail/BluetoothDetailAdapter.smali", ".implements L" + SUI + "plugins/qs/DetailAdapter;",
    ".method public final createDetailView(Landroid/content/Context;Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;")
# the collapsed row's flashlight long press: One UI's flashlight detail in the same dialog
has(SUI + "qs/tiles/FlashlightTile.smali", ".field public final mDetailAdapter:L" + SUI + "qs/tiles/detail/FlashlightDetailAdapter;",
    ".method public final getDetailAdapter()L" + SUI + "plugins/qs/DetailAdapter;")
# Eye comfort / Extra dim: the keys ShoalColorDialogs writes are the ones One UI's tiles use
has(SUI + "util/SettingsHelper.smali", '"blue_light_filter"', '"blue_light_filter_opacity"', '"blue_light_filter_adaptive_mode"',
    '"blue_light_filter_scheduled"')
has(SUI + "qs/tiles/ReduceBrightColorsTile.smali", '"reduce_bright_colors_activated"')
m = re.search(r'<string name="sec_quick_settings_tiles_stock">([^<]*)<', strings)
assert m and all(x in m.group(1).split(",") for x in ("Wifi", "MobileData", "Bluetooth", "Dnd", "BlueLightFilter",
                                                       "ReduceBrightColors", "RotationLock")), "dialog tile specs changed"
# == /DIALOGS ==
# == MEDIA == the dock's full player opens AOSP's output switcher as MediaControlPanel does (ShoalMediaPlayer)
has(COMP + ".smali", ".method public final mediaOutputDialogManager()L" + SUI + "media/dialog/MediaOutputDialogManager;")
MOD_SIG = ("createAndShowWithController$default(L" + SUI + "media/dialog/MediaOutputDialogManager;Ljava/lang/String;ZL"
           + SUI + "animation/DialogTransitionAnimator$Controller;Landroid/os/UserHandle;Landroid/media/session/MediaSession$Token;ZI)V")
s = has(SUI + "media/dialog/MediaOutputDialogManager.smali", ".class public L" + SUI + "media/dialog/MediaOutputDialogManager;",
        ".method public static " + MOD_SIG)
a, b = method(s, MOD_SIG)
assert "and-int/lit16 v0, v0, 0x80" in s[a:b] and "->createAndShow(Landroid/os/UserHandle;Ljava/lang/String;Z" in s[a:b], \
    "MediaOutputDialogManager.createAndShowWithController$default changed"
# == /MEDIA ==
# == NOTES == the notes page (ShoalNotesPage): the composer takes keyboard focus through the switch One UI's inline
# notification replies use (NotificationShadeWindowControllerImpl.onRemoteInputActive -> remoteInputActive -> apply);
# the notes live in SystemUI's credential-encrypted files dir (ShoalNotesStore), never in Settings.
has(COMP + ".smali", ".field public notificationShadeWindowControllerImplProvider:Ldagger/internal/Provider;")
s = has(SUI + "shade/NotificationShadeWindowControllerImpl.smali",
        ".class public L" + SUI + "shade/NotificationShadeWindowControllerImpl;", ".method public final onRemoteInputActive(Z)V")
a, b = method(s, "onRemoteInputActive(Z)V")
assert "L" + SUI + "shade/NotificationShadeWindowState;->remoteInputActive:Z" in s[a:b] \
    and "->apply(L" + SUI + "shade/NotificationShadeWindowState;)V" in s[a:b], \
    "NotificationShadeWindowControllerImpl.onRemoteInputActive changed"
users = [f for f in glob.glob(root + "/smali*/" + SUI + "dagger/DaggerReferenceGlobalRootComponent*.smali")
         if ("L" + SUI + "shade/NotificationShadeWindowControllerImpl;-><init>(") in open(f).read()]
assert users, "SystemUI's component no longer builds NotificationShadeWindowControllerImpl"
# == /NOTES ==
print("  - linked SystemUI names all present")

# --- nothing but SecQSPanelCompose itself may depend on its ComposeView ------------------------------------------------
users = []
for d in ("samsung/quicksetting", "shade", "qs/animator"):
    for f in glob.glob(root + "/smali*/" + SUI + d + "/*.smali"):
        base = os.path.basename(f)
        if base == "SecQSPanelCompose.smali":
            continue
        t = open(f).read()
        if PANEL + "->composeView:" in t or PANEL + "->composeAttachDisposable:" in t or PANEL + "->attachComposeView()V" in t:
            users.append(base)
assert not users, "SecQSPanelCompose's compose view is used outside the class: %s" % users

# --- the two hooks -----------------------------------------------------------------------------------------------------
p = one(Q + "SecQSPanelCompose.smali")
s = open(p).read()
assert s.count(PANEL + "->attachComposeView()V") == 1, "attachComposeView callers changed"       # onViewAttached only
changed = False

a, b = method(s, "attachComposeView()V")
body = s[a:b]
call = "    invoke-static {p0}, %s->attach(%s)Z\n" % (SHOAL, PANEL)
if call in body:
    print("  - attachComposeView already hooked")
else:
    head = ("    .locals 6\n\n"
            "    new-instance v1, Landroidx/appcompat/view/ContextThemeWrapper;\n\n"
            "    invoke-virtual {p0}, L" + SUI + "util/ViewController;->getContext()Landroid/content/Context;\n\n"
            "    move-result-object v0\n")
    # v0 is free at entry (its first use is the write above); p0 is not written before the original first instruction
    assert body.startswith(head) and ":shoal_off" not in body and SHOAL not in body, "SecQSPanelCompose.attachComposeView changed"
    assert body.count("Landroidx/compose/ui/platform/ComposeView;-><init>(") == 1 and body.rstrip().endswith("return-void"), \
        "SecQSPanelCompose.attachComposeView changed"
    ins = ("    %s: the Shoal panel instead of the Compose panel while persist.sys.qs_panel_style=shoal;\n"
           "    # false = style off or failed, and everything below runs as before\n"
           "%s\n"
           "    move-result v0\n\n"
           "    if-eqz v0, :shoal_off\n\n"
           "    return-void\n\n"
           "    :shoal_off\n" % (MARK, call))
    i = a + len("    .locals 6\n\n")
    s = s[:i] + ins + s[i:]
    changed = True
    print("  - SecQSPanelCompose.attachComposeView -> ShoalQs.attach()")

a, b = method(s, "onViewDetached()V")
body = s[a:b]
call = "    invoke-static {p0}, %s->detach(%s)V\n" % (SHOAL, PANEL)
# with the Shoal panel attached composeView and composeAttachDisposable are null: every read must be null-checked
for field, n in (("composeView:Landroidx/compose/ui/platform/ComposeView;", 3),
                 ("composeAttachDisposable:Lcom/android/systemui/lifecycle/RepeatWhenAttachedKt$repeatWhenAttached$1;", 1)):
    reads = re.findall(r"    iget-object (\w+), p0, " + re.escape(PANEL + "->" + field) + r"\n\n    (\S+) (\w+),", body)
    assert len(reads) == n and all(op == "if-eqz" and r1 == r2 for r1, op, r2 in reads), \
        "SecQSPanelCompose.onViewDetached: %s is read without a null check (%s)" % (field.split(":")[0], reads)
if call in body:
    print("  - onViewDetached already hooked")
else:
    m = re.match(r"    \.locals \d+\n\n", body)
    assert m and SHOAL not in body, "SecQSPanelCompose.onViewDetached changed"
    ins = "    %s: lets go of the Shoal panel's tiles and callbacks (no-op when Samsung's panel is attached)\n%s\n" % (MARK, call)
    s = s[:a + m.end()] + ins + s[a + m.end():]
    changed = True
    print("  - SecQSPanelCompose.onViewDetached -> ShoalQs.detach()")
if changed:
    open(p, "w").write(s)

# == COLLAPSED ==========================================================================================================
# The Shoal collapsed row (ShoalCollapsed / ShoalCollapsedRow) in Samsung's collapsed quick panel. On One UI 9 that row
# is the legacy View SecQuickQSPanel (quick_qs_panel in sec_quick_status_bar_expanded_header.xml, inflated with
# qs_panel.xml by QSFragmentLegacy), VISIBLE only in "together" mode (updateVisibility$6 sets GONE while
# mPanelSplitEnabled). Its tiles sit in a LinearLayout tagged "qqs_expand_anim" (updatePanelContents); its height is
# pinned by mMeasuredHeightSupplier (onMeasure, only when non-null); the notification stack starts under it
# (QSImpl.getQsMinExpansionHeight = header height + shade header). ShoalCollapsed sets the tagged container GONE, adds
# the row at its index and clears the supplier, only while the Shoal panel is attached; otherwise the three calls
# below return at once. Fade: SecQSPanelComposeAdapter.expansionFraction, which LegacyQsExpandAnimator writes from the
# Quick Settings expansion (setQsExpansionPosition). Listening: SecQuickQSPanelController.setListening (header
# listening while QS is visible, QSImpl.setListening -> SecQuickStatusBarHeaderController.setListening).
QQS = "L" + SUI + "qs/SecQuickQSPanel;"
QQSC = "L" + SUI + "qs/SecQuickQSPanelController;"
QQSL0 = "L" + SUI + "qs/SecQuickQSPanelController$$ExternalSyntheticLambda0;"
BASE = "L" + SUI + "qs/SecQSPanelControllerBase;"
COLL = "L" + PKG + "/ShoalCollapsed;"
has(SUI + "qs/SecQSPanel.smali", ".class public L" + SUI + "qs/SecQSPanel;", ".super Landroid/widget/LinearLayout;")
s = has(SUI + "qs/SecQuickQSPanel.smali", ".super L" + SUI + "qs/SecQSPanel;",
        ".field public mMeasuredHeightSupplier:" + QQSL0)
a, b = method(s, "onMeasure(II)V")
assert s[a:b].count(QQS + "->mMeasuredHeightSupplier:" + QQSL0) == 2 and s[a:b].count("if-eqz v0, :cond_") == 2, \
    "SecQuickQSPanel.onMeasure no longer null-checks mMeasuredHeightSupplier"
has(SUI + "qs/SecQSPanelControllerBase.smali", ".class public abstract " + BASE,
    ".super L" + SUI + "util/ViewController;", ".method public final getView()L" + SUI + "qs/SecQSPanel;")
s = has(SUI + "qs/SecQuickQSPanelController.smali", ".super " + BASE,
        "iput-object v3, v2, " + QQS + "->mMeasuredHeightSupplier:" + QQSL0)
a, b = method(s, "updatePanelContents()V")
assert '"qqs_expand_anim"' in s[a:b] and BASE + "->mTileLayout:" in s[a:b], "SecQuickQSPanelController.updatePanelContents changed"
a, b = method(s, "updateVisibility$6()V")
assert "->mPanelSplitEnabled:Z" in s[a:b], "SecQuickQSPanelController.updateVisibility$6 changed"
s = has(SUI + "qs/animator/LegacyQsExpandAnimator.smali")
a, b = method(s, "setQsExpansionPosition(F)V")
assert ADAPTER + "->_expansionFraction:Lkotlinx/coroutines/flow/StateFlowImpl;" in s[a:b], \
    "LegacyQsExpandAnimator.setQsExpansionPosition no longer feeds expansionFraction"
s = has(SUI + "qs/SecQuickStatusBarHeaderController.smali")
a, b = method(s, "setListening(Z)V")
assert QQSC + "->setListening(Z)V" in s[a:b], "SecQuickStatusBarHeaderController.setListening changed"
s = has(SUI + "qs/QSImpl.smali")
a, b = method(s, "getQsMinExpansionHeight()I")
assert "L" + SUI + "qs/SecQuickStatusBarHeader;" in s[a:b] and "->getHeight()I" in s[a:b], "QSImpl.getQsMinExpansionHeight changed"
has("com/android/systemui/util/kotlin/JavaAdapterKt.smali")    # (collectFlow, checked above)

p = one(SUI + "qs/SecQuickQSPanelController.smali")
s = open(p).read()
changed = False
# onViewAttached: before its only return-void (Samsung's tiles, bars, paddings and touch listener are in place; p0 intact)
a, b = method(s, "onViewAttached()V")
body = s[a:b]
call = "    invoke-static {p0}, %s->attach(%s)V\n" % (COLL, QQSC)
if call in body:
    print("  - SecQuickQSPanelController.onViewAttached already hooked")
else:
    assert body.startswith("    .locals 2\n\n    invoke-super {p0}, " + BASE + "->onViewAttached()V\n"), \
        "SecQuickQSPanelController.onViewAttached changed"
    assert body.count("return-void") == 1 and body.rstrip().endswith("return-void") and COLL not in body, \
        "SecQuickQSPanelController.onViewAttached changed"
    assert not re.search(r"(move-result-object|const[^ ]*|iget-object|move-object[^ ]*|check-cast) p0,", body), \
        "SecQuickQSPanelController.onViewAttached writes p0"
    i = a + body.rindex("    return-void")
    s = s[:i] + ("    %s: the Shoal collapsed row (no-op unless the Shoal panel is attached)\n%s\n" % (MARK, call)) + s[i:]
    changed = True
    print("  - SecQuickQSPanelController.onViewAttached -> ShoalCollapsed.attach()")
# onViewDetached: first, while the panel view is still the controller's
a, b = method(s, "onViewDetached()V")
body = s[a:b]
call = "    invoke-static {p0}, %s->detach(%s)V\n" % (COLL, QQSC)
if call in body:
    print("  - SecQuickQSPanelController.onViewDetached already hooked")
else:
    head = "    .locals 1\n\n    invoke-super {p0}, " + BASE + "->onViewDetached()V\n"
    assert body.startswith(head) and COLL not in body, "SecQuickQSPanelController.onViewDetached changed"
    i = a + len("    .locals 1\n\n")
    s = s[:i] + ("    %s: puts Samsung's collapsed row back (no-op without the Shoal row)\n%s\n" % (MARK, call)) + s[i:]
    changed = True
    print("  - SecQuickQSPanelController.onViewDetached -> ShoalCollapsed.detach()")
# setListening(Z): right after the super call (p1 is overwritten by the next move-result)
a, b = method(s, "setListening(Z)V")
body = s[a:b]
call = "    invoke-static {p0, p1}, %s->setListening(%sZ)V\n" % (COLL, QQSC)
if call in body:
    print("  - SecQuickQSPanelController.setListening already hooked")
else:
    sup = "    invoke-super {p0, p1}, " + BASE + "->setListening(Z)V\n"
    assert body.startswith("    .locals 0\n\n" + sup) and COLL not in body, "SecQuickQSPanelController.setListening changed"
    i = a + len("    .locals 0\n\n" + sup)
    s = s[:i] + ("\n    %s: the Shoal collapsed row's tiles listen with Samsung's\n%s" % (MARK, call)) + s[i:]
    changed = True
    print("  - SecQuickQSPanelController.setListening -> ShoalCollapsed.setListening()")
if changed:
    open(p, "w").write(s)
# == END COLLAPSED ======================================================================================================

# == WIFI COG ==
# The internet dialog (ShoalDialogs.internet) is AOSP's: the connected network's row / cog starts
# android.settings.WIFI_DETAILS_SETTINGS, which One UI's Settings does not have (nothing opened). It opens the Wi-Fi
# settings screen instead (Settings$WifiSettingsActivity, what "See all" reaches through NETWORK_PROVIDER_SETTINGS).
p = one(SUI + "qs/tiles/dialog/InternetDetailsContentController.smali")
s = open(p).read()
a, b = method(s, "launchWifiDetailsSetting(Landroid/view/View;Ljava/lang/String;)V")
body = s[a:b]
OLD = '    const-string v1, "android.settings.WIFI_DETAILS_SETTINGS"\n'
NEW = ('    %s: One UI Settings has no android.settings.WIFI_DETAILS_SETTINGS activity (the start resolved to nothing);\n'
       '    # the connected network\'s cog opens the Wi-Fi settings screen (Settings$WifiSettingsActivity) instead\n'
       '    const-string v1, "android.settings.WIFI_SETTINGS"\n' % MARK)
assert "->startActivity(Landroid/content/Intent;Landroid/view/View;)V" in body, "launchWifiDetailsSetting changed"
if NEW in body:
    assert OLD not in body
    print("  - internet dialog Wi-Fi cog already opens Wi-Fi settings")
else:
    assert body.count(OLD) == 1 and s.count("android.settings.WIFI_DETAILS_SETTINGS") == 1 and MARK not in body, \
        "InternetDetailsContentController.launchWifiDetailsSetting changed"
    assert body.count("Landroid/content/Intent;-><init>(Ljava/lang/String;)V") == 1
    s = s[:a] + body.replace(OLD, NEW) + s[b:]
    open(p, "w").write(s)
    print("  - internet dialog Wi-Fi cog -> android.settings.WIFI_SETTINGS")
# == /WIFI COG ==

# --- the panel classes: a dex of their own -----------------------------------------------------------------------------
src = os.path.join(helpers, PKG)
names = sorted(os.listdir(src))
assert "ShoalQs.smali" in names and "ShoalPanelView.smali" in names and all(n.endswith(".smali") for n in names), names
t = open(os.path.join(src, "ShoalQs.smali")).read()
assert (".method public static attach(%s)Z" % PANEL) in t and (".method public static detach(%s)V" % PANEL) in t, "ShoalQs entry points"
# == GUARD ==
assert "ShoalGuard.smali" in names and "ShoalStrikes.smali" in names, "crash guard classes missing"
assert "L" + PKG + "/ShoalGuard;->begin(Landroid/content/Context;)Z" in t, "ShoalQs.attach no longer asks the crash guard"
assert "L" + PKG + "/ShoalSplit;->start(Landroid/content/Context;)V" in t, "ShoalQs no longer starts the shade mode keeper"
# == /GUARD ==
# == COLLAPSED ==
t = open(os.path.join(src, "ShoalCollapsed.smali")).read()
for sig in ("attach(%s)V" % QQSC, "detach(%s)V" % QQSC, "setListening(%sZ)V" % QQSC):
    assert (".method public static " + sig) in t, "ShoalCollapsed entry point " + sig
# == END COLLAPSED ==
old = glob.glob(root + "/smali*/" + PKG)
nums = sorted(int(os.path.basename(d)[len("smali_classes"):]) for d in glob.glob(root + "/smali_classes*")
              if re.fullmatch(r"smali_classes\d+", os.path.basename(d)))
assert nums, "no smali_classesN directories"
if old:
    assert len(old) == 1, old
    dexroot = old[0][:-len(PKG) - 1]
    shutil.rmtree(old[0])
else:
    dexroot = "%s/smali_classes%d" % (root, nums[-1] + 1)
    assert not os.path.exists(dexroot), dexroot
dst = os.path.join(dexroot, PKG)
shutil.copytree(src, dst)
print("  - %d panel classes -> %s" % (len(names), os.path.relpath(dst, root)))
# == NAVBAR ==
# The tile editor covers the navigation buttons, but LightBarControllerImpl colours them from the app below the shade.
# The editor tells that owner what it is (k4SetPanelSurface), and the owner's own answer passes through ShoalNavBar.
LBC = SUI + "statusbar/phone/LightBarControllerImpl"
ME = "L" + LBC + ";"
NAV = "L" + PKG + "/ShoalNavBar;"
NAVSTATE = "Lcom/android/systemui/navigationbar/store/NavBarStateManagerImpl;"
p = one(LBC + ".smali")
s = open(p).read()
if "k4NavigationLight" not in s:
    for field in ("mQsExpanded:Z", "mBouncerVisible:Z", "mGlobalActionsVisible:Z",
                  "mNavBarStateManager:Lcom/android/systemui/navigationbar/store/NavBarStateManager;"):
        assert len(re.findall(r"^\.field [a-z ]*" + re.escape(field) + "$", s, re.M)) == 1, ("light bar field", field)
    assert ".method public final reevaluate()V" in s, "LightBarControllerImpl.reevaluate gone"
    a, b = method(s, "onNavigationBarAppearanceChanged(IIZZLjava/lang/String;)V")
    body = s[a:b]
    store = "    iput-boolean v5, v0, %s->mNavigationLight:Z\n" % ME
    assert body.count(store) == 1 and "move-object/from16 v0, p0\n" in body, "light bar: navigation answer changed"
    body = body.replace(store, "    %s\n    invoke-virtual {v0, v5}, %s->k4NavigationLight(Z)Z\n\n    move-result v5\n\n%s"
                        % (MARK, ME, store))
    s = s[:a] + body + s[b:]
    s += """
%(mark)s
.field public mK4PanelSurface:I

.method public final k4SetPanelSurface(I)V
    .locals 1

    iget v0, p0, %(me)s->mK4PanelSurface:I

    if-eq v0, p1, :same

    iput p1, p0, %(me)s->mK4PanelSurface:I

    invoke-virtual {p0}, %(me)s->reevaluate()V

    :same
    return-void
.end method

.method public final k4NavigationLight(Z)Z
    .locals 4

    iget v1, p0, %(me)s->mK4PanelSurface:I

    iget-boolean v2, p0, %(me)s->mQsExpanded:Z

    iget-boolean v0, p0, %(me)s->mBouncerVisible:Z

    if-nez v0, :hidden

    iget-boolean v0, p0, %(me)s->mGlobalActionsVisible:Z

    if-eqz v0, :seen

    :hidden
    const/4 v2, 0x0

    :seen
    const/4 v3, 0x0

    iget-object v0, p0, %(me)s->mNavBarStateManager:Lcom/android/systemui/navigationbar/store/NavBarStateManager;

    if-eqz v0, :decide

    check-cast v0, %(state)s

    invoke-virtual {v0}, %(state)s->isOpaqueNavigationBar()Z

    move-result v3

    :decide
    invoke-static {p1, v1, v2, v3}, %(nav)s->dark(ZIZZ)Z

    move-result v0

    return v0
.end method
""" % {"mark": MARK, "me": ME, "state": NAVSTATE, "nav": NAV}
    open(p, "w").write(s)
has(NAVSTATE[1:-1] + ".smali", ".method public final isOpaqueNavigationBar()Z")
# == /NAVBAR ==
# == COLLAPSED ==
# The collapsed-row hooks add method references to SecQuickQSPanelController, whose dex (smali_classes3 on this drop)
# is at the 64K reference limit (apktool: "Unsigned short value out of range: 65536"). A class may live in any dex
# of the APK, so the controller and its inner classes move next to the Shoal classes, which have a dex of their own.
moved = 0
for f in glob.glob(root + "/smali*/" + SUI + "qs/SecQuickQSPanelController*.smali"):
    to = os.path.join(dexroot, SUI + "qs", os.path.basename(f))
    if os.path.abspath(f) != os.path.abspath(to):
        os.makedirs(os.path.dirname(to), exist_ok=True)
        shutil.move(f, to)
        moved += 1
assert glob.glob(os.path.join(dexroot, SUI + "qs", "SecQuickQSPanelController.smali")), "SecQuickQSPanelController not moved"
print("  - SecQuickQSPanelController and its inner classes -> %s (%d moved)" % (os.path.relpath(dexroot, root), moved))
# == /COLLAPSED ==
PYEOF
# The Internet dialog (ShoalDialogs.internet opens it): its Wi-Fi rows were a fixed height and cut large text.
python3 "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/dialog/internet_rows.py" "$APKTOOL_DIR/system_ext/$SYSTEMUI/res" \
    || ABORT "qs_ichthys_style: the Internet dialog's rows were not found"
LOG "- Shoal Quick Settings panel (IchthysOS look) built in; shown only while persist.sys.qs_panel_style=shoal"
unset SYSTEMUI
# Auto-brightness minimum floor in services.jar (the brightness block writes its Settings.System keys); see services.sh.
source "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/services/services.sh"
