.class final Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;
.super Landroid/telephony/TelephonyCallback;
.source "SoundTriggerLoadRetry.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$CallStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SubCall"
.end annotation


# instance fields
.field state:I

.field final subId:I

.field final tm:Landroid/telephony/TelephonyManager;


# direct methods
.method constructor <init>(ILandroid/telephony/TelephonyManager;)V
    .registers 4

    .line 256
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    .line 254
    const/4 v0, -0x1

    iput v0, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->state:I

    .line 257
    iput p1, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->subId:I

    .line 258
    iput-object p2, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->tm:Landroid/telephony/TelephonyManager;

    .line 259
    return-void
.end method


# virtual methods
.method public onCallStateChanged(I)V
    .registers 2

    .line 263
    iput p1, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$SubCall;->state:I

    .line 264
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->-$$Nest$smupdateTelephony()V

    .line 265
    return-void
.end method
