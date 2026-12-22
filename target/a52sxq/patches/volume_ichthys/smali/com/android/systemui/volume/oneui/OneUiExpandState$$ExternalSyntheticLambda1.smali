.class public final synthetic Lcom/android/systemui/volume/oneui/OneUiExpandState$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiExpandState$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiExpandState$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/OneUiExpandState;->lambda$observeChanges$0(Lcom/android/systemui/volume/oneui/OneUiExpandState$Listener;)V

    return-void
.end method
