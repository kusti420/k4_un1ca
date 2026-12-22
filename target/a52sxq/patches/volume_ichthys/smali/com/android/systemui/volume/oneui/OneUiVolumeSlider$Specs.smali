.class final Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs;
.super Ljava/lang/Object;
.source "OneUiVolumeSlider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/OneUiVolumeSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Specs"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;
    }
.end annotation


# static fields
.field static final AFFORDANCE_BOX:F = 36.0f

.field static final DARK:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;

.field static final DISABLED_ALPHA:F = 0.7f

.field static final DOT_SIZE:F = 3.5f

.field static final DOT_SPACING:F = 3.0f

.field static final ELEVATION:F = 12.0f

.field static final EXPANDED_STROKE:F = 0.75f

.field static final GLYPH_INSET:F = 4.0f

.field static final GLYPH_SIZE:F = 28.0f

.field static final ICON_SIZE:F = 28.0f

.field static final LIGHT:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;

.field static final NUMBER_SIZE_SP:F = 13.0f

.field static final SWIPE_DISTANCE:F = 30.0f

.field static final TRACK_HEIGHT:F = 210.0f

.field static final TRACK_STROKE:F = 1.0f

.field static final TRACK_WIDTH:F = 36.0f


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 81
    new-instance v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;

    const/high16 v4, 0x14000000

    const v5, 0x4dcccccc    # 4.294967E8f

    const v1, -0xd000001

    const v2, -0xdadadb

    const v3, 0xdffffff

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;-><init>(IIIII)V

    sput-object v0, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs;->LIGHT:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;

    .line 82
    new-instance v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;

    const/high16 v5, 0x40000000    # 2.0f

    const v6, 0x2ecccccc

    const v2, 0x40fafafa

    const v3, -0x50506

    const v4, 0xdffffff

    invoke-direct/range {v1 .. v6}, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;-><init>(IIIII)V

    sput-object v1, Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs;->DARK:Lcom/android/systemui/volume/oneui/OneUiVolumeSlider$Specs$Palette;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
