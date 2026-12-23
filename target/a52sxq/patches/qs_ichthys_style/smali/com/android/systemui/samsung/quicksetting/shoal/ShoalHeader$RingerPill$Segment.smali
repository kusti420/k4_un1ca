.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;
.super Landroid/view/View;
.source "ShoalHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Segment"
.end annotation


# instance fields
.field private final id:I

.field final synthetic this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;Landroid/content/Context;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1135
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    .line 1136
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1137
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->id:I

    .line 1138
    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->-$$Nest$fgetlabels(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p3

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1139
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->setClickable(Z)V

    .line 1140
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->setFocusable(Z)V

    .line 1141
    return-void
.end method


# virtual methods
.method synthetic lambda$performClick$0$com-android-systemui-samsung-quicksetting-shoal-ShoalHeader$RingerPill$Segment()V
    .registers 3

    .line 1146
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->id:I

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->-$$Nest$mselect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;I)V

    return-void
.end method

.method public onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 4

    .line 1153
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 1154
    const-string v0, "android.widget.RadioButton"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setClassName(Ljava/lang/CharSequence;)V

    .line 1155
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->id:I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->-$$Nest$mindex(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;)I

    move-result v1

    if-ne v0, v1, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityEvent;->setChecked(Z)V

    .line 1156
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 10

    .line 1160
    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1161
    const-string v0, "android.widget.RadioButton"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 1162
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    .line 1164
    sget-object v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SELECT:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    .line 1165
    sget-object v1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_CLEAR_SELECTION:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->removeAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)Z

    .line 1166
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->id:I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->-$$Nest$mindex(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;)I

    move-result v2

    if-ne v1, v2, :cond_21

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    move v7, v0

    .line 1167
    invoke-virtual {p1, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 1168
    invoke-virtual {p1, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    .line 1169
    new-instance v1, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->id:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct/range {v1 .. v7}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;-><init>(IIIIZZ)V

    invoke-virtual {p1, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    .line 1171
    return-void
.end method

.method public performClick()Z
    .registers 3

    .line 1145
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    .line 1146
    :cond_8
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill$Segment;)V

    const-string v1, "ringer"

    invoke-static {v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smguarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1147
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    .line 1148
    const/4 v0, 0x1

    return v0
.end method
