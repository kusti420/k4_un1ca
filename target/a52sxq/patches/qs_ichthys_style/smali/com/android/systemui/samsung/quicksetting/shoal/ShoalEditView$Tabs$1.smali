.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 827
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .registers 14

    .line 831
    const/4 v0, -0x1

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne p1, v0, :cond_28

    .line 832
    :try_start_7
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object p1

    .line 833
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 834
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {p1, v0, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    .line 835
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {p1, v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    .line 836
    invoke-static {v4, v1, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;->obtain(IIZI)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    .line 838
    return-object p1

    .line 865
    :catchall_24
    move-exception v0

    move-object p1, v0

    goto/16 :goto_ea

    .line 840
    :cond_28
    if-eqz p1, :cond_2d

    if-eq p1, v4, :cond_2d

    return-object v2

    .line 841
    :cond_2d
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v0

    .line 842
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    .line 843
    const-string v5, "android.widget.Button"

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 844
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    .line 845
    if-nez p1, :cond_57

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->expanded:Ljava/lang/String;

    goto :goto_61

    :cond_57
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetstrings(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;

    move-result-object v5

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsed:Ljava/lang/String;

    :goto_61
    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    .line 846
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->page:I

    if-ne p1, v5, :cond_6c

    move v5, v4

    goto :goto_6d

    :cond_6c
    move v5, v3

    :goto_6d
    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    .line 847
    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    .line 848
    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    .line 849
    invoke-virtual {v0, v4}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocusable(Z)V

    .line 850
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->isShown()Z

    move-result v5

    invoke-virtual {v0, v5}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    .line 851
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    const-string v6, "AccessibilityNodeInfo.roleDescription"

    const-string v7, "Tab"

    invoke-static {v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 852
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    iget v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->page:I

    if-ne p1, v5, :cond_99

    move v11, v4

    goto :goto_9a

    :cond_99
    move v11, v3

    :goto_9a
    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    move v8, p1

    invoke-static/range {v6 .. v11}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;->obtain(IIIIZZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    .line 854
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->page:I

    if-eq v8, p1, :cond_b1

    sget-object p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_CLICK:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 855
    :cond_b1
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$fgethovered(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;)I

    move-result p1

    if-ne p1, v8, :cond_bc

    sget-object p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_CLEAR_ACCESSIBILITY_FOCUS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    goto :goto_be

    .line 856
    :cond_bc
    sget-object p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_ACCESSIBILITY_FOCUS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 855
    :goto_be
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 857
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$fgethovered(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;)I

    move-result p1

    if-ne p1, v8, :cond_cb

    move p1, v4

    goto :goto_cc

    :cond_cb
    move p1, v3

    :goto_cc
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    .line 858
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {p1, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$mtabRect(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;I)Landroid/graphics/Rect;

    move-result-object p1

    .line 859
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    .line 860
    new-array v1, v1, [I

    .line 861
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {v5, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->getLocationOnScreen([I)V

    .line 862
    aget v3, v1, v3

    aget v1, v1, v4

    invoke-virtual {p1, v3, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 863
    invoke-virtual {v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V
    :try_end_e9
    .catchall {:try_start_7 .. :try_end_e9} :catchall_24

    .line 864
    return-object v0

    .line 866
    :goto_ea
    const-string v0, "ShoalQs"

    const-string v1, "editor tabs: node"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 867
    return-object v2
.end method

.method public performAction(IILandroid/os/Bundle;)Z
    .registers 6

    .line 873
    const/4 v0, -0x1

    if-ne p1, v0, :cond_a

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1

    .line 874
    :cond_a
    const/4 p3, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_11

    if-eq p1, v1, :cond_11

    return p3

    .line 875
    :cond_11
    sparse-switch p2, :sswitch_data_50

    .line 891
    return p3

    .line 886
    :sswitch_15
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$fgethovered(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;)I

    move-result p2

    if-ne p2, p1, :cond_22

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$fputhovered(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;I)V

    .line 887
    :cond_22
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    const/high16 p3, 0x10000

    invoke-static {p2, p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$msendTabEvent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;II)V

    .line 889
    return v1

    .line 881
    :sswitch_2a
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$fputhovered(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;I)V

    .line 882
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->invalidate()V

    .line 883
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    const p3, 0x8000

    invoke-static {p2, p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$msendTabEvent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;II)V

    .line 884
    return v1

    .line 877
    :sswitch_3d
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->onPage:Ljava/util/function/IntConsumer;

    if-eqz p2, :cond_4a

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    iget-object p2, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->onPage:Ljava/util/function/IntConsumer;

    invoke-interface {p2, p1}, Ljava/util/function/IntConsumer;->accept(I)V

    .line 878
    :cond_4a
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;

    invoke-static {p2, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;->-$$Nest$msendTabEvent(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tabs;II)V

    .line 879
    return v1

    :sswitch_data_50
    .sparse-switch
        0x10 -> :sswitch_3d
        0x40 -> :sswitch_2a
        0x80 -> :sswitch_15
    .end sparse-switch
.end method
