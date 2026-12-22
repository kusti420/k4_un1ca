.class Lcom/android/systemui/recents/slim/SlimPanel$7;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->previous()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$blacklist:Ljava/util/Set;

.field final synthetic val$owner:I

.field final synthetic val$resolver:Landroid/content/ContentResolver;


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;ILjava/util/Set;Landroid/content/ContentResolver;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 403
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$owner:I

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$blacklist:Ljava/util/Set;

    iput-object p4, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$resolver:Landroid/content/ContentResolver;

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Ljava/util/Set;Landroid/content/ContentResolver;I)Z
    .registers 3

    .line 412
    invoke-static {p1, p2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$smhiddenApps(Landroid/content/ContentResolver;I)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 408
    :try_start_0
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$owner:I

    invoke-static {}, Lcom/android/systemui/recents/slim/SlimTasks;->currentUser()I

    move-result v1

    if-eq v0, v1, :cond_9

    return-void

    .line 409
    :cond_9
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmApp(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$blacklist:Ljava/util/Set;

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$owner:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimTasks;->previous(Landroid/content/Context;Ljava/util/Set;I)Lcom/android/systemui/recents/slim/SlimTasks$Item;

    move-result-object v0

    .line 411
    if-eqz v0, :cond_2f

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmApp(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$owner:I

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$blacklist:Ljava/util/Set;

    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$resolver:Landroid/content/ContentResolver;

    iget v5, p0, Lcom/android/systemui/recents/slim/SlimPanel$7;->val$owner:I

    new-instance v6, Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;

    invoke-direct {v6, v3, v4, v5}, Lcom/android/systemui/recents/slim/SlimPanel$7$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;Landroid/content/ContentResolver;I)V

    invoke-static {v1, v0, v2, v6}, Lcom/android/systemui/recents/slim/SlimTasks;->start(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;ILjava/util/function/BooleanSupplier;)V
    :try_end_2f
    .catchall {:try_start_0 .. :try_end_2f} :catchall_30

    .line 415
    :cond_2f
    goto :goto_38

    .line 413
    :catchall_30
    move-exception v0

    .line 414
    const-string v1, "SlimRecents"

    const-string v2, "previous app"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 416
    :goto_38
    return-void
.end method
