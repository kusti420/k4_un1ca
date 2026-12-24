.class public final Lcom/android/systemui/k4/K4Diagnostics;
.super Landroid/content/ContentProvider;
.source "K4Diagnostics.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4

    .line 19
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p2

    const/16 p3, 0x3e8

    if-ne p2, p3, :cond_25

    const-string p2, "com.android.settings"

    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Diagnostics;->getCallingPackage()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_25

    .line 21
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p2

    .line 22
    :try_start_18
    invoke-static {p1}, Lcom/android/systemui/k4/K4Events;->command(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_20

    .line 23
    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 22
    return-object p1

    .line 23
    :catchall_20
    move-exception p1

    invoke-static {p2, p3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    throw p1

    .line 20
    :cond_25
    new-instance p1, Ljava/lang/SecurityException;

    const-string p2, "K4 Settings only"

    invoke-direct {p1, p2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    .line 30
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    .line 27
    const/4 p1, 0x0

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    .line 28
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method synthetic lambda$onCreate$0$com-android-systemui-k4-K4Diagnostics(Ljava/lang/Boolean;)V
    .registers 3

    .line 13
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Diagnostics;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v0, p1}, Lcom/android/systemui/k4/K4Freeze;->show(Landroid/content/Context;Z)V

    return-void
.end method

.method public onCreate()Z
    .registers 2

    .line 13
    new-instance v0, Lcom/android/systemui/k4/K4Diagnostics$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/systemui/k4/K4Diagnostics$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Diagnostics;)V

    sput-object v0, Lcom/android/systemui/k4/K4Events;->indicator:Ljava/util/function/Consumer;

    .line 14
    invoke-virtual {p0}, Lcom/android/systemui/k4/K4Diagnostics;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/systemui/k4/K4Events;->init(Landroid/content/Context;)V

    .line 15
    const/4 v0, 0x1

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 6

    .line 26
    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    .line 29
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method
