.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogViewBinder$Accessibility$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogViewModel;->resetDialogTimeout()V

    return-void
.end method
