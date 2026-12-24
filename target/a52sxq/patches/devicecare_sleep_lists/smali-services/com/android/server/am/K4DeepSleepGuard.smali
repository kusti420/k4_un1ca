.class public final Lcom/android/server/am/K4DeepSleepGuard;
.super Ljava/lang/Object;
.source "K4DeepSleepGuard.java"


# static fields
.field private static final DEEP:I = 0x4

.field private static final LOADED:Ljava/lang/String; = "k4_mars_loaded"

.field private static final PENDING:Ljava/lang/String; = "k4_deepsleep_protected_pending"

.field private static final SERVER:Ljava/lang/String; = "k4_deepsleep_server_apps"

.field private static final TAG:Ljava/lang/String; = "K4DeepSleepGuard"

.field private static final UNRESTRICTED:Ljava/lang/String; = "k4_unrestricted_before_sleep:"

.field private static final USER_MANUAL:I = 0x2

.field private static final sTried:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    sput-object v0, Lcom/android/server/am/K4DeepSleepGuard;->sTried:Landroid/util/ArraySet;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowed(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 7

    .line 99
    const-string v0, "K4DeepSleepGuard"

    if-eqz p1, :cond_4e

    :try_start_4
    invoke-static {p0}, Lcom/android/server/am/MARsPolicyManager;->getChangedByUserFromReason(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_4e

    .line 100
    :cond_b
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 101
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 102
    move-object v3, v2

    check-cast v3, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;

    invoke-virtual {v3}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 103
    invoke-static {v3}, Lcom/android/server/am/K4DeepSleepGuard;->isProtected(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_42

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "not deep sleeping protected "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_45

    .line 104
    :cond_42
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_45
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_45} :catch_47
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_45} :catch_47

    .line 105
    :goto_45
    goto :goto_14

    .line 106
    :cond_46
    return-object p0

    .line 107
    :catch_47
    move-exception p0

    .line 108
    const-string v1, "allowed"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 109
    return-object p1

    .line 99
    :cond_4e
    :goto_4e
    return-object p1
.end method

.method private static announceLoad()V
    .registers 7

    .line 126
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 129
    :try_start_4
    sget-object v2, Lcom/android/server/am/MARsPolicyManager$MARsPolicyManagerHolder;->INSTANCE:Lcom/android/server/am/MARsPolicyManager;

    iget-object v2, v2, Lcom/android/server/am/MARsPolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "k4_mars_loaded"

    .line 130
    invoke-static {v3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    invoke-virtual {v2, v3, v6, v4, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;ZI)V
    :try_end_18
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_18} :catch_1b
    .catch Ljava/lang/LinkageError; {:try_start_4 .. :try_end_18} :catch_1b
    .catchall {:try_start_4 .. :try_end_18} :catchall_19

    goto :goto_23

    .line 134
    :catchall_19
    move-exception v2

    goto :goto_28

    .line 131
    :catch_1b
    move-exception v2

    .line 132
    :try_start_1c
    const-string v3, "K4DeepSleepGuard"

    const-string v4, "announceLoad"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_19

    .line 134
    :goto_23
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 135
    nop

    .line 136
    return-void

    .line 134
    :goto_28
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 135
    throw v2
.end method

.method public static forgetUnrestricted(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7

    .line 51
    const-string v0, "k4_unrestricted_before_sleep:"

    if-eqz p0, :cond_60

    if-nez p1, :cond_7

    goto :goto_60

    .line 52
    :cond_7
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 54
    :try_start_b
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 55
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3b

    .line 56
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {p0, v0, v3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_3b
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_3b} :catch_41
    .catch Ljava/lang/LinkageError; {:try_start_b .. :try_end_3b} :catch_41
    .catchall {:try_start_b .. :try_end_3b} :catchall_3f

    .line 61
    :cond_3b
    :goto_3b
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 62
    goto :goto_5b

    .line 61
    :catchall_3f
    move-exception p0

    goto :goto_5c

    .line 58
    :catch_41
    move-exception p0

    .line 59
    :try_start_42
    const-string v0, "K4DeepSleepGuard"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "forgetUnrestricted "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5a
    .catchall {:try_start_42 .. :try_end_5a} :catchall_3f

    goto :goto_3b

    .line 63
    :goto_5b
    return-void

    .line 61
    :goto_5c
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 62
    throw p0

    .line 51
    :cond_60
    :goto_60
    return-void
.end method

.method public static forgetUnrestricted(Landroid/content/Context;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 66
    if-nez p1, :cond_3

    return-void

    .line 67
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_7
    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_7

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/server/am/K4DeepSleepGuard;->forgetUnrestricted(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_7

    .line 68
    :cond_1b
    return-void
.end method

.method private static freeLocal(Lcom/android/server/am/MARsPolicyManager;Landroid/content/ContentResolver;I)V
    .registers 11

    .line 159
    const-string v0, "k4_deepsleep_protected_pending"

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Secure;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 160
    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    return-void

    .line 161
    :cond_f
    const-string v2, ","

    if-nez v1, :cond_15

    const/4 v3, 0x0

    goto :goto_2a

    :cond_15
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 162
    :goto_2a
    if-eqz v1, :cond_2f

    invoke-static {p1, p2, v1}, Lcom/android/server/am/K4DeepSleepGuard;->handToServer(Landroid/content/ContentResolver;ILjava/lang/String;)V

    .line 163
    :cond_2f
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 164
    invoke-static {p0}, Lcom/android/server/am/K4DeepSleepGuard;->rows(Lcom/android/server/am/MARsPolicyManager;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3c
    :goto_3c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x4

    if-eqz v5, :cond_84

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/am/MARsPackageInfo;

    .line 165
    iget v7, v5, Lcom/android/server/am/MARsPackageInfo;->userId:I

    if-ne v7, p2, :cond_3c

    iget v7, v5, Lcom/android/server/am/MARsPackageInfo;->maxLevel:I

    if-ne v7, v6, :cond_3c

    iget-object v6, v5, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-static {v6}, Lcom/android/server/am/K4DeepSleepGuard;->isLocalRule(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5a

    goto :goto_3c

    .line 167
    :cond_5a
    if-nez v3, :cond_62

    iget v6, v5, Lcom/android/server/am/MARsPackageInfo;->disableReason:I

    const/4 v7, 0x2

    if-eq v6, v7, :cond_80

    goto :goto_7f

    :cond_62
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_80

    :goto_7f
    goto :goto_3c

    .line 168
    :cond_80
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 169
    goto :goto_3c

    .line 171
    :cond_84
    invoke-static {v1}, Lcom/android/server/am/K4DeepSleepGuard;->names(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v2, p2}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    .line 172
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_bd

    invoke-static {p0, p2, v1}, Lcom/android/server/am/K4DeepSleepGuard;->release(Lcom/android/server/am/MARsPolicyManager;ILjava/util/List;)Z

    move-result p0

    if-nez p0, :cond_98

    goto :goto_bd

    .line 173
    :cond_98
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 175
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a1
    :goto_a1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/MARsPackageInfo;

    iget v3, v2, Lcom/android/server/am/MARsPackageInfo;->maxLevel:I

    if-ne v3, v6, :cond_a1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a1

    .line 176
    :cond_b5
    invoke-static {p0}, Lcom/android/server/am/K4DeepSleepGuard;->names(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v0, p0, p2}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    .line 177
    return-void

    .line 172
    :cond_bd
    :goto_bd
    return-void
.end method

.method public static freeOnce()V
    .registers 0

    .line 121
    invoke-static {}, Lcom/android/server/am/K4DeepSleepGuard;->announceLoad()V

    .line 122
    invoke-static {}, Lcom/android/server/am/K4DeepSleepGuard;->freeProtected()V

    .line 123
    return-void
.end method

.method private static declared-synchronized freeProtected()V
    .registers 9

    const-class v0, Lcom/android/server/am/K4DeepSleepGuard;

    monitor-enter v0

    .line 140
    :try_start_3
    sget-object v1, Lcom/android/server/am/mars/database/MARsVersionManager$MARsVersionManagerHolder;->INSTANCE:Lcom/android/server/am/mars/database/MARsVersionManager;

    iget-object v1, v1, Lcom/android/server/am/mars/database/MARsVersionManager;->mRestrictionList:Ljava/util/ArrayList;

    .line 141
    const/4 v2, 0x0

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    :cond_12
    move v1, v2

    .line 142
    :goto_13
    sget-object v3, Lcom/android/server/am/mars/database/scpm/deepsleep/ScpmPolicyForDeepSleep$ScpmPolicyForDeepSleepHolder;->INSTANCE:Lcom/android/server/am/mars/database/scpm/deepsleep/ScpmPolicyForDeepSleep;

    iget-object v3, v3, Lcom/android/server/am/mars/database/scpm/deepsleep/ScpmPolicyForDeepSleep;->mExceptionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v3
    :try_end_1b
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_1b} :catch_77
    .catch Ljava/lang/LinkageError; {:try_start_3 .. :try_end_1b} :catch_77
    .catchall {:try_start_3 .. :try_end_1b} :catchall_75

    .line 143
    if-nez v1, :cond_21

    if-eqz v3, :cond_21

    monitor-exit v0

    return-void

    .line 144
    :cond_21
    :try_start_21
    sget-object v4, Lcom/android/server/am/MARsPolicyManager$MARsPolicyManagerHolder;->INSTANCE:Lcom/android/server/am/MARsPolicyManager;

    .line 145
    iget-object v5, v4, Lcom/android/server/am/MARsPolicyManager;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    .line 146
    new-instance v6, Landroid/util/ArraySet;

    invoke-direct {v6}, Landroid/util/ArraySet;-><init>()V

    .line 147
    invoke-static {v4}, Lcom/android/server/am/K4DeepSleepGuard;->rows(Lcom/android/server/am/MARsPolicyManager;)Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_36
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/am/MARsPackageInfo;

    iget v8, v8, Lcom/android/server/am/MARsPackageInfo;->userId:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_36

    .line 148
    :cond_4c
    nop

    :goto_4d
    invoke-virtual {v6}, Landroid/util/ArraySet;->size()I

    move-result v7

    if-ge v2, v7, :cond_74

    .line 149
    if-eqz v1, :cond_62

    invoke-virtual {v6, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v4, v5, v7}, Lcom/android/server/am/K4DeepSleepGuard;->freeLocal(Lcom/android/server/am/MARsPolicyManager;Landroid/content/ContentResolver;I)V

    .line 150
    :cond_62
    if-nez v3, :cond_71

    invoke-virtual {v6, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static {v4, v5, v7}, Lcom/android/server/am/K4DeepSleepGuard;->freeServer(Lcom/android/server/am/MARsPolicyManager;Landroid/content/ContentResolver;I)V
    :try_end_71
    .catch Ljava/lang/RuntimeException; {:try_start_21 .. :try_end_71} :catch_77
    .catch Ljava/lang/LinkageError; {:try_start_21 .. :try_end_71} :catch_77
    .catchall {:try_start_21 .. :try_end_71} :catchall_75

    .line 148
    :cond_71
    add-int/lit8 v2, v2, 0x1

    goto :goto_4d

    .line 154
    :cond_74
    goto :goto_7f

    .line 139
    :catchall_75
    move-exception v1

    goto :goto_81

    .line 152
    :catch_77
    move-exception v1

    .line 153
    :try_start_78
    const-string v2, "K4DeepSleepGuard"

    const-string v3, "freeOnce"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7f
    .catchall {:try_start_78 .. :try_end_7f} :catchall_75

    .line 155
    :goto_7f
    monitor-exit v0

    return-void

    .line 139
    :goto_81
    :try_start_81
    monitor-exit v0
    :try_end_82
    .catchall {:try_start_81 .. :try_end_82} :catchall_75

    throw v1
.end method

.method private static freeServer(Lcom/android/server/am/MARsPolicyManager;Landroid/content/ContentResolver;I)V
    .registers 12

    .line 206
    const-string v0, "k4_deepsleep_server_apps"

    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Secure;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 207
    invoke-static {v1}, Lcom/android/server/am/K4DeepSleepGuard;->state(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v2

    .line 208
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 209
    invoke-static {p0}, Lcom/android/server/am/K4DeepSleepGuard;->rows(Lcom/android/server/am/MARsPolicyManager;)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_17
    :goto_17
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x4

    const-string v7, "+"

    if-eqz v5, :cond_93

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/am/MARsPackageInfo;

    .line 210
    iget v8, v5, Lcom/android/server/am/MARsPackageInfo;->userId:I

    if-ne v8, p2, :cond_17

    iget-object v8, v5, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v8}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_17

    iget-object v8, v5, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-static {v8}, Lcom/android/server/am/K4DeepSleepGuard;->isServerListed(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_3b

    goto :goto_17

    .line 211
    :cond_3b
    iget v8, v5, Lcom/android/server/am/MARsPackageInfo;->maxLevel:I

    if-ne v8, v6, :cond_77

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v8, v5, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5d

    iget v6, v5, Lcom/android/server/am/MARsPackageInfo;->disableReason:I

    const/4 v8, 0x2

    if-ne v6, v8, :cond_77

    .line 212
    :cond_5d
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v5, v5, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_92

    .line 215
    :cond_77
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, v5, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 216
    iget-object v5, v5, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 218
    :goto_92
    goto :goto_17

    .line 219
    :cond_93
    invoke-static {p1, p2, v1, v2}, Lcom/android/server/am/K4DeepSleepGuard;->write(Landroid/content/ContentResolver;ILjava/lang/String;Landroid/util/ArraySet;)V

    .line 220
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_dc

    invoke-static {p0, p2, v3}, Lcom/android/server/am/K4DeepSleepGuard;->release(Lcom/android/server/am/MARsPolicyManager;ILjava/util/List;)Z

    move-result p0

    if-nez p0, :cond_a3

    goto :goto_dc

    .line 221
    :cond_a3
    invoke-static {p1, v0, p2}, Landroid/provider/Settings$Secure;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 222
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ab
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/MARsPackageInfo;

    .line 223
    iget v3, v1, Lcom/android/server/am/MARsPackageInfo;->maxLevel:I

    if-ne v3, v6, :cond_bc

    goto :goto_ab

    .line 224
    :cond_bc
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 225
    iget-object v1, v1, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 226
    goto :goto_ab

    .line 227
    :cond_d8
    invoke-static {p1, p2, p0, v2}, Lcom/android/server/am/K4DeepSleepGuard;->write(Landroid/content/ContentResolver;ILjava/lang/String;Landroid/util/ArraySet;)V

    .line 228
    return-void

    .line 220
    :cond_dc
    :goto_dc
    return-void
.end method

.method private static giveBack(Landroid/content/Context;Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/android/server/am/MARsPackageInfo;",
            ">;)V"
        }
    .end annotation

    .line 256
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 258
    :try_start_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    :goto_8
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_74

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/MARsPackageInfo;

    .line 259
    iget v3, v2, Lcom/android/server/am/MARsPackageInfo;->maxLevel:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_8

    iget-boolean v3, v2, Lcom/android/server/am/MARsPackageInfo;->isFASEnabled:Z
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_79

    if-eqz v3, :cond_1e

    goto :goto_8

    .line 261
    :cond_1e
    :try_start_1e
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "k4_unrestricted_before_sleep:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v2, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 262
    iget v4, v2, Lcom/android/server/am/MARsPackageInfo;->uid:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_48

    goto :goto_8

    .line 264
    :cond_48
    const-string v3, "deviceidle"

    invoke-static {v3}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/os/IDeviceIdleController$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IDeviceIdleController;

    move-result-object v3

    iget-object v4, v2, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    .line 265
    invoke-interface {v3, v4}, Landroid/os/IDeviceIdleController;->addPowerSaveWhitelistApp(Ljava/lang/String;)V
    :try_end_57
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_57} :catch_58
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_57} :catch_58
    .catch Ljava/lang/LinkageError; {:try_start_1e .. :try_end_57} :catch_58
    .catchall {:try_start_1e .. :try_end_57} :catchall_79

    .line 268
    goto :goto_73

    .line 266
    :catch_58
    move-exception v3

    .line 267
    :try_start_59
    const-string v4, "K4DeepSleepGuard"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "giving back Unrestricted "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v2, v2, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_73
    .catchall {:try_start_59 .. :try_end_73} :catchall_79

    .line 269
    :goto_73
    goto :goto_8

    .line 271
    :cond_74
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 272
    nop

    .line 273
    return-void

    .line 271
    :catchall_79
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 272
    throw p0
.end method

.method private static handToServer(Landroid/content/ContentResolver;ILjava/lang/String;)V
    .registers 11

    .line 184
    const-string v0, "k4_deepsleep_server_apps"

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Secure;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 185
    invoke-static {v0}, Lcom/android/server/am/K4DeepSleepGuard;->state(Ljava/lang/String;)Landroid/util/ArraySet;

    move-result-object v1

    .line 186
    nop

    .line 187
    const-string v2, ","

    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v2, p2

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v3, v2, :cond_5c

    aget-object v5, p2, v3

    .line 188
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_59

    invoke-static {v5}, Lcom/android/server/am/K4DeepSleepGuard;->isLocalRule(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_59

    invoke-virtual {v1, v5}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_59

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "+"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_44

    goto :goto_59

    .line 189
    :cond_44
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 190
    const/4 v4, 0x1

    .line 187
    :cond_59
    :goto_59
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 192
    :cond_5c
    if-eqz v4, :cond_61

    invoke-static {p0, p1, v0, v1}, Lcom/android/server/am/K4DeepSleepGuard;->write(Landroid/content/ContentResolver;ILjava/lang/String;Landroid/util/ArraySet;)V

    .line 193
    :cond_61
    return-void
.end method

.method private static isLocalRule(Ljava/lang/String;)Z
    .registers 4

    .line 75
    sget-object v0, Lcom/android/server/am/mars/database/MARsVersionManager$MARsVersionManagerHolder;->INSTANCE:Lcom/android/server/am/mars/database/MARsVersionManager;

    const/16 v1, 0x15

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2, p0}, Lcom/android/server/am/mars/database/MARsVersionManager;->isAdjustRestrictionMatch(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isProtected(Ljava/lang/String;)Z
    .registers 2

    .line 71
    if-eqz p0, :cond_10

    invoke-static {p0}, Lcom/android/server/am/K4DeepSleepGuard;->isLocalRule(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    invoke-static {p0}, Lcom/android/server/am/K4DeepSleepGuard;->isServerListed(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    :cond_e
    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private static isServerListed(Ljava/lang/String;)Z
    .registers 2

    .line 79
    sget-object v0, Lcom/android/server/am/mars/database/scpm/deepsleep/ScpmPolicyForDeepSleep$ScpmPolicyForDeepSleepHolder;->INSTANCE:Lcom/android/server/am/mars/database/scpm/deepsleep/ScpmPolicyForDeepSleep;

    iget-object v0, v0, Lcom/android/server/am/mars/database/scpm/deepsleep/ScpmPolicyForDeepSleep;->mExceptionList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static names(Ljava/util/List;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/server/am/MARsPackageInfo;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 292
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/MARsPackageInfo;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_1e

    const-string v2, ""

    goto :goto_20

    :cond_1e
    const-string v2, ","

    :goto_20
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v1, v1, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 293
    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static reason(ILjava/lang/String;I)J
    .registers 6

    .line 85
    const-wide/16 v0, 0x0

    if-nez p0, :cond_2f

    if-nez p1, :cond_7

    goto :goto_2f

    .line 86
    :cond_7
    :try_start_7
    sget-object p0, Lcom/android/server/am/MARsPolicyManager$MARsPolicyManagerHolder;->INSTANCE:Lcom/android/server/am/MARsPolicyManager;

    .line 87
    const-string v2, "com.samsung.android.permission.SEM_APP_RESTRICTION"

    invoke-virtual {p0, v2}, Lcom/android/server/am/MARsPolicyManager;->hasPermission(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    return-wide v0

    .line 88
    :cond_12
    const v2, 0x186a0

    div-int/2addr p2, v2

    invoke-virtual {p0, p2}, Lcom/android/server/am/MARsPolicyManager;->isCurrentUser(I)Z

    move-result p0

    if-nez p0, :cond_1d

    return-wide v0

    .line 89
    :cond_1d
    invoke-static {p1}, Lcom/android/server/am/K4DeepSleepGuard;->isProtected(Ljava/lang/String;)Z

    move-result p0
    :try_end_21
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_21} :catch_26
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_21} :catch_26

    if-eqz p0, :cond_25

    const-wide/high16 v0, -0x8000000000000000L

    :cond_25
    return-wide v0

    .line 90
    :catch_26
    move-exception p0

    .line 91
    const-string p1, "K4DeepSleepGuard"

    const-string p2, "reason"

    invoke-static {p1, p2, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 92
    return-wide v0

    .line 85
    :cond_2f
    :goto_2f
    return-wide v0
.end method

.method private static release(Lcom/android/server/am/MARsPolicyManager;ILjava/util/List;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/MARsPolicyManager;",
            "I",
            "Ljava/util/List<",
            "Lcom/android/server/am/MARsPackageInfo;",
            ">;)Z"
        }
    .end annotation

    .line 237
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 238
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 239
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_e
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/am/MARsPackageInfo;

    .line 240
    sget-object v3, Lcom/android/server/am/K4DeepSleepGuard;->sTried:Landroid/util/ArraySet;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v2, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c

    goto :goto_e

    .line 241
    :cond_3c
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 242
    new-instance v3, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;

    iget-object v4, v2, Lcom/android/server/am/MARsPackageInfo;->name:Ljava/lang/String;

    iget v2, v2, Lcom/android/server/am/MARsPackageInfo;->uid:I

    invoke-direct {v3, v4, v2}, Lcom/samsung/android/sdhms/SemAppRestrictionManager$AppRestrictionInfo;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 243
    goto :goto_e

    .line 244
    :cond_4c
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_54

    const/4 p0, 0x0

    return p0

    .line 245
    :cond_54
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "taking "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " protected app(s) out of deep sleep"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "K4DeepSleepGuard"

    invoke-static {p2, p1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    const-string p1, "deleted_from_user_manual"

    invoke-virtual {p0, p1, v0}, Lcom/android/server/am/MARsPolicyManager;->removeRestrictedInfo(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    .line 247
    iget-object p0, p0, Lcom/android/server/am/MARsPolicyManager;->mContext:Landroid/content/Context;

    invoke-static {p0, v1}, Lcom/android/server/am/K4DeepSleepGuard;->giveBack(Landroid/content/Context;Ljava/util/List;)V

    .line 248
    const/4 p0, 0x1

    return p0
.end method

.method private static rows(Lcom/android/server/am/MARsPolicyManager;)Ljava/util/ArrayList;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/am/MARsPolicyManager;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/MARsPackageInfo;",
            ">;"
        }
    .end annotation

    .line 276
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 277
    sget-object v1, Lcom/android/server/am/MARsPolicyManager;->MARsLock:Lcom/android/server/am/MARsPolicyManager$Lock;

    monitor-enter v1

    .line 278
    :try_start_8
    iget-object v2, p0, Lcom/android/server/am/MARsPolicyManager;->mMARsTargetPackages:Lcom/android/server/am/MARsPkgMap;

    .line 279
    const/4 v3, 0x0

    move v4, v3

    :goto_c
    iget-object v5, v2, Lcom/android/server/am/MARsPkgMap;->mMap:Landroid/util/ArrayMap;

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    if-ge v4, v5, :cond_3a

    .line 280
    iget-object v5, v2, Lcom/android/server/am/MARsPkgMap;->mMap:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/util/SparseArray;

    .line 281
    move v6, v3

    :goto_1d
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-ge v6, v7, :cond_37

    .line 282
    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/am/MARsPackageInfo;

    .line 283
    iget v8, v7, Lcom/android/server/am/MARsPackageInfo;->userId:I

    invoke-virtual {p0, v8}, Lcom/android/server/am/MARsPolicyManager;->isCurrentUser(I)Z

    move-result v8

    if-eqz v8, :cond_34

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 281
    :cond_34
    add-int/lit8 v6, v6, 0x1

    goto :goto_1d

    .line 279
    :cond_37
    add-int/lit8 v4, v4, 0x1

    goto :goto_c

    .line 286
    :cond_3a
    monitor-exit v1

    .line 287
    return-object v0

    .line 286
    :catchall_3c
    move-exception p0

    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_8 .. :try_end_3e} :catchall_3c

    throw p0
.end method

.method private static state(Ljava/lang/String;)Landroid/util/ArraySet;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 196
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 197
    if-eqz p0, :cond_1f

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_1f

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1c

    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 198
    :cond_1f
    return-object v0
.end method

.method private static write(Landroid/content/ContentResolver;ILjava/lang/String;Landroid/util/ArraySet;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ContentResolver;",
            "I",
            "Ljava/lang/String;",
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 231
    const-string v0, ","

    invoke-static {v0, p3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p3

    .line 232
    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_11

    const-string p2, "k4_deepsleep_server_apps"

    invoke-static {p0, p2, p3, p1}, Landroid/provider/Settings$Secure;->putStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;I)Z

    .line 233
    :cond_11
    return-void
.end method
