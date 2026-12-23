.class public Lcom/android/systemupdater/BootReceiver;
.super Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static synthetic lambda$onReceive$0(Landroid/content/Intent;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 4

    :try_start_0
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-static {p1}, Lcom/android/systemupdater/Ota;->cleanup(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-static {p1}, Lcom/android/systemupdater/DownloadService;->announce(Landroid/content/Context;)V

    :cond_15
    invoke-static {p1}, Lcom/android/systemupdater/CheckJobService;->schedule(Landroid/content/Context;)V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_1c

    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    return-void

    :catchall_1c
    move-exception p0

    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    const-string v0, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p1}, Lcom/android/systemupdater/DownloadService;->refreshChannel(Landroid/content/Context;)V

    return-void

    :cond_10
    invoke-virtual {p0}, Lcom/android/systemupdater/BootReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object p0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/systemupdater/BootReceiver$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, p1, p0}, Lcom/android/systemupdater/BootReceiver$$ExternalSyntheticLambda0;-><init>(Landroid/content/Intent;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    const-string p0, "ota-boot"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
