.class public final synthetic Lcom/android/systemui/k4/K4Diagnostics$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Diagnostics;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Diagnostics;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Diagnostics$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/k4/K4Diagnostics;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Diagnostics$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/k4/K4Diagnostics;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {v0, p1}, Lcom/android/systemui/k4/K4Diagnostics;->lambda$onCreate$0$com-android-systemui-k4-K4Diagnostics(Ljava/lang/Boolean;)V

    return-void
.end method
