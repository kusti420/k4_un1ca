.class final Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;
.super Ljava/lang/Object;
.source "OneUiVolumeSlider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Gesture"
.end annotation


# instance fields
.field dragStarted:Z

.field hapticUser:I

.field lastX:F

.field lastY:F

.field latestValue:F

.field mode:I

.field pointerId:I

.field slopX:F

.field slopY:F

.field startValue:F

.field swipeFired:Z

.field tapAlive:Z

.field totalX:F

.field totalY:F

.field upX:F

.field upY:F


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 498
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 503
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->tapAlive:Z

    .line 510
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;->hapticUser:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/volume/oneui/OneUiVolumeSlider-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Gesture;-><init>()V

    return-void
.end method
