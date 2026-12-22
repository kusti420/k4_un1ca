# Status bar: always measure the battery ComposeView fresh (see module.prop). system_icons becomes a small
# LinearLayout subclass that calls forceLayout() on its Compose children (and their AndroidComposeView host) before LinearLayout.onMeasure, so the
# View measure cache cannot return a stale width that the Compose root never invalidates.
DECODE_APK "system_ext" "priv-app/SystemUI/SystemUI.apk"
python3 - "$APKTOOL_DIR/system_ext/priv-app/SystemUI/SystemUI.apk" << 'PYEOF' || ABORT "Failed to patch the status bar battery width"
import glob, os, sys
if not __debug__: raise RuntimeError("battery row checks require assertions")
A = sys.argv[1]
MARK = "# k4 statusbar_battery_width"
CLS = "com/android/systemui/statusbar/phone/K4BatteryAwareLinearLayout"
MARK2 = "# k4 statusbar_battery_width v2"
MARK3 = "# k4 statusbar_battery_width v3b log+gate"
MARK4 = "# k4 statusbar_battery_width v7 natural-measure battery-first netspeed-yields right-to-left-layout"
SMALI = """.class public final L%(c)s;
.super Landroid/widget/LinearLayout;
.source "K4BatteryAwareLinearLayout.java"

%(m)s: battery rows (status bar system_icons, QS header) re-measure their Compose battery fresh
%(m2)s: also on every battery change (+120 ms after Samsung's delayed icon restore) and whenever the window becomes visible

.field private k4Receiver:L%(c)s$R;
.field private k4LastW:I
.field private k4LastSpec:I
.field private k4ParentSpec:I
.field private k4Shown:I
.field private k4CapSeen:Z

# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private k4ForceComposeChildren()V
    .locals 4
    const-string v0, "debug.k4.batt_nofix"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :k4go
    return-void
    :k4go
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0x0
    :goto_0
    if-ge v1, v0, :cond_1
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    # every child, not only the battery: StatusIconContainer otherwise answers an unchanged AT_MOST 404 from the View
    # measure cache with its old width (daily 12-12: 120 at AT_MOST 404, 157 at AT_MOST 200) and the row under-reports
    invoke-virtual {v2}, Landroid/view/View;->forceLayout()V
    instance-of v3, v2, Landroidx/compose/ui/platform/AbstractComposeView;
    if-eqz v3, :cond_0
    check-cast v2, Landroid/view/ViewGroup;
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v3
    if-lez v3, :cond_0
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual {v2}, Landroid/view/View;->forceLayout()V
    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V
    :cond_0
    add-int/lit8 v1, v1, 0x1
    goto :goto_0
    :cond_1
    return-void
.end method

# virtual methods
.method public final k4Relayout()V
    .locals 2
    const-string v0, "debug.k4.batt_nofix"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :k4go
    return-void
    :k4go
    invoke-direct {p0}, L%(c)s;->k4ForceComposeChildren()V
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->requestLayout()V
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->invalidate()V
    return-void
.end method

.method public final k4RelayoutTwice()V
    .locals 3
    invoke-virtual {p0}, L%(c)s;->k4Relayout()V
    iget-object v0, p0, L%(c)s;->k4Receiver:L%(c)s$R;
    if-eqz v0, :cond_0
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z
    const-wide/16 v1, 0x78
    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/LinearLayout;->postDelayed(Ljava/lang/Runnable;J)Z
    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3
    invoke-super {p0}, Landroid/widget/LinearLayout;->onAttachedToWindow()V
    iget-object v0, p0, L%(c)s;->k4Receiver:L%(c)s$R;
    if-nez v0, :cond_0
    new-instance v0, L%(c)s$R;
    invoke-direct {v0, p0}, L%(c)s$R;-><init>(L%(c)s;)V
    iput-object v0, p0, L%(c)s;->k4Receiver:L%(c)s$R;
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Landroid/content/IntentFilter;
    const-string p0, "android.intent.action.BATTERY_CHANGED"
    invoke-direct {v2, p0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2
    iget-object v0, p0, L%(c)s;->k4Receiver:L%(c)s$R;
    if-eqz v0, :cond_0
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->removeCallbacks(Ljava/lang/Runnable;)Z
    :try_start_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    :cond_0
    invoke-super {p0}, Landroid/widget/LinearLayout;->onDetachedFromWindow()V
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onWindowVisibilityChanged(I)V
    if-nez p1, :cond_0
    invoke-virtual {p0}, L%(c)s;->k4RelayoutTwice()V
    :cond_0
    return-void
.end method

.method private static k4HM(Landroid/view/View;)I
    .locals 2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-nez v1, :k4m
    const/4 v0, 0x0
    return v0
    :k4m
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    add-int/2addr v0, v1
    return v0
.end method

.method private static k4VM(Landroid/view/View;)I
    .locals 2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-nez v1, :k4m
    const/4 v0, 0x0
    return v0
    :k4m
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
    iget v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v0, v1
    return v0
.end method

# v7: laid-out width of the flexible children (netspeed): everything that is neither the battery nor the icons
.method private k4OthersW()I
    .locals 5
    const/4 v0, 0x0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v1
    const/4 v2, 0x0
    :k4ow_loop
    if-ge v2, v1, :k4ow_done
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    instance-of v4, v3, Landroidx/compose/ui/platform/AbstractComposeView;
    if-nez v4, :k4ow_next
    instance-of v4, v3, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    if-nez v4, :k4ow_next
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I
    move-result v4
    const/16 v3, 0x8
    if-eq v4, v3, :k4ow_next
    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I
    move-result v4
    add-int/2addr v0, v4
    :k4ow_next
    add-int/lit8 v2, v2, 0x1
    goto :k4ow_loop
    :k4ow_done
    return v0
.end method

# v7: measure one child with the given width spec and the row's height spec (as LinearLayout would).
# p4 = pass: 2 natural, 1 everything fits, 0 squeeze. A fixed layout width is honoured in passes 2 and 1; the squeeze
# uses its computed widths. Samsung's mMaxAvailableWidth on the status icon container (its QS budget: privacy chip,
# margins) is computed from the previous layout and subtracts netspeed's width. Pass 2 clears it, so the natural width
# does not depend on the previous layout; once the budget is set (k4CapSeen), passes 1 and 0 add netspeed's last laid-out width back, the same budget the
# fit decision uses, so neither a hidden nor a narrower netspeed skews it. The field is restored after each measure.
.method private k4MeasureChild(Landroid/view/View;III)V
    .locals 4
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingTop()I
    move-result v0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingBottom()I
    move-result v1
    add-int/2addr v0, v1
    invoke-static {p1}, L%(c)s;->k4VM(Landroid/view/View;)I
    move-result v1
    add-int/2addr v0, v1
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
    invoke-static {p3, v0, v1}, Landroid/view/ViewGroup;->getChildMeasureSpec(III)I
    move-result v0
    # Compose battery: height AT_MOST, never EXACTLY. With fixed width AND height Compose stops its relayout walk below
    # the root, so later content growth (9 -> 10 percent, charging bolt back) would not reach the View tree.
    instance-of v1, p1, Landroidx/compose/ui/platform/AbstractComposeView;
    if-eqz v1, :k4go
    invoke-static {v0}, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    const/high16 v2, 0x40000000
    if-ne v1, v2, :k4go
    invoke-static {v0}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
    const/high16 v2, -0x80000000
    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
    :k4go
    # a child with a fixed layout width (> 0, no layout weight) gets exactly that width, as LinearLayout would give it.
    # Never the status icon container: in the QS header it is declared 0dp with weight 1.
    if-eqz p4, :k4w
    instance-of v1, p1, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    if-nez v1, :k4w
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    instance-of v2, v1, Landroid/widget/LinearLayout$LayoutParams;
    if-eqz v2, :k4w_now
    move-object v3, v1
    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;
    iget v2, v3, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    const/4 v3, 0x0
    cmpl-float v2, v2, v3
    if-nez v2, :k4w
    :k4w_now
    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I
    if-lez v1, :k4w
    const/high16 v2, 0x40000000
    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
    :k4w
    instance-of v1, p1, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    if-eqz v1, :k4plain
    move-object v1, p1
    check-cast v1, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    iget v2, v1, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mMaxAvailableWidth:I
    const/4 v3, 0x2
    if-ne p4, v3, :k4cap_sq
    const/4 v3, 0x0
    iput v3, v1, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mMaxAvailableWidth:I
    goto :k4cap_meas
    :k4cap_sq
    iget-boolean v3, p0, L%(c)s;->k4CapSeen:Z
    if-eqz v3, :k4cap_meas
    invoke-direct {p0}, L%(c)s;->k4OthersW()I
    move-result v3
    add-int/2addr v3, v2
    iput v3, v1, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mMaxAvailableWidth:I
    :k4cap_meas
    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V
    iput v2, v1, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mMaxAvailableWidth:I
    return-void
    :k4plain
    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V
    return-void
.end method

.method public final onMeasure(II)V
    .locals 13
    invoke-direct {p0}, L%(c)s;->k4ForceComposeChildren()V
    # diagnostic: debug.k4.batt_cap=<px> offers the row at most that width (reproduces a narrow parent pass)
    const-string v0, "debug.k4.batt_cap"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I
    move-result v0
    if-lez v0, :k4cap_end
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    if-eqz v1, :k4cap_set
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
    if-ge v0, v1, :k4cap_end
    :k4cap_set
    const/high16 v1, -0x80000000
    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p1
    :k4cap_end
    const-string v0, "debug.k4.batt_nofix"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-nez v0, :k4m_stock
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
    if-eqz v0, :k4m_stock
    # %(m4)s
    # Every pass starts from scratch (no width remembered from an earlier pass): the battery pill, the status icons
    # and netspeed are measured at their natural width (icons without Samsung's previous-layout cap).
    # Priority: pill > icons at natural width > netspeed > icon dots.
    # - pill + icons (natural) + netspeed fit in the row, and icons + netspeed fit in Samsung's QS budget: all three are measured EXACTLY at their natural width; netspeed shows.
    # - they do not fit: netspeed gives way (width 0) first; the pill keeps its full width; the icons get AT_MOST what
    #   is left, so they dot (Samsung's overflow) only if they still do not fit without netspeed.
    # - the pill alone does not fit: the pill shrinks to the row and nothing else is shown.
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    const/4 v3, 0x0
    const/4 v4, 0x0
    const/4 v5, 0x0
    :k4f_loop
    if-ge v3, v2, :k4f_done
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I
    move-result v7
    const/16 v8, 0x8
    if-eq v7, v8, :k4f_next
    instance-of v7, v6, Landroidx/compose/ui/platform/AbstractComposeView;
    if-eqz v7, :k4f_icons
    if-nez v4, :k4f_next
    move-object v4, v6
    goto :k4f_next
    :k4f_icons
    instance-of v7, v6, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    if-eqz v7, :k4f_next
    move-object v5, v6
    :k4f_next
    add-int/lit8 v3, v3, 0x1
    goto :k4f_loop
    :k4f_done
    if-nez v4, :k4m_own
    :k4m_stock
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V
    goto :k4m_log
    :k4m_own
    # Samsung's QS controller sets mMaxAvailableWidth; until then it is -1 (no budget). Once it has been set, -1 is an
    # ordinary computed value, so a budget that happens to compute to -1 cannot switch the budget off (and flip netspeed).
    if-eqz v5, :k4cs_done
    move-object v9, v5
    check-cast v9, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    iget v0, v9, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mMaxAvailableWidth:I
    const/4 v6, -0x1
    if-eq v0, v6, :k4cs_done
    const/4 v0, 0x1
    iput-boolean v0, p0, L%(c)s;->k4CapSeen:Z
    :k4cs_done
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
    const/4 v0, 0x0
    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v6
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingLeft()I
    move-result v7
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingRight()I
    move-result v8
    add-int/2addr v7, v8
    move v8, v7
    # pass 1: natural widths (UNSPECIFIED)
    const/4 v3, 0x0
    :k4n_loop
    if-ge v3, v2, :k4n_done
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v9
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I
    move-result v10
    const/16 v11, 0x8
    if-eq v10, v11, :k4n_next
    const/4 v11, 0x2
    invoke-direct {p0, v9, v6, p2, v11}, L%(c)s;->k4MeasureChild(Landroid/view/View;III)V
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I
    move-result v10
    add-int/2addr v8, v10
    invoke-static {v9}, L%(c)s;->k4HM(Landroid/view/View;)I
    move-result v10
    add-int/2addr v8, v10
    :k4n_next
    add-int/lit8 v3, v3, 0x1
    goto :k4n_loop
    :k4n_done
    if-gt v8, v1, :k4s_squeeze
    # Samsung's QS budget (mMaxAvailableWidth, once set: privacy chip, margins) must also hold the icons and netspeed at
    # natural width. The budget subtracted netspeed's last laid-out width, so that width is added back: the decision
    # does not depend on whether netspeed showed last time, and the icons never exceed the budget in this path.
    if-eqz v5, :k4x_start
    move-object v9, v5
    check-cast v9, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    iget-boolean v10, p0, L%(c)s;->k4CapSeen:Z
    if-eqz v10, :k4x_start
    iget v10, v9, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mMaxAvailableWidth:I
    invoke-direct {p0}, L%(c)s;->k4OthersW()I
    move-result v11
    add-int/2addr v10, v11
    sub-int v11, v8, v7
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I
    move-result v9
    sub-int/2addr v11, v9
    invoke-static {v4}, L%(c)s;->k4HM(Landroid/view/View;)I
    move-result v9
    sub-int/2addr v11, v9
    invoke-static {v5}, L%(c)s;->k4HM(Landroid/view/View;)I
    move-result v9
    sub-int/2addr v11, v9
    if-gt v11, v10, :k4s_squeeze
    # everything fits: each child EXACTLY at its natural width
    :k4x_start
    const/4 v3, 0x0
    :k4x_loop
    if-ge v3, v2, :k4m_dim
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v9
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I
    move-result v10
    const/16 v11, 0x8
    if-eq v10, v11, :k4x_next
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I
    move-result v10
    const/high16 v11, 0x40000000
    invoke-static {v10, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v10
    const/4 v11, 0x1
    invoke-direct {p0, v9, v10, p2, v11}, L%(c)s;->k4MeasureChild(Landroid/view/View;III)V
    :k4x_next
    add-int/lit8 v3, v3, 0x1
    goto :k4x_loop
    :k4s_squeeze
    # pill: its full natural width; shrunk only when the row cannot hold even the pill
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I
    move-result v10
    sub-int v12, v1, v7
    invoke-static {v4}, L%(c)s;->k4HM(Landroid/view/View;)I
    move-result v11
    sub-int/2addr v12, v11
    if-le v10, v12, :k4s_pillok
    move v10, v12
    if-gez v10, :k4s_pillok
    const/4 v10, 0x0
    :k4s_pillok
    const/high16 v11, 0x40000000
    invoke-static {v10, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v11
    const/4 v0, 0x0
    invoke-direct {p0, v4, v11, p2, v0}, L%(c)s;->k4MeasureChild(Landroid/view/View;III)V
    sub-int/2addr v12, v10
    if-gez v12, :k4s_rem
    const/4 v12, 0x0
    :k4s_rem
    # icons: AT_MOST the remainder (0 only when nothing is left), so Samsung's dot overflow applies
    if-eqz v5, :k4s_others
    invoke-static {v5}, L%(c)s;->k4HM(Landroid/view/View;)I
    move-result v10
    sub-int v10, v12, v10
    # and never more than Samsung's QS budget (netspeed's last laid-out width added back)
    iget-boolean v11, p0, L%(c)s;->k4CapSeen:Z
    if-eqz v11, :k4s_nob
    move-object v9, v5
    check-cast v9, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    iget v11, v9, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mMaxAvailableWidth:I
    invoke-direct {p0}, L%(c)s;->k4OthersW()I
    move-result v9
    add-int/2addr v11, v9
    if-le v10, v11, :k4s_nob
    move v10, v11
    :k4s_nob
    if-gez v10, :k4s_ipos
    const/4 v10, 0x0
    :k4s_ipos
    const/high16 v11, -0x80000000
    invoke-static {v10, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v11
    const/4 v0, 0x0
    invoke-direct {p0, v5, v11, p2, v0}, L%(c)s;->k4MeasureChild(Landroid/view/View;III)V
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I
    move-result v10
    sub-int/2addr v12, v10
    invoke-static {v5}, L%(c)s;->k4HM(Landroid/view/View;)I
    move-result v10
    sub-int/2addr v12, v10
    :k4s_others
    # netspeed (and any other flexible child) gives way: width 0. Netspeed is shown whenever the pill, the icons at
    # natural width and netspeed all fit (the pass above); only when they do not does it give way, before icons dot.
    const/4 v3, 0x0
    :k4o0_loop
    if-ge v3, v2, :k4m_dim
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v9
    if-eq v9, v4, :k4o0_next
    if-eq v9, v5, :k4o0_next
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I
    move-result v10
    const/16 v0, 0x8
    if-eq v10, v0, :k4o0_next
    const/4 v10, 0x0
    :k4o0_meas
    const/high16 v11, 0x40000000
    invoke-static {v10, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v10
    const/4 v0, 0x0
    invoke-direct {p0, v9, v10, p2, v0}, L%(c)s;->k4MeasureChild(Landroid/view/View;III)V
    :k4o0_next
    add-int/lit8 v3, v3, 0x1
    goto :k4o0_loop
    :k4m_dim
    # row size from the final child sizes, every pass
    move v8, v7
    const/4 v6, 0x0
    const/4 v3, 0x0
    :k4d_loop
    if-ge v3, v2, :k4d_done
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v9
    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I
    move-result v10
    const/16 v11, 0x8
    if-eq v10, v11, :k4d_next
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I
    move-result v10
    add-int/2addr v8, v10
    invoke-static {v9}, L%(c)s;->k4HM(Landroid/view/View;)I
    move-result v10
    add-int/2addr v8, v10
    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I
    move-result v10
    invoke-static {v9}, L%(c)s;->k4VM(Landroid/view/View;)I
    move-result v11
    add-int/2addr v10, v11
    if-le v10, v6, :k4d_next
    move v6, v10
    :k4d_next
    add-int/lit8 v3, v3, 0x1
    goto :k4d_loop
    :k4d_done
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingTop()I
    move-result v10
    add-int/2addr v6, v10
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingBottom()I
    move-result v10
    add-int/2addr v6, v10
    invoke-static {v8, p1}, Landroid/view/View;->resolveSize(II)I
    move-result v8
    invoke-static {v6, p2}, Landroid/view/View;->resolveSize(II)I
    move-result v6
    invoke-virtual {p0, v8, v6}, Landroid/widget/LinearLayout;->setMeasuredDimension(II)V
    :k4m_log
    # %(m3)s: log the offered spec and the row / pill / icons / netspeed widths whenever any of them changes
    const/4 v0, 0x0
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v3
    const/4 v4, 0x0
    :k4g_loop
    if-ge v4, v3, :k4g_done
    invoke-virtual {p0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I
    move-result v6
    const/16 v7, 0x8
    if-eq v6, v7, :k4g_next
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    instance-of v7, v5, Landroidx/compose/ui/platform/AbstractComposeView;
    if-eqz v7, :k4g_i
    move v0, v6
    goto :k4g_next
    :k4g_i
    instance-of v7, v5, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    if-eqz v7, :k4g_n
    move v1, v6
    goto :k4g_next
    :k4g_n
    add-int/2addr v2, v6
    :k4g_next
    add-int/lit8 v4, v4, 0x1
    goto :k4g_loop
    :k4g_done
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I
    move-result v3
    mul-int/lit16 v4, v3, 0x3f1
    add-int/2addr v4, v0
    mul-int/lit16 v4, v4, 0x3f1
    add-int/2addr v4, v1
    mul-int/lit16 v4, v4, 0x3f1
    add-int/2addr v4, v2
    iget v5, p0, L%(c)s;->k4LastW:I
    if-ne v5, v4, :k4g_reset
    iget v5, p0, L%(c)s;->k4LastSpec:I
    if-eq v5, p1, :k4g_quiet
    iget v6, p0, L%(c)s;->k4ParentSpec:I
    if-eq v6, p1, :k4g_quiet
    # Samsung alternates AT_MOST(parent) and AT_MOST(measured row).
    # Log both once. Any new widths or other offer start a new pair.
    const/high16 v6, -0x80000000
    or-int v7, v3, v6
    if-ne v7, p1, :k4g_reset
    invoke-static {v5}, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v7
    if-ne v7, v6, :k4g_reset
    iput v5, p0, L%(c)s;->k4ParentSpec:I
    goto :k4g_log
    :k4g_quiet
    return-void
    :k4g_reset
    iput p1, p0, L%(c)s;->k4ParentSpec:I
    :k4g_log
    iput v4, p0, L%(c)s;->k4LastW:I
    iput p1, p0, L%(c)s;->k4LastSpec:I
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    const-string v6, "v7 "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getId()I
    move-result v6
    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, " spec="
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->toString(I)Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, " row="
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v6, " pill="
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v6, " icons="
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v6, " net="
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    const-string v6, "K4Batt"
    invoke-static {v6, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

# v6d diagnostic: after each layout, count status icons that want to show vs are shown as ICON; log on change
# v7: like StatusIconContainer.onMeasure, icons that Samsung blocks (isIconBlocked) or ignores (mIgnoredSlots) are not counted
.method private k4LogIcons()V
    .locals 8
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0x0
    :k4i_find
    if-ge v1, v0, :k4i_ret
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    if-nez v3, :k4i_have
    add-int/lit8 v1, v1, 0x1
    goto :k4i_find
    :k4i_have
    check-cast v2, Lcom/android/systemui/statusbar/phone/StatusIconContainer;
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v0
    const/4 v1, 0x0
    const/4 v3, 0x0
    const/4 v4, 0x0
    :k4i_loop
    if-ge v1, v0, :k4i_done
    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    instance-of v6, v5, Lcom/android/systemui/statusbar/StatusIconDisplayable;
    if-eqz v6, :k4i_next
    check-cast v5, Lcom/android/systemui/statusbar/StatusIconDisplayable;
    invoke-interface {v5}, Lcom/android/systemui/statusbar/StatusIconDisplayable;->isIconVisible()Z
    move-result v6
    if-eqz v6, :k4i_next
    invoke-interface {v5}, Lcom/android/systemui/statusbar/StatusIconDisplayable;->isIconBlocked()Z
    move-result v6
    if-nez v6, :k4i_next
    iget-object v6, v2, Lcom/android/systemui/statusbar/phone/StatusIconContainer;->mIgnoredSlots:Ljava/util/Set;
    invoke-interface {v5}, Lcom/android/systemui/statusbar/StatusIconDisplayable;->getSlot()Ljava/lang/String;
    move-result-object v7
    invoke-interface {v6, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :k4i_next
    add-int/lit8 v3, v3, 0x1
    invoke-interface {v5}, Lcom/android/systemui/statusbar/StatusIconDisplayable;->getVisibleState()I
    move-result v6
    if-nez v6, :k4i_next
    add-int/lit8 v4, v4, 0x1
    :k4i_next
    add-int/lit8 v1, v1, 0x1
    goto :k4i_loop
    :k4i_done
    mul-int/lit8 v5, v3, 0x64
    add-int/2addr v5, v4
    iget v6, p0, L%(c)s;->k4Shown:I
    if-eq v5, v6, :k4i_ret
    iput v5, p0, L%(c)s;->k4Shown:I
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "ICONS shown="
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, " of "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, " iconsW="
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I
    move-result v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, " row@"
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v7
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    const-string v7, "K4Batt"
    invoke-static {v7, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :k4i_ret
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 12
    const-string v0, "debug.k4.batt_nofix"
    const/4 v1, 0x0
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :k4l_own
    invoke-super/range {p0 .. p5}, Landroid/widget/LinearLayout;->onLayout(ZIIII)V
    goto :k4l_done
    :k4l_own
    # %(m4)s: explicit placement from the measured sizes in visual order (LTR child 0 first, RTL last child first),
    # packed by the row's absolute horizontal gravity, each child centred vertically (LinearLayout center_vertical).
    # If the parent lays the row out narrower than it measured, the side away from the battery is the one cut.
    sub-int v0, p4, p2
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingRight()I
    move-result v2
    sub-int/2addr v0, v2
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v2
    const/4 v3, 0x0
    const/4 v4, 0x0
    :k4t_loop
    if-ge v3, v2, :k4t_done
    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v5
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I
    move-result v6
    const/16 v7, 0x8
    if-eq v6, v7, :k4t_next
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    add-int/2addr v4, v6
    invoke-static {v5}, L%(c)s;->k4HM(Landroid/view/View;)I
    move-result v6
    add-int/2addr v4, v6
    :k4t_next
    add-int/lit8 v3, v3, 0x1
    goto :k4t_loop
    :k4t_done
    sub-int/2addr v0, v4
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getLayoutDirection()I
    move-result v3
    const/4 v4, 0x0
    if-gez v0, :k4g_grav
    if-nez v3, :k4g_set
    move v4, v0
    goto :k4g_set
    :k4g_grav
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getGravity()I
    move-result v5
    invoke-static {v5, v3}, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result v5
    and-int/lit8 v5, v5, 0x7
    const/4 v6, 0x5
    if-ne v5, v6, :k4g_c
    move v4, v0
    goto :k4g_set
    :k4g_c
    const/4 v6, 0x1
    if-ne v5, v6, :k4g_set
    div-int/lit8 v4, v0, 0x2
    :k4g_set
    add-int/2addr v1, v4
    sub-int v4, p5, p3
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingTop()I
    move-result v5
    sub-int/2addr v4, v5
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingBottom()I
    move-result v6
    sub-int/2addr v4, v6
    if-nez v3, :k4p_rtl
    const/4 v0, 0x0
    const/4 v3, 0x1
    goto :k4p_loop
    :k4p_rtl
    add-int/lit8 v0, v2, -0x1
    const/4 v3, -0x1
    :k4p_loop
    if-ltz v0, :k4l_placed
    if-ge v0, v2, :k4l_placed
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I
    move-result v7
    const/16 v8, 0x8
    if-eq v7, v8, :k4p_next
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v9
    instance-of v7, v9, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v7, :k4p_nolp
    check-cast v9, Landroid/view/ViewGroup$MarginLayoutParams;
    iget v7, v9, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    add-int/2addr v1, v7
    iget v8, v9, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    iget v7, v9, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    iget v9, v9, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    sub-int/2addr v7, v9
    goto :k4p_have
    :k4p_nolp
    const/4 v7, 0x0
    const/4 v8, 0x0
    :k4p_have
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredHeight()I
    move-result v10
    sub-int v9, v4, v10
    div-int/lit8 v9, v9, 0x2
    add-int/2addr v9, v5
    add-int/2addr v9, v7
    add-int/2addr v10, v9
    invoke-virtual {v6}, Landroid/view/View;->getMeasuredWidth()I
    move-result v11
    add-int/2addr v11, v1
    invoke-virtual {v6, v1, v9, v11, v10}, Landroid/view/View;->layout(IIII)V
    add-int v1, v11, v8
    :k4p_next
    add-int/2addr v0, v3
    goto :k4p_loop
    :k4l_placed
    # the parent laid the row out narrower than it measured: the leftmost child is cut (FAIL check below names it)
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWidth()I
    move-result v0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I
    move-result v1
    if-lt v0, v1, :k4l_narrow
    goto :k4l_done
    :k4l_narrow
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "row laid out narrower than measured: "
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v3, " of "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "K4Batt"
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :k4l_done
    invoke-direct {p0}, L%(c)s;->k4LogIcons()V
    # v6c check: any visible child outside the row's content box is a visible failure (cut or off-row icons/battery)
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0x0
    :k4o_loop
    if-ge v1, v0, :k4o_end
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I
    move-result v3
    if-nez v3, :k4o_next
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I
    move-result v3
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingLeft()I
    move-result v4
    if-lt v3, v4, :k4o_bad
    invoke-virtual {v2}, Landroid/view/View;->getRight()I
    move-result v3
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWidth()I
    move-result v4
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingRight()I
    move-result v5
    sub-int/2addr v4, v5
    if-le v3, v4, :k4o_next
    :k4o_bad
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "FAIL child outside row: idx="
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, " "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I
    move-result v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, ".."
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Landroid/view/View;->getRight()I
    move-result v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, " row="
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getWidth()I
    move-result v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, " row@"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I
    move-result v4
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v4, "K4Batt"
    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :k4o_next
    add-int/lit8 v1, v1, 0x1
    goto :k4o_loop
    :k4o_end
    # %(m3)s: log when a Compose battery is laid out narrower than it measured (clipped pill)
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0x0
    :goto_0
    if-ge v1, v0, :cond_1
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    instance-of v3, v2, Landroidx/compose/ui/platform/AbstractComposeView;
    if-eqz v3, :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I
    move-result v3
    invoke-virtual {v2}, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    if-eq v3, v2, :cond_0
    new-instance v2, Ljava/lang/StringBuilder;
    const-string p1, "laid out narrower than measured: width="
    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "K4Batt"
    invoke-static {v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :cond_0
    add-int/lit8 v1, v1, 0x1
    goto :goto_0
    :cond_1
    return-void
.end method
"""
SMALI_R = """.class final L%(c)s$R;
.super Landroid/content/BroadcastReceiver;
.source "K4BatteryAwareLinearLayout.java"

# interfaces
.implements Ljava/lang/Runnable;

%(m2)s: battery change receiver + delayed second pass

.field final k4Row:L%(c)s;

.method constructor <init>(L%(c)s;)V
    .locals 0
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V
    iput-object p1, p0, L%(c)s$R;->k4Row:L%(c)s;
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    const-string v0, "K4Batt"
    const-string v1, "BATTERY_CHANGED relayout"
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    iget-object v0, p0, L%(c)s$R;->k4Row:L%(c)s;
    invoke-virtual {v0}, L%(c)s;->k4RelayoutTwice()V
    return-void
.end method

.method public run()V
    .locals 1
    iget-object v0, p0, L%(c)s$R;->k4Row:L%(c)s;
    invoke-virtual {v0}, L%(c)s;->k4Relayout()V
    return-void
.end method
"""
row = SMALI % {"c": CLS, "m": MARK, "m2": MARK2, "m3": MARK3, "m4": MARK4}
existing = glob.glob(A + "/smali*/" + CLS + ".smali")
if existing:
    assert len(existing) == 1, existing
    d = os.path.dirname(existing[0])
    assert MARK in open(existing[0]).read(), existing
else:
    dirs = sorted(glob.glob(A + "/smali_classes*"), key=lambda p: int(p.rsplit("smali_classes", 1)[1]))
    assert dirs, "no smali_classes dirs"
    d = dirs[-1] + "/com/android/systemui/statusbar/phone"
    os.makedirs(d, exist_ok=True)
if existing and MARK4 in open(existing[0]).read():
    # A reused v7 class may already include K4Trace hooks. Upgrade only
    # the logging gate and preserve every other instruction.
    text = open(existing[0]).read()
    first = '    iget v5, p0, L' + CLS + ';->k4LastW:I'
    last = '    iput v4, p0, L' + CLS + ';->k4LastW:I'
    assert text.count(first) == text.count(last) == 1, "battery row log anchors"
    before = first + """
    if-ne v5, v4, :k4g_log
    iget v5, p0, L%(c)s;->k4LastSpec:I
    if-ne v5, p1, :k4g_log
    return-void
    :k4g_log
""" % {"c": CLS} + last
    after = row[row.index(first):row.index(last) + len(last)]
    if 'k4ParentSpec' not in text:
        field = '.field private k4LastSpec:I'
        assert text.count(field) == text.count(before) == 1, "unexpected v7 log gate"
        text = text.replace(field, field + '\n.field private k4ParentSpec:I', 1).replace(before, after, 1)
        assert text.count(after) == 1, "battery row log upgrade"
        open(existing[0], "w").write(text)
    else:
        assert text.count('.field private k4ParentSpec:I') == text.count(after) == 1, "unexpected paired log gate"
    print("  - K4BatteryAwareLinearLayout v7 with paired measure logging")
else:
    open(d + "/K4BatteryAwareLinearLayout.smali", "w").write(row)
    open(d + "/K4BatteryAwareLinearLayout$R.smali", "w").write(SMALI_R % {"c": CLS, "m": MARK, "m2": MARK2, "m3": MARK3, "m4": MARK4})
    print("  - K4BatteryAwareLinearLayout v2 (battery-change + visibility relayout) in " + os.path.basename(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(d)))))))
assert glob.glob(A + "/smali*/androidx/compose/ui/platform/AbstractComposeView.smali"), "AbstractComposeView missing"
f = A + "/res/layout/system_icons.xml"
s = open(f).read()
old = '<LinearLayout android:gravity="end|center" android:id="@id/system_icons"'
new = '<com.android.systemui.statusbar.phone.K4BatteryAwareLinearLayout android:gravity="end|center" android:id="@id/system_icons"'
if new in s:
    print("  - system_icons.xml already uses K4BatteryAwareLinearLayout")
else:
    assert s.count(old) == 1, "system_icons root"
    assert s.rstrip().endswith("</LinearLayout>"), "system_icons close tag"
    s = s.replace(old, new, 1)
    s = s.rstrip()[:-len("</LinearLayout>")] + "</com.android.systemui.statusbar.phone.K4BatteryAwareLinearLayout>\n"
    open(f, "w").write(s)
    print("  - system_icons.xml: root is K4BatteryAwareLinearLayout")
# The QS/shade header has its own battery row (hover_system_icons_container in combined_qs_header.xml) with the
# same runtime-added battery ComposeView; owner saw the same shrunken pill there on 9.3.215 (2026-12-12).
f = A + "/res/layout/combined_qs_header.xml"
s = open(f).read()
tag = "com.android.systemui.statusbar.phone.K4BatteryAwareLinearLayout"
old = '<LinearLayout android:gravity="center_vertical" android:layout_gravity="end|center" android:id="@id/hover_system_icons_container"'
new = '<' + tag + ' android:gravity="center_vertical" android:layout_gravity="end|center" android:id="@id/hover_system_icons_container"'
if new in s:
    print("  - combined_qs_header.xml already uses K4BatteryAwareLinearLayout")
else:
    assert s.count(old) == 1, "hover_system_icons_container"
    i = s.index(old)
    # the container holds only views closed with "/>", so its own close tag is the first </LinearLayout> after it
    j = s.index("</LinearLayout>", i)
    assert "<LinearLayout" not in s[i + len(old):j], "nested LinearLayout in hover_system_icons_container"
    s = s[:i] + new + s[i + len(old):j] + "</" + tag + ">" + s[j + len("</LinearLayout>"):]
    open(f, "w").write(s)
    print("  - combined_qs_header.xml: hover_system_icons_container is K4BatteryAwareLinearLayout")
PYEOF
