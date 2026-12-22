.class Lcom/android/systemui/recents/slim/SlimPanel$11;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->build(ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 904
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$11;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    .line 908
    :try_start_0
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    or-int/2addr p1, v0

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    .line 909
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$11;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmContent(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$11;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmContent(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$11;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLeft(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_27

    iget v1, p1, Landroid/graphics/Insets;->left:I

    goto :goto_28

    :cond_27
    move v1, v2

    :goto_28
    iget v3, p1, Landroid/graphics/Insets;->top:I

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$11;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v4}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLeft(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v4

    if-eqz v4, :cond_33

    goto :goto_35

    :cond_33
    iget v2, p1, Landroid/graphics/Insets;->right:I

    :goto_35
    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {v0, v1, v3, v2, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    :try_end_3a
    .catchall {:try_start_0 .. :try_end_3a} :catchall_3b

    .line 912
    :cond_3a
    goto :goto_41

    .line 910
    :catchall_3b
    move-exception p1

    .line 911
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$11;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 913
    :goto_41
    return-object p2
.end method
