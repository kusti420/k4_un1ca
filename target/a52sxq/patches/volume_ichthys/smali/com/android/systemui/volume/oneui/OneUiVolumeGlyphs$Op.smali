.class final Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;
.super Ljava/lang/Object;
.source "OneUiVolumeGlyphs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Op"
.end annotation


# instance fields
.field final cap:I

.field final fill:Z

.field final join:I

.field final pathData:Ljava/lang/String;

.field final stroke:Z

.field final strokeWidth:F


# direct methods
.method constructor <init>(Ljava/lang/String;ZZFII)V
    .registers 7

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->pathData:Ljava/lang/String;

    .line 21
    iput-boolean p2, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->fill:Z

    .line 22
    iput-boolean p3, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->stroke:Z

    .line 23
    iput p4, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->strokeWidth:F

    .line 24
    iput p5, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->cap:I

    .line 25
    iput p6, p0, Lcom/android/systemui/volume/oneui/OneUiVolumeGlyphs$Op;->join:I

    .line 26
    return-void
.end method
