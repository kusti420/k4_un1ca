.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;
.super Ljava/lang/Object;
.source "ShoalEditParts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tray"
.end annotation


# instance fields
.field final columns:I

.field private final least:F

.field private final paint:Landroid/text/TextPaint;

.field final size:F

.field private final user:F

.field final width:I


# direct methods
.method private constructor <init>(IFILandroid/text/TextPaint;FF)V
    .registers 7

    .line 185
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 186
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->columns:I

    .line 187
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->size:F

    .line 188
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->width:I

    .line 189
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->paint:Landroid/text/TextPaint;

    .line 190
    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->user:F

    .line 191
    iput p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->least:F

    .line 192
    return-void
.end method

.method synthetic constructor <init>(IFILandroid/text/TextPaint;FFLcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts-IA;)V
    .registers 8

    invoke-direct/range {p0 .. p6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;-><init>(IFILandroid/text/TextPaint;FF)V

    return-void
.end method


# virtual methods
.method sizeOf(Ljava/lang/CharSequence;)F
    .registers 7

    .line 196
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->size:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_8

    return v1

    .line 197
    :cond_8
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->paint:Landroid/text/TextPaint;

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->width:I

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->user:F

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->least:F

    invoke-static {v0, p1, v2, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names;->-$$Nest$smwhole(Landroid/text/TextPaint;Ljava/lang/CharSequence;IFF)F

    move-result p1

    .line 198
    cmpl-float v0, p1, v1

    if-nez v0, :cond_1b

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->least:F

    goto :goto_21

    :cond_1b
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Names$Tray;->size:F

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    :goto_21
    return p1
.end method
