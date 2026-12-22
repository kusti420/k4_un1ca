.class public final synthetic Lcom/android/systemui/volume/oneui/VolumeDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/volume/oneui/VolumeDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/volume/oneui/VolumeDialog;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialog$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/volume/oneui/VolumeDialog;

    invoke-virtual {v0}, Lcom/android/systemui/volume/oneui/VolumeDialog;->lambda$onTouchEvent$0$com-android-systemui-volume-oneui-VolumeDialog()V

    return-void
.end method
