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

.field final synthetic val$generation:I

.field final synthetic val$owner:I

.field final synthetic val$scale:F

.field final synthetic val$userContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;IIFLandroid/content/Context;Ljava/lang/String;)V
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

    .line 800
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$generation:I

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

    .line 803
    :try_start_0
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$generation:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v1

    if-ne v0, v1, :cond_cb

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-eqz v0, :cond_cb

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v0

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$owner:I

    if-eq v0, v1, :cond_1c

    goto/16 :goto_cb

    .line 804
    :cond_1c
    new-instance v2, Lcom/android/systemui/recents/slim/SlimSidebar;

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmCtx(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$owner:I

    iget v6, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$scale:F

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarNoLabels(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v10, 0x1

    if-ne v0, v10, :cond_36

    move v7, v10

    goto :goto_37

    :cond_36
    move v7, v1

    .line 805
    :goto_37
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarText(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->autoColor(I)Z

    move-result v0

    if-eqz v0, :cond_48

    const v0, -0x111112

    :goto_46
    move v8, v0

    goto :goto_4f

    :cond_48
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarText(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    goto :goto_46

    .line 806
    :goto_4f
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarBg(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimLogic;->autoColor(I)Z

    move-result v0

    if-eqz v0, :cond_64

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmTheme(Lcom/android/systemui/recents/slim/SlimPanel;)Lcom/android/systemui/recents/slim/SlimTheme;

    move-result-object v0

    iget v0, v0, Lcom/android/systemui/recents/slim/SlimTheme;->scrim:I

    goto :goto_6a

    :cond_64
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmSidebarBg(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    :goto_6a
    move v9, v0

    invoke-direct/range {v2 .. v9}, Lcom/android/systemui/recents/slim/SlimSidebar;-><init>(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimSidebar$Host;IFZII)V

    .line 807
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmCtx(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$scale:F

    invoke-static {v0, v3}, Lcom/android/systemui/recents/slim/SlimSidebar;->widthPx(FF)I

    move-result v0

    .line 808
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v3, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmSidebar(Lcom/android/systemui/recents/slim/SlimPanel;Lcom/android/systemui/recents/slim/SlimSidebar;)V

    .line 809
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v3, v10}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmSidebarAttached(Lcom/android/systemui/recents/slim/SlimPanel;Z)V

    .line 810
    new-instance v3, Lcom/android/systemui/recents/slim/SlimPanel$10$1;

    invoke-direct {v3, p0}, Lcom/android/systemui/recents/slim/SlimPanel$10$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$10;)V

    invoke-virtual {v2, v3}, Lcom/android/systemui/recents/slim/SlimSidebar;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 818
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmWm(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/view/WindowManager;

    move-result-object v3

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v5}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLeft(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v5

    if-nez v5, :cond_a7

    move v1, v10

    :cond_a7
    const-string v5, "RecentAppSidebar"

    invoke-static {v4, v0, v1, v5, v10}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mparams(Lcom/android/systemui/recents/slim/SlimPanel;IZLjava/lang/String;Z)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    invoke-interface {v3, v2, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 819
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmLoader(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    move-object v7, v2

    new-instance v2, Lcom/android/systemui/recents/slim/SlimPanel$10$2;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$userContext:Landroid/content/Context;

    iget-object v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$content:Ljava/lang/String;

    iget v6, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$generation:I

    iget v8, p0, Lcom/android/systemui/recents/slim/SlimPanel$10;->val$owner:I
    :try_end_c1
    .catchall {:try_start_0 .. :try_end_c1} :catchall_cc

    move-object v3, p0

    :try_start_c2
    invoke-direct/range {v2 .. v8}, Lcom/android/systemui/recents/slim/SlimPanel$10$2;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$10;Landroid/content/Context;Ljava/lang/String;ILcom/android/systemui/recents/slim/SlimSidebar;I)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_c8
    .catchall {:try_start_c2 .. :try_end_c8} :catchall_c9

    .line 847
    goto :goto_d3

    .line 845
    :catchall_c9
    move-exception v0

    goto :goto_ce

    .line 803
    :cond_cb
    :goto_cb
    return-void

    .line 845
    :catchall_cc
    move-exception v0

    move-object v3, p0

    .line 846
    :goto_ce
    iget-object v1, v3, Lcom/android/systemui/recents/slim/SlimPanel$10;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 848
    :goto_d3
    return-void
.end method
