.class public final synthetic Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;

.field public final synthetic f$1:Lcom/android/systemui/recents/slim/SlimPanel$Pending;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;Lcom/android/systemui/recents/slim/SlimPanel$Pending;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;

    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemui/recents/slim/SlimPanel$Pending;

    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel$1Refresh;->lambda$request$0$com-android-systemui-recents-slim-SlimPanel$1Refresh(Lcom/android/systemui/recents/slim/SlimPanel$Pending;)V

    return-void
.end method
