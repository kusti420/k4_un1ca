.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$1;
.super Landroid/view/View$AccessibilityDelegate;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;->bind(Ljava/util/List;ZLjava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

.field final synthetic val$clickLabel:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1526
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$1;->val$clickLabel:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$1;->this$1:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available;

    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    return-void
.end method


# virtual methods
.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 1529
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 1530
    new-instance p1, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    const/16 v0, 0x10

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Available$1;->val$clickLabel:Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 1532
    return-void
.end method
