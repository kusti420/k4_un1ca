.class public final synthetic Lcom/android/systemui/k4/K4Steps$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/k4/K4Steps$Task;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Steps;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Steps;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/k4/K4Steps;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps$1;->lambda$onSubscriptionsChanged$0(Lcom/android/systemui/k4/K4Steps;)V

    return-void
.end method
