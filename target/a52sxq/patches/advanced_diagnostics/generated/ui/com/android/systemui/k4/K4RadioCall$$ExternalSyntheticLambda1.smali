.class public final synthetic Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/util/function/Supplier;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/systemui/k4/K4RadioCall$$ExternalSyntheticLambda1;->f$1:Ljava/util/function/Supplier;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4RadioCall;->lambda$path$0(Landroid/content/Context;Ljava/util/function/Supplier;)V

    return-void
.end method
