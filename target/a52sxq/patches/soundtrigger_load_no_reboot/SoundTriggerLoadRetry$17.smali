.class Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$17;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "SoundTriggerLoadRetry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->registerTelephony(Landroid/content/Context;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 734
    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 1

    .line 737
    invoke-static {}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->-$$Nest$smsyncSubscriptions()V

    .line 738
    return-void
.end method
