.class public final synthetic Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Steps;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Steps;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/k4/K4Steps;

    iput p2, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda5;->f$1:I

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/k4/K4Steps;

    iget v1, p0, Lcom/android/systemui/k4/K4Steps$$ExternalSyntheticLambda5;->f$1:I

    check-cast p1, Landroid/telephony/PreciseCallState;

    invoke-virtual {v0, v1, p1}, Lcom/android/systemui/k4/K4Steps;->lambda$sims$0$com-android-systemui-k4-K4Steps(ILandroid/telephony/PreciseCallState;)V

    return-void
.end method
