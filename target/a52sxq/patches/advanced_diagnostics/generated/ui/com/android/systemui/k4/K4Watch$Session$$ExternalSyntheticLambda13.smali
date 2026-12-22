.class public final synthetic Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/k4/K4Watch$Read;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Watch$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Watch$Session;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda13;->f$0:Lcom/android/systemui/k4/K4Watch$Session;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda13;->f$0:Lcom/android/systemui/k4/K4Watch$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Watch$Session;->lambda$settings$0$com-android-systemui-k4-K4Watch$Session()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
