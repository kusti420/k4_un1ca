.class Lcom/android/systemui/recents/slim/SlimPanel$2;
.super Landroid/app/TaskStackListener;
.source "SlimPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/recents/slim/SlimPanel;->watchProfileLocks()V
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

    .line 137
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$2;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-direct {p0}, Landroid/app/TaskStackListener;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onTaskProfileLocked$0$com-android-systemui-recents-slim-SlimPanel$2(I)V
    .registers 3

    .line 140
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$2;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$mprofileLocked(Lcom/android/systemui/recents/slim/SlimPanel;I)V

    return-void
.end method

.method public onTaskProfileLocked(Landroid/app/ActivityManager$RunningTaskInfo;I)V
    .registers 4

    .line 140
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$2;->this$0:Lcom/android/systemui/recents/slim/SlimPanel;

    invoke-static {p1}, Lcom/android/systemui/recents/slim/SlimPanel;->-$$Nest$fgetmMain(Lcom/android/systemui/recents/slim/SlimPanel;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/android/systemui/recents/slim/SlimPanel$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/android/systemui/recents/slim/SlimPanel$2$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/recents/slim/SlimPanel$2;I)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 141
    return-void
.end method
