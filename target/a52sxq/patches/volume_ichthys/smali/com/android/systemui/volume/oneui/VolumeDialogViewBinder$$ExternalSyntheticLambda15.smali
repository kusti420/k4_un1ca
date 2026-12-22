.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda15;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$$ExternalSyntheticLambda15;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder;->lambda$animateVisibility$0$com-android-systemui-volume-oneui-VolumeDialogViewBinder()V

    return-void
.end method
