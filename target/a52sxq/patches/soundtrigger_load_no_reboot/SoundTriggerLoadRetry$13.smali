.class Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$13;
.super Ljava/lang/Object;
.source "SoundTriggerLoadRetry.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->registerState()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$mode:I


# direct methods
.method constructor <init>(I)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 634
    iput p1, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$13;->val$mode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 637
    iget v0, p0, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry$13;->val$mode:I

    invoke-static {v0}, Lcom/samsung/android/server/soundtrigger/SoundTriggerLoadRetry;->-$$Nest$smonMode(I)V

    .line 638
    return-void
.end method
