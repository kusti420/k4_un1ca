.class final Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;
.super Ljava/lang/Object;
.source "OneUiVolumeSlider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Palette"
.end annotation


# instance fields
.field final expandedStrokeColor:I

.field final expandedTrack:I

.field final fill:I

.field final glyph:I

.field final trackStrokeColor:I


# direct methods
.method constructor <init>(IIIII)V
    .registers 6

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->fill:I

    .line 74
    iput p2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->glyph:I

    .line 75
    iput p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->trackStrokeColor:I

    .line 76
    iput p4, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->expandedTrack:I

    .line 77
    iput p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;->expandedStrokeColor:I

    .line 78
    return-void
.end method
