.class Lcom/android/systemui/k4/K4Steps$1;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "K4Steps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4Steps;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/k4/K4Steps;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Steps;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps$1;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method

.method static synthetic lambda$onSubscriptionsChanged$0(Lcom/android/systemui/k4/K4Steps;)V
    .registers 1

    .line 152
    invoke-static {p0}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$msims(Lcom/android/systemui/k4/K4Steps;)V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 4

    .line 152
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$1;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetlive(Lcom/android/systemui/k4/K4Steps;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$1;->this$0:Lcom/android/systemui/k4/K4Steps;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Steps$1;->this$0:Lcom/android/systemui/k4/K4Steps;

    new-instance v2, Lcom/android/systemui/k4/K4Steps$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/android/systemui/k4/K4Steps$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/k4/K4Steps;)V

    invoke-static {v0, v2}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$mpart(Lcom/android/systemui/k4/K4Steps;Lcom/android/systemui/k4/K4Steps$Task;)V

    :cond_14
    return-void
.end method
