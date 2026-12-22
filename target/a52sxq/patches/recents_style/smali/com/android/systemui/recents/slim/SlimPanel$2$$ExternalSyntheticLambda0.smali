.class public final synthetic Lcom/android/systemui/recents/slim/SlimPanel$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/recents/slim/SlimPanel$2;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/recents/slim/SlimPanel$2;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimPanel$2$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/recents/slim/SlimPanel$2;

    iput p2, p0, Lcom/android/systemui/recents/slim/SlimPanel$2$$ExternalSyntheticLambda0;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimPanel$2$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/recents/slim/SlimPanel$2;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimPanel$2$$ExternalSyntheticLambda0;->f$1:I

    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimPanel$2;->lambda$onTaskProfileLocked$0$com-android-systemui-recents-slim-SlimPanel$2(I)V

    return-void
.end method
