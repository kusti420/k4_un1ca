.class public final synthetic Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;

    invoke-interface {v0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Callbacks;->onExpandClicked()V

    return-void
.end method
