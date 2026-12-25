.class public final Lcom/samsung/android/media/slowmo/SlowMoCapture;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/samsung/android/media/slowmo/SlowMoExport$Listener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;,
        Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;,
        Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeWrapper;
    }
.end annotation


# static fields
.field private static final blacklist MSG_RECORDING_COMPLETED:I = 0x7

.field private static final blacklist PARAM_CAPTURE_TYPE:I = 0x3f4

.field private static final blacklist SERVICE:Ljava/lang/String; = "vendor.samsung.hardware.media.mpp.ISehMppStore/secvfrc"

.field private static final blacklist TAG:Ljava/lang/String; = "SlowMoRouter"

.field private static final blacklist TYPE_INSTANT_SLOW_MO_CLIP:I = 0x59

.field private static final blacklist sStates:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/Object;",
            "Lcom/samsung/android/media/slowmo/SlowMoCapture;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sTest:Z


# instance fields
.field private volatile blacklist mCancelled:Z

.field private blacklist mCapture:Ljava/lang/Object;

.field private blacklist mDvCount:I

.field private blacklist mDvEnd:I

.field private blacklist mDvRate:F

.field private blacklist mDvStart:I

.field private blacklist mEnd:I

.field private volatile blacklist mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

.field private volatile blacklist mFinished:Z

.field private blacklist mIn:Ljava/io/FileDescriptor;

.field private blacklist mInLength:J

.field private blacklist mInOffset:J

.field private volatile blacklist mOurs:Z

.field private blacklist mOut:Ljava/io/FileDescriptor;

.field private blacklist mPending:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mStart:I

.field private blacklist mType:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fputmPending(Lcom/samsung/android/media/slowmo/SlowMoCapture;Ljava/lang/ref/WeakReference;)V
    .registers 2

    iput-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mPending:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mpending(Lcom/samsung/android/media/slowmo/SlowMoCapture;)Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;
    .registers 1

    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->pending()Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smof(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;
    .registers 2

    invoke-static {p0, p1}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->sStates:Ljava/util/WeakHashMap;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mStart:I

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mEnd:I

    iput v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mType:I

    return-void
.end method

.method private blacklist clearOutput()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOut:Ljava/io/FileDescriptor;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Landroid/system/Os;->ftruncate(Ljava/io/FileDescriptor;J)V

    iget-object p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOut:Ljava/io/FileDescriptor;

    sget v0, Landroid/system/OsConstants;->SEEK_SET:I

    invoke-static {p0, v1, v2, v0}, Landroid/system/Os;->lseek(Ljava/io/FileDescriptor;JI)J
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_f

    return-void

    :catchall_f
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "save: output not cleared: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SlowMoRouter"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist dynamicViewing(Ljava/lang/Object;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object v1

    const/4 v2, 0x0

    if-nez p1, :cond_a

    move v3, v2

    goto :goto_e

    :cond_a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    :goto_e
    iput v3, v1, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvCount:I

    if-ne v3, v0, :cond_72

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getStartTime"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, v1, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvStart:I

    const-string v3, "getEndTime"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iput v3, v1, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvEnd:I

    const-string v3, "getSpeedRate"

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    invoke-virtual {v2, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, v1, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvRate:F
    :try_end_51
    .catchall {:try_start_1 .. :try_end_51} :catchall_52

    return-void

    :catchall_52
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "save: stock path (the slow section cannot be read: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "SlowMoRouter"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_6b
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    const/4 p1, -0x1

    iput p1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvCount:I
    :try_end_72
    .catchall {:try_start_6b .. :try_end_72} :catchall_72

    :catchall_72
    :cond_72
    return-void
.end method

.method private declared-synchronized blacklist fallback(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOurs:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCapture:Ljava/lang/Object;

    iget-boolean v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCancelled:Z

    if-nez v2, :cond_4b

    invoke-static {p1, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object v0

    if-eq v0, p0, :cond_14

    goto :goto_4b

    :cond_14
    invoke-static {p1}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->handler(Ljava/lang/Object;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;

    invoke-direct {v2, p0, p1}, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;-><init>(Lcom/samsung/android/media/slowmo/SlowMoCapture;Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mPending:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_2b

    invoke-virtual {v2}, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->run()V
    :try_end_29
    .catchall {:try_start_2 .. :try_end_29} :catchall_4d

    monitor-exit p0

    return-void

    :cond_2b
    :try_start_2b
    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p1
    :try_end_2f
    .catchall {:try_start_2b .. :try_end_2f} :catchall_3e

    if-nez p1, :cond_3c

    :try_start_31
    iput-object v1, v2, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->capture:Ljava/lang/Object;

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mPending:Ljava/lang/ref/WeakReference;

    const-string p1, "SlowMoRouter"

    const-string v0, "save: stock fallback rejected by capture handler"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3c
    .catchall {:try_start_31 .. :try_end_3c} :catchall_4d

    :cond_3c
    monitor-exit p0

    return-void

    :catchall_3e
    move-exception p1

    :try_start_3f
    iput-object v1, v2, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->capture:Ljava/lang/Object;

    iput-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mPending:Ljava/lang/ref/WeakReference;

    const-string v0, "SlowMoRouter"

    const-string v1, "save: stock fallback rejected by capture handler"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    throw p1
    :try_end_4b
    .catchall {:try_start_3f .. :try_end_4b} :catchall_4d

    :cond_4b
    :goto_4b
    monitor-exit p0

    return-void

    :catchall_4d
    move-exception p1

    :try_start_4e
    monitor-exit p0
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_4d

    throw p1
.end method

.method private static blacklist handler(Ljava/lang/Object;)Landroid/os/Handler;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "mEventHandler"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    return-object p0
.end method

.method private static blacklist intProp(Ljava/lang/String;I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "getInt"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public static blacklist main([Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {}, Landroid/os/Looper;->prepareMainLooper()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->sTest:Z

    new-instance v5, Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;

    invoke-direct {v5}, Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;-><init>()V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    new-instance v6, Ljava/io/FileOutputStream;

    aget-object v1, p0, v0

    invoke-direct {v6, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/samsung/android/media/slowmo/SlowMoCapture$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct/range {v1 .. v6}, Lcom/samsung/android/media/slowmo/SlowMoCapture$1;-><init>(Landroid/os/Looper;JLcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;Ljava/io/FileOutputStream;)V

    iput-object v1, v5, Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;->mEventHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x3

    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    array-length v4, p0

    const/4 v7, 0x0

    const/4 v8, 0x4

    if-le v4, v8, :cond_3f

    aget-object v4, p0, v8

    const-string v9, "fail"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3f

    goto :goto_40

    :cond_3f
    move v0, v7

    :goto_40
    new-instance v4, Ljava/io/FileInputStream;

    aget-object v9, p0, v7

    invoke-direct {v4, v9}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/FileInputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->source(Ljava/lang/Object;Ljava/io/FileDescriptor;)V

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->output(Ljava/lang/Object;Ljava/io/FileDescriptor;)V

    const/16 v4, 0x3f3

    invoke-static {v5, v4, v1}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->parameter(Ljava/lang/Object;II)V

    const/16 v1, 0x3f4

    const/16 v4, 0x59

    invoke-static {v5, v1, v4}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->parameter(Ljava/lang/Object;II)V

    invoke-static {v5, v2, v3}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->startEnd(Ljava/lang/Object;II)V

    const-string v1, "com.samsung.android.media.mediacapture.SemMediaCapture$DynamicViewingConfiguration"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v4, "com.samsung.android.media.mediacapture.SemMediaCapture"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v1

    aget-object v1, v1, v7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/high16 v7, 0x3e800000    # 0.25f

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v4, v2, v3, v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v5, v9}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->dynamicViewing(Ljava/lang/Object;Ljava/util/List;)V

    if-eqz v0, :cond_a5

    invoke-virtual {v6}, Ljava/io/FileOutputStream;->close()V

    :cond_a5
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "SlowMoCap startCapture -> "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->startCapture(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", ours "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->ours(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    array-length v1, p0

    if-le v1, v8, :cond_de

    if-nez v0, :cond_de

    iget-object v0, v5, Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/samsung/android/media/slowmo/SlowMoCapture$2;

    invoke-direct {v1, v5, v6}, Lcom/samsung/android/media/slowmo/SlowMoCapture$2;-><init>(Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;Ljava/io/FileOutputStream;)V

    aget-object p0, p0, v8

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    int-to-long v2, p0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_de
    new-instance p0, Ljava/lang/Thread;

    new-instance v0, Lcom/samsung/android/media/slowmo/SlowMoCapture$3;

    invoke-direct {v0, v5}, Lcom/samsung/android/media/slowmo/SlowMoCapture$3;-><init>(Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;)V

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    iget-object p0, v5, Lcom/samsung/android/media/slowmo/SlowMoCapture$FakeCapture;->mEventHandler:Landroid/os/Handler;

    new-instance v0, Lcom/samsung/android/media/slowmo/SlowMoCapture$4;

    invoke-direct {v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture$4;-><init>()V

    const-wide/32 v1, 0xea60

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void
.end method

.method private static blacklist of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;
    .registers 4

    sget-object v0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->sStates:Ljava/util/WeakHashMap;

    monitor-enter v0

    :try_start_3
    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/media/slowmo/SlowMoCapture;

    if-nez v1, :cond_15

    if-eqz p1, :cond_15

    new-instance v1, Lcom/samsung/android/media/slowmo/SlowMoCapture;

    invoke-direct {v1}, Lcom/samsung/android/media/slowmo/SlowMoCapture;-><init>()V

    invoke-virtual {v0, p0, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    monitor-exit v0

    return-object v1

    :catchall_17
    move-exception p0

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_3 .. :try_end_19} :catchall_17

    throw p0
.end method

.method public static blacklist ours(Ljava/lang/Object;)Z
    .registers 2

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    if-eqz p0, :cond_d

    iget-boolean p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOurs:Z
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_d

    if-eqz p0, :cond_d

    const/4 p0, 0x1

    return p0

    :catchall_d
    :cond_d
    return v0
.end method

.method public static blacklist output(Ljava/lang/Object;Ljava/io/FileDescriptor;)V
    .registers 3

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    iput-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOut:Ljava/io/FileDescriptor;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_7

    :catchall_7
    return-void
.end method

.method public static blacklist parameter(Ljava/lang/Object;II)V
    .registers 4

    const/16 v0, 0x3f4

    if-ne p1, v0, :cond_b

    const/4 p1, 0x1

    :try_start_5
    invoke-static {p0, p1}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    iput p2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mType:I
    :try_end_b
    .catchall {:try_start_5 .. :try_end_b} :catchall_b

    :catchall_b
    :cond_b
    return-void
.end method

.method private blacklist pending()Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;
    .registers 1

    iget-object p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mPending:Ljava/lang/ref/WeakReference;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;

    return-object p0
.end method

.method public static blacklist progress(Ljava/lang/Object;)F
    .registers 3

    const/4 v0, 0x0

    const/high16 v1, -0x40800000    # -1.0f

    :try_start_3
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    if-eqz p0, :cond_1f

    iget-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOurs:Z

    if-nez v0, :cond_e

    goto :goto_1f

    :cond_e
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    iget-boolean p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mFinished:Z

    if-nez p0, :cond_1c

    if-nez v0, :cond_17

    goto :goto_1c

    :cond_17
    invoke-virtual {v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->getProgress()F

    move-result p0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1f

    return p0

    :cond_1c
    :goto_1c
    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :catchall_1f
    :cond_1f
    :goto_1f
    return v1
.end method

.method private blacklist refusal()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    sget-boolean v0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->sTest:Z

    if-nez v0, :cond_f

    const-string v0, "SEC_FLOATING_FEATURE_CAMERA_SUPPORT_AIFRC"

    invoke-static {v0}, Lcom/samsung/android/media/slowmo/SlowMoRouter;->featureBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string p0, "not Gallery"

    return-object p0

    :cond_f
    const-string v0, "persist.sys.slowmo_neural"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->intProp(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_1b

    const-string p0, "persist.sys.slowmo_neural is off"

    return-object p0

    :cond_1b
    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvCount:I

    if-eq v0, v1, :cond_33

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvCount:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " dynamic viewing sections"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_33
    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mType:I

    const/16 v1, 0x59

    if-eq v0, v1, :cond_46

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "capture type "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mType:I

    :goto_42
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_2e

    :cond_46
    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mIn:Ljava/io/FileDescriptor;

    if-eqz v0, :cond_cf

    iget-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOut:Ljava/io/FileDescriptor;

    if-nez v0, :cond_50

    goto/16 :goto_cf

    :cond_50
    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvEnd:I

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvStart:I

    if-le v0, v1, :cond_a8

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mStart:I

    if-ne v1, v2, :cond_a8

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mEnd:I

    if-eq v0, v1, :cond_5f

    goto :goto_a8

    :cond_5f
    iget v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvRate:F

    const/high16 v1, 0x3e800000    # 0.25f

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_7a

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_7a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rate "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvRate:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    goto :goto_2e

    :cond_7a
    const-string p0, "android.os.ServiceManager"

    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-class v0, Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Class;

    move-result-object v0

    const-string v1, "checkService"

    invoke-virtual {p0, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    const-string v0, "vendor.samsung.hardware.media.mpp.ISehMppStore/secvfrc"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_9c

    const-string p0, "no neural service"

    return-object p0

    :cond_9c
    check-cast p0, Landroid/os/IBinder;

    invoke-static {p0}, Lcom/samsung/android/media/slowmo/SlowMoRouter;->neuralEngineState(Landroid/os/IBinder;)I

    move-result p0

    if-gez p0, :cond_a7

    const-string p0, "neural engine not usable (see the MppFrc log)"

    return-object p0

    :cond_a7
    return-object v1

    :cond_a8
    :goto_a8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "section "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvStart:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvEnd:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " of "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mStart:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mEnd:I

    goto/16 :goto_42

    :cond_cf
    :goto_cf
    const-string p0, "no file descriptors"

    return-object p0
.end method

.method public static blacklist release(Ljava/lang/Object;)V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object v0

    if-nez v0, :cond_8

    goto :goto_21

    :cond_8
    monitor-enter v0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_21

    :try_start_9
    sget-object v1, Lcom/samsung/android/media/slowmo/SlowMoCapture;->sStates:Ljava/util/WeakHashMap;

    monitor-enter v1
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_1e

    :try_start_c
    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_15

    invoke-virtual {v1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_c .. :try_end_16} :catchall_1b

    :try_start_16
    invoke-direct {v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->stop()Z

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_1e

    return-void

    :catchall_1b
    move-exception p0

    :try_start_1c
    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_1b

    :try_start_1d
    throw p0

    :catchall_1e
    move-exception p0

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_1e

    :try_start_20
    throw p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_21

    :catchall_21
    :goto_21
    return-void
.end method

.method public static blacklist source(Ljava/lang/Object;Ljava/io/FileDescriptor;)V
    .registers 8

    const-wide/16 v2, 0x0

    const-wide v4, 0x7ffffffffffffffL

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->source(Ljava/lang/Object;Ljava/io/FileDescriptor;JJ)V

    return-void
.end method

.method public static blacklist source(Ljava/lang/Object;Ljava/io/FileDescriptor;JJ)V
    .registers 7

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    iput-object p1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mIn:Ljava/io/FileDescriptor;

    iput-wide p2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mInOffset:J

    iput-wide p4, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mInLength:J
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_b

    :catchall_b
    return-void
.end method

.method private static blacklist start(Ljava/lang/Object;Lcom/samsung/android/media/slowmo/SlowMoCapture;)Z
    .registers 20

    move-object/from16 v10, p1

    const-string v12, ")"

    const-string v13, "SlowMoRouter"

    const-string v14, "save: neural export of "

    const-string v0, "save: stock path ("

    const/4 v15, 0x0

    const/4 v1, 0x0

    :try_start_c
    invoke-direct {v10}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->pending()Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;

    move-result-object v2

    const/4 v3, 0x1

    if-nez v2, :cond_b2

    iget-boolean v2, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOurs:Z

    if-eqz v2, :cond_1d

    iget-boolean v2, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mFinished:Z

    if-nez v2, :cond_1d

    goto/16 :goto_b2

    :cond_1d
    iput-boolean v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOurs:Z

    iput-object v15, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    invoke-direct {v10}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->refusal()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3e

    iget v3, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvCount:I

    if-lez v3, :cond_3d

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3d
    return v1

    :cond_3e
    move-object/from16 v0, p0

    iput-object v0, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCapture:Ljava/lang/Object;

    iput-boolean v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mFinished:Z

    iput-boolean v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCancelled:Z

    const-string v0, "persist.sys.slowmo_save_film"

    invoke-static {v0, v3}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->intProp(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_50

    move v11, v3

    goto :goto_51

    :cond_50
    move v11, v1

    :goto_51
    new-instance v0, Lcom/samsung/android/media/slowmo/SlowMoExport;

    move v2, v1

    iget-object v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mIn:Ljava/io/FileDescriptor;

    move v5, v2

    move v4, v3

    iget-wide v2, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mInOffset:J

    move v6, v4

    move v7, v5

    iget-wide v4, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mInLength:J

    move v8, v6

    iget-object v6, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOut:Ljava/io/FileDescriptor;

    move v9, v7

    iget v7, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvStart:I

    move/from16 v16, v8

    iget v8, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvEnd:I

    move/from16 v17, v9

    iget v9, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvRate:F

    move/from16 v15, v16

    invoke-direct/range {v0 .. v11}, Lcom/samsung/android/media/slowmo/SlowMoExport;-><init>(Ljava/io/FileDescriptor;JJLjava/io/FileDescriptor;IIFLcom/samsung/android/media/slowmo/SlowMoExport$Listener;Z)V

    iput-object v0, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    iget-object v0, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    invoke-virtual {v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->start()V

    iput-boolean v15, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOurs:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvStart:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvEnd:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ms at "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvRate:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "x started ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v11, :cond_a2

    const-string v1, "offline render"

    goto :goto_a4

    :cond_a2
    const-string v1, "real time"

    :goto_a4
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b1
    .catchall {:try_start_c .. :try_end_b1} :catchall_b4

    return v15

    :cond_b2
    :goto_b2
    move v15, v3

    return v15

    :catchall_b4
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "save: stock path (neural export did not start: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    iput-boolean v2, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOurs:Z

    const/4 v1, 0x0

    iput-object v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    iput-object v1, v10, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCapture:Ljava/lang/Object;

    return v2
.end method

.method public static blacklist startCapture(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    :cond_8
    monitor-enter v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_1b

    :try_start_9
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object v2

    if-eq v2, v1, :cond_12

    const/4 p0, 0x1

    monitor-exit v1

    return p0

    :cond_12
    invoke-static {p0, v1}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->start(Ljava/lang/Object;Lcom/samsung/android/media/slowmo/SlowMoCapture;)Z

    move-result p0

    monitor-exit v1

    return p0

    :catchall_18
    move-exception p0

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_9 .. :try_end_1a} :catchall_18

    :try_start_1a
    throw p0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_1b

    :catchall_1b
    return v0
.end method

.method public static blacklist startEnd(Ljava/lang/Object;II)V
    .registers 4

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    iput p1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mStart:I

    iput p2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mEnd:I
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_9

    :catchall_9
    return-void
.end method

.method private declared-synchronized blacklist stop()Z
    .registers 7

    const-string v0, "save: Gallery stopped the capture at "

    monitor-enter p0

    :try_start_3
    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->pending()Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_11

    const/4 v0, 0x0

    iput-object v0, v1, Lcom/samsung/android/media/slowmo/SlowMoCapture$Fallback;->capture:Ljava/lang/Object;

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mPending:Ljava/lang/ref/WeakReference;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_58

    monitor-exit p0

    return v2

    :cond_11
    :try_start_11
    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOurs:Z
    :try_end_13
    .catchall {:try_start_11 .. :try_end_13} :catchall_58

    if-nez v1, :cond_18

    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :cond_18
    :try_start_18
    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    iget-boolean v3, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mFinished:Z

    if-nez v3, :cond_56

    if-eqz v1, :cond_56

    iput-boolean v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCancelled:Z

    invoke-virtual {v1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->cancel()V

    const-string v3, "SlowMoRouter"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->getProgress()F

    move-result v0

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v0, v5

    float-to-int v0, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " % ("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/samsung/android/media/slowmo/SlowMoExport;->isOffline()Z

    move-result v0

    if-eqz v0, :cond_45

    const-string v0, "offline render"

    goto :goto_47

    :cond_45
    const-string v0, "real-time recording"

    :goto_47
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "); nothing is saved"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catchall {:try_start_18 .. :try_end_56} :catchall_58

    :cond_56
    monitor-exit p0

    return v2

    :catchall_58
    move-exception v0

    :try_start_59
    monitor-exit p0
    :try_end_5a
    .catchall {:try_start_59 .. :try_end_5a} :catchall_58

    throw v0
.end method

.method public static blacklist stopCapture(Ljava/lang/Object;)Z
    .registers 2

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->stop()Z

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_f

    if-eqz p0, :cond_f

    const/4 p0, 0x1

    return p0

    :catchall_f
    :cond_f
    return v0
.end method


# virtual methods
.method public blacklist onFinished(Lcom/samsung/android/media/slowmo/SlowMoExport;ZLjava/lang/String;)V
    .registers 19

    move-object/from16 v0, p3

    const-string v12, "real-time path did not start: "

    const-string v1, "save: cancelled ("

    const-string v2, "save: offline render failed ("

    const-string v13, "save: neural export failed ("

    :try_start_a
    monitor-enter p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_c6

    :try_start_b
    iget-object v3, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    move-object/from16 v4, p1

    if-eq v4, v3, :cond_13

    :cond_11
    :goto_11
    monitor-exit p0

    return-void

    :cond_13
    iget-object v14, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCapture:Ljava/lang/Object;

    const/4 v3, 0x1

    const/4 v5, 0x0

    if-eqz p2, :cond_39

    iput-object v5, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCapture:Ljava/lang/Object;

    iput-object v5, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    iput-boolean v3, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mFinished:Z

    iget-boolean v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCancelled:Z

    if-nez v0, :cond_11

    const/4 v0, 0x0

    invoke-static {v14, v0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->of(Ljava/lang/Object;Z)Lcom/samsung/android/media/slowmo/SlowMoCapture;

    move-result-object v0

    if-ne v0, p0, :cond_11

    invoke-static {v14}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->handler(Ljava/lang/Object;)Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_11

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_11

    :cond_39
    monitor-exit p0
    :try_end_3a
    .catchall {:try_start_b .. :try_end_3a} :catchall_c3

    :try_start_3a
    invoke-direct {p0}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->clearOutput()V

    iget-boolean v6, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCancelled:Z

    if-eqz v6, :cond_5e

    iput-object v5, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCapture:Ljava/lang/Object;

    iput-object v5, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    iput-boolean v3, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mFinished:Z

    const-string v2, "SlowMoRouter"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "), output cleared"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_5e
    invoke-virtual {v4}, Lcom/samsung/android/media/slowmo/SlowMoExport;->isOffline()Z

    move-result v1

    if-eqz v1, :cond_a9

    const-string v1, "SlowMoRouter"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "), recording the neural playback instead"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7a
    .catchall {:try_start_3a .. :try_end_7a} :catchall_c6

    :try_start_7a
    new-instance v0, Lcom/samsung/android/media/slowmo/SlowMoExport;

    iget-object v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mIn:Ljava/io/FileDescriptor;

    iget-wide v2, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mInOffset:J

    iget-wide v4, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mInLength:J

    iget-object v6, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mOut:Ljava/io/FileDescriptor;

    iget v7, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvStart:I

    iget v8, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvEnd:I

    iget v9, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mDvRate:F

    const/4 v11, 0x0

    move-object v10, p0

    invoke-direct/range {v0 .. v11}, Lcom/samsung/android/media/slowmo/SlowMoExport;-><init>(Ljava/io/FileDescriptor;JJLjava/io/FileDescriptor;IIFLcom/samsung/android/media/slowmo/SlowMoExport$Listener;Z)V

    iput-object v0, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mExport:Lcom/samsung/android/media/slowmo/SlowMoExport;

    invoke-virtual {v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->start()V

    iget-boolean v1, p0, Lcom/samsung/android/media/slowmo/SlowMoCapture;->mCancelled:Z

    if-eqz v1, :cond_da

    invoke-virtual {v0}, Lcom/samsung/android/media/slowmo/SlowMoExport;->cancel()V
    :try_end_9b
    .catchall {:try_start_7a .. :try_end_9b} :catchall_9c

    return-void

    :catchall_9c
    move-exception v0

    :try_start_9d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_a9
    const-string v1, "SlowMoRouter"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "), falling back to the stock path"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0, v14}, Lcom/samsung/android/media/slowmo/SlowMoCapture;->fallback(Ljava/lang/Object;)V
    :try_end_c2
    .catchall {:try_start_9d .. :try_end_c2} :catchall_c6

    goto :goto_da

    :catchall_c3
    move-exception v0

    :try_start_c4
    monitor-exit p0
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_c3

    :try_start_c5
    throw v0
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_c6

    :catchall_c6
    move-exception v0

    const-string v1, "SlowMoRouter"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "save: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_da
    :goto_da
    return-void
.end method
