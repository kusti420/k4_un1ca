.class public final Lcom/android/systemui/volume/oneui/SamsungStreams;
.super Ljava/lang/Object;
.source "SamsungStreams.java"


# static fields
.field public static final DYNAMIC_STREAM_BROADCAST:I = 0x63

.field public static final DYNAMIC_STREAM_REMOTE_START_INDEX:I = 0x64

.field static final FINE_PER_STEP:I = 0x64

.field public static final SEM_STREAM_AUDIO_SHARING:I = 0x17

.field public static final SEM_STREAM_DUAL_AUDIO:I = 0x16

.field public static final SEM_STREAM_MULTI_SOUND:I = 0x15

.field public static final SEM_STREAM_SMART_VIEW:I = 0x14

.field public static final STREAM_ACCESSIBILITY:I = 0xa

.field public static final STREAM_ALARM:I = 0x4

.field public static final STREAM_ASSISTANT:I = 0xb

.field public static final STREAM_BLUETOOTH_SCO:I = 0x6

.field public static final STREAM_MUSIC:I = 0x3

.field public static final STREAM_NOTIFICATION:I = 0x5

.field public static final STREAM_RING:I = 0x2

.field public static final STREAM_SYSTEM:I = 0x1

.field public static final STREAM_VOICE_CALL:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static glyphStream(I)I
    .registers 2

    .line 58
    const/4 v0, 0x6

    if-ne p0, v0, :cond_5

    const/4 p0, 0x0

    return p0

    .line 59
    :cond_5
    const/16 v0, 0x15

    if-eq p0, v0, :cond_f

    const/16 v0, 0x16

    if-ne p0, v0, :cond_e

    goto :goto_f

    .line 60
    :cond_e
    return p0

    .line 59
    :cond_f
    :goto_f
    const/4 p0, 0x3

    return p0
.end method

.method public static isFineMedia(I)Z
    .registers 2

    .line 41
    const/4 v0, 0x3

    if-eq p0, v0, :cond_e

    const/16 v0, 0x15

    if-eq p0, v0, :cond_e

    const/16 v0, 0x16

    if-ne p0, v0, :cond_c

    goto :goto_e

    :cond_c
    const/4 p0, 0x0

    goto :goto_f

    :cond_e
    :goto_e
    const/4 p0, 0x1

    :goto_f
    return p0
.end method

.method public static levelToSteps(II)I
    .registers 2

    .line 46
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/SamsungStreams;->isFineMedia(I)Z

    move-result p0

    if-eqz p0, :cond_e

    int-to-float p0, p1

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p1

    :cond_e
    return p1
.end method

.method public static looksAudioSharing(I)Z
    .registers 2

    .line 69
    const/16 v0, 0x17

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method public static looksRemote(I)Z
    .registers 2

    .line 65
    const/16 v0, 0x14

    if-ne p0, v0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method public static stepsToLevel(IIZ)I
    .registers 4

    .line 51
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/SamsungStreams;->isFineMedia(I)Z

    move-result v0

    if-eqz v0, :cond_9

    mul-int/lit8 p1, p1, 0x64

    return p1

    .line 52
    :cond_9
    const/4 v0, 0x6

    if-ne p0, v0, :cond_16

    if-nez p2, :cond_16

    add-int/lit8 p1, p1, -0x1

    const/4 p0, 0x0

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    .line 53
    :cond_16
    return p1
.end method
