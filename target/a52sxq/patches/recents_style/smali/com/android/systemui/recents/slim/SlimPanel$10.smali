.class Lcom/android/systemui/recents/slim/SlimPanel$10;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->addSidebar()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$content:Ljava/lang/String;

.field final synthetic val$owner:I

.field final synthetic val$scale:F

.field final synthetic val$userContext:Landroid/content/Context;

.field final synthetic val$window:Lcom/android/systemui/recents/slim/SlimPanel$Root;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimPanel$Root;IFLandroid/content/Context;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 802
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$window:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$owner:I

    iput p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$scale:F

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$userContext:Landroid/content/Context;

    iput-object p6, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$content:Ljava/lang/String;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    .line 805
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$window:Lcom/android/systemui/recents/slim/SlimPanel$Root;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmRoot(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimPanel$Root;

    move-result-object v1

    if-ne v0, v1, :cond_d3

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-eqz v0, :cond_d3

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$owner:I

    if-ne v0, v1, :cond_d3

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$owner:I

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$muserLocked(Lcom/android/systemui/recents/slim/SlimPanel;I)Z

    move-result v0

    if-eqz v0, :cond_26

    goto/16 :goto_d3

    .line 806
    :cond_26
    new-instance v1, Lcom/android/systemui/recents/slim/SlimSidebar;

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmCtx(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$owner:I

    iget v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$scale:F

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarNoLabels(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-ne v0, v10, :cond_40

    move v6, v10

    goto :goto_41

    :cond_40
    move v6, v9

    .line 807
    :goto_41
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarText(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->autoColor(I)Z

    move-result v0

    if-eqz v0, :cond_52

    const v0, -0x111112

    :goto_50
    move v7, v0

    goto :goto_59

    :cond_52
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarText(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    goto :goto_50

    .line 808
    :goto_59
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarBg(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->autoColor(I)Z

    move-result v0

    if-eqz v0, :cond_6e

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmTheme(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimTheme;

    move-result-object v0

    iget v0, v0, Lcom/android/systemui/recents/slim/SlimTheme;->scrim:I

    goto :goto_74

    :cond_6e
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarBg(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    :goto_74
    move v8, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/systemui/recents/slim/SlimSidebar;-><init>(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimSidebar$Host;IFZII)V

    .line 809
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmCtx(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$scale:F

    invoke-static {v0, v2}, Lcom/android/systemui/recents/slim/SlimSidebar;->widthPx(FF)I

    move-result v0

    .line 810
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2, v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmSidebar(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimSidebar;)V

    .line 811
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2, v10}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmSidebarAttached(Lcom/android/systemui/recents/slim/SlimPanel;Z)V

    .line 812
    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$10$1;

    invoke-direct {v2, p0}, Lcom/android/systemui/recents/slim/SlimPanel$10$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$10;)V

    invoke-virtual {v1, v2}, Lcom/android/systemui/recents/slim/SlimSidebar;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 820
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmWm(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/view/WindowManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v4}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLeft(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v4

    if-nez v4, :cond_b1

    move v9, v10

    :cond_b1
    const-string v4, "RecentAppSidebar"

    invoke-static {v3, v0, v9, v4, v10}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mparams(Lcom/android/systemui/recents/slim/SlimPanel;IZLjava/lang/String;Z)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {v2, v1, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 821
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLoader(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    move-object v5, v1

    new-instance v1, Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$userContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$content:Ljava/lang/String;

    iget v6, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$owner:I
    :try_end_c9
    .catchall {:try_start_0 .. :try_end_c9} :catchall_d4

    move-object v2, p0

    :try_start_ca
    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/recents/slim/SlimPanel$10$2;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$10;Landroid/content/Context;Ljava/lang/String;Lcom/android/systemui/recents/slim/SlimSidebar;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_d0
    .catchall {:try_start_ca .. :try_end_d0} :catchall_d1

    .line 850
    goto :goto_db

    .line 848
    :catchall_d1
    move-exception v0

    goto :goto_d6

    .line 805
    :cond_d3
    :goto_d3
    return-void

    .line 848
    :catchall_d4
    move-exception v0

    move-object v2, p0

    .line 849
    :goto_d6
    iget-object v1, v2, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 851
    :goto_db
    return-void
.end method
