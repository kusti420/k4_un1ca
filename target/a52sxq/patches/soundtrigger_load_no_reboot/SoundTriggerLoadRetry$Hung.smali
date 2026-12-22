.class final Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;
.super Ljava/lang/Object;
.source "SoundTriggerLoadRetry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Hung"
.end annotation


# instance fields
.field deferred:Z

.field final hal:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

.field final since:J

.field when:Ljava/lang/String;

.field final where:Ljava/lang/Exception;


# direct methods
.method constructor <init>(Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;Ljava/lang/Exception;J)V
    .registers 6

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 184
    const-string v0, "during a call"

    iput-object v0, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->when:Ljava/lang/String;

    .line 187
    iput-object p1, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->hal:Lcom/android/server/soundtrigger_middleware/SoundTriggerHalWatchdog;

    .line 188
    iput-object p2, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->where:Ljava/lang/Exception;

    .line 189
    iput-wide p3, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$Hung;->since:J

    .line 190
    return-void
.end method
