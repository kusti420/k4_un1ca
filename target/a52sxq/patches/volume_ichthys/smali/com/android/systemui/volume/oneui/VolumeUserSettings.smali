.class final Lcom/android/systemui/volume/oneui/VolumeUserSettings;
.super Ljava/lang/Object;
.source "VolumeUserSettings.java"


# static fields
.field private static final CURRENT:Ljava/lang/reflect/Method;

.field private static final PER_USER_RANGE:I = 0x186a0


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 12
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->findCurrent()Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->CURRENT:Ljava/lang/reflect/Method;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static current()I
    .registers 4

    .line 27
    sget-object v0, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->CURRENT:Ljava/lang/reflect/Method;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    .line 29
    :cond_6
    :try_start_6
    sget-object v0, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->CURRENT:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_16
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_6 .. :try_end_16} :catch_17
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_16} :catch_17
    .catch Ljava/lang/LinkageError; {:try_start_6 .. :try_end_16} :catch_17

    return v0

    .line 30
    :catch_17
    move-exception v0

    .line 31
    return v1
.end method

.method private static findCurrent()Ljava/lang/reflect/Method;
    .registers 3

    .line 20
    :try_start_0
    const-class v0, Landroid/app/ActivityManager;

    const-string v1, "getCurrentUser"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_b
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_b} :catch_c
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_b} :catch_c
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    .line 21
    :catch_c
    move-exception v0

    .line 22
    const/4 v0, 0x0

    return-object v0
.end method

.method static hapticUser(Landroid/content/ContentResolver;)I
    .registers 6

    .line 44
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->current()I

    move-result v0

    .line 45
    const/4 v1, -0x1

    if-gez v0, :cond_8

    return v1

    .line 46
    :cond_8
    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, "volume_dialog_haptic_feedback"

    invoke-static {p0, v0, v4, v2, v3}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->read(Landroid/content/ContentResolver;ILjava/lang/String;II)I

    move-result p0

    .line 47
    if-eqz p0, :cond_19

    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->current()I

    move-result p0

    if-ne v0, p0, :cond_19

    goto :goto_1a

    :cond_19
    move v0, v1

    :goto_1a
    return v0
.end method

.method private static read(Landroid/content/ContentResolver;ILjava/lang/String;II)I
    .registers 8

    .line 53
    const-string v0, "value"

    :try_start_2
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    const v2, 0x186a0

    div-int/2addr v1, v2

    if-ne p1, v1, :cond_1c

    .line 54
    if-ne p3, p4, :cond_13

    invoke-static {p0, p2, p3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0

    .line 57
    :cond_13
    const/high16 v1, -0x80000000

    invoke-static {p0, p2, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    .line 58
    if-eq v2, v1, :cond_1c

    return v2

    .line 61
    :cond_1c
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 62
    const-string v2, "_user"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 63
    sget-object p1, Landroid/provider/Settings$Secure;->CONTENT_URI:Landroid/net/Uri;

    const-string v2, "GET_secure"

    invoke-virtual {p0, p1, v2, p2, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    .line 64
    if-eqz p0, :cond_45

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_37

    goto :goto_45

    .line 65
    :cond_37
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 66
    if-nez p0, :cond_40

    goto :goto_44

    :cond_40
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3
    :try_end_44
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_44} :catch_46
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_44} :catch_46

    :goto_44
    return p3

    .line 64
    :cond_45
    :goto_45
    return p4

    .line 67
    :catch_46
    move-exception p0

    .line 68
    return p4
.end method

.method static timeout(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .registers 4

    .line 36
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->current()I

    move-result v0

    .line 37
    if-gez v0, :cond_7

    return p2

    .line 38
    :cond_7
    invoke-static {p0, v0, p1, p2, p2}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->read(Landroid/content/ContentResolver;ILjava/lang/String;II)I

    move-result p0

    .line 39
    invoke-static {}, Lcom/android/systemui/volume/oneui/VolumeUserSettings;->current()I

    move-result p1

    if-ne v0, p1, :cond_12

    move p2, p0

    :cond_12
    return p2
.end method
