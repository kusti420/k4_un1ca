.class final Lcom/samsung/android/server/util/SecManagerRepair$Status;
.super Landroid/content/IIntentSender$Stub;
.source "SecManagerRepair.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/server/util/SecManagerRepair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Status"
.end annotation


# instance fields
.field private final mOwner:Lcom/samsung/android/server/util/SecManagerRepair;

.field private final mRestoreKey:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/samsung/android/server/util/SecManagerRepair;Ljava/lang/String;)V
    .registers 3

    .line 363
    invoke-direct {p0}, Landroid/content/IIntentSender$Stub;-><init>()V

    .line 364
    iput-object p1, p0, Lcom/samsung/android/server/util/SecManagerRepair$Status;->mOwner:Lcom/samsung/android/server/util/SecManagerRepair;

    .line 365
    iput-object p2, p0, Lcom/samsung/android/server/util/SecManagerRepair$Status;->mRestoreKey:Ljava/lang/String;

    .line 366
    return-void
.end method


# virtual methods
.method public send(ILandroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 8

    .line 372
    const-string p1, "SecManagerRepair"

    :try_start_2
    const-string p3, "android.content.pm.extra.STATUS"

    const/4 p4, 0x1

    invoke-virtual {p2, p3, p4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    .line 373
    if-nez p3, :cond_11

    .line 374
    const-string p2, "manager installed again"

    invoke-static {p1, p2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_37

    .line 376
    :cond_11
    const-string p5, "android.content.pm.extra.STATUS_MESSAGE"

    .line 377
    invoke-virtual {p2, p5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "manager reinstall failed: status "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p5

    const-string p6, ", "

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 376
    invoke-static {p1, p2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    :goto_37
    iget-object p2, p0, Lcom/samsung/android/server/util/SecManagerRepair$Status;->mOwner:Lcom/samsung/android/server/util/SecManagerRepair;

    if-eqz p2, :cond_46

    iget-object p2, p0, Lcom/samsung/android/server/util/SecManagerRepair$Status;->mOwner:Lcom/samsung/android/server/util/SecManagerRepair;

    iget-object p5, p0, Lcom/samsung/android/server/util/SecManagerRepair$Status;->mRestoreKey:Ljava/lang/String;

    if-nez p3, :cond_42

    goto :goto_43

    :cond_42
    const/4 p4, 0x0

    :goto_43
    invoke-virtual {p2, p5, p4}, Lcom/samsung/android/server/util/SecManagerRepair;->restored(Ljava/lang/String;Z)V
    :try_end_46
    .catchall {:try_start_2 .. :try_end_46} :catchall_47

    .line 382
    :cond_46
    goto :goto_4d

    .line 380
    :catchall_47
    move-exception p2

    .line 381
    const-string p3, "result not read"

    invoke-static {p1, p3, p2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 383
    :goto_4d
    return-void
.end method
