.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;
.super Ljava/lang/Object;
.source "ShoalDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DialogUser"
.end annotation


# instance fields
.field final context:Landroid/content/Context;

.field final handle:Landroid/os/UserHandle;

.field final id:I

.field private final manager:Landroid/os/UserManager;

.field final serial:J


# direct methods
.method private constructor <init>(IJLandroid/os/UserHandle;Landroid/os/UserManager;Landroid/content/Context;)V
    .registers 7

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    .line 203
    iput-wide p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->serial:J

    .line 204
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->handle:Landroid/os/UserHandle;

    .line 205
    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->manager:Landroid/os/UserManager;

    .line 206
    iput-object p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->context:Landroid/content/Context;

    .line 207
    return-void
.end method

.method static capture(Landroid/content/Context;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;
    .registers 11

    .line 215
    const/4 v1, 0x0

    :try_start_1
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->currentUser()I

    move-result v3

    .line 216
    if-gez v3, :cond_8

    return-object v1

    .line 217
    :cond_8
    const-class v0, Landroid/os/UserHandle;

    const-string v2, "of"

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v4}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/os/UserHandle;

    .line 218
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/os/UserManager;

    .line 219
    invoke-virtual {v7, v6}, Landroid/os/UserManager;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v4

    .line 220
    const-wide/16 v8, 0x0

    cmp-long v0, v4, v8

    if-gez v0, :cond_39

    return-object v1

    .line 221
    :cond_39
    const-class v0, Landroid/content/Context;

    const-string v2, "createContextAsUser"

    const-class v8, Landroid/os/UserHandle;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v8, v9}, [Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v0, v2, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 222
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v6, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v8, p0

    check-cast v8, Landroid/content/Context;

    .line 223
    if-nez v8, :cond_5c

    goto :goto_62

    :cond_5c
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;

    invoke-direct/range {v2 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;-><init>(IJLandroid/os/UserHandle;Landroid/os/UserManager;Landroid/content/Context;)V
    :try_end_61
    .catchall {:try_start_1 .. :try_end_61} :catchall_63

    move-object v1, v2

    :goto_62
    return-object v1

    .line 224
    :catchall_63
    move-exception v0

    move-object p0, v0

    .line 225
    const-string v0, "ShoalQs"

    const-string v2, "dialog user"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 226
    return-object v1
.end method

.method private static currentUser()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/ReflectiveOperationException;
        }
    .end annotation

    .line 210
    const-class v0, Landroid/app/ActivityManager;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    const-string v3, "getCurrentUser"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v2, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method


# virtual methods
.method active()Z
    .registers 4

    .line 240
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->currentUser()I

    move-result v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->id:I

    if-ne v1, v2, :cond_10

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->sameAccount()Z

    move-result v1
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_11

    if-eqz v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0

    .line 241
    :catchall_11
    move-exception v1

    .line 242
    return v0
.end method

.method sameAccount()Z
    .registers 6

    .line 232
    const/4 v0, 0x0

    :try_start_1
    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->serial:J

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->manager:Landroid/os/UserManager;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalDialogs$DialogUser;->handle:Landroid/os/UserHandle;

    invoke-virtual {v3, v4}, Landroid/os/UserManager;->getSerialNumberForUser(Landroid/os/UserHandle;)J

    move-result-wide v3
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_11

    cmp-long v1, v1, v3

    if-nez v1, :cond_10

    const/4 v0, 0x1

    :cond_10
    return v0

    .line 233
    :catchall_11
    move-exception v1

    .line 234
    return v0
.end method
