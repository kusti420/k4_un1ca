.class Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$18;
.super Ljava/lang/Object;
.source "SoundTriggerLoadRetry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->syncSubscriptions()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 779
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 1

    .line 782
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->-$$Nest$smsyncSubscriptions()V

    .line 783
    return-void
.end method
