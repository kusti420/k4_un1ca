.class Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$20;
.super Ljava/lang/Object;
.source "SoundTriggerLoadRetry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 1059
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 1062
    const-wide/16 v0, 0x1388

    const-string v2, "audio stopped"

    invoke-static {v0, v1, v2}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->-$$Nest$smschedule(JLjava/lang/String;)V

    .line 1063
    return-void
.end method
