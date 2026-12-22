.class public final synthetic Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/systemui/k4/K4Audio$Sample;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Audio$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Audio$Session;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda9;->f$0:Lcom/android/systemui/k4/K4Audio$Session;

    return-void
.end method


# virtual methods
.method public final read()Ljava/lang/String;
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Audio$Session$$ExternalSyntheticLambda9;->f$0:Lcom/android/systemui/k4/K4Audio$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Audio$Session;->lambda$phase$1$com-android-systemui-k4-K4Audio$Session()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
