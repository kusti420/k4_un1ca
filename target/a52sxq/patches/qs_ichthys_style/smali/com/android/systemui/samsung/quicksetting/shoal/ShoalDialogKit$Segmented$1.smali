.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$1;
.super Landroid/view/View$AccessibilityDelegate;
.source "ShoalDialogKit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;-><init>(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;[Ljava/lang/CharSequence;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;

.field final synthetic val$index:I


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;I)V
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

    .line 109
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$1;->val$index:I

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;

    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    return-void
.end method


# virtual methods
.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 5

    .line 112
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 113
    const-string p1, "android.widget.RadioButton"

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 114
    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    .line 115
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$1;->val$index:I

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;->-$$Nest$fgetselected(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogKit$Segmented;)I

    move-result v1

    if-ne v0, v1, :cond_17

    goto :goto_18

    :cond_17
    const/4 p1, 0x0

    :goto_18
    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 116
    return-void
.end method
