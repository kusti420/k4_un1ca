.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;
.super Landroid/content/BroadcastReceiver;
.source "ShoalNotesPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->watch(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 322
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onReceive$0$com-android-systemui-samsung-quicksetting-shoal-ShoalNotesPage$1()V
    .registers 3

    .line 326
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetlockReceiver(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    if-ne v0, p0, :cond_27

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetwatchingPrefs(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_27

    .line 327
    :cond_11
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mreadLocked(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    .line 328
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$fgetdrafts(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mpersist(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$Drafts;)V

    .line 329
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;->-$$Nest$mrender(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage;)V

    .line 330
    return-void

    .line 326
    :cond_27
    :goto_27
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 325
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotesPage$1;)V

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;->guarded(Ljava/lang/Runnable;)V

    .line 331
    return-void
.end method
