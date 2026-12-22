.class Lcom/android/systemui/recents/slim/SlimPanel$13;
.super Ljava/lang/Object;
.source "SlimPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->updateMemory()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/recents/slim/SlimPanel;

.field final synthetic val$generation:I


# direct methods
.method constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel;I)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1068
    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$13;->val$generation:I

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$13;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 1072
    :try_start_0
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1073
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$13;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmApp(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/content/Context;

    move-result-object v1

    const-class v2, Landroid/app/ActivityManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    invoke-virtual {v1, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1074
    iget-wide v1, v0, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimLogic;->megabytes(J)I

    move-result v1

    iget-wide v2, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->megabytes(J)I

    move-result v0

    .line 1075
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimPanel$13;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v2}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcom/android/systemui/recents/slim/SlimPanel$13$1;

    iget v4, p0, Lcom/android/systemui/recents/slim/SlimPanel$13;->val$generation:I

    invoke-direct {v3, p0, v1, v0, v4}, Lcom/android/systemui/recents/slim/SlimPanel$13$1;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$13;III)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_32
    .catchall {:try_start_0 .. :try_end_32} :catchall_33

    .line 1089
    goto :goto_3b

    .line 1087
    :catchall_33
    move-exception v0

    .line 1088
    const-string v1, "SlimRecents"

    const-string v2, "getMemoryInfo"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1090
    :goto_3b
    return-void
.end method
