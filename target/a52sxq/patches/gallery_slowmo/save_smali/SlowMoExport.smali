.class public final Lcom/samsung/android/media/slowmo/SlowMoExport;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/media/slowmo/SlowMoExport$Listener;,
        Lcom/samsung/android/media/slowmo/SlowMoExport$FrameSink;
    }
.end annotation


# static fields
.field public static final blacklist AUDIO_PROPERTY:Ljava/lang/String; = "persist.sys.slowmo_save_audio"

.field private static final blacklist CROP:I = 0x100

.field public static final blacklist FILM_PROPERTY:Ljava/lang/String; = "persist.sys.slowmo_save_film"

.field private static final blacklist OUT0:I = 0x4

.field private static final blacklist PLAYER:Ljava/lang/String; = "com.samsung.android.media.SemMediaPlayer"

.field private static final blacklist RENDER:Ljava/lang/String; = "vendor.samsung.hardware.media.mpp.ISehMppFrcRender"

.field private static final blacklist REPEAT_MAD:F = 0.15f

.field private static final blacklist SLOTS:I = 0xc

.field private static final blacklist TAG:Ljava/lang/String; = "SlowMoRouter"

.field private static final blacklist TX_RENDER:I = 0x10003

.field public static blacklist sAudio:Z = false

.field private static blacklist sKeep:Ljava/lang/Object; = null

.field public static blacklist sPlaybackFactor:F = 0.5f


# instance fields
.field private blacklist mAudio:Z

.field private final blacklist mAudioData:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mAudioFormat:Landroid/media/MediaFormat;

.field private final blacklist mAudioInfo:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[J>;"
        }
    .end annotation
.end field

.field private blacklist mAudioNext:I

.field private blacklist mAudioNote:Ljava/lang/String;

.field private blacklist mAudioTrack:I

.field private volatile blacklist mCancelled:Z

.field private volatile blacklist mDone:Z

.field private blacklist mDrain:Ljava/lang/Thread;

.field private blacklist mDropped:I

.field private blacklist mEncoder:Landroid/media/MediaCodec;

.field private final blacklist mEndMs:I

.field private volatile blacklist mError:Ljava/lang/String;

.field private blacklist mExpected:I

.field private blacklist mFirstPtsUs:J

.field private blacklist mFps:I

.field private blacklist mFrameUs:J

.field private blacklist mFrcCallUs:J

.field private blacklist mGaps:I

.field private blacklist mHandler:Landroid/os/Handler;

.field private blacklist mHandsNote:Ljava/lang/String;

.field private blacklist mHeight:I

.field private final blacklist mIn:Ljava/io/FileDescriptor;

.field private final blacklist mInLength:J

.field private final blacklist mInOffset:J

.field private volatile blacklist mLastFrameAt:J

.field private blacklist mLastPtsUs:J

.field private final blacklist mListener:Lcom/samsung/android/media/slowmo/SlowMoExport$Listener;

.field private blacklist mMuxer:Landroid/media/MediaMuxer;

.field private final blacklist mOffline:Z

.field private blacklist mOfflineNote:Ljava/lang/String;

.field private final blacklist mOut:Ljava/io/FileDescriptor;

.field private blacklist mPhaseAt:J

.field private blacklist mPlayRate:F

.field private blacklist mPlayer:Ljava/lang/Object;

.field private blacklist mPlayerClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private volatile blacklist mPlaying:Z

.field private volatile blacklist mPositionMs:I

.field private blacklist mPreRollMs:I

.field private blacklist mQueued:I

.field private final blacklist mRate:F

.field private blacklist mRotation:I

.field private final blacklist mScale:I

.field private blacklist mSkip:I

.field private final blacklist mStartMs:I

.field private volatile blacklist mStarted:Z

.field private volatile blacklist mStop:Z

.field private volatile blacklist mStopping:Z

.field private blacklist mSurface:Landroid/view/Surface;

.field private blacklist mT0:J

.field private blacklist mThread:Landroid/os/HandlerThread;

.field private blacklist mTrack:I

.field private blacklist mWakeLock:Landroid/os/PowerManager$WakeLock;

.field private blacklist mWidth:I

.field private volatile blacklist mWork:F

.field private blacklist mWorker:Ljava/lang/Thread;

.field private blacklist mWritten:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmEndMs(Lcom/samsung/android/media/slowmo/SlowMoExport;)I
    .registers 1

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmFps(Lcom/samsung/android/media/slowmo/SlowMoExport;)I
    .registers 1

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmScale(Lcom/samsung/android/media/slowmo/SlowMoExport;)I
    .registers 1

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmStartMs(Lcom/samsung/android/media/slowmo/SlowMoExport;)I
    .registers 1

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWork(Lcom/samsung/android/media/slowmo/SlowMoExport;F)V
    .registers 2

    iput p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWork:F

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mdrain(Lcom/samsung/android/media/slowmo/SlowMoExport;)V
    .registers 1

    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->drain()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mencodeFrame(Lcom/samsung/android/media/slowmo/SlowMoExport;Ljava/nio/ByteBuffer;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/media/slowmo/SlowMoExport;->encodeFrame(Ljava/nio/ByteBuffer;I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mfinish(Lcom/samsung/android/media/slowmo/SlowMoExport;ZLjava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/samsung/android/media/slowmo/SlowMoExport;->finish(ZLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mrenderOffline(Lcom/samsung/android/media/slowmo/SlowMoExport;)V
    .registers 1

    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->renderOffline()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smkey(II)J
    .registers 2

    invoke-static {p0, p1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->key(II)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic blacklist -$$Nest$smrenderPair(Landroid/os/IBinder;IIIIIIZZ[F[D)I
    .registers 11

    invoke-static/range {p0 .. p10}, Lcom/samsung/android/media/slowmo/SlowMoExport;->renderPair(Landroid/os/IBinder;IIIIIIZZ[F[D)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smscorePair(Landroid/os/IBinder;II)[F
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/samsung/android/media/slowmo/SlowMoExport;->scorePair(Landroid/os/IBinder;II)[F

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor blacklist <init>(Ljava/io/FileDescriptor;JJLjava/io/FileDescriptor;IIFLcom/samsung/android/media/slowmo/SlowMoExport$Listener;)V
    .registers 23

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-direct/range {v0 .. v11}, Lcom/samsung/android/media/slowmo/SlowMoExport;-><init>(Ljava/io/FileDescriptor;JJLjava/io/FileDescriptor;IIFLcom/samsung/android/media/slowmo/SlowMoExport$Listener;Z)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/io/FileDescriptor;JJLjava/io/FileDescriptor;IIFLcom/samsung/android/media/slowmo/SlowMoExport$Listener;Z)V
    .registers 14

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOfflineNote:Ljava/lang/String;

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandsNote:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioTrack:I

    const-string v1, "no audio track (persist.sys.slowmo_save_audio is 0)"

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNote:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioInfo:Ljava/util/ArrayList;

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mTrack:I

    const/16 v0, 0x1e

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    const-wide v0, 0x7fffffffffffffffL

    iput-wide v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrcCallUs:J

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFirstPtsUs:J

    iput-wide v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mLastPtsUs:J

    const-wide/32 v0, 0x8235

    iput-wide v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J

    iput-boolean p11, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOffline:Z

    iput-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mIn:Ljava/io/FileDescriptor;

    iput-wide p2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInOffset:J

    iput-wide p4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInLength:J

    iput-object p6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOut:Ljava/io/FileDescriptor;

    iput p7, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    iput p8, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iput p9, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRate:F

    const p1, 0x3e99999a    # 0.3f

    cmpg-float p1, p9, p1

    if-gtz p1, :cond_4f

    const/4 p1, 0x4

    goto :goto_50

    :cond_4f
    const/4 p1, 0x2

    :goto_50
    iput p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    iput-object p10, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mListener:Lcom/samsung/android/media/slowmo/SlowMoExport$Listener;

    iput p7, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPositionMs:I

    return-void
.end method

.method private blacklist acquireWakeLock()V
    .registers 8

    :try_start_0
    const-string v0, "android.app.ActivityThread"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "currentApplication"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_16

    goto :goto_72

    :cond_16
    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const-string v1, "SlowMoRouter:save"

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    sub-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x78

    mul-long/2addr v3, v1

    const-wide/16 v5, 0x7530

    add-long/2addr v3, v5

    long-to-float v1, v1

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    const v5, 0x3c23d70a    # 0.01f

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v1, v2

    float-to-long v1, v1

    const-wide/16 v5, 0x4e20

    add-long/2addr v1, v5

    invoke-static {v3, v4, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    const-wide/32 v3, 0xea60

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWakeLock:Landroid/os/PowerManager$WakeLock;
    :try_end_58
    .catchall {:try_start_0 .. :try_end_58} :catchall_59

    return-void

    :catchall_59
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "save: no wake lock ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "), the export may stall while the screen is off"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SlowMoRouter"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_72
    return-void
.end method

.method private static blacklist announceSave()V
    .registers 5

    :try_start_0
    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "checkService"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "vendor.samsung.hardware.media.mpp.ISehMppStore/secvfrc"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    if-nez v0, :cond_22

    goto :goto_59

    :cond_22
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2
    :try_end_2a
    .catchall {:try_start_0 .. :try_end_2a} :catchall_45

    :try_start_2a
    const-string v3, "vendor.samsung.hardware.media.mpp.ISehMppStore"

    invoke-virtual {v1, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const v3, 0x10002

    const/4 v4, 0x0

    invoke-interface {v0, v3, v1, v2, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_36
    .catchall {:try_start_2a .. :try_end_36} :catchall_3d

    :try_start_36
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_3d
    move-exception v0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    throw v0
    :try_end_45
    .catchall {:try_start_36 .. :try_end_45} :catchall_45

    :catchall_45
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "save: could not announce the recording to the neural front: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SlowMoRouter"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_59
    return-void
.end method

.method private static blacklist audioProperty()Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    const-string v1, "android.os.SystemProperties"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInt"

    const-class v3, Ljava/lang/String;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const-string v2, "persist.sys.slowmo_save_audio"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_2a
    .catchall {:try_start_1 .. :try_end_2a} :catchall_2d

    if-eqz v1, :cond_2d

    const/4 v0, 0x1

    :catchall_2d
    :cond_2d
    return v0
.end method

.method private blacklist begin()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    const-string v2, "video/avc"

    invoke-static {v2, v0, v1}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "color-format"

    const v3, 0x7f000789

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    mul-int/2addr v1, v3

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    mul-int/2addr v1, v3

    int-to-double v3, v1

    const-wide v5, 0x3fd6978d4fdf3b64L    # 0.353

    mul-double/2addr v3, v5

    double-to-long v3, v3

    const-wide/32 v5, 0x16e3600

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    int-to-long v5, v1

    mul-long/2addr v3, v5

    long-to-float v1, v3

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    mul-float/2addr v1, v3

    float-to-long v3, v1

    const-wide/32 v5, 0x3938700

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    const-wide/32 v5, 0xf4240

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int v1, v3

    const-string v3, "bitrate"

    invoke-virtual {v0, v3, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "bitrate-mode"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "frame-rate"

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "i-frame-interval"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "profile"

    const/16 v4, 0x8

    invoke-virtual {v0, v1, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "level"

    const/16 v4, 0x1000

    invoke-virtual {v0, v1, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-static {v2}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->createInputSurface()Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mSurface:Landroid/view/Surface;

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    new-instance v0, Landroid/media/MediaMuxer;

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOut:Ljava/io/FileDescriptor;

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3}, Landroid/media/MediaMuxer;-><init>(Ljava/io/FileDescriptor;I)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRotation:I

    invoke-virtual {v0, v1}, Landroid/media/MediaMuxer;->setOrientationHint(I)V

    iget-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudio:Z

    if-eqz v0, :cond_b2

    :try_start_91
    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->prepareAudio()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_b2

    :catchall_95
    move-exception v0

    iput-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioFormat:Landroid/media/MediaFormat;

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioInfo:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "audio left out: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNote:Ljava/lang/String;

    :cond_b2
    :goto_b2
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/android/media/slowmo/SlowMoExport$1;

    invoke-direct {v1, p0}, Lcom/samsung/android/media/slowmo/SlowMoExport$1;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;)V

    const-string v3, "SlowMoExportDrain"

    invoke-direct {v0, v1, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDrain:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const-string v0, "com.samsung.android.media.SemMediaPlayer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    invoke-static {}, Lcom/samsung/android/media/slowmo/SlowMoExport;->announceSave()V

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    const-string v0, "OnInitCompleteListener"

    invoke-direct {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->listen(Ljava/lang/String;)V

    const-string v0, "OnErrorListener"

    invoke-direct {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->listen(Ljava/lang/String;)V

    const-string v0, "OnPlaybackCompleteListener"

    invoke-direct {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->listen(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-class v1, Landroid/view/Surface;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setSurface"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mSurface:Landroid/view/Surface;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-class v1, Ljava/io/FileDescriptor;

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2, v3}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "init"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mIn:Ljava/io/FileDescriptor;

    iget-wide v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInOffset:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget-wide v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInLength:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private blacklist beginOffline()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    const-string v2, "video/avc"

    invoke-static {v2, v0, v1}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    const-string v1, "color-format"

    const v3, 0x7f420888

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    mul-int/2addr v1, v3

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    mul-int/2addr v1, v3

    int-to-double v3, v1

    const-wide v5, 0x3fd6978d4fdf3b64L    # 0.353

    mul-double/2addr v3, v5

    double-to-long v3, v3

    const-wide/32 v5, 0x16e3600

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    const-wide/32 v5, 0xf4240

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-int v1, v3

    const-string v3, "bitrate"

    invoke-virtual {v0, v3, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "bitrate-mode"

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "frame-rate"

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "i-frame-interval"

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "profile"

    const/16 v4, 0x8

    invoke-virtual {v0, v1, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v1, "level"

    const/16 v4, 0x1000

    invoke-virtual {v0, v1, v4}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-static {v2}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    new-instance v0, Landroid/media/MediaMuxer;

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOut:Ljava/io/FileDescriptor;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/media/MediaMuxer;-><init>(Ljava/io/FileDescriptor;I)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRotation:I

    invoke-virtual {v0, v1}, Landroid/media/MediaMuxer;->setOrientationHint(I)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrcCallUs:J

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/android/media/slowmo/SlowMoExport$4;

    invoke-direct {v1, p0}, Lcom/samsung/android/media/slowmo/SlowMoExport$4;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;)V

    const-string v2, "SlowMoExportDrain"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDrain:Ljava/lang/Thread;

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/android/media/slowmo/SlowMoExport$5;

    invoke-direct {v1, p0}, Lcom/samsung/android/media/slowmo/SlowMoExport$5;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;)V

    const-string v2, "SlowMoExportRender"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWorker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static blacklist call(Landroid/os/IBinder;ILandroid/os/Parcel;)Landroid/os/Parcel;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "render call "

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_7
    invoke-interface {p0, p1, p2, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_14

    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_10} :catch_2d
    .catchall {:try_start_7 .. :try_end_10} :catchall_2b

    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    return-object v1

    :cond_14
    :try_start_14
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " failed"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_2b} :catch_2d
    .catchall {:try_start_14 .. :try_end_2b} :catchall_2b

    :catchall_2b
    move-exception p0

    goto :goto_32

    :catch_2d
    move-exception p0

    :try_start_2e
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    throw p0
    :try_end_32
    .catchall {:try_start_2e .. :try_end_32} :catchall_2b

    :goto_32
    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V

    throw p0
.end method

.method private blacklist decodeSection(Ljava/nio/ByteBuffer;ILcom/samsung/android/media/slowmo/SlowMoExport$FrameSink;)I
    .registers 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v7, 0x0

    :try_start_8
    iget-object v2, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mIn:Ljava/io/FileDescriptor;

    iget-wide v3, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInOffset:J

    iget-wide v5, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInLength:J

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    const/4 v2, 0x0

    move v3, v2

    :goto_13
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v4
    :try_end_17
    .catchall {:try_start_8 .. :try_end_17} :catchall_12b

    const-string v5, "mime"

    if-ge v3, v4, :cond_34

    :try_start_1b
    invoke-virtual {v1, v3}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_31

    const-string v8, "video/"

    invoke-virtual {v6, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_31

    invoke-virtual {v1, v3}, Landroid/media/MediaExtractor;->selectTrack(I)V

    goto :goto_35

    :cond_31
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_34
    move-object v4, v7

    :goto_35
    if-eqz v4, :cond_123

    iget v3, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    int-to-long v8, v3

    const-wide/16 v10, 0x3e8

    mul-long/2addr v8, v10

    const-wide/16 v12, 0x1f4

    sub-long/2addr v8, v12

    iget v6, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    int-to-long v14, v6

    mul-long/2addr v14, v10

    add-long/2addr v12, v14

    move-wide/from16 v16, v10

    int-to-long v10, v3

    mul-long v10, v10, v16

    invoke-virtual {v1, v10, v11, v2}, Landroid/media/MediaExtractor;->seekTo(JI)V

    invoke-virtual {v4, v5}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v3
    :try_end_55
    .catchall {:try_start_1b .. :try_end_55} :catchall_12b

    :try_start_55
    const-string v5, "color-format"

    const v6, 0x7f420888

    invoke-virtual {v4, v5, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-virtual {v3, v4, v7, v7, v2}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {v3}, Landroid/media/MediaCodec;->start()V

    new-instance v4, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v4}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    move v5, v2

    move v6, v5

    :goto_6a
    iget-boolean v7, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStop:Z

    if-nez v7, :cond_117

    iget-boolean v7, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mCancelled:Z

    if-nez v7, :cond_117

    const-wide/16 v10, 0x1388

    if-nez v5, :cond_bc

    invoke-virtual {v3, v10, v11}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v7

    if-ltz v7, :cond_bc

    invoke-virtual {v3, v7}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v1, v10, v2}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v19

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v20
    :try_end_88
    .catchall {:try_start_55 .. :try_end_88} :catchall_120

    if-ltz v19, :cond_a4

    const-wide/32 v10, 0xf4434

    add-long/2addr v10, v14

    cmp-long v10, v20, v10

    if-lez v10, :cond_93

    goto :goto_a4

    :cond_93
    const/16 v18, 0x0

    const/16 v22, 0x0

    move-object/from16 v16, v3

    move/from16 v17, v7

    :try_start_9b
    invoke-virtual/range {v16 .. v22}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->advance()Z

    move-object/from16 v7, v16

    goto :goto_bd

    :cond_a4
    :goto_a4
    move-object/from16 v16, v3

    move/from16 v17, v7

    const-wide/16 v20, 0x0

    const/16 v22, 0x4

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-virtual/range {v16 .. v22}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_b3
    .catchall {:try_start_9b .. :try_end_b3} :catchall_b7

    move-object/from16 v7, v16

    const/4 v5, 0x1

    goto :goto_bd

    :catchall_b7
    move-exception v0

    move-object/from16 v7, v16

    goto/16 :goto_12c

    :cond_bc
    move-object v7, v3

    :goto_bd
    const-wide/16 v10, 0x1388

    :try_start_bf
    invoke-virtual {v7, v4, v10, v11}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v3

    if-gez v3, :cond_c7

    move-object v3, v7

    goto :goto_6a

    :cond_c7
    iget v10, v4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v10, v10, 0x4

    if-eqz v10, :cond_d0

    const/16 v23, 0x1

    goto :goto_d2

    :cond_d0
    move/from16 v23, v2

    :goto_d2
    iget v10, v4, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v10, :cond_fb

    iget-wide v10, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v10, v10, v8

    if-ltz v10, :cond_fb

    iget-wide v10, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    cmp-long v10, v10, v12

    if-gtz v10, :cond_fb

    invoke-virtual {v7, v3}, Landroid/media/MediaCodec;->getOutputImage(I)Landroid/media/Image;

    move-result-object v10

    rem-int/lit8 v11, v6, 0x4

    mul-int v11, v11, p2

    move-object/from16 v2, p1

    invoke-direct {v0, v10, v2, v11}, Lcom/samsung/android/media/slowmo/SlowMoExport;->toNv12(Landroid/media/Image;Ljava/nio/ByteBuffer;I)V

    invoke-virtual {v10}, Landroid/media/Image;->close()V

    add-int/lit8 v10, v6, 0x1

    move-object/from16 v11, p3

    invoke-interface {v11, v6}, Lcom/samsung/android/media/slowmo/SlowMoExport$FrameSink;->frame(I)V

    move v6, v10

    goto :goto_ff

    :cond_fb
    move-object/from16 v2, p1

    move-object/from16 v11, p3

    :goto_ff
    const/4 v10, 0x0

    invoke-virtual {v7, v3, v10}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    if-nez v23, :cond_110

    iget-wide v10, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J
    :try_end_107
    .catchall {:try_start_bf .. :try_end_107} :catchall_12b

    cmp-long v3, v10, v12

    if-lez v3, :cond_10c

    goto :goto_110

    :cond_10c
    move-object v3, v7

    const/4 v2, 0x0

    goto/16 :goto_6a

    :cond_110
    :goto_110
    :try_start_110
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V
    :try_end_113
    .catchall {:try_start_110 .. :try_end_113} :catchall_113

    :catchall_113
    invoke-static {v7}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    return v6

    :cond_117
    move-object v7, v3

    :try_start_118
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "stopped"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_120
    move-exception v0

    move-object v7, v3

    goto :goto_12c

    :cond_123
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "no video track"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_12b
    .catchall {:try_start_118 .. :try_end_12b} :catchall_12b

    :catchall_12b
    move-exception v0

    :goto_12c
    :try_start_12c
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V
    :try_end_12f
    .catchall {:try_start_12c .. :try_end_12f} :catchall_12f

    :catchall_12f
    invoke-static {v7}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    throw v0
.end method

.method private blacklist dequeueInput()I
    .registers 4

    :cond_0
    iget-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStop:Z

    if-nez v0, :cond_13

    iget-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mCancelled:Z

    if-nez v0, :cond_13

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    const-wide/16 v1, 0x2710

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v0

    if-ltz v0, :cond_0

    return v0

    :cond_13
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "stopped"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist drain()V
    .registers 13

    new-instance v0, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v0}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    :cond_5
    :goto_5
    :try_start_5
    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    const-wide/16 v2, 0x4e20

    invoke-virtual {v1, v0, v2, v3}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v1

    const/4 v2, -0x2

    if-ne v1, v2, :cond_30

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v1

    iput v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mTrack:I

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioFormat:Landroid/media/MediaFormat;

    if-eqz v1, :cond_2a

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2, v1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result v1

    iput v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioTrack:I

    :cond_2a
    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v1}, Landroid/media/MediaMuxer;->start()V

    goto :goto_5

    :cond_30
    if-gez v1, :cond_38

    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDone:Z

    if-eqz v1, :cond_5

    goto/16 :goto_fa

    :cond_38
    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget v3, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v3, v3, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_48

    move v3, v5

    goto :goto_49

    :cond_48
    move v3, v4

    :goto_49
    iget v6, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/2addr v6, v5

    if-eqz v6, :cond_50

    move v6, v5

    goto :goto_51

    :cond_50
    move v6, v4

    :goto_51
    if-nez v3, :cond_eb

    iget v3, v0, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v3, :cond_eb

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mTrack:I

    if-ltz v3, :cond_eb

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    iput-wide v7, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mLastFrameAt:J

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    iget v7, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mExpected:I

    if-lt v3, v7, :cond_69

    goto/16 :goto_eb

    :cond_69
    iget-wide v7, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-wide v9, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrcCallUs:J

    cmp-long v3, v7, v9

    if-ltz v3, :cond_e6

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDropped:I

    iget v7, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mSkip:I

    if-lt v3, v7, :cond_e6

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    if-nez v3, :cond_7e

    if-nez v6, :cond_7e

    goto :goto_e6

    :cond_7e
    iget-wide v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mLastPtsUs:J

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-ltz v3, :cond_a2

    iget-wide v6, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-wide v10, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mLastPtsUs:J

    sub-long/2addr v6, v10

    iget-wide v10, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J

    long-to-float v3, v10

    iget v10, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRate:F

    mul-float/2addr v3, v10

    iget v10, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    div-float/2addr v3, v10

    const v10, 0x3fcccccd    # 1.6f

    mul-float/2addr v3, v10

    float-to-long v10, v3

    cmp-long v3, v6, v10

    if-lez v3, :cond_a2

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mGaps:I

    add-int/2addr v3, v5

    iput v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mGaps:I

    :cond_a2
    iget-wide v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFirstPtsUs:J

    cmp-long v3, v6, v8

    if-gez v3, :cond_ac

    iget-wide v6, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iput-wide v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFirstPtsUs:J

    :cond_ac
    iget-wide v6, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iput-wide v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mLastPtsUs:J

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    int-to-long v6, v3

    iget-wide v8, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J

    mul-long/2addr v6, v8

    iput-wide v6, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-object v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    iget v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mTrack:I

    invoke-virtual {v3, v6, v2, v0}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    add-int/2addr v2, v5

    iput v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    int-to-long v2, v2

    iget-wide v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J

    mul-long/2addr v2, v6

    invoke-direct {p0, v2, v3}, Lcom/samsung/android/media/slowmo/SlowMoExport;->writeAudio(J)V

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mExpected:I

    if-ne v2, v3, :cond_eb

    iget-boolean v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStopping:Z

    if-nez v2, :cond_eb

    iput-boolean v5, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStopping:Z

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iput v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPositionMs:I

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/samsung/android/media/slowmo/SlowMoExport$3;

    invoke-direct {v3, p0}, Lcom/samsung/android/media/slowmo/SlowMoExport$3;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_eb

    :cond_e6
    :goto_e6
    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDropped:I

    add-int/2addr v2, v5

    iput v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDropped:I

    :cond_eb
    :goto_eb
    iget v2, v0, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_f2

    goto :goto_f3

    :cond_f2
    move v5, v4

    :goto_f3
    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v2, v1, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    if-eqz v5, :cond_5

    :goto_fa
    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J

    mul-long/2addr v0, v2

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->writeAudio(J)V
    :try_end_103
    .catchall {:try_start_5 .. :try_end_103} :catchall_104

    return-void

    :catchall_104
    move-exception v0

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;

    if-nez v1, :cond_124

    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDone:Z

    if-nez v1, :cond_124

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "encoder: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;

    const-string p0, "SlowMoRouter"

    const-string v1, "save: encoder/muxer thread"

    invoke-static {p0, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_124
    return-void
.end method

.method private blacklist encodeFrame(Ljava/nio/ByteBuffer;I)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->dequeueInput()I

    move-result v2

    iget-object v3, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v3, v2}, Landroid/media/MediaCodec;->getInputImage(I)Landroid/media/Image;

    move-result-object v3

    if-eqz v3, :cond_cd

    invoke-virtual {v3}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v3

    iget v4, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v5, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    new-array v6, v4, [B

    const/4 v7, 0x0

    aget-object v8, v3, v7

    invoke-virtual {v8}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v8

    aget-object v9, v3, v7

    invoke-virtual {v9}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v9

    move v10, v7

    :goto_28
    if-ge v10, v5, :cond_3f

    mul-int v11, v10, v4

    add-int v11, p2, v11

    invoke-virtual {v1, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v6, v7, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    mul-int v11, v10, v9

    invoke-virtual {v8, v11}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v8, v6, v7, v4}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    add-int/lit8 v10, v10, 0x1

    goto :goto_28

    :cond_3f
    const/4 v6, 0x1

    aget-object v8, v3, v6

    invoke-virtual {v8}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v8

    const/4 v9, 0x2

    aget-object v10, v3, v9

    invoke-virtual {v10}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v10

    aget-object v11, v3, v6

    invoke-virtual {v11}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v11

    aget-object v12, v3, v6

    invoke-virtual {v12}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v12

    aget-object v13, v3, v9

    invoke-virtual {v13}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v13

    aget-object v3, v3, v9

    invoke-virtual {v3}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v3

    mul-int v14, v4, v5

    add-int v15, p2, v14

    move/from16 v16, v6

    move v6, v7

    :goto_6c
    div-int/lit8 v7, v5, 0x2

    if-ge v6, v7, :cond_b0

    const/4 v7, 0x0

    :goto_71
    move/from16 v17, v9

    div-int/lit8 v9, v4, 0x2

    if-ge v7, v9, :cond_a7

    mul-int v9, v6, v11

    mul-int v18, v7, v12

    add-int v9, v9, v18

    mul-int v18, v6, v4

    add-int v18, v15, v18

    mul-int/lit8 v19, v7, 0x2

    move/from16 v20, v2

    add-int v2, v18, v19

    move/from16 v18, v3

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v3

    invoke-virtual {v8, v9, v3}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    mul-int v3, v6, v13

    mul-int v9, v7, v18

    add-int/2addr v3, v9

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    invoke-virtual {v10, v3, v2}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v7, v7, 0x1

    move/from16 v9, v17

    move/from16 v3, v18

    move/from16 v2, v20

    goto :goto_71

    :cond_a7
    move/from16 v20, v2

    move/from16 v18, v3

    add-int/lit8 v6, v6, 0x1

    move/from16 v9, v17

    goto :goto_6c

    :cond_b0
    move/from16 v20, v2

    move/from16 v17, v9

    iget-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    mul-int/lit8 v14, v14, 0x3

    div-int/lit8 v3, v14, 0x2

    iget v2, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mQueued:I

    add-int/lit8 v4, v2, 0x1

    iput v4, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mQueued:I

    int-to-long v4, v2

    iget-wide v6, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J

    mul-long/2addr v4, v6

    const/4 v6, 0x0

    const/4 v2, 0x0

    move-object v0, v1

    move/from16 v1, v20

    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    return-void

    :cond_cd
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "encoder gives no input image"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist finish(ZLjava/lang/String;)V
    .registers 9

    iget-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDone:Z

    if-eqz v0, :cond_6

    goto/16 :goto_1bc

    :cond_6
    :try_start_6
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string v1, "release"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_18
    .catchall {:try_start_6 .. :try_end_18} :catchall_18

    :catchall_18
    :cond_18
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWorker:Ljava/lang/Thread;

    const/4 v1, 0x1

    if-eqz v0, :cond_30

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWorker:Ljava/lang/Thread;

    if-eq v0, v2, :cond_30

    if-nez p1, :cond_29

    iput-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStop:Z

    :cond_29
    :try_start_29
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWorker:Ljava/lang/Thread;

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_30
    .catch Ljava/lang/InterruptedException; {:try_start_29 .. :try_end_30} :catch_30

    :catch_30
    :cond_30
    :try_start_30
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Landroid/media/MediaCodec;->signalEndOfInputStream()V
    :try_end_37
    .catchall {:try_start_30 .. :try_end_37} :catchall_37

    :catchall_37
    :cond_37
    :try_start_37
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDrain:Ljava/lang/Thread;

    if-eqz v0, :cond_40

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v2, v3}, Ljava/lang/Thread;->join(J)V
    :try_end_40
    .catch Ljava/lang/InterruptedException; {:try_start_37 .. :try_end_40} :catch_40

    :catch_40
    :cond_40
    const/4 v0, 0x0

    if-eqz p1, :cond_6f

    iget-boolean p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mCancelled:Z

    if-eqz p1, :cond_4b

    const-string p1, "cancelled"

    :goto_49
    move-object p2, p1

    goto :goto_6a

    :cond_4b
    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWorker:Ljava/lang/Thread;

    if-eqz p1, :cond_5a

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_5a

    iput-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStop:Z

    const-string p1, "offline render timeout"

    goto :goto_49

    :cond_5a
    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDrain:Ljava/lang/Thread;

    if-eqz p1, :cond_67

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_67

    const-string p1, "encoder drain timeout"

    goto :goto_49

    :cond_67
    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;

    goto :goto_49

    :goto_6a
    if-nez p2, :cond_6e

    move p1, v1

    goto :goto_6f

    :cond_6e
    move p1, v0

    :cond_6f
    :goto_6f
    iput-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDone:Z

    :try_start_71
    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mTrack:I

    if-ltz v2, :cond_8c

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v2}, Landroid/media/MediaMuxer;->stop()V
    :try_end_7a
    .catchall {:try_start_71 .. :try_end_7a} :catchall_7b

    goto :goto_8d

    :catchall_7b
    move-exception p1

    if-nez p2, :cond_8c

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "muxer: "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_8c
    move p1, v0

    :goto_8d
    :try_start_8d
    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    if-eqz v2, :cond_94

    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_94
    .catchall {:try_start_8d .. :try_end_94} :catchall_94

    :catchall_94
    :cond_94
    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    invoke-static {v2}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    :try_start_99
    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mSurface:Landroid/view/Surface;

    if-eqz v2, :cond_a0

    invoke-virtual {v2}, Landroid/view/Surface;->release()V
    :try_end_a0
    .catchall {:try_start_99 .. :try_end_a0} :catchall_a0

    :catchall_a0
    :cond_a0
    iget-boolean v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOffline:Z

    if-eqz v2, :cond_a7

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mExpected:I

    goto :goto_bd

    :cond_a7
    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    iget v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    int-to-long v4, v4

    mul-long/2addr v2, v4

    iget v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    int-to-long v4, v4

    mul-long/2addr v2, v4

    const-wide/16 v4, 0x3e9

    div-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_bd
    if-eqz p1, :cond_e1

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    if-ge v2, v1, :cond_e1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "only "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " of "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " frames"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_e2

    :cond_e1
    move v0, p1

    :goto_e2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "save: neural x"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "x"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".."

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ms -> "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " frames (expected "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDropped:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " before the section ("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mSkip:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " pre-roll), "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mGaps:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " gaps, "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOffline:Z

    if-eqz v1, :cond_15a

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "offline: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOfflineNote:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_169

    :cond_15a
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "played at "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_169
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNote:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") in "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mT0:J

    sub-long/2addr v1, v3

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_193

    const-string v1, "ok"

    goto :goto_1a1

    :cond_193
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "FAILED "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1a1
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "SlowMoRouter"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->quitSafely()Z

    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseWakeLock()V

    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mListener:Lcom/samsung/android/media/slowmo/SlowMoExport$Listener;

    if-eqz p1, :cond_1bc

    invoke-interface {p1, p0, v0, p2}, Lcom/samsung/android/media/slowmo/SlowMoExport$Listener;->onFinished(Lcom/samsung/android/media/slowmo/SlowMoExport;ZLjava/lang/String;)V

    :cond_1bc
    :goto_1bc
    return-void
.end method

.method private static blacklist intProperty(Ljava/lang/String;I)I
    .registers 6

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getInt"

    const-class v2, Ljava/lang/String;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_27
    .catchall {:try_start_0 .. :try_end_27} :catchall_28

    return p0

    :catchall_28
    return p1
.end method

.method private static blacklist key(II)J
    .registers 4

    int-to-long v0, p0

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    int-to-long p0, p1

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private blacklist listen(Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "com.samsung.android.media.SemMediaPlayer$"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "set"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-static {v2, v0, p0}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static blacklist main([Ljava/lang/String;)V
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    new-instance v1, Ljava/io/FileInputStream;

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-direct {v1, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/FileOutputStream;

    const/4 v4, 0x1

    aget-object v5, v0, v4

    invoke-direct {v3, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v5

    sput-object v5, Lcom/samsung/android/media/slowmo/SlowMoExport;->sKeep:Ljava/lang/Object;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    new-instance v7, Lcom/samsung/android/media/slowmo/SlowMoExport;

    invoke-virtual {v1}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v8

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v13

    const/4 v1, 0x2

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v14

    const/4 v1, 0x3

    aget-object v1, v0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    array-length v1, v0

    const/4 v3, 0x4

    if-le v1, v3, :cond_42

    aget-object v1, v0, v3

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    goto :goto_44

    :cond_42
    const/high16 v1, 0x3e800000    # 0.25f

    :goto_44
    move/from16 v16, v1

    new-instance v1, Lcom/samsung/android/media/slowmo/SlowMoExport$8;

    invoke-direct {v1, v5, v6}, Lcom/samsung/android/media/slowmo/SlowMoExport$8;-><init>(J)V

    const-string v3, "SLOWMO_EXPORT_OFFLINE"

    invoke-static {v3}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_56

    move/from16 v18, v4

    goto :goto_58

    :cond_56
    move/from16 v18, v2

    :goto_58
    const-wide/16 v9, 0x0

    const-wide v11, 0x7ffffffffffffffL

    move-object/from16 v17, v1

    invoke-direct/range {v7 .. v18}, Lcom/samsung/android/media/slowmo/SlowMoExport;-><init>(Ljava/io/FileDescriptor;JJLjava/io/FileDescriptor;IIFLcom/samsung/android/media/slowmo/SlowMoExport$Listener;Z)V

    array-length v1, v0

    const/4 v2, 0x6

    if-le v1, v2, :cond_70

    aget-object v1, v0, v2

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    sput v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->sPlaybackFactor:F

    :cond_70
    array-length v1, v0

    const/4 v2, 0x7

    if-le v1, v2, :cond_7e

    aget-object v1, v0, v2

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    sput-boolean v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->sAudio:Z

    :cond_7e
    invoke-virtual {v7}, Lcom/samsung/android/media/slowmo/SlowMoExport;->start()V

    array-length v1, v0

    const/4 v2, 0x5

    if-le v1, v2, :cond_a5

    aget-object v1, v0, v2

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_a5

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/samsung/android/media/slowmo/SlowMoExport$9;

    invoke-direct {v3, v7}, Lcom/samsung/android/media/slowmo/SlowMoExport$9;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;)V

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    int-to-long v4, v0

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_a5
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/samsung/android/media/slowmo/SlowMoExport$10;

    invoke-direct {v1, v7}, Lcom/samsung/android/media/slowmo/SlowMoExport$10;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method

.method private static blacklist mean3([F)[F
    .registers 9

    array-length v0, p0

    new-array v0, v0, [F

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    array-length v3, p0

    if-ge v2, v3, :cond_27

    add-int/lit8 v3, v2, -0x1

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    array-length v4, p0

    add-int/lit8 v5, v2, 0x2

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v5, 0x0

    move v6, v3

    :goto_17
    if-ge v6, v4, :cond_1f

    aget v7, p0, v6

    add-float/2addr v5, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_17

    :cond_1f
    sub-int/2addr v4, v3

    int-to-float v3, v4

    div-float/2addr v5, v3

    aput v5, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_27
    return-object v0
.end method

.method private static blacklist median5([F)[F
    .registers 7

    array-length v0, p0

    new-array v0, v0, [F

    const/4 v1, 0x0

    move v2, v1

    :goto_5
    array-length v3, p0

    if-ge v2, v3, :cond_3d

    add-int/lit8 v3, v2, -0x2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    array-length v4, p0

    add-int/lit8 v5, v2, 0x3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {p0, v3, v4}, Ljava/util/Arrays;->copyOfRange([FII)[F

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->sort([F)V

    array-length v4, v3

    rem-int/lit8 v4, v4, 0x2

    const/4 v5, 0x1

    if-ne v4, v5, :cond_28

    array-length v4, v3

    div-int/lit8 v4, v4, 0x2

    aget v3, v3, v4

    goto :goto_38

    :cond_28
    array-length v4, v3

    div-int/lit8 v4, v4, 0x2

    sub-int/2addr v4, v5

    aget v4, v3, v4

    array-length v5, v3

    div-int/lit8 v5, v5, 0x2

    aget v3, v3, v5

    add-float/2addr v4, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v4, v3

    :goto_38
    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_3d
    return-object v0
.end method

.method private blacklist openSession(Landroid/os/SharedMemory;)Landroid/os/IBinder;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "android.os.ServiceManager"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "checkService"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "SLOWMO_EXPORT_SERVICE"

    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1f

    invoke-static {v1}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_21

    :cond_1f
    const-string v1, "vendor.samsung.hardware.media.mpp.ISehMppStore/secvfrc"

    :goto_21
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    if-eqz v0, :cond_9a

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    const/4 v4, 0x0

    :try_start_3b
    invoke-virtual {p1, v1, v4}, Landroid/os/SharedMemory;->writeToParcel(Landroid/os/Parcel;I)V

    invoke-virtual {v1, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    invoke-virtual {v1}, Landroid/os/Parcel;->readFileDescriptor()Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    const-string v5, "vendor.samsung.hardware.media.mpp.ISehMppStore"

    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeInt(I)V

    iget v5, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    invoke-virtual {v2, v5}, Landroid/os/Parcel;->writeInt(I)V

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    invoke-virtual {v2, p0}, Landroid/os/Parcel;->writeInt(I)V

    const/16 p0, 0xc

    invoke-virtual {v2, p0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v2, p1, v4}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V

    const p0, 0x10003

    invoke-interface {v0, p0, v2, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_87

    invoke-virtual {v3}, Landroid/os/Parcel;->readException()V

    invoke-virtual {v3}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0
    :try_end_73
    .catchall {:try_start_3b .. :try_end_73} :catchall_8f

    if-eqz p0, :cond_7f

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    return-object p0

    :cond_7f
    :try_start_7f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "render session: no session"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_87
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "render session: transaction failed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_8f
    .catchall {:try_start_7f .. :try_end_8f} :catchall_8f

    :catchall_8f
    move-exception p0

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    throw p0

    :cond_9a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "no neural service"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private blacklist prepareAudio()V
    .registers 53
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "audio/mp4a-latm"

    const-string v2, "pcm-encoding"

    const-string v3, "channel-count"

    const-string v4, "sample-rate"

    new-instance v5, Landroid/media/MediaExtractor;

    invoke-direct {v5}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v11, 0x0

    :try_start_10
    iget-object v6, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mIn:Ljava/io/FileDescriptor;

    iget-wide v7, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInOffset:J

    iget-wide v9, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInLength:J

    invoke-virtual/range {v5 .. v10}, Landroid/media/MediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    const/4 v6, 0x0

    move v7, v6

    :goto_1b
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v8
    :try_end_1f
    .catchall {:try_start_10 .. :try_end_1f} :catchall_4be

    const-string v9, "mime"

    if-ge v7, v8, :cond_3c

    :try_start_23
    invoke-virtual {v5, v7}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v8

    invoke-virtual {v8, v9}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_39

    const-string v12, "audio/"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_39

    invoke-virtual {v5, v7}, Landroid/media/MediaExtractor;->selectTrack(I)V

    goto :goto_3d

    :cond_39
    add-int/lit8 v7, v7, 0x1

    goto :goto_1b

    :cond_3c
    move-object v8, v11

    :goto_3d
    if-nez v8, :cond_4d

    const-string v1, "no audio track in the source"

    iput-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNote:Ljava/lang/String;
    :try_end_43
    .catchall {:try_start_23 .. :try_end_43} :catchall_4be

    :try_start_43
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_46

    :catchall_46
    invoke-static {v11}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    invoke-static {v11}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    return-void

    :cond_4d
    :try_start_4d
    iget v7, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    int-to-long v12, v7

    const-wide/16 v14, 0x3e8

    mul-long/2addr v12, v14

    iget v7, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    move-wide/from16 v16, v14

    int-to-long v14, v7

    mul-long v14, v14, v16

    invoke-virtual {v5, v12, v13, v6}, Landroid/media/MediaExtractor;->seekTo(JI)V

    invoke-virtual {v8, v9}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v7
    :try_end_65
    .catchall {:try_start_4d .. :try_end_65} :catchall_4be

    :try_start_65
    invoke-virtual {v7, v8, v11, v11, v6}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {v7}, Landroid/media/MediaCodec;->start()V

    invoke-virtual {v8, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_78
    .catchall {:try_start_65 .. :try_end_78} :catchall_4b4

    :try_start_78
    new-instance v11, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v11}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v26
    :try_end_81
    .catchall {:try_start_78 .. :try_end_81} :catchall_4ac

    move-object/from16 v18, v7

    const/16 v29, 0x0

    const/16 v30, 0x0

    const-wide/16 v31, 0x0

    :goto_89
    const-wide/32 v35, 0xf4240

    move/from16 v37, v8

    const/16 v38, 0x4

    const-wide/16 v7, 0x1388

    if-nez v29, :cond_1e3

    :try_start_94
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v19
    :try_end_98
    .catchall {:try_start_94 .. :try_end_98} :catchall_1d9

    sub-long v19, v19, v26

    const-wide/16 v21, 0x1f40

    cmp-long v19, v19, v21

    if-gez v19, :cond_1e3

    if-nez v30, :cond_f0

    move-wide/from16 v41, v12

    move-object/from16 v6, v18

    :try_start_a6
    invoke-virtual {v6, v7, v8}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v12

    if-ltz v12, :cond_f4

    invoke-virtual {v6, v12}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v13

    const/4 v7, 0x0

    invoke-virtual {v5, v13, v7}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v21

    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v22
    :try_end_b9
    .catchall {:try_start_a6 .. :try_end_b9} :catchall_1d7

    if-ltz v21, :cond_dc

    const-wide/32 v7, 0x186a0

    add-long/2addr v7, v14

    cmp-long v7, v22, v7

    if-lez v7, :cond_c4

    goto :goto_dc

    :cond_c4
    const/16 v20, 0x0

    const/16 v24, 0x0

    move-object/from16 v18, v6

    move/from16 v19, v12

    :try_start_cc
    invoke-virtual/range {v18 .. v24}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    invoke-virtual {v5}, Landroid/media/MediaExtractor;->advance()Z
    :try_end_d2
    .catchall {:try_start_cc .. :try_end_d2} :catchall_d3

    goto :goto_f2

    :catchall_d3
    move-exception v0

    move-object/from16 v11, v18

    const/16 v25, 0x0

    move-object/from16 v18, v5

    goto/16 :goto_4c3

    :cond_dc
    :goto_dc
    move-object/from16 v18, v6

    move/from16 v19, v12

    const-wide/16 v22, 0x0

    const/16 v24, 0x4

    const/16 v20, 0x0

    const/16 v21, 0x0

    :try_start_e8
    invoke-virtual/range {v18 .. v24}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_eb
    .catchall {:try_start_e8 .. :try_end_eb} :catchall_1d9

    move-object/from16 v6, v18

    const/16 v30, 0x1

    goto :goto_f4

    :cond_f0
    move-wide/from16 v41, v12

    :goto_f2
    move-object/from16 v6, v18

    :cond_f4
    :goto_f4
    const-wide/16 v7, 0x1388

    :try_start_f6
    invoke-virtual {v6, v11, v7, v8}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v7

    const/4 v8, -0x2

    if-ne v7, v8, :cond_12e

    invoke-virtual {v6}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v3}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v7, v2}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_11f

    invoke-virtual {v7, v2}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v7

    const/4 v12, 0x2

    if-ne v7, v12, :cond_117

    goto :goto_11f

    :cond_117
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "PCM is not 16 bit"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11f
    :goto_11f
    move/from16 v18, v9

    move v9, v8

    move/from16 v8, v18

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move-object/from16 v19, v4

    move-object/from16 v18, v5

    goto/16 :goto_1c9

    :cond_12e
    if-ltz v7, :cond_1bf

    iget v8, v11, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v8, :cond_1a1

    iget-wide v12, v11, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget v8, v11, Landroid/media/MediaCodec$BufferInfo;->size:I

    mul-int/lit8 v18, v37, 0x2

    div-int v8, v8, v18

    sub-long v18, v41, v12

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    int-to-long v2, v9

    mul-long v18, v18, v2

    move-wide/from16 v22, v2

    div-long v2, v18, v35
    :try_end_149
    .catchall {:try_start_f6 .. :try_end_149} :catchall_1d7

    move-object/from16 v19, v4

    move-object/from16 v18, v5

    const-wide/16 v4, 0x0

    :try_start_14f
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    int-to-long v3, v8

    sub-long v43, v14, v12

    mul-long v43, v43, v22

    move-wide/from16 v22, v12

    div-long v12, v43, v35

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    if-le v3, v2, :cond_1a9

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    if-nez v4, :cond_182

    cmp-long v4, v22, v41

    if-lez v4, :cond_182

    sub-long v12, v22, v41

    long-to-double v4, v12

    int-to-double v12, v9

    mul-double/2addr v4, v12

    iget v8, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRate:F

    float-to-double v12, v8

    const-wide v22, 0x412e848000000000L    # 1000000.0

    mul-double v12, v12, v22

    div-double/2addr v4, v12

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v31

    :cond_182
    sub-int/2addr v3, v2

    const/16 v40, 0x2

    mul-int/lit8 v3, v3, 0x2

    mul-int v3, v3, v37

    new-array v4, v3, [B

    invoke-virtual {v6, v7}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    iget v8, v11, Landroid/media/MediaCodec$BufferInfo;->offset:I

    mul-int/lit8 v2, v2, 0x2

    mul-int v2, v2, v37

    add-int/2addr v8, v2

    invoke-virtual {v5, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    invoke-virtual {v10, v4, v2, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1a9

    :cond_1a1
    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move-object/from16 v19, v4

    move-object/from16 v18, v5

    :cond_1a9
    :goto_1a9
    iget v2, v11, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v2, v2, 0x4

    if-eqz v2, :cond_1b2

    const/16 v39, 0x1

    goto :goto_1b4

    :cond_1b2
    const/16 v39, 0x0

    :goto_1b4
    const/4 v2, 0x0

    invoke-virtual {v6, v7, v2}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V
    :try_end_1b8
    .catchall {:try_start_14f .. :try_end_1b8} :catchall_1bd

    move/from16 v8, v37

    move/from16 v29, v39

    goto :goto_1c9

    :catchall_1bd
    move-exception v0

    goto :goto_1de

    :cond_1bf
    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move-object/from16 v19, v4

    move-object/from16 v18, v5

    move/from16 v8, v37

    :goto_1c9
    move-object/from16 v5, v18

    move-object/from16 v4, v19

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    move-wide/from16 v12, v41

    move-object/from16 v18, v6

    goto/16 :goto_89

    :catchall_1d7
    move-exception v0

    goto :goto_1dc

    :catchall_1d9
    move-exception v0

    move-object/from16 v6, v18

    :goto_1dc
    move-object/from16 v18, v5

    :goto_1de
    move-object v11, v6

    :goto_1df
    const/16 v25, 0x0

    goto/16 :goto_4c3

    :cond_1e3
    move-object/from16 v6, v18

    move-object/from16 v18, v5

    if-eqz v29, :cond_49e

    :try_start_1e9
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2
    :try_end_1ed
    .catchall {:try_start_1e9 .. :try_end_1ed} :catchall_49a

    move/from16 v8, v37

    const/4 v3, 0x1

    if-lt v8, v3, :cond_469

    const/4 v12, 0x2

    if-gt v8, v12, :cond_469

    :try_start_1f5
    array-length v3, v2

    mul-int v4, v9, v8

    div-int/lit8 v4, v4, 0x5

    if-ge v3, v4, :cond_1fe

    goto/16 :goto_469

    :cond_1fe
    array-length v3, v2

    div-int/2addr v3, v12

    new-array v4, v3, [S

    invoke-static {v2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    sget-object v5, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/nio/ShortBuffer;->get([S)Ljava/nio/ShortBuffer;

    div-int/2addr v3, v8

    iget v2, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mExpected:I

    int-to-long v12, v2

    iget-wide v14, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J

    mul-long/2addr v12, v14

    int-to-long v14, v9

    mul-long/2addr v12, v14

    div-long v12, v12, v35

    iget v2, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iget v5, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I
    :try_end_222
    .catchall {:try_start_1f5 .. :try_end_222} :catchall_462

    sub-int/2addr v2, v5

    move-object v7, v6

    int-to-long v5, v2

    mul-long/2addr v5, v14

    :try_start_226
    div-long v5, v5, v16

    move-wide/from16 v19, v5

    move-wide/from16 v21, v12

    move-wide/from16 v5, v31

    long-to-double v12, v5

    iget v2, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRate:F

    move-wide/from16 v23, v5

    float-to-double v5, v2

    mul-double/2addr v12, v5

    invoke-static {v12, v13}, Ljava/lang/Math;->round(D)J

    move-result-wide v5
    :try_end_239
    .catchall {:try_start_226 .. :try_end_239} :catchall_45e

    sub-long v5, v19, v5

    sub-long v12, v21, v23

    const-wide/16 v33, 0x0

    cmp-long v2, v12, v33

    if-lez v2, :cond_25b

    move-wide/from16 v19, v5

    int-to-long v5, v3

    sub-long v5, v5, v19

    :try_start_248
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(J)J

    move-result-wide v5

    const-wide/16 v21, 0x32

    div-long v19, v19, v21
    :try_end_250
    .catchall {:try_start_248 .. :try_end_250} :catchall_258

    cmp-long v2, v5, v19

    if-gtz v2, :cond_25b

    long-to-double v5, v12

    int-to-double v12, v3

    div-double/2addr v5, v12

    goto :goto_262

    :catchall_258
    move-exception v0

    move-object v11, v7

    goto :goto_1df

    :cond_25b
    :try_start_25b
    iget v2, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRate:F

    float-to-double v5, v2

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    div-double v5, v12, v5

    :goto_262
    invoke-static {v4, v8, v9, v5, v6}, Lcom/samsung/android/media/slowmo/TimeStretch;->stretch([SIID)[S

    move-result-object v2

    invoke-static {v1, v9, v8}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v4

    const-string v5, "aac-profile"

    const/4 v12, 0x2

    invoke-virtual {v4, v5, v12}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v5, "bitrate"

    const v6, 0xfa00

    mul-int/2addr v6, v8

    invoke-virtual {v4, v5, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    const-string v5, "max-input-size"

    const/16 v6, 0x4000

    invoke-virtual {v4, v5, v6}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    invoke-static {v1}, Landroid/media/MediaCodec;->createEncoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1
    :try_end_284
    .catchall {:try_start_25b .. :try_end_284} :catchall_45e

    const/4 v5, 0x1

    const/4 v6, 0x0

    :try_start_286
    invoke-virtual {v1, v4, v6, v6, v5}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V

    const-wide/16 v33, 0x0

    cmp-long v4, v23, v33

    if-nez v4, :cond_294

    const/4 v4, 0x0

    goto :goto_298

    :cond_294
    mul-int/lit16 v4, v8, 0x1000

    new-array v4, v4, [S

    :goto_298
    array-length v5, v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    move-wide/from16 v20, v12

    move-wide/from16 v12, v23

    const/4 v6, 0x0

    const/4 v10, 0x0

    const/16 v19, 0x0

    :goto_2a5
    if-nez v19, :cond_3d0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v22
    :try_end_2ab
    .catchall {:try_start_286 .. :try_end_2ab} :catchall_457

    sub-long v22, v22, v20

    const-wide/16 v26, 0x3a98

    cmp-long v22, v22, v26

    if-gez v22, :cond_3d0

    if-nez v10, :cond_33b

    move-object/from16 v24, v7

    move-wide/from16 v22, v14

    const-wide/16 v14, 0x1388

    :try_start_2bb
    invoke-virtual {v1, v14, v15}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v7

    if-ltz v7, :cond_333

    invoke-virtual {v1, v7}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v10

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/ByteBuffer;

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v14

    mul-int/lit8 v15, v8, 0x2

    div-int/2addr v14, v15

    const/16 v15, 0x1000

    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    move-result v14

    move/from16 v46, v7

    move/from16 v37, v8

    int-to-long v7, v14

    invoke-static {v12, v13, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    sub-int v8, v5, v6

    sub-int/2addr v14, v7

    mul-int v14, v14, v37

    invoke-static {v8, v14}, Ljava/lang/Math;->min(II)I

    move-result v8

    mul-int v14, v7, v37

    add-int v15, v14, v8

    mul-long v26, v33, v35

    div-long v49, v26, v22
    :try_end_2f0
    .catchall {:try_start_2bb .. :try_end_2f0} :catchall_338

    move-object/from16 v45, v1

    :try_start_2f2
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v10, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1
    :try_end_2fc
    .catchall {:try_start_2f2 .. :try_end_2fc} :catchall_32e

    if-lez v7, :cond_30a

    const/4 v10, 0x0

    :try_start_2ff
    invoke-virtual {v1, v4, v10, v14}, Ljava/nio/ShortBuffer;->put([SII)Ljava/nio/ShortBuffer;
    :try_end_302
    .catchall {:try_start_2ff .. :try_end_302} :catchall_303

    goto :goto_30a

    :catchall_303
    move-exception v0

    move-object/from16 v11, v24

    move-object/from16 v25, v45

    goto/16 :goto_4c3

    :cond_30a
    :goto_30a
    :try_start_30a
    invoke-virtual {v1, v2, v6, v8}, Ljava/nio/ShortBuffer;->put([SII)Ljava/nio/ShortBuffer;

    move v1, v6

    int-to-long v6, v7

    sub-long/2addr v12, v6

    div-int v6, v15, v37

    int-to-long v6, v6

    add-long v33, v33, v6

    add-int v6, v1, v8

    if-lt v6, v5, :cond_31b

    const/4 v1, 0x1

    goto :goto_31c

    :cond_31b
    const/4 v1, 0x0

    :goto_31c
    mul-int/lit8 v48, v15, 0x2

    if-eqz v1, :cond_323

    move/from16 v51, v38

    goto :goto_325

    :cond_323
    const/16 v51, 0x0

    :goto_325
    const/16 v47, 0x0

    invoke-virtual/range {v45 .. v51}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V
    :try_end_32a
    .catchall {:try_start_30a .. :try_end_32a} :catchall_32e

    move-object/from16 v7, v45

    move v10, v1

    goto :goto_344

    :catchall_32e
    move-exception v0

    move-object/from16 v7, v45

    goto/16 :goto_45b

    :cond_333
    move-object v7, v1

    move v1, v6

    move/from16 v37, v8

    goto :goto_343

    :catchall_338
    move-exception v0

    goto/16 :goto_45a

    :cond_33b
    move-object/from16 v24, v7

    move-wide/from16 v22, v14

    move/from16 v37, v8

    move-object v7, v1

    move v1, v6

    :goto_343
    move v6, v1

    :goto_344
    const-wide/16 v14, 0x1388

    :try_start_346
    invoke-virtual {v7, v11, v14, v15}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v1

    const/4 v8, -0x2

    if-ne v1, v8, :cond_354

    invoke-virtual {v7}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioFormat:Landroid/media/MediaFormat;

    goto :goto_3bb

    :cond_354
    if-ltz v1, :cond_3bb

    iget v8, v11, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v8, :cond_3a2

    iget v8, v11, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/16 v40, 0x2

    and-int/lit8 v8, v8, 0x2

    if-nez v8, :cond_3a2

    invoke-virtual {v7, v1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    iget v14, v11, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v8, v14}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    iget v14, v11, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v15, v11, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v14, v15

    invoke-virtual {v8, v14}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/ByteBuffer;

    iget v14, v11, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-static {v14}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v14

    invoke-virtual {v14, v8}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    invoke-virtual {v14}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/ByteBuffer;

    iget-object v8, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v8, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioInfo:Ljava/util/ArrayList;

    iget-wide v14, v11, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    move-object/from16 v26, v4

    iget v4, v11, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/16 v39, 0x1

    and-int/lit8 v4, v4, 0x1

    move/from16 v27, v5

    int-to-long v4, v4

    move-wide/from16 v29, v4

    const/4 v4, 0x2

    new-array v5, v4, [J

    const/16 v28, 0x0

    aput-wide v14, v5, v28

    aput-wide v29, v5, v39

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3a9

    :cond_3a2
    move-object/from16 v26, v4

    move/from16 v27, v5

    const/4 v4, 0x2

    const/16 v39, 0x1

    :goto_3a9
    iget v5, v11, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v5, v5, 0x4

    if-eqz v5, :cond_3b2

    move/from16 v28, v39

    goto :goto_3b4

    :cond_3b2
    const/16 v28, 0x0

    :goto_3b4
    const/4 v5, 0x0

    invoke-virtual {v7, v1, v5}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    move/from16 v19, v28

    goto :goto_3c3

    :cond_3bb
    :goto_3bb
    move-object/from16 v26, v4

    move/from16 v27, v5

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/16 v39, 0x1

    :goto_3c3
    move-object v1, v7

    move-wide/from16 v14, v22

    move-object/from16 v7, v24

    move-object/from16 v4, v26

    move/from16 v5, v27

    move/from16 v8, v37

    goto/16 :goto_2a5

    :cond_3d0
    move-object/from16 v24, v7

    move/from16 v37, v8

    move-wide/from16 v22, v14

    move-object v7, v1

    if-eqz v19, :cond_44f

    iget-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioFormat:Landroid/media/MediaFormat;

    if-eqz v1, :cond_433

    iget-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3e6

    goto :goto_433

    :cond_3e6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "audio "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " Hz x"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v8, v37

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-long v3, v3

    mul-long v3, v3, v16

    div-long v3, v3, v22

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " ms stretched to "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, v2

    div-int/2addr v2, v8

    int-to-long v2, v2

    mul-long v2, v2, v16

    div-long v2, v2, v22

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " AAC frames"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_430
    iput-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNote:Ljava/lang/String;

    goto :goto_443

    :cond_433
    :goto_433
    const/4 v6, 0x0

    iput-object v6, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioFormat:Landroid/media/MediaFormat;

    iget-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioInfo:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const-string v1, "audio left out: encoder gave nothing"
    :try_end_442
    .catchall {:try_start_346 .. :try_end_442} :catchall_44d

    goto :goto_430

    :goto_443
    :try_start_443
    invoke-virtual/range {v18 .. v18}, Landroid/media/MediaExtractor;->release()V
    :try_end_446
    .catchall {:try_start_443 .. :try_end_446} :catchall_446

    :catchall_446
    invoke-static/range {v24 .. v24}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    invoke-static {v7}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    return-void

    :catchall_44d
    move-exception v0

    goto :goto_45b

    :cond_44f
    :try_start_44f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "audio encoder timeout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_457
    .catchall {:try_start_44f .. :try_end_457} :catchall_44d

    :catchall_457
    move-exception v0

    move-object/from16 v24, v7

    :goto_45a
    move-object v7, v1

    :goto_45b
    move-object/from16 v25, v7

    goto :goto_4bb

    :catchall_45e
    move-exception v0

    move-object/from16 v24, v7

    goto :goto_465

    :catchall_462
    move-exception v0

    move-object/from16 v24, v6

    :goto_465
    move-object/from16 v11, v24

    goto/16 :goto_1df

    :cond_469
    :goto_469
    move-object/from16 v24, v6

    :try_start_46b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "audio left out: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " bytes of PCM, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " channels"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNote:Ljava/lang/String;
    :try_end_48c
    .catchall {:try_start_46b .. :try_end_48c} :catchall_498

    :try_start_48c
    invoke-virtual/range {v18 .. v18}, Landroid/media/MediaExtractor;->release()V
    :try_end_48f
    .catchall {:try_start_48c .. :try_end_48f} :catchall_48f

    :catchall_48f
    invoke-static/range {v24 .. v24}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    const/16 v25, 0x0

    invoke-static/range {v25 .. v25}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    return-void

    :catchall_498
    move-exception v0

    goto :goto_4b1

    :catchall_49a
    move-exception v0

    move-object/from16 v24, v6

    goto :goto_4b1

    :cond_49e
    move-object/from16 v24, v6

    const/16 v25, 0x0

    :try_start_4a2
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "audio decoder timeout"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4aa
    .catchall {:try_start_4a2 .. :try_end_4aa} :catchall_4aa

    :catchall_4aa
    move-exception v0

    goto :goto_4bb

    :catchall_4ac
    move-exception v0

    move-object/from16 v18, v5

    move-object/from16 v24, v7

    :goto_4b1
    const/16 v25, 0x0

    goto :goto_4bb

    :catchall_4b4
    move-exception v0

    move-object/from16 v18, v5

    move-object/from16 v24, v7

    move-object/from16 v25, v11

    :goto_4bb
    move-object/from16 v11, v24

    goto :goto_4c3

    :catchall_4be
    move-exception v0

    move-object/from16 v18, v5

    move-object/from16 v25, v11

    :goto_4c3
    :try_start_4c3
    invoke-virtual/range {v18 .. v18}, Landroid/media/MediaExtractor;->release()V
    :try_end_4c6
    .catchall {:try_start_4c3 .. :try_end_4c6} :catchall_4c6

    :catchall_4c6
    invoke-static {v11}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    invoke-static/range {v25 .. v25}, Lcom/samsung/android/media/slowmo/SlowMoExport;->releaseCodec(Landroid/media/MediaCodec;)V

    throw v0
.end method

.method private static blacklist releaseCodec(Landroid/media/MediaCodec;)V
    .registers 4

    const-string v0, "SlowMoRouter"

    if-nez p0, :cond_5

    goto :goto_19

    :cond_5
    :try_start_5
    invoke-virtual {p0}, Landroid/media/MediaCodec;->stop()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    goto :goto_f

    :catchall_9
    move-exception v1

    const-string v2, "save: codec stop failed"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_f
    :try_start_f
    invoke-virtual {p0}, Landroid/media/MediaCodec;->release()V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_13

    goto :goto_19

    :catchall_13
    move-exception p0

    const-string v1, "save: codec release failed"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_19
    return-void
.end method

.method private blacklist releaseWakeLock()V
    .registers 3

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_a

    :try_start_7
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_a

    :catchall_a
    :cond_a
    return-void
.end method

.method private blacklist renderOffline()V
    .registers 47

    move-object/from16 v1, p0

    const-string v2, " of "

    const-string v3, "save: unmap failed"

    const-string v4, "SlowMoRouter"

    const-string v0, "section has "

    const/4 v5, 0x3

    :try_start_b
    iget v7, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v8, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    mul-int/2addr v7, v8

    mul-int/2addr v7, v5

    const/4 v8, 0x2

    div-int/2addr v7, v8

    const-string v9, "slowmo_render"

    mul-int/lit8 v10, v7, 0xc

    invoke-static {v9, v10}, Landroid/os/SharedMemory;->create(Ljava/lang/String;I)Landroid/os/SharedMemory;

    move-result-object v9
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_4c7

    move-object v10, v4

    :try_start_1c
    invoke-virtual {v9}, Landroid/os/SharedMemory;->mapReadWrite()Ljava/nio/ByteBuffer;

    move-result-object v4
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_4bf

    :try_start_20
    invoke-direct {v1, v9}, Lcom/samsung/android/media/slowmo/SlowMoExport;->openSession(Landroid/os/SharedMemory;)Landroid/os/IBinder;

    move-result-object v11
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_4b8

    :try_start_24
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v16

    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    new-instance v14, Lcom/samsung/android/media/slowmo/SlowMoExport$6;

    invoke-direct {v14, v1, v13, v11, v12}, Lcom/samsung/android/media/slowmo/SlowMoExport$6;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;Ljava/util/ArrayList;Landroid/os/IBinder;Ljava/util/HashMap;)V

    invoke-direct {v1, v4, v7, v14}, Lcom/samsung/android/media/slowmo/SlowMoExport;->decodeSection(Ljava/nio/ByteBuffer;ILcom/samsung/android/media/slowmo/SlowMoExport$FrameSink;)I

    move-result v15
    :try_end_3b
    .catchall {:try_start_24 .. :try_end_3b} :catchall_4b2

    const-string v14, " frames"

    if-lt v15, v8, :cond_496

    :try_start_3f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v18

    const-string v0, "persist.sys.slowmo_dedup"
    :try_end_45
    .catchall {:try_start_3f .. :try_end_45} :catchall_4b2

    const/4 v5, 0x1

    :try_start_46
    invoke-static {v0, v5}, Lcom/samsung/android/media/slowmo/SlowMoExport;->intProperty(Ljava/lang/String;I)I

    move-result v0
    :try_end_4a
    .catchall {:try_start_46 .. :try_end_4a} :catchall_48f

    const/4 v6, 0x0

    if-eqz v0, :cond_4f

    move v0, v5

    goto :goto_50

    :cond_4f
    move v0, v6

    :goto_50
    move-object/from16 v21, v3

    :try_start_52
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    move/from16 v23, v6

    move/from16 v24, v23

    move/from16 v22, v8

    move v8, v5

    :goto_5e
    if-ge v8, v15, :cond_ce

    invoke-virtual {v13, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Ljava/lang/Float;

    invoke-virtual/range {v25 .. v25}, Ljava/lang/Float;->floatValue()F

    move-result v25

    const v26, 0x3e19999a    # 0.15f

    cmpg-float v25, v25, v26

    if-gez v25, :cond_74

    move/from16 v25, v5

    goto :goto_76

    :cond_74
    move/from16 v25, v6

    :goto_76
    add-int/lit8 v5, v15, -0x1

    if-ne v8, v5, :cond_7c

    const/4 v5, 0x1

    goto :goto_7d

    :cond_7c
    move v5, v6

    :goto_7d
    if-eqz v23, :cond_ab

    if-eqz v25, :cond_9a

    add-int/lit8 v5, v8, -0x2

    move/from16 v27, v0

    add-int/lit8 v0, v8, -0x1

    filled-new-array {v5, v0, v6}, [I

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    filled-new-array {v0, v8, v6}, [I

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v23, v6

    move/from16 v24, v22

    goto :goto_c8

    :cond_9a
    move/from16 v27, v0

    add-int/lit8 v0, v8, -0x2

    const/4 v5, 0x1

    filled-new-array {v0, v8, v5}, [I

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v23, v6

    move/from16 v24, v23

    goto :goto_c8

    :cond_ab
    move/from16 v27, v0

    if-eqz v27, :cond_b8

    if-eqz v25, :cond_b8

    if-nez v24, :cond_b8

    if-nez v5, :cond_b8

    const/16 v23, 0x1

    goto :goto_c8

    :cond_b8
    if-eqz v25, :cond_bd

    add-int/lit8 v24, v24, 0x1

    goto :goto_bf

    :cond_bd
    move/from16 v24, v6

    :goto_bf
    add-int/lit8 v0, v8, -0x1

    filled-new-array {v0, v8, v6}, [I

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_c8
    add-int/lit8 v8, v8, 0x1

    move/from16 v0, v27

    const/4 v5, 0x1

    goto :goto_5e

    :cond_ce
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v5, v0, [F

    new-array v8, v0, [F
    :try_end_d6
    .catchall {:try_start_52 .. :try_end_d6} :catchall_488

    move/from16 v23, v6

    const/4 v13, 0x1

    :goto_d9
    if-ge v6, v0, :cond_125

    :try_start_db
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v24

    check-cast v24, [I

    move-object/from16 v25, v2

    aget v2, v24, v23

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v24

    check-cast v24, [I
    :try_end_eb
    .catchall {:try_start_db .. :try_end_eb} :catchall_120

    move-object/from16 v27, v4

    const/16 v26, 0x1

    :try_start_ef
    aget v4, v24, v26

    invoke-static {v2, v4}, Lcom/samsung/android/media/slowmo/SlowMoExport;->key(II)J

    move-result-wide v28

    invoke-static/range {v28 .. v29}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    aget v4, v2, v26

    aput v4, v5, v6

    aget v2, v2, v22

    aput v2, v8, v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    aget v2, v2, v22

    if-eqz v2, :cond_116

    iget v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    mul-int/lit8 v2, v2, 0x2

    goto :goto_118

    :cond_116
    iget v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    :goto_118
    add-int/2addr v13, v2

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v25

    move-object/from16 v4, v27

    goto :goto_d9

    :catchall_120
    move-exception v0

    move-object/from16 v27, v4

    goto/16 :goto_489

    :cond_125
    move-object/from16 v25, v2

    move-object/from16 v27, v4

    invoke-static {v5}, Lcom/samsung/android/media/slowmo/SlowMoExport;->median5([F)[F

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/media/slowmo/SlowMoExport;->mean3([F)[F

    move-result-object v2

    invoke-static {v8}, Lcom/samsung/android/media/slowmo/SlowMoExport;->median5([F)[F

    move-result-object v4

    invoke-static {v4}, Lcom/samsung/android/media/slowmo/SlowMoExport;->mean3([F)[F

    move-result-object v4

    move v5, v7

    new-array v7, v0, [I

    new-array v8, v0, [I

    move/from16 v6, v23

    :goto_140
    const/high16 v24, 0x43000000    # 128.0f

    move-object/from16 v28, v2

    const/4 v2, 0x0

    if-ge v6, v0, :cond_17d

    aget v29, v28, v6

    move-object/from16 v30, v4

    sub-float v4, v29, v24

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    add-int/lit16 v2, v2, -0x100

    int-to-float v2, v2

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-int v2, v2

    and-int/lit8 v2, v2, -0x2

    aput v2, v7, v6

    aget v2, v30, v6

    sub-float v2, v2, v24

    const/4 v4, 0x0

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v4, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    add-int/lit16 v4, v4, -0x100

    int-to-float v4, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-int v2, v2

    and-int/lit8 v2, v2, -0x2

    aput v2, v8, v6

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v28

    move-object/from16 v4, v30

    goto :goto_140

    :cond_17d
    const-string v2, "persist.sys.slowmo_save_hands"

    const/4 v4, 0x1

    invoke-static {v2, v4}, Lcom/samsung/android/media/slowmo/SlowMoExport;->intProperty(Ljava/lang/String;I)I

    move-result v2
    :try_end_184
    .catchall {:try_start_ef .. :try_end_184} :catchall_47f

    move-object v6, v11

    :try_start_185
    new-array v11, v0, [Z

    new-array v4, v0, [Z
    :try_end_189
    .catchall {:try_start_185 .. :try_end_189} :catchall_47b

    move-object/from16 v28, v9

    :try_start_18b
    new-array v9, v0, [I
    :try_end_18d
    .catchall {:try_start_18b .. :try_end_18d} :catchall_479

    move-object/from16 v30, v10

    :try_start_18f
    new-array v10, v0, [I

    if-lez v2, :cond_2b7

    if-lez v0, :cond_2b7

    move-object/from16 v31, v4

    new-array v4, v0, [F

    move-object/from16 v32, v4

    move/from16 v4, v23

    :goto_19d
    if-ge v4, v0, :cond_1cc

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v33

    check-cast v33, [I

    move/from16 v34, v5

    aget v5, v33, v23

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v33

    check-cast v33, [I

    move/from16 v35, v4

    const/16 v26, 0x1

    aget v4, v33, v26

    invoke-static {v5, v4}, Lcom/samsung/android/media/slowmo/SlowMoExport;->key(II)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    aget v4, v4, v23

    aput v4, v32, v35

    add-int/lit8 v4, v35, 0x1

    move/from16 v5, v34

    goto :goto_19d

    :cond_1cc
    move/from16 v34, v5

    invoke-virtual/range {v32 .. v32}, [F->clone()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [F

    invoke-static {v4}, Ljava/util/Arrays;->sort([F)V

    add-int/lit8 v5, v0, -0x1

    mul-int/lit8 v33, v0, 0x3

    move-object/from16 v35, v4

    const/16 v36, 0x4

    div-int/lit8 v4, v33, 0x4

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    aget v4, v35, v4

    move/from16 v5, v23

    move/from16 v33, v5

    move/from16 v35, v33

    :goto_1ed
    if-ge v5, v0, :cond_2ae

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v37

    check-cast v37, [I

    move/from16 v38, v0

    aget v0, v37, v23

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v37

    check-cast v37, [I

    move/from16 v39, v4

    const/16 v26, 0x1

    aget v4, v37, v26

    invoke-static {v0, v4}, Lcom/samsung/android/media/slowmo/SlowMoExport;->key(II)J

    move-result-wide v40

    invoke-static/range {v40 .. v41}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    array-length v4, v0

    move-object/from16 v37, v0

    const/4 v0, 0x6

    if-le v4, v0, :cond_232

    aget v4, v37, v23

    const/16 v29, 0x0

    cmpl-float v40, v4, v29

    if-lez v40, :cond_232

    aget v40, v37, v36

    const/high16 v41, 0x3f000000    # 0.5f

    mul-float v4, v4, v41

    cmpl-float v4, v40, v4

    if-ltz v4, :cond_232

    cmpl-float v4, v40, v39

    if-ltz v4, :cond_232

    move/from16 v4, v26

    goto :goto_234

    :cond_232
    move/from16 v4, v23

    :goto_234
    aput-boolean v4, v11, v5

    move/from16 v4, v22

    if-lt v2, v4, :cond_25d

    move/from16 v22, v0

    iget v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    move/from16 v40, v4

    move/from16 v4, v36

    if-ne v0, v4, :cond_263

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    aget v0, v0, v40

    if-nez v0, :cond_263

    aget v0, v32, v5

    cmpl-float v36, v0, v39

    if-ltz v36, :cond_263

    const/16 v29, 0x0

    cmpl-float v0, v0, v29

    if-lez v0, :cond_263

    move/from16 v0, v26

    goto :goto_265

    :cond_25d
    move/from16 v22, v0

    move/from16 v40, v4

    move/from16 v4, v36

    :cond_263
    move/from16 v0, v23

    :goto_265
    aput-boolean v0, v31, v5

    aget-boolean v0, v11, v5

    if-eqz v0, :cond_29c

    add-int/lit8 v33, v33, 0x1

    const/4 v0, 0x5

    aget v0, v37, v0

    sub-float v0, v0, v24

    const/4 v4, 0x0

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v4, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    add-int/lit16 v4, v4, -0x100

    int-to-float v4, v4

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    and-int/lit8 v0, v0, -0x2

    aput v0, v9, v5

    aget v0, v37, v22

    sub-float v0, v0, v24

    const/4 v4, 0x0

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v4, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    add-int/lit16 v4, v4, -0x100

    int-to-float v4, v4

    invoke-static {v0, v4}, Ljava/lang/Math;->min(FF)F

    move-result v0

    float-to-int v0, v0

    and-int/lit8 v0, v0, -0x2

    aput v0, v10, v5

    :cond_29c
    aget-boolean v0, v31, v5

    if-eqz v0, :cond_2a2

    add-int/lit8 v35, v35, 0x1

    :cond_2a2
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, v38

    move/from16 v4, v39

    move/from16 v22, v40

    const/16 v36, 0x4

    goto/16 :goto_1ed

    :cond_2ae
    move/from16 v40, v22

    const/16 v26, 0x1

    move/from16 v0, v33

    move/from16 v4, v35

    goto :goto_2c2

    :cond_2b7
    move-object/from16 v31, v4

    move/from16 v34, v5

    move/from16 v40, v22

    const/16 v26, 0x1

    move/from16 v0, v23

    move v4, v0

    :goto_2c2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "hands "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " second crops, "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " pairs with FILM quarters"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandsNote:Ljava/lang/String;

    iput v13, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mExpected:I

    iget-boolean v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudio:Z
    :try_end_2ee
    .catchall {:try_start_18f .. :try_end_2ee} :catchall_471

    if-eqz v0, :cond_315

    :try_start_2f0
    invoke-direct {v1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->prepareAudio()V
    :try_end_2f3
    .catchall {:try_start_2f0 .. :try_end_2f3} :catchall_2f4

    goto :goto_315

    :catchall_2f4
    move-exception v0

    const/4 v2, 0x0

    :try_start_2f6
    iput-object v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioFormat:Landroid/media/MediaFormat;

    iget-object v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioInfo:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "audio left out: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNote:Ljava/lang/String;

    :cond_315
    :goto_315
    iget-boolean v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStop:Z

    if-nez v0, :cond_44f

    iget-boolean v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mCancelled:Z

    if-nez v0, :cond_44f

    iget-boolean v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDone:Z

    if-eqz v0, :cond_323

    goto/16 :goto_44f

    :cond_323
    iget-object v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDrain:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_328
    .catchall {:try_start_2f6 .. :try_end_328} :catchall_471

    const/4 v2, 0x3

    :try_start_329
    new-array v13, v2, [D
    :try_end_32b
    .catchall {:try_start_329 .. :try_end_32b} :catchall_445

    move/from16 v20, v2

    :try_start_32d
    filled-new-array/range {v23 .. v23}, [I

    move-result-object v2

    move-object v4, v14

    filled-new-array/range {v23 .. v23}, [I

    move-result-object v14

    new-instance v0, Lcom/samsung/android/media/slowmo/SlowMoExport$7;
    :try_end_338
    .catchall {:try_start_32d .. :try_end_338} :catchall_441

    move-object/from16 v45, v4

    move-object/from16 v43, v21

    move-object/from16 v44, v25

    move-object/from16 v4, v27

    move-object/from16 v42, v30

    move-object/from16 v12, v31

    move/from16 v5, v34

    move/from16 v22, v40

    :try_start_348
    invoke-direct/range {v0 .. v15}, Lcom/samsung/android/media/slowmo/SlowMoExport$7;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;[ILjava/util/ArrayList;Ljava/nio/ByteBuffer;ILandroid/os/IBinder;[I[I[I[I[Z[Z[D[II)V

    invoke-direct {v1, v4, v5, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->decodeSection(Ljava/nio/ByteBuffer;ILcom/samsung/android/media/slowmo/SlowMoExport$FrameSink;)I

    move-result v0

    if-ne v0, v15, :cond_3fd

    aget v5, v2, v23

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ne v5, v7, :cond_3fd

    invoke-direct {v1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->dequeueInput()I

    move-result v30

    iget-object v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEncoder:Landroid/media/MediaCodec;

    iget v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mQueued:I

    int-to-long v7, v2

    iget-wide v9, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J

    mul-long v33, v7, v9

    const/16 v35, 0x4

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v29, v0

    invoke-virtual/range {v29 .. v35}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " source frames, "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " pairs ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v2, v14, v23

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " with FILM; "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandsNote:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "), pass 1 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long v2, v18, v16

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms, pass 2 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long v2, v2, v18

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms (v3 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v2, v13, v23

    double-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", FILM "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v2, v13, v26

    double-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", warps "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-wide v2, v13, v22

    double-to-int v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " ms)"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOfflineNote:Ljava/lang/String;
    :try_end_3dd
    .catchall {:try_start_348 .. :try_end_3dd} :catchall_43a

    if-eqz v6, :cond_3eb

    :try_start_3df
    invoke-static {}, Lcom/samsung/android/media/slowmo/SlowMoExport;->req()Landroid/os/Parcel;

    move-result-object v0

    const/4 v5, 0x3

    invoke-static {v6, v5, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->call(Landroid/os/IBinder;ILandroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V
    :try_end_3eb
    .catchall {:try_start_3df .. :try_end_3eb} :catchall_3eb

    :catchall_3eb
    :cond_3eb
    if-eqz v4, :cond_3f9

    :try_start_3ed
    invoke-static {v4}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V
    :try_end_3f0
    .catchall {:try_start_3ed .. :try_end_3f0} :catchall_3f1

    goto :goto_3f9

    :catchall_3f1
    move-exception v0

    move-object/from16 v10, v42

    move-object/from16 v7, v43

    invoke-static {v10, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3f9
    :goto_3f9
    if-eqz v28, :cond_506

    goto/16 :goto_503

    :cond_3fd
    move-object/from16 v10, v42

    move-object/from16 v7, v43

    const/4 v5, 0x3

    :try_start_402
    new-instance v8, Ljava/lang/IllegalStateException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "pass 2 decoded "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v2, v2, v23

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v2, v44

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " pairs, "

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v2, v45

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v8
    :try_end_43a
    .catchall {:try_start_402 .. :try_end_43a} :catchall_4b0

    :catchall_43a
    move-exception v0

    move-object/from16 v10, v42

    move-object/from16 v7, v43

    goto/16 :goto_494

    :catchall_441
    move-exception v0

    move/from16 v5, v20

    goto :goto_447

    :catchall_445
    move-exception v0

    move v5, v2

    :goto_447
    move-object/from16 v7, v21

    move-object/from16 v4, v27

    move-object/from16 v10, v30

    goto/16 :goto_4cf

    :cond_44f
    :goto_44f
    move-object/from16 v7, v21

    move-object/from16 v4, v27

    move-object/from16 v10, v30

    const/4 v5, 0x3

    if-eqz v6, :cond_463

    :try_start_458
    invoke-static {}, Lcom/samsung/android/media/slowmo/SlowMoExport;->req()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {v6, v5, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->call(Landroid/os/IBinder;ILandroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V
    :try_end_463
    .catchall {:try_start_458 .. :try_end_463} :catchall_463

    :catchall_463
    :cond_463
    if-eqz v4, :cond_46d

    :try_start_465
    invoke-static {v4}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V
    :try_end_468
    .catchall {:try_start_465 .. :try_end_468} :catchall_469

    goto :goto_46d

    :catchall_469
    move-exception v0

    invoke-static {v10, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_46d
    :goto_46d
    if-eqz v28, :cond_506

    goto/16 :goto_503

    :catchall_471
    move-exception v0

    move-object/from16 v7, v21

    move-object/from16 v4, v27

    move-object/from16 v10, v30

    goto :goto_494

    :catchall_479
    move-exception v0

    goto :goto_483

    :catchall_47b
    move-exception v0

    move-object/from16 v28, v9

    goto :goto_483

    :catchall_47f
    move-exception v0

    move-object/from16 v28, v9

    move-object v6, v11

    :goto_483
    move-object/from16 v7, v21

    move-object/from16 v4, v27

    goto :goto_494

    :catchall_488
    move-exception v0

    :goto_489
    move-object/from16 v28, v9

    move-object v6, v11

    move-object/from16 v7, v21

    goto :goto_494

    :catchall_48f
    move-exception v0

    move-object v7, v3

    move-object/from16 v28, v9

    move-object v6, v11

    :goto_494
    const/4 v5, 0x3

    goto :goto_4cf

    :cond_496
    move-object v7, v3

    move-object/from16 v28, v9

    move-object v6, v11

    move-object v2, v14

    :try_start_49b
    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_4b0
    .catchall {:try_start_49b .. :try_end_4b0} :catchall_4b0

    :catchall_4b0
    move-exception v0

    goto :goto_4cf

    :catchall_4b2
    move-exception v0

    move-object v7, v3

    move-object/from16 v28, v9

    move-object v6, v11

    goto :goto_4cf

    :catchall_4b8
    move-exception v0

    move-object v7, v3

    move-object/from16 v28, v9

    const/4 v2, 0x0

    move-object v6, v2

    goto :goto_4cf

    :catchall_4bf
    move-exception v0

    move-object v7, v3

    move-object/from16 v28, v9

    const/4 v2, 0x0

    move-object v4, v2

    move-object v6, v4

    goto :goto_4cf

    :catchall_4c7
    move-exception v0

    move-object v7, v3

    move-object v10, v4

    const/4 v2, 0x0

    move-object v4, v2

    move-object v6, v4

    move-object/from16 v28, v6

    :goto_4cf
    :try_start_4cf
    iget-boolean v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStop:Z

    if-nez v2, :cond_4ea

    iget-object v2, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;

    if-nez v2, :cond_4ea

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "offline render: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;
    :try_end_4ea
    .catchall {:try_start_4cf .. :try_end_4ea} :catchall_507

    :cond_4ea
    if-eqz v6, :cond_4f7

    :try_start_4ec
    invoke-static {}, Lcom/samsung/android/media/slowmo/SlowMoExport;->req()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {v6, v5, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->call(Landroid/os/IBinder;ILandroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V
    :try_end_4f7
    .catchall {:try_start_4ec .. :try_end_4f7} :catchall_4f7

    :catchall_4f7
    :cond_4f7
    if-eqz v4, :cond_501

    :try_start_4f9
    invoke-static {v4}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V
    :try_end_4fc
    .catchall {:try_start_4f9 .. :try_end_4fc} :catchall_4fd

    goto :goto_501

    :catchall_4fd
    move-exception v0

    invoke-static {v10, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_501
    :goto_501
    if-eqz v28, :cond_506

    :goto_503
    invoke-virtual/range {v28 .. v28}, Landroid/os/SharedMemory;->close()V

    :cond_506
    return-void

    :catchall_507
    move-exception v0

    move-object v1, v0

    if-eqz v6, :cond_516

    :try_start_50b
    invoke-static {}, Lcom/samsung/android/media/slowmo/SlowMoExport;->req()Landroid/os/Parcel;

    move-result-object v0

    invoke-static {v6, v5, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->call(Landroid/os/IBinder;ILandroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V
    :try_end_516
    .catchall {:try_start_50b .. :try_end_516} :catchall_516

    :catchall_516
    :cond_516
    if-eqz v4, :cond_520

    :try_start_518
    invoke-static {v4}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V
    :try_end_51b
    .catchall {:try_start_518 .. :try_end_51b} :catchall_51c

    goto :goto_520

    :catchall_51c
    move-exception v0

    invoke-static {v10, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_520
    :goto_520
    if-eqz v28, :cond_525

    invoke-virtual/range {v28 .. v28}, Landroid/os/SharedMemory;->close()V

    :cond_525
    throw v1
.end method

.method private static blacklist renderPair(Landroid/os/IBinder;IIIIIIZZ[F[D)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {}, Lcom/samsung/android/media/slowmo/SlowMoExport;->req()Landroid/os/Parcel;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p3}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeInt(I)V

    array-length p1, p9

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    array-length p1, p9

    const/4 p2, 0x0

    move p3, p2

    :goto_1b
    if-ge p3, p1, :cond_25

    aget p4, p9, p3

    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeFloat(F)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_1b

    :cond_25
    const/4 p1, 0x4

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p7}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p5}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p6}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v0, p8}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x2

    invoke-static {p0, p1, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->call(Landroid/os/IBinder;ILandroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object p0

    :try_start_3a
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p1

    :goto_3e
    const/4 p3, 0x3

    if-ge p2, p3, :cond_4d

    aget-wide p3, p10, p2

    invoke-virtual {p0}, Landroid/os/Parcel;->readDouble()D

    move-result-wide p5

    add-double/2addr p3, p5

    aput-wide p3, p10, p2
    :try_end_4a
    .catchall {:try_start_3a .. :try_end_4a} :catchall_5c

    add-int/lit8 p2, p2, 0x1

    goto :goto_3e

    :cond_4d
    const/4 p2, -0x1

    if-eq p1, p2, :cond_54

    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    return p1

    :cond_54
    :try_start_54
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "v3 failed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5c
    .catchall {:try_start_54 .. :try_end_5c} :catchall_5c

    :catchall_5c
    move-exception p1

    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method private static blacklist req()Landroid/os/Parcel;
    .registers 2

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    const-string v1, "vendor.samsung.hardware.media.mpp.ISehMppFrcRender"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    return-object v0
.end method

.method private static blacklist scorePair(Landroid/os/IBinder;II)[F
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {}, Lcom/samsung/android/media/slowmo/SlowMoExport;->req()Landroid/os/Parcel;

    move-result-object v0

    const/4 v1, 0x4

    rem-int/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    rem-int/2addr p2, v1

    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p1, 0x1

    invoke-static {p0, p1, v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->call(Landroid/os/IBinder;ILandroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object p0

    :try_start_12
    invoke-virtual {p0}, Landroid/os/Parcel;->readInt()I

    move-result p2

    if-nez p2, :cond_4e

    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result p2

    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result v2

    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result v3

    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result v4

    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result v5

    invoke-virtual {p0}, Landroid/os/Parcel;->readFloat()F

    move-result v6

    const/4 v7, 0x7

    new-array v7, v7, [F

    const/4 v8, 0x0

    aput p2, v7, v8

    aput v0, v7, p1

    const/4 p1, 0x2

    aput v2, v7, p1

    const/4 p1, 0x3

    aput v3, v7, p1

    aput v4, v7, v1

    const/4 p1, 0x5

    aput v5, v7, p1

    const/4 p1, 0x6

    aput v6, v7, p1
    :try_end_4a
    .catchall {:try_start_12 .. :try_end_4a} :catchall_56

    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    return-object v7

    :cond_4e
    :try_start_4e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "v3 failed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_56
    .catchall {:try_start_4e .. :try_end_56} :catchall_56

    :catchall_56
    move-exception p1

    invoke-virtual {p0}, Landroid/os/Parcel;->recycle()V

    throw p1
.end method

.method private blacklist toNv12(Landroid/media/Image;Ljava/nio/ByteBuffer;I)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p1 .. p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v2

    iget v3, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v0, v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    new-array v4, v3, [B

    const/4 v5, 0x0

    aget-object v6, v2, v5

    invoke-virtual {v6}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v6

    aget-object v7, v2, v5

    invoke-virtual {v7}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v7

    move v8, v5

    :goto_1c
    if-ge v8, v0, :cond_33

    mul-int v9, v8, v7

    invoke-virtual {v6, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v4, v5, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    mul-int v9, v8, v3

    add-int v9, p3, v9

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v4, v5, v3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_1c

    :cond_33
    const/4 v4, 0x1

    aget-object v6, v2, v4

    invoke-virtual {v6}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v6

    const/4 v7, 0x2

    aget-object v8, v2, v7

    invoke-virtual {v8}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v8

    aget-object v9, v2, v4

    invoke-virtual {v9}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v9

    aget-object v10, v2, v4

    invoke-virtual {v10}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v10

    aget-object v11, v2, v7

    invoke-virtual {v11}, Landroid/media/Image$Plane;->getRowStride()I

    move-result v11

    aget-object v2, v2, v7

    invoke-virtual {v2}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v2

    mul-int v12, v3, v0

    add-int v12, p3, v12

    move v13, v5

    :goto_5e
    div-int/lit8 v14, v0, 0x2

    if-ge v13, v14, :cond_96

    move v14, v5

    :goto_63
    div-int/lit8 v15, v3, 0x2

    if-ge v14, v15, :cond_91

    mul-int v15, v13, v3

    add-int/2addr v15, v12

    mul-int/lit8 v16, v14, 0x2

    add-int v15, v15, v16

    mul-int v16, v13, v9

    mul-int v17, v14, v10

    move/from16 p0, v4

    add-int v4, v16, v17

    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    invoke-virtual {v1, v15, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v15, v15, 0x1

    mul-int v4, v13, v11

    mul-int v16, v14, v2

    add-int v4, v4, v16

    invoke-virtual {v8, v4}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    invoke-virtual {v1, v15, v4}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v14, v14, 0x1

    move/from16 v4, p0

    goto :goto_63

    :cond_91
    move/from16 p0, v4

    add-int/lit8 v13, v13, 0x1

    goto :goto_5e

    :cond_96
    return-void
.end method

.method private blacklist writeAudio(J)V
    .registers 13

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioTrack:I

    if-gez v0, :cond_5

    goto :goto_57

    :cond_5
    new-instance v1, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v1}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    :goto_a
    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNext:I

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_57

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioInfo:Ljava/util/ArrayList;

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNext:I

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [J

    const/4 v2, 0x0

    aget-wide v3, v0, v2

    cmp-long v0, v3, p1

    if-gtz v0, :cond_57

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioData:Ljava/util/ArrayList;

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNext:I

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioInfo:Ljava/util/ArrayList;

    iget v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNext:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [J

    move-object v4, v3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    aget-wide v5, v4, v2

    const/4 v7, 0x1

    aget-wide v8, v4, v7

    long-to-int v2, v8

    move-wide v4, v5

    move v6, v2

    const/4 v2, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mMuxer:Landroid/media/MediaMuxer;

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioTrack:I

    invoke-virtual {v2, v3, v0, v1}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNext:I

    add-int/2addr v0, v7

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudioNext:I

    goto :goto_a

    :cond_57
    :goto_57
    return-void
.end method


# virtual methods
.method public blacklist cancel()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mCancelled:Z

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_a

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_a
    return-void
.end method

.method public blacklist getProgress()F
    .registers 5

    iget-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDone:Z

    if-eqz v0, :cond_7

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_7
    iget-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOffline:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWork:F

    goto :goto_2e

    :cond_f
    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPositionMs:I

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    sub-int/2addr v3, v2

    const/4 v2, 0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mExpected:I

    if-lez v2, :cond_29

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWritten:I

    int-to-float p0, p0

    int-to-float v2, v2

    div-float/2addr p0, v2

    goto :goto_2a

    :cond_29
    move p0, v1

    :goto_2a
    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :goto_2e
    cmpg-float v0, p0, v1

    if-gez v0, :cond_33

    return v1

    :cond_33
    const v0, 0x3f7d70a4    # 0.99f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_3b

    return v0

    :cond_3b
    return p0
.end method

.method public blacklist invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    const-string p1, "export: player not muted: "

    const-string v0, "player error "

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :try_start_9
    const-string v3, "onInitComplete"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_136

    const/4 v4, 0x1

    if-eqz v3, :cond_f9

    :try_start_12
    iget-object p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string v0, "setVolume"

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v3}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_34
    .catchall {:try_start_12 .. :try_end_34} :catchall_35

    goto :goto_47

    :catchall_35
    move-exception p3

    :try_start_36
    const-string v0, "SlowMoRouter"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_47
    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string p3, "seekTo"

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iget-object p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPreRollMs:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRate:F

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    filled-new-array {p1, p3, v0}, [Ljava/lang/Object;

    move-result-object p1
    :try_end_79
    .catchall {:try_start_36 .. :try_end_79} :catchall_136

    :try_start_79
    iget-object p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string v0, "setVideoFrcDirect"

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v3, v5}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3
    :try_end_8b
    .catch Ljava/lang/NoSuchMethodException; {:try_start_79 .. :try_end_8b} :catch_8c
    .catchall {:try_start_79 .. :try_end_8b} :catchall_136

    goto :goto_a1

    :catch_8c
    :try_start_8c
    iget-object p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string v0, "_setVideoFrc"

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v3, v5}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    :goto_a1
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    invoke-virtual {p3, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    iget p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRate:F

    cmpl-float p1, p1, p3

    if-eqz p1, :cond_da

    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string p3, "getPlaybackParams"

    invoke-virtual {p1, p3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iget-object p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    invoke-virtual {p1, p3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/PlaybackParams;

    iget p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    invoke-virtual {p1, p3}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    iget-object p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string v0, "setPlaybackParams"

    const-class v1, Landroid/media/PlaybackParams;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p3, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p3, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_da
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/16 v5, 0x3e8

    div-long/2addr v0, v5

    iput-wide v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrcCallUs:J

    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string p3, "start"

    invoke-virtual {p1, p3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iget-object p3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    invoke-virtual {p1, p3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPhaseAt:J

    iput-boolean v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlaying:Z

    goto :goto_151

    :cond_f9
    const-string p1, "onError"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11f

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v0, p3, v4

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x2

    aget-object p3, p3, v0

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_11f
    const-string p1, "onPlaybackComplete"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_151

    iget p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iput p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPositionMs:I

    iget-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandler:Landroid/os/Handler;

    new-instance p3, Lcom/samsung/android/media/slowmo/SlowMoExport$2;

    invoke-direct {p3, p0}, Lcom/samsung/android/media/slowmo/SlowMoExport$2;-><init>(Lcom/samsung/android/media/slowmo/SlowMoExport;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_135
    .catchall {:try_start_8c .. :try_end_135} :catchall_136

    goto :goto_151

    :catchall_136
    move-exception p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "player call failed: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_148

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    :cond_148
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;

    :cond_151
    :goto_151
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p0

    sget-object p1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p0, p1, :cond_15b

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_15b
    return-object v2
.end method

.method public blacklist isOffline()Z
    .registers 1

    iget-boolean p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOffline:Z

    return p0
.end method

.method public blacklist run()V
    .registers 15

    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mDone:Z

    if-eqz v1, :cond_7

    goto/16 :goto_e4

    :cond_7
    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mCancelled:Z

    if-eqz v1, :cond_11

    const-string v1, "cancelled"

    :goto_d
    invoke-direct {p0, v0, v1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->finish(ZLjava/lang/String;)V

    return-void

    :cond_11
    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStarted:Z

    const-wide/16 v2, 0x5

    if-nez v1, :cond_2b

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStarted:Z

    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOffline:Z

    if-eqz v1, :cond_22

    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->beginOffline()V

    goto :goto_25

    :cond_22
    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->begin()V

    :goto_25
    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandler:Landroid/os/Handler;

    :goto_27
    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2b
    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mError:Ljava/lang/String;

    goto :goto_d

    :cond_32
    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOffline:Z
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_d2

    const-string v4, "timeout"

    if-eqz v1, :cond_5b

    :try_start_38
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v5, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mT0:J

    sub-long/2addr v1, v5

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iget v5, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    sub-int/2addr v3, v5

    int-to-long v5, v3

    const-wide/16 v7, 0x78

    mul-long/2addr v5, v7

    const-wide/16 v7, 0x7530

    add-long/2addr v5, v7

    cmp-long v1, v1, v5

    if-lez v1, :cond_53

    :goto_4f
    invoke-direct {p0, v0, v4}, Lcom/samsung/android/media/slowmo/SlowMoExport;->finish(ZLjava/lang/String;)V

    return-void

    :cond_53
    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x32

    invoke-virtual {v1, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_5b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mT0:J

    sub-long/2addr v5, v7

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iget v7, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    sub-int/2addr v1, v7

    int-to-float v1, v1

    iget v7, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    div-float/2addr v1, v7

    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v1, v7

    float-to-long v7, v1

    const-wide/16 v9, 0x4e20

    add-long/2addr v7, v9

    cmp-long v1, v5, v7

    if-lez v1, :cond_77

    goto :goto_4f

    :cond_77
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlaying:Z

    if-eqz v1, :cond_ce

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayerClass:Ljava/lang/Class;

    const-string v6, "getCurrentPosition"

    const/4 v7, 0x0

    invoke-virtual {v1, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iget-object v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayer:Ljava/lang/Object;

    invoke-virtual {v1, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPositionMs:I

    if-le v1, v6, :cond_9e

    iget v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    if-gt v1, v6, :cond_9e

    iput v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPositionMs:I

    :cond_9e
    iget-wide v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPhaseAt:J

    sub-long v8, v4, v6

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iget v10, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    sub-int/2addr v1, v10

    iget v10, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPreRollMs:I

    add-int/2addr v1, v10

    int-to-float v1, v1

    iget v10, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    div-float/2addr v1, v10

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v1, v10

    float-to-long v10, v1

    const-wide/16 v12, 0x3a98

    add-long/2addr v10, v12

    cmp-long v1, v8, v10

    if-lez v1, :cond_bd

    const-string v1, "player did not reach the end of the section"

    goto/16 :goto_d

    :cond_bd
    iget-wide v8, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mLastFrameAt:J

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1770

    cmp-long v1, v4, v6

    if-lez v1, :cond_ce

    const-string v1, "no frame from the player for 6 s"

    goto/16 :goto_d

    :cond_ce
    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandler:Landroid/os/Handler;
    :try_end_d0
    .catchall {:try_start_38 .. :try_end_d0} :catchall_d2

    goto/16 :goto_27

    :catchall_d2
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "export failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->finish(ZLjava/lang/String;)V

    :goto_e4
    return-void
.end method

.method public blacklist start()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "rotation-degrees"

    new-instance v1, Landroid/media/MediaExtractor;

    invoke-direct {v1}, Landroid/media/MediaExtractor;-><init>()V

    :try_start_7
    iget-object v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mIn:Ljava/io/FileDescriptor;

    iget-wide v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInOffset:J

    iget-wide v5, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mInLength:J

    invoke-virtual/range {v1 .. v6}, Landroid/media/MediaExtractor;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    const/4 v2, 0x0

    move v3, v2

    :goto_12
    invoke-virtual {v1}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v4

    if-ge v3, v4, :cond_3e

    invoke-virtual {v1, v3}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v4

    const-string v5, "mime"

    invoke-virtual {v4, v5}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3b

    const-string v6, "video/"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3b

    invoke-static {v5, v4}, Lcom/samsung/android/media/slowmo/SlowMoRouter;->isEightBitSdr(Ljava/lang/String;Landroid/media/MediaFormat;)Z

    move-result v3

    if-eqz v3, :cond_33

    goto :goto_3f

    :cond_33
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "not an 8-bit SDR video"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_3e
    const/4 v4, 0x0

    :goto_3f
    if-eqz v4, :cond_19a

    invoke-static {v4}, Lcom/samsung/android/media/slowmo/SlowMoRouter;->isNeuralEligible(Landroid/media/MediaFormat;)Z

    move-result v3
    :try_end_45
    .catchall {:try_start_7 .. :try_end_45} :catchall_1a2

    const-string v5, "x"

    const-string v6, "height"

    const-string v7, "width"

    const-string v8, "frame-rate"

    if-nez v3, :cond_a2

    :try_start_4f
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "the neural engine does not take this video: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v7, v3}, Landroid/media/MediaFormat;->getNumber(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v6, v2}, Landroid/media/MediaFormat;->getNumber(Ljava/lang/String;Ljava/lang/Number;)Ljava/lang/Number;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " at "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_95

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Landroid/media/MediaFormat;->getNumber(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " fps"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_97

    :cond_95
    const-string v2, "an unknown frame rate"

    :goto_97
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a2
    invoke-virtual {v4, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    invoke-virtual {v4, v6}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    invoke-virtual {v4, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b9

    invoke-virtual {v4, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v0

    goto :goto_ba

    :cond_b9
    move v0, v2

    :goto_ba
    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRotation:I

    invoke-virtual {v4, v8}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_d5

    invoke-virtual {v4, v8}, Landroid/media/MediaFormat;->getNumber(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    :cond_d5
    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    const/16 v4, 0x1f

    if-gt v0, v4, :cond_16f

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/16 v4, 0x780

    if-gt v0, v4, :cond_16f

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    iget v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v4, 0x440

    if-gt v0, v4, :cond_16f

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iget v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    if-le v0, v4, :cond_16f

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    int-to-long v4, v0

    const-wide/32 v6, 0xf4240

    div-long/2addr v6, v4

    iput-wide v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFrameUs:J
    :try_end_102
    .catchall {:try_start_4f .. :try_end_102} :catchall_1a2

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mRate:F

    sget v1, Lcom/samsung/android/media/slowmo/SlowMoExport;->sPlaybackFactor:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPlayRate:F

    sget-boolean v0, Lcom/samsung/android/media/slowmo/SlowMoExport;->sAudio:Z

    if-nez v0, :cond_119

    invoke-static {}, Lcom/samsung/android/media/slowmo/SlowMoExport;->audioProperty()Z

    move-result v0

    if-eqz v0, :cond_117

    goto :goto_119

    :cond_117
    move v0, v2

    goto :goto_11a

    :cond_119
    :goto_119
    move v0, v3

    :goto_11a
    iput-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mAudio:Z

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mEndMs:I

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mStartMs:I

    sub-int/2addr v0, v1

    int-to-long v4, v0

    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    int-to-long v6, v0

    mul-long/2addr v4, v6

    iget v6, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mScale:I

    int-to-long v7, v6

    mul-long/2addr v4, v7

    const-wide/16 v7, 0x3e8

    div-long/2addr v4, v7

    long-to-int v4, v4

    add-int/2addr v4, v3

    iput v4, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mExpected:I

    const/16 v3, 0x1f4

    if-lt v1, v3, :cond_13a

    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mOffline:Z

    if-nez v1, :cond_13a

    move v2, v3

    :cond_13a
    iput v2, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mPreRollMs:I

    int-to-long v1, v2

    int-to-long v3, v0

    mul-long/2addr v1, v3

    int-to-long v3, v6

    mul-long/2addr v1, v3

    div-long/2addr v1, v7

    long-to-int v1, v1

    div-int/2addr v1, v0

    mul-int/2addr v1, v0

    iput v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mSkip:I

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "SlowMoExport"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandler:Landroid/os/Handler;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mT0:J

    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->acquireWakeLock()V

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_16f
    :try_start_16f
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unsupported source "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mWidth:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mHeight:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "@"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoExport;->mFps:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_19a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "no video track"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1a2
    .catchall {:try_start_16f .. :try_end_1a2} :catchall_1a2

    :catchall_1a2
    move-exception v0

    move-object p0, v0

    invoke-virtual {v1}, Landroid/media/MediaExtractor;->release()V

    throw p0
.end method
