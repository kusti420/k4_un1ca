.class public final synthetic Lcom/android/systemui/volume/oneui/Springs$DynSpring$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/Springs$DynSpring;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    iput-wide p2, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring$$ExternalSyntheticLambda0;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/Springs$DynSpring;

    iget-wide v1, p0, Lcom/android/systemui/volume/oneui/Springs$DynSpring$$ExternalSyntheticLambda0;->f$1:J

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/volume/oneui/Springs$DynSpring;->lambda$doFrame$0$com-android-systemui-volume-oneui-Springs$DynSpring(J)V

    return-void
.end method
