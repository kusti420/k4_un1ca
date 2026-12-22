.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;
.super Ljava/lang/Object;
.source "ShoalUser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser$Watch;
    }
.end annotation


# static fields
.field static final NONE:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "ShoalQs"


# direct methods
.method static bridge synthetic -$$Nest$smresolver(Landroid/content/Context;I)Landroid/content/ContentResolver;
    .registers 2

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->resolver(Landroid/content/Context;I)Landroid/content/ContentResolver;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 20
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->NONE:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static foreground()I
    .registers 4

    .line 26
    :try_start_0
    const-class v0, Landroid/app/ActivityManager;

    const-string v1, "getCurrentUser"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return v0

    .line 27
    :catchall_19
    move-exception v0

    .line 28
    const-string v1, "ShoalQs"

    const-string v2, "user: unknown foreground user"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 29
    const/4 v0, -0x1

    return v0
.end method

.method static resolver(Landroid/content/Context;)Landroid/content/ContentResolver;
    .registers 2

    .line 48
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->foreground()I

    move-result v0

    invoke-static {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->resolver(Landroid/content/Context;I)Landroid/content/ContentResolver;

    move-result-object p0

    return-object p0
.end method

.method private static resolver(Landroid/content/Context;I)Landroid/content/ContentResolver;
    .registers 8

    .line 34
    const/4 v0, 0x0

    if-gez p1, :cond_4

    return-object v0

    .line 36
    :cond_4
    :try_start_4
    const-class v1, Landroid/os/UserHandle;

    const-string v2, "of"

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserHandle;

    .line 37
    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/UserHandle;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    return-object p0

    .line 38
    :cond_2f
    const-class v2, Landroid/content/Context;

    const-string v3, "createContextAsUser"

    const-class v4, Landroid/os/UserHandle;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    .line 39
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0
    :try_end_52
    .catchall {:try_start_4 .. :try_end_52} :catchall_53

    .line 38
    return-object p0

    .line 40
    :catchall_53
    move-exception p0

    .line 41
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "user: no settings for user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ShoalQs"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 42
    return-object v0
.end method

.method static secureInt(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 3

    .line 52
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->resolver(Landroid/content/Context;)Landroid/content/ContentResolver;

    move-result-object p0

    .line 53
    if-nez p0, :cond_7

    goto :goto_b

    :cond_7
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2

    :goto_b
    return p2
.end method

.method static secureString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 62
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->resolver(Landroid/content/Context;)Landroid/content/ContentResolver;

    move-result-object p0

    .line 63
    if-nez p0, :cond_8

    const/4 p0, 0x0

    goto :goto_c

    :cond_8
    invoke-static {p0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_c
    return-object p0
.end method

.method static systemInt(Landroid/content/Context;Ljava/lang/String;I)I
    .registers 3

    .line 57
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalUser;->resolver(Landroid/content/Context;)Landroid/content/ContentResolver;

    move-result-object p0

    .line 58
    if-nez p0, :cond_7

    goto :goto_b

    :cond_7
    invoke-static {p0, p1, p2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p2

    :goto_b
    return p2
.end method
