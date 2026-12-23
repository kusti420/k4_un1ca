.class final Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;
.super Landroid/view/View$AccessibilityDelegate;
.source "SlimCardView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimCardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ButtonRole"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimCardView;


# direct methods
.method private constructor <init>(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/recents/slim/SlimCardView;Lcom/android/systemui/recents/slim/SlimCardView-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    return-void
.end method


# virtual methods
.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 4

    .line 272
    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 273
    const-string v0, "android.widget.Button"

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 274
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$mpreviewButton(Lcom/android/systemui/recents/slim/SlimCardView;Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$mpreviewAction(Lcom/android/systemui/recents/slim/SlimCardView;)Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 275
    :cond_19
    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .registers 5

    .line 279
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$mpreviewButton(Lcom/android/systemui/recents/slim/SlimCardView;Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$mpreviewAction(Lcom/android/systemui/recents/slim/SlimCardView;)Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->getId()I

    move-result v0

    if-eq p2, v0, :cond_15

    goto :goto_27

    .line 283
    :cond_15
    :try_start_15
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$mbuttonClicked(Lcom/android/systemui/recents/slim/SlimCardView;)V
    :try_end_1a
    .catchall {:try_start_15 .. :try_end_1a} :catchall_1b

    .line 286
    goto :goto_25

    .line 284
    :catchall_1b
    move-exception p1

    .line 285
    iget-object p2, p0, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;->this$0:Lcom/android/systemui/recents/slim/SlimCardView;

    invoke-static {p2}, Lcom/android/systemui/recents/slim/SlimCardView;->-$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 287
    :goto_25
    const/4 p1, 0x1

    return p1

    .line 280
    :cond_27
    :goto_27
    invoke-super {p0, p1, p2, p3}, Landroid/view/View$AccessibilityDelegate;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result p1

    return p1
.end method
