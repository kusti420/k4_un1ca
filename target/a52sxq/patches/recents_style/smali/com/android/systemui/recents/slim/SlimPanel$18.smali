.class Lcom/android/systemui/recents/slim/SlimPanel$18;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->loadThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$card:Lcom/android/systemui/recents/slim/SlimCardView;

.field final synthetic val$generation:I

.field final synthetic val$id:I

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$request:Lcom/android/systemui/recents/slim/SlimThumbs$Entry;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;IILjava/lang/String;Lcom/android/systemui/recents/slim/SlimThumbs$Entry;Lcom/android/systemui/recents/slim/SlimCardView;)V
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

    .line 1462
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$generation:I

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$id:I

    iput-object p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$pkg:Ljava/lang/String;

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$request:Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    iput-object p6, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    .line 1465
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$generation:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmGeneration(Lcom/android/systemui/recents/slim/SlimPanel;)I

    move-result v1

    if-eq v0, v1, :cond_b

    return-void

    .line 1466
    :cond_b
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$id:I

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$pkg:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$request:Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimThumbs;->load(ILjava/lang/String;Lcom/android/systemui/recents/slim/SlimThumbs$Entry;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 1468
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v0

    new-instance v3, Lcom/android/systemui/recents/slim/SlimPanel$18$1;

    iget v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$generation:I

    iget v6, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$id:I

    iget-object v8, p0, Lcom/android/systemui/recents/slim/SlimPanel$18;->val$card:Lcom/android/systemui/recents/slim/SlimCardView;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/android/systemui/recents/slim/SlimPanel$18$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$18;IILandroid/graphics/Bitmap;Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1483
    return-void
.end method
