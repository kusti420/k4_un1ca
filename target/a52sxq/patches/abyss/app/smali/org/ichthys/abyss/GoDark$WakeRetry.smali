.class final Lorg/ichthys/abyss/GoDark$WakeRetry;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/GoDark;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WakeRetry"
.end annotation


# static fields
.field private static final LIMIT_MS:J = 0x1388L


# instance fields
.field private boot:I

.field private final context:Landroid/content/Context;

.field private secureId:J

.field private secureValue:I

.field private final session:J

.field private final start:J

.field private store:Landroid/content/SharedPreferences;

.field private systemId:J

.field private systemValue:I

.field private writes:I


# direct methods
.method constructor <init>(Landroid/content/Context;J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->start:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    iput-wide v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    const/4 v0, -0x1

    iput v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    iput-object p1, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    iput-wide p2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->session:J

    return-void
.end method

.method private attempt(Z)V
    .registers 10

    iget-wide v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    iget v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureValue:I

    const/4 v1, 0x0

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v5}, Lorg/ichthys/abyss/GoDark$WakeRetry;->retry(ZJIZ)Z

    move-result p0

    const-wide/16 v6, -0x1

    if-nez p0, :cond_11

    iput-wide v6, v0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    :cond_11
    iget-wide v2, v0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    iget v4, v0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemValue:I

    const/4 v1, 0x1

    invoke-direct/range {v0 .. v5}, Lorg/ichthys/abyss/GoDark$WakeRetry;->retry(ZJIZ)Z

    move-result p0

    if-nez p0, :cond_1e

    iput-wide v6, v0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    :cond_1e
    return-void
.end method

.method private currentBoot()I
    .registers 3

    iget-object p0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "boot_count"

    const/4 v1, -0x1

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private lockedWindow()Z
    .registers 5

    iget-object v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->start:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long p0, v0, v2

    if-gez p0, :cond_1f

    const/4 p0, 0x1

    return p0

    :cond_1f
    const/4 p0, 0x0

    return p0
.end method

.method private retry(ZJIZ)Z
    .registers 18

    move/from16 v0, p4

    const-string v1, "AbyssEntry"

    const-string v2, "wake retry restored "

    const-string v3, "wake retry rejected or not applied for "

    const-string v4, "wake retry canceled after change to "

    const-wide/16 v5, 0x0

    cmp-long v5, p2, v5

    const/4 v6, 0x0

    if-ltz v5, :cond_a4

    if-gtz v0, :cond_15

    goto/16 :goto_a4

    :cond_15
    if-eqz p1, :cond_1a

    const-string v5, "double_tab_to_wake_up"

    goto :goto_1c

    :cond_1a
    const-string v5, "double_tap_to_wake"

    :goto_1c
    const/4 v7, 0x1

    :try_start_1d
    iget-wide v8, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->session:J

    invoke-static {}, Lorg/ichthys/abyss/GoDark;->-$$Nest$sfgetsSession()J

    move-result-wide v10

    cmp-long v8, v8, v10

    if-eqz v8, :cond_28

    return v6

    :cond_28
    iget-object v8, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-static {v8}, Lorg/ichthys/abyss/Enter;->ownerState(Landroid/content/Context;)I

    move-result v8

    if-gtz v8, :cond_34

    if-gez v8, :cond_33

    return v7

    :cond_33
    return v6

    :cond_34
    if-nez p5, :cond_3d

    invoke-direct {p0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->lockedWindow()Z

    move-result v8

    if-nez v8, :cond_3d

    return v7

    :cond_3d
    invoke-direct/range {p0 .. p1}, Lorg/ichthys/abyss/GoDark$WakeRetry;->revision(Z)J

    move-result-wide v8

    cmp-long v8, v8, p2

    if-eqz v8, :cond_4d

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_4d
    iget-object v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-static {v4}, Lorg/ichthys/abyss/Enter;->ownerState(Landroid/content/Context;)I

    move-result v4

    if-gtz v4, :cond_59

    if-gez v4, :cond_58

    return v7

    :cond_58
    return v6

    :cond_59
    if-nez p5, :cond_62

    invoke-direct {p0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->lockedWindow()Z

    move-result v4

    if-nez v4, :cond_62

    return v7

    :cond_62
    iget v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->writes:I

    add-int/2addr v4, v7

    iput v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->writes:I

    if-eqz p1, :cond_74

    iget-object v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v5, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v4

    goto :goto_7e

    :cond_74
    iget-object v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-static {v4, v5, v0}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v4

    :goto_7e
    if-eqz v4, :cond_90

    iget-object p0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-static {p0, v5, p1}, Lorg/ichthys/abyss/GoDark;->-$$Nest$smreadWake(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result p0

    if-ne p0, v0, :cond_90

    invoke-virtual {v2, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v6

    :cond_90
    invoke-virtual {v3, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_97
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_97} :catch_98

    goto :goto_a3

    :catch_98
    move-exception v0

    move-object p0, v0

    const-string p1, "wake retry failed for "

    invoke-virtual {p1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_a3
    return v7

    :cond_a4
    :goto_a4
    return v6
.end method

.method private revision(Z)J
    .registers 9

    iget-object v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    if-eqz p1, :cond_f

    const-string p1, "double_tab_to_wake_up"

    invoke-static {p1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    goto :goto_15

    :cond_f
    const-string p1, "double_tap_to_wake"

    invoke-static {p1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    :goto_15
    move-object v2, p1

    const-string p1, "_id"

    const-string v0, "package"

    const-string v3, "value"

    filled-new-array {v3, p1, v0}, [Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_67

    :try_start_29
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_5c

    const-string v0, "0"

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    iget-object p0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x2

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5c

    const/4 p0, 0x1

    invoke-interface {p1, p0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_56
    .catchall {:try_start_29 .. :try_end_56} :catchall_64

    if-eqz p1, :cond_5b

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_5b
    return-wide v0

    :cond_5c
    if-eqz p1, :cond_61

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_61
    const-wide/16 p0, -0x1

    return-wide p0

    :catchall_64
    move-exception v0

    move-object p0, v0

    goto :goto_6f

    :cond_67
    :try_start_67
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "wake provider unavailable"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_6f
    .catchall {:try_start_67 .. :try_end_6f} :catchall_64

    :goto_6f
    if-eqz p1, :cond_7a

    :try_start_71
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_75

    goto :goto_7a

    :catchall_75
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7a
    :goto_7a
    throw p0
.end method


# virtual methods
.method carry(Landroid/content/SharedPreferences;Z)I
    .registers 10

    const-string v0, "AbyssEntry"

    const/4 v1, 0x0

    :try_start_3
    const-string v2, "pending_boot"

    const/4 v3, -0x1

    invoke-interface {p1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz p2, :cond_f

    const-string v3, "system_revision"

    goto :goto_11

    :cond_f
    const-string v3, "secure_revision"

    :goto_11
    const-wide/16 v4, -0x1

    invoke-interface {p1, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    if-eqz p2, :cond_1c

    const-string v5, "dt2w_sem"

    goto :goto_1e

    :cond_1c
    const-string v5, "dt2w"

    :goto_1e
    invoke-interface {p1, v5, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ltz v2, :cond_41

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-ltz v5, :cond_41

    if-lez p1, :cond_41

    invoke-direct {p0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->currentBoot()I

    move-result v5

    if-ne v2, v5, :cond_41

    invoke-direct {p0, p2}, Lorg/ichthys/abyss/GoDark$WakeRetry;->revision(Z)J

    move-result-wide v5

    cmp-long p0, v5, v3

    if-eqz p0, :cond_3b

    goto :goto_41

    :cond_3b
    const-string p0, "carrying pending wake restore into the new entry"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_40
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_40} :catch_42

    return p1

    :cond_41
    :goto_41
    return v1

    :catch_42
    move-exception p0

    const-string p1, "pending wake restore unreadable"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v1
.end method

.method checkpoint(Landroid/content/SharedPreferences;)V
    .registers 11

    const-string v0, "AbyssEntry"

    iget-wide v1, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->session:J

    invoke-static {}, Lorg/ichthys/abyss/GoDark;->-$$Nest$sfgetsSession()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-eqz v1, :cond_d

    goto :goto_7f

    :cond_d
    iput-object p1, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->store:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    :goto_10
    invoke-virtual {p0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->hasWork()Z

    move-result v2

    if-eqz v2, :cond_8f

    const/4 v2, 0x2

    if-ge v1, v2, :cond_8f

    :try_start_19
    iget v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    if-gez v2, :cond_23

    invoke-direct {p0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->currentBoot()I

    move-result v2

    iput v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    :cond_23
    iget v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    if-ltz v2, :cond_80

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "pending_boot"

    iget v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-wide v3, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-ltz v3, :cond_4e

    const-string v3, "dt2w"

    iget v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureValue:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "secure_revision"

    iget-wide v7, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    invoke-interface {v3, v4, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    :cond_4e
    iget-wide v3, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    cmp-long v3, v3, v5

    if-ltz v3, :cond_63

    const-string v3, "dt2w_sem"

    iget v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemValue:I

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "system_revision"

    iget-wide v5, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    invoke-interface {v3, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    :cond_63
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    if-eqz v2, :cond_80

    iget v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "pending wake restore saved for boot "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7f
    return-void

    :cond_80
    const-string v2, "cannot persist verified wake restore"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_85
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_85} :catch_86

    goto :goto_8c

    :catch_86
    move-exception v2

    const-string v3, "wake restore checkpoint failed"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_8c
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_8f
    invoke-static {p1}, Lorg/ichthys/abyss/GoDark;->-$$Nest$smdiscard(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method hasWork()Z
    .registers 5

    iget-wide v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_11

    iget-wide v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    cmp-long p0, v0, v2

    if-ltz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method

.method remember(Landroid/content/SharedPreferences;Z)V
    .registers 7

    :try_start_0
    iget-wide v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->session:J

    invoke-static {}, Lorg/ichthys/abyss/GoDark;->-$$Nest$sfgetsSession()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-nez v0, :cond_47

    iget-object v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-static {v0}, Lorg/ichthys/abyss/Enter;->owner(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-direct {p0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->lockedWindow()Z

    move-result v0

    if-nez v0, :cond_19

    goto :goto_47

    :cond_19
    const/4 v0, 0x0

    if-eqz p2, :cond_2e

    const-string p2, "dt2w_sem"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemValue:I

    if-lez p1, :cond_47

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/GoDark$WakeRetry;->revision(Z)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    return-void

    :cond_2e
    const-string p2, "dt2w"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureValue:I

    if-lez p1, :cond_47

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->revision(Z)J

    move-result-wide p1

    iput-wide p1, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J
    :try_end_3e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3e} :catch_3f

    return-void

    :catch_3f
    move-exception p0

    const-string p1, "AbyssEntry"

    const-string p2, "cannot verify failed wake setting"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_47
    :goto_47
    return-void
.end method

.method resume(Landroid/content/SharedPreferences;)V
    .registers 8

    const-string v0, "pending_boot"

    const/4 v1, -0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    if-gez v0, :cond_c

    return-void

    :cond_c
    invoke-direct {p0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->currentBoot()I

    move-result v0

    const-string v1, "AbyssEntry"

    if-gez v0, :cond_1a

    const-string p0, "boot count unavailable for wake restore"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1a
    iget-object v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->context:Landroid/content/Context;

    invoke-static {v2}, Lorg/ichthys/abyss/Enter;->ownerState(Landroid/content/Context;)I

    move-result v2

    iget v3, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    if-ne v0, v3, :cond_6d

    if-nez v2, :cond_27

    goto :goto_6d

    :cond_27
    if-gez v2, :cond_2f

    const-string p0, "foreground user unavailable for wake restore"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2f
    const-string v0, "dt2w"

    const/4 v2, 0x0

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureValue:I

    const-string v0, "dt2w_sem"

    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemValue:I

    const-string v0, "secure_revision"

    const-wide/16 v2, -0x1

    invoke-interface {p1, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    const-string v0, "system_revision"

    invoke-interface {p1, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    iget v0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->boot:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "checking pending wake restore for boot "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->attempt(Z)V

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/GoDark$WakeRetry;->checkpoint(Landroid/content/SharedPreferences;)V

    return-void

    :cond_6d
    :goto_6d
    invoke-static {p1}, Lorg/ichthys/abyss/GoDark;->-$$Nest$smdiscard(Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public run()V
    .registers 11

    const-string v0, "AbyssEntry"

    const-string v1, "locked wake retry started"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x3e8

    :goto_9
    const/16 v1, 0x7d0

    if-gt v0, v1, :cond_73

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->start:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1388

    sub-long v1, v3, v1

    const-wide/16 v5, 0x0

    cmp-long v7, v1, v5

    if-gtz v7, :cond_1f

    goto :goto_73

    :cond_1f
    int-to-long v7, v0

    cmp-long v9, v1, v7

    if-lez v9, :cond_25

    goto :goto_29

    :cond_25
    const-wide/16 v7, 0x2

    div-long v7, v1, v7

    :goto_29
    cmp-long v1, v7, v5

    if-lez v1, :cond_30

    invoke-static {v7, v8}, Landroid/os/SystemClock;->sleep(J)V

    :cond_30
    const-class v1, Lorg/ichthys/abyss/GoDark;

    monitor-enter v1

    :try_start_33
    iget-wide v5, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->session:J

    invoke-static {}, Lorg/ichthys/abyss/GoDark;->-$$Nest$sfgetsSession()J

    move-result-wide v7

    cmp-long v2, v5, v7

    if-eqz v2, :cond_3f

    :goto_3d
    monitor-exit v1

    return-void

    :cond_3f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->start:J

    sub-long/2addr v5, v7

    cmp-long v2, v5, v3

    if-ltz v2, :cond_4c

    monitor-exit v1

    goto :goto_73

    :cond_4c
    iget-wide v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    iget-wide v4, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    const/4 v6, 0x0

    invoke-direct {p0, v6}, Lorg/ichthys/abyss/GoDark$WakeRetry;->attempt(Z)V

    iget-wide v6, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->secureId:J

    cmp-long v2, v2, v6

    if-nez v2, :cond_60

    iget-wide v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->systemId:J

    cmp-long v2, v4, v2

    if-eqz v2, :cond_65

    :cond_60
    iget-object v2, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->store:Landroid/content/SharedPreferences;

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/GoDark$WakeRetry;->checkpoint(Landroid/content/SharedPreferences;)V

    :cond_65
    invoke-virtual {p0}, Lorg/ichthys/abyss/GoDark$WakeRetry;->hasWork()Z

    move-result v2

    if-nez v2, :cond_6c

    goto :goto_3d

    :cond_6c
    monitor-exit v1

    add-int/lit16 v0, v0, 0x3e8

    goto :goto_9

    :catchall_70
    move-exception p0

    monitor-exit v1
    :try_end_72
    .catchall {:try_start_33 .. :try_end_72} :catchall_70

    throw p0

    :cond_73
    :goto_73
    const-string v0, "AbyssEntry"

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->start:J

    sub-long/2addr v1, v3

    iget p0, p0, Lorg/ichthys/abyss/GoDark$WakeRetry;->writes:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "locked wake retry incomplete after "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms, writes="

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
