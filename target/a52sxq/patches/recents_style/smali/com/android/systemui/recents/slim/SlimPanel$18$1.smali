.class Lcom/android/systemui/recents/slim/SlimPanel$18$1;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel$18;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

.field final synthetic val$b:Landroid/graphics/Bitmap;

.field final synthetic val$card:Lcom/android/systemui/recents/slim/SlimCardView;

.field final synthetic val$generation:I

.field final synthetic val$id:I


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$18;IILandroid/graphics/Bitmap;Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1468
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$generation:I

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$id:I

    iput-object p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$b:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1472
    :try_start_0
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$generation:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v1

    if-ne v0, v1, :cond_5d

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmShowing(Lcom/android/systemui/recents/slim/SlimPanel;)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_5d

    .line 1474
    :cond_17
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$id:I

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimThumbs;->cached(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$b:Landroid/graphics/Bitmap;

    if-eq v0, v1, :cond_22

    return-void

    .line 1475
    :cond_22
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmPending(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    .line 1476
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmPending(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->val$b:Landroid/graphics/Bitmap;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1477
    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmList(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmList(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmBatch(Lcom/android/systemui/recents/slim/SlimPanel;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->postOnAnimation(Ljava/lang/Runnable;)V
    :try_end_5c
    .catchall {:try_start_0 .. :try_end_5c} :catchall_5e

    .line 1480
    :cond_5c
    goto :goto_66

    .line 1472
    :cond_5d
    :goto_5d
    return-void

    .line 1478
    :catchall_5e
    move-exception v0

    .line 1479
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18$1;->this$1:Lcom/android/systemui/recents/slim/SlimPanel$18;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-virtual {v1, v0}, Lcom/android/systemui/recents/slim/SlimPanel;->fail(Ljava/lang/Throwable;)V

    .line 1481
    :goto_66
    return-void
.end method
