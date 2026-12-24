.class final Lcom/android/systemui/k4/K4Freeze;
.super Ljava/lang/Object;
.source "K4Freeze.java"


# static fields
.field private static final ACTION:Ljava/lang/String; = "com.android.systemui.k4.FREEZE"

.field private static final BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final CHANNEL:Ljava/lang/String; = "k4_diagnostics"

.field private static final ID:I = 0x4b34

.field static closeMillis:J

.field private static context:Landroid/content/Context;

.field private static registered:Z


# direct methods
.method static bridge synthetic -$$Nest$smsave()V
    .registers 0

    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->save()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 22
    const-wide/16 v0, 0x1388

    sput-wide v0, Lcom/android/systemui/k4/K4Freeze;->closeMillis:J

    .line 23
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/android/systemui/k4/K4Freeze;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static actionText()Ljava/lang/String;
    .registers 8

    .line 124
    const-string v6, "Donmay\u0131 kaydet"

    const-string v7, "Enregistrer le blocage"

    const-string v0, "Save freeze snapshot"

    const-string v1, "\u062d\u0641\u0638 \u0644\u0642\u0637\u0629 \u0627\u0644\u062a\u062c\u0645\u0651\u062f"

    const-string v2, "Einfrieren festhalten"

    const-string v3, "Guardar el bloqueo"

    const-string v4, "\u30d5\u30ea\u30fc\u30ba\u3092\u8a18\u9332"

    const-string v5, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0437\u0430\u0432\u0438\u0441\u0430\u043d\u0438\u0435"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/k4/K4Freeze;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static channelText()Ljava/lang/String;
    .registers 8

    .line 119
    const-string v6, "Geli\u015fmi\u015f tan\u0131lama"

    const-string v7, "Diagnostic avanc\u00e9"

    const-string v0, "Advanced diagnostics"

    const-string v1, "\u0627\u0644\u062a\u0634\u062e\u064a\u0635 \u0627\u0644\u0645\u062a\u0642\u062f\u0645"

    const-string v2, "Erweiterte Diagnose"

    const-string v3, "Diagn\u00f3stico avanzado"

    const-string v4, "\u8a73\u7d30\u8a3a\u65ad"

    const-string v5, "\u0420\u0430\u0441\u0448\u0438\u0440\u0435\u043d\u043d\u0430\u044f \u0434\u0438\u0430\u0433\u043d\u043e\u0441\u0442\u0438\u043a\u0430"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/k4/K4Freeze;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static failedText()Ljava/lang/String;
    .registers 8

    .line 162
    const-string v6, "Kaydedilemedi."

    const-string v7, "Impossible d\u2019enregistrer."

    const-string v0, "The snapshot could not be saved."

    const-string v1, "\u062a\u0639\u0630\u0651\u0631 \u062d\u0641\u0638 \u0627\u0644\u0644\u0642\u0637\u0629."

    const-string v2, "Konnte nicht gespeichert werden."

    const-string v3, "No se pudo guardar."

    const-string v4, "\u8a18\u9332\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f\u3002"

    const-string v5, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/k4/K4Freeze;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static idleText()Ljava/lang/String;
    .registers 8

    .line 129
    const-string v6, "Ekran dondu mu? Yeniden ba\u015flatmadan \u00f6nce kaydedin."

    const-string v7, "\u00c9cran fig\u00e9 ? Enregistrez l\u2019\u00e9tat avant de red\u00e9marrer."

    const-string v0, "Screen frozen? Save a snapshot before you restart."

    const-string v1, "\u0647\u0644 \u062a\u062c\u0645\u0651\u062f\u062a \u0627\u0644\u0634\u0627\u0634\u0629\u061f \u0627\u062d\u0641\u0638 \u0644\u0642\u0637\u0629 \u0642\u0628\u0644 \u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0634\u063a\u064a\u0644."

    const-string v2, "Bildschirm eingefroren? Vor dem Neustart festhalten."

    const-string v3, "\u00bfPantalla bloqueada? Guarda el estado antes de reiniciar."

    const-string v4, "\u753b\u9762\u304c\u56fa\u307e\u308a\u307e\u3057\u305f\u304b\uff1f\u518d\u8d77\u52d5\u306e\u524d\u306b\u8a18\u9332\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v5, "\u042d\u043a\u0440\u0430\u043d \u0437\u0430\u0432\u0438\u0441? \u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435 \u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u043f\u0435\u0440\u0435\u0434 \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u043a\u043e\u0439."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/k4/K4Freeze;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$save$0()V
    .registers 4

    .line 81
    nop

    .line 83
    const/4 v0, 0x0

    :try_start_2
    sget-wide v1, Lcom/android/systemui/k4/K4Freeze;->closeMillis:J

    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 85
    sget-object v1, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "com.android.settings.k4radio"

    .line 86
    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->acquireUnstableContentProviderClient(Ljava/lang/String;)Landroid/content/ContentProviderClient;

    move-result-object v1
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_13} :catch_38
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_13} :catch_38

    .line 87
    const-string v2, "freeze"

    if-nez v1, :cond_19

    move-object v3, v0

    goto :goto_1d

    :cond_19
    :try_start_19
    invoke-virtual {v1, v2, v0, v0}, Landroid/content/ContentProviderClient;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v3

    .line 88
    :goto_1d
    if-eqz v3, :cond_24

    invoke-virtual {v3, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_23
    .catchall {:try_start_19 .. :try_end_23} :catchall_2c

    goto :goto_25

    :cond_24
    move-object v2, v0

    .line 89
    :goto_25
    if-eqz v1, :cond_2a

    :try_start_27
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->close()V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2a} :catch_38
    .catch Ljava/lang/LinkageError; {:try_start_27 .. :try_end_2a} :catch_38

    .line 92
    :cond_2a
    move-object v0, v2

    goto :goto_3a

    .line 85
    :catchall_2c
    move-exception v2

    if-eqz v1, :cond_37

    :try_start_2f
    invoke-virtual {v1}, Landroid/content/ContentProviderClient;->close()V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_33

    goto :goto_37

    :catchall_33
    move-exception v1

    :try_start_34
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_37
    :goto_37
    throw v2
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_38} :catch_38
    .catch Ljava/lang/LinkageError; {:try_start_34 .. :try_end_38} :catch_38

    .line 90
    :catch_38
    move-exception v1

    .line 91
    nop

    .line 93
    :goto_3a
    if-eqz v0, :cond_44

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_44

    const/4 v1, 0x1

    goto :goto_45

    :cond_44
    const/4 v1, 0x0

    .line 94
    :goto_45
    if-eqz v1, :cond_48

    goto :goto_4a

    :cond_48
    const-string v0, ""

    :goto_4a
    if-eqz v1, :cond_4f

    const-string v2, "saved"

    goto :goto_51

    :cond_4f
    const-string v2, "failed"

    :goto_51
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "freeze="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/android/systemui/k4/K4Freeze$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/systemui/k4/K4Freeze$$ExternalSyntheticLambda0;-><init>(Z)V

    invoke-static {v0, v2}, Lcom/android/systemui/k4/K4Events;->freeze(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 98
    return-void
.end method

.method static synthetic lambda$save$1(ZLjava/lang/Boolean;)V
    .registers 4

    .line 95
    sget-object v0, Lcom/android/systemui/k4/K4Freeze;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 96
    if-eqz p0, :cond_13

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_13

    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->savedText()Ljava/lang/String;

    move-result-object p0

    goto :goto_17

    :cond_13
    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->failedText()Ljava/lang/String;

    move-result-object p0

    :goto_17
    invoke-static {p0}, Lcom/android/systemui/k4/K4Freeze;->status(Ljava/lang/String;)V

    .line 97
    return-void
.end method

.method private static post(Ljava/lang/String;)V
    .registers 8

    .line 50
    sget-object v0, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 51
    new-instance v1, Landroid/app/NotificationChannel;

    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->channelText()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    const-string v4, "k4_diagnostics"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 53
    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 54
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 55
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 56
    sget-object v1, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    new-instance v3, Landroid/content/Intent;

    const-string v5, "com.android.systemui.k4.FREEZE"

    invoke-direct {v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v5, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    .line 57
    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 56
    const/16 v5, 0x4b34

    const/high16 v6, 0xc000000

    invoke-static {v1, v5, v3, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 59
    new-instance v3, Landroid/app/Notification$Builder;

    sget-object v6, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    invoke-direct {v3, v6, v4}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 60
    const v4, 0x108004e

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 61
    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->channelText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 62
    invoke-virtual {v3, p0}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    new-instance v4, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v4}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 63
    invoke-virtual {v4, p0}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 64
    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 65
    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v3, Landroid/app/Notification$Action$Builder;

    .line 66
    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->actionText()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4, v1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v3}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    .line 59
    invoke-virtual {v0, v5, p0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 68
    return-void
.end method

.method private static save()V
    .registers 4

    .line 77
    invoke-static {}, Lcom/android/systemui/k4/K4Events;->recording()Z

    move-result v0

    if-eqz v0, :cond_31

    sget-object v0, Lcom/android/systemui/k4/K4Freeze;->BUSY:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_31

    .line 78
    :cond_11
    const-string v0, "freeze=requested\n"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Events;->freeze(Ljava/lang/String;Ljava/util/function/Consumer;)V

    .line 79
    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->waitText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/k4/K4Freeze;->status(Ljava/lang/String;)V

    .line 80
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/android/systemui/k4/K4Freeze$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/systemui/k4/K4Freeze$$ExternalSyntheticLambda1;-><init>()V

    const-string v3, "k4-freeze"

    invoke-direct {v0, v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 99
    invoke-virtual {v0, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 100
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 101
    return-void

    .line 77
    :cond_31
    :goto_31
    return-void
.end method

.method private static savedText()Ljava/lang/String;
    .registers 8

    .line 151
    const-string v6, "Kaydedildi. Telefonu yeniden ba\u015flatabilirsiniz."

    const-string v7, "Enregistr\u00e9. Vous pouvez red\u00e9marrer le t\u00e9l\u00e9phone."

    const-string v0, "Snapshot saved. You can restart the phone."

    const-string v1, "\u062a\u0645 \u062d\u0641\u0638 \u0627\u0644\u0644\u0642\u0637\u0629. \u064a\u0645\u0643\u0646\u0643 \u0625\u0639\u0627\u062f\u0629 \u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0647\u0627\u062a\u0641."

    const-string v2, "Gespeichert. Sie k\u00f6nnen das Telefon neu starten."

    const-string v3, "Guardado. Ya puedes reiniciar el tel\u00e9fono."

    const-string v4, "\u8a18\u9332\u3057\u307e\u3057\u305f\u3002\u7aef\u672b\u3092\u518d\u8d77\u52d5\u3067\u304d\u307e\u3059\u3002"

    const-string v5, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e. \u0422\u0435\u043b\u0435\u0444\u043e\u043d \u043c\u043e\u0436\u043d\u043e \u043f\u0435\u0440\u0435\u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/k4/K4Freeze;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static declared-synchronized show(Landroid/content/Context;Z)V
    .registers 5

    const-class v0, Lcom/android/systemui/k4/K4Freeze;

    monitor-enter v0

    .line 31
    :try_start_3
    sput-object p0, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    .line 32
    sget-object p0, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 33
    if-nez p1, :cond_18

    .line 34
    const/16 p1, 0x4b34

    invoke-virtual {p0, p1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_16} :catch_3c
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_16} :catch_3c
    .catchall {:try_start_3 .. :try_end_16} :catchall_39

    .line 35
    monitor-exit v0

    return-void

    .line 37
    :cond_18
    :try_start_18
    sget-boolean p0, Lcom/android/systemui/k4/K4Freeze;->registered:Z

    if-nez p0, :cond_31

    .line 38
    sget-object p0, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    new-instance p1, Lcom/android/systemui/k4/K4Freeze$1;

    invoke-direct {p1}, Lcom/android/systemui/k4/K4Freeze$1;-><init>()V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.android.systemui.k4.FREEZE"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-virtual {p0, p1, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 41
    const/4 p0, 0x1

    sput-boolean p0, Lcom/android/systemui/k4/K4Freeze;->registered:Z

    .line 43
    :cond_31
    invoke-static {}, Lcom/android/systemui/k4/K4Freeze;->idleText()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/systemui/k4/K4Freeze;->post(Ljava/lang/String;)V
    :try_end_38
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_38} :catch_3c
    .catch Ljava/lang/LinkageError; {:try_start_18 .. :try_end_38} :catch_3c
    .catchall {:try_start_18 .. :try_end_38} :catchall_39

    .line 46
    goto :goto_3d

    .line 30
    :catchall_39
    move-exception p0

    :try_start_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_39

    throw p0

    .line 44
    :catch_3c
    move-exception p0

    .line 47
    :goto_3d
    monitor-exit v0

    return-void
.end method

.method private static declared-synchronized status(Ljava/lang/String;)V
    .registers 3

    const-class v0, Lcom/android/systemui/k4/K4Freeze;

    monitor-enter v0

    .line 72
    :try_start_3
    invoke-static {}, Lcom/android/systemui/k4/K4Events;->recording()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-static {p0}, Lcom/android/systemui/k4/K4Freeze;->post(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_c} :catch_10
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_c} :catch_10
    .catchall {:try_start_3 .. :try_end_c} :catchall_d

    goto :goto_11

    .line 71
    :catchall_d
    move-exception p0

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p0

    .line 73
    :catch_10
    move-exception p0

    :cond_11
    :goto_11
    nop

    .line 74
    monitor-exit v0

    return-void
.end method

.method private static waitText()Ljava/lang/String;
    .registers 8

    .line 140
    const-string v6, "Bu paneli \u015fimdi kapat\u0131n. Birka\u00e7 saniye i\u00e7inde kaydedilecek."

    const-string v7, "Fermez ce volet maintenant. Enregistrement dans quelques secondes."

    const-string v0, "Close this panel now. Saving in a few seconds."

    const-string v1, "\u0623\u063a\u0644\u0642 \u0647\u0630\u0647 \u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0622\u0646. \u0633\u064a\u062a\u0645 \u0627\u0644\u062d\u0641\u0638 \u062e\u0644\u0627\u0644 \u062b\u0648\u0627\u0646\u064d."

    const-string v2, "Diese Leiste jetzt schlie\u00dfen. Speichern in wenigen Sekunden."

    const-string v3, "Cierra este panel ahora. Se guardar\u00e1 en unos segundos."

    const-string v4, "\u3053\u306e\u30d1\u30cd\u30eb\u3092\u9589\u3058\u3066\u304f\u3060\u3055\u3044\u3002\u6570\u79d2\u5f8c\u306b\u8a18\u9332\u3057\u307e\u3059\u3002"

    const-string v5, "\u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u044d\u0442\u0443 \u043f\u0430\u043d\u0435\u043b\u044c. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/k4/K4Freeze;->wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static wording(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 104
    sget-object v0, Lcom/android/systemui/k4/K4Freeze;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    .line 105
    if-nez v0, :cond_16

    return-object p0

    .line 106
    :cond_16
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_74

    :cond_21
    goto :goto_67

    :sswitch_22
    const-string v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v1, 0x5

    goto :goto_68

    :sswitch_2c
    const-string v1, "ru"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v1, 0x4

    goto :goto_68

    :sswitch_36
    const-string v1, "ja"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v1, 0x3

    goto :goto_68

    :sswitch_40
    const-string v1, "fr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v1, 0x6

    goto :goto_68

    :sswitch_4a
    const-string v1, "es"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v1, 0x2

    goto :goto_68

    :sswitch_54
    const-string v1, "de"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const/4 v1, 0x1

    goto :goto_68

    :sswitch_5e
    const-string v2, "ar"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    goto :goto_68

    :goto_67
    const/4 v1, -0x1

    :goto_68
    packed-switch v1, :pswitch_data_92

    .line 114
    return-object p0

    .line 113
    :pswitch_6c
    return-object p7

    .line 112
    :pswitch_6d
    return-object p6

    .line 111
    :pswitch_6e
    return-object p5

    .line 110
    :pswitch_6f
    return-object p4

    .line 109
    :pswitch_70
    return-object p3

    .line 108
    :pswitch_71
    return-object p2

    .line 107
    :pswitch_72
    return-object p1

    nop

    :sswitch_data_74
    .sparse-switch
        0xc31 -> :sswitch_5e
        0xc81 -> :sswitch_54
        0xcae -> :sswitch_4a
        0xccc -> :sswitch_40
        0xd37 -> :sswitch_36
        0xe43 -> :sswitch_2c
        0xe7e -> :sswitch_22
    .end sparse-switch

    :pswitch_data_92
    .packed-switch 0x0
        :pswitch_72
        :pswitch_71
        :pswitch_70
        :pswitch_6f
        :pswitch_6e
        :pswitch_6d
        :pswitch_6c
    .end packed-switch
.end method
