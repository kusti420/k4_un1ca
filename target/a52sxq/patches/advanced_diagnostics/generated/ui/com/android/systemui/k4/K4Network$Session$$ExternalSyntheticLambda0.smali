.class public final synthetic Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Network$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Network$Session;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/k4/K4Network$Session;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->lambda$open$0$com-android-systemui-k4-K4Network$Session()V

    return-void
.end method
