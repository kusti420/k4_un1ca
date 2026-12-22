.class final Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "BuildMore"
.end annotation


# instance fields
.field private final mFor:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/systemui/recents/slim/SlimTasks$Item;",
            ">;)V"
        }
    .end annotation

    .line 1376
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1377
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->mFor:Ljava/util/List;

    .line 1378
    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1383
    :try_start_0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmList(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmItems(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->mFor:Ljava/util/List;

    if-eq v0, v1, :cond_1b

    goto :goto_80

    .line 1384
    :cond_1b
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1385
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmItems(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBuilt(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v2

    add-int/lit8 v2, v2, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 1386
    :goto_36
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBuilt(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v2

    if-ge v2, v1, :cond_59

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBuilt(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$maddCard(Lcom/android/systemui/recents/slim/SlimPanel;I)Lcom/android/systemui/recents/slim/SlimCardView;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBuilt(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fputmBuilt(Lcom/android/systemui/recents/slim/SlimPanel;I)V

    goto :goto_36

    .line 1387
    :cond_59
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v2

    invoke-static {v1, v0, v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mrequestThumbnails(Lcom/android/systemui/recents/slim/SlimPanel;Ljava/util/List;I)V

    .line 1388
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBuilt(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmItems(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_7f

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmList(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_7f
    .catchall {:try_start_0 .. :try_end_7f} :catchall_81

    .line 1391
    :cond_7f
    goto :goto_87

    .line 1383
    :cond_80
    :goto_80
    return-void

    .line 1389
    :catchall_81
    move-exception v0

    .line 1390
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$BuildMore;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 1392
    :goto_87
    return-void
.end method
