.class Lcom/android/systemui/k4/K4Steps$2;
.super Landroid/content/pm/PackageInstaller$SessionCallback;
.source "K4Steps.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Steps;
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

    .line 196
    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps$2;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-direct {p0}, Landroid/content/pm/PackageInstaller$SessionCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onActiveChanged(IZ)V
    .registers 3

    .line 199
    return-void
.end method

.method public onBadgingChanged(I)V
    .registers 2

    .line 198
    return-void
.end method

.method public onCreated(I)V
    .registers 5

    .line 197
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$2;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetlive(Lcom/android/systemui/k4/K4Steps;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$2;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/systemui/k4/K4StepMap;->installing(IJ)V

    :cond_15
    return-void
.end method

.method public onFinished(IZ)V
    .registers 6

    .line 201
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$2;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetlive(Lcom/android/systemui/k4/K4Steps;)Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$2;->this$0:Lcom/android/systemui/k4/K4Steps;

    invoke-static {v0}, Lcom/android/systemui/k4/K4Steps;->-$$Nest$fgetmap(Lcom/android/systemui/k4/K4Steps;)Lcom/android/systemui/k4/K4StepMap;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    invoke-virtual {v0, p1, p2, v1, v2}, Lcom/android/systemui/k4/K4StepMap;->installed(IZJ)V

    :cond_15
    return-void
.end method

.method public onProgressChanged(IF)V
    .registers 3

    .line 200
    return-void
.end method
