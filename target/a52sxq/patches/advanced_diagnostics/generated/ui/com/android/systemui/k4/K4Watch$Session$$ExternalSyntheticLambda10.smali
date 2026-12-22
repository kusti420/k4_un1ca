.class public final synthetic Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Watch$Session;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/database/ContentObserver;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Watch$Session;Ljava/lang/String;Landroid/database/ContentObserver;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/k4/K4Watch$Session;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;->f$2:Landroid/database/ContentObserver;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/k4/K4Watch$Session;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda10;->f$2:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/k4/K4Watch$Session;->lambda$open$2$com-android-systemui-k4-K4Watch$Session(Ljava/lang/String;Landroid/database/ContentObserver;)V

    return-void
.end method
