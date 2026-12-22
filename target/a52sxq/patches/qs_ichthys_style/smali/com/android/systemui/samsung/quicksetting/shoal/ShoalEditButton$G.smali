.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;
.super Ljava/lang/Object;
.source "ShoalEditButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "G"
.end annotation


# instance fields
.field cx:F

.field cy:F

.field lastQuad:Z

.field final path:Landroid/graphics/Path;

.field sx:F

.field sy:F

.field x:F

.field y:F


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 191
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->path:Landroid/graphics/Path;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;-><init>()V

    return-void
.end method


# virtual methods
.method close()V
    .registers 2

    .line 248
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 249
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->sx:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    .line 250
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->sy:F

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    .line 251
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lastQuad:Z

    .line 252
    return-void
.end method

.method hRel(F)V
    .registers 3

    .line 222
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    add-float/2addr v0, p1

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineTo(FF)V

    .line 223
    return-void
.end method

.method lineRel(FF)V
    .registers 4

    .line 214
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    add-float/2addr v0, p1

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    add-float/2addr p1, p2

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineTo(FF)V

    .line 215
    return-void
.end method

.method lineTo(FF)V
    .registers 4

    .line 207
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 208
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    .line 209
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    .line 210
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lastQuad:Z

    .line 211
    return-void
.end method

.method moveRel(FF)V
    .registers 4

    .line 203
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    add-float/2addr v0, p1

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    add-float/2addr p1, p2

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->moveTo(FF)V

    .line 204
    return-void
.end method

.method moveTo(FF)V
    .registers 4

    .line 196
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 197
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->sx:F

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    .line 198
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->sy:F

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    .line 199
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lastQuad:Z

    .line 200
    return-void
.end method

.method quadRel(FFFF)V
    .registers 6

    .line 235
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    add-float/2addr v0, p1

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    add-float/2addr p1, p2

    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    add-float/2addr p2, p3

    iget p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    add-float/2addr p3, p4

    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadTo(FFFF)V

    .line 236
    return-void
.end method

.method quadTo(FFFF)V
    .registers 6

    .line 226
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->path:Landroid/graphics/Path;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 227
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->cx:F

    .line 228
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->cy:F

    .line 229
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    .line 230
    iput p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    .line 231
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lastQuad:Z

    .line 232
    return-void
.end method

.method reflQuadRel(FF)V
    .registers 4

    .line 244
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    add-float/2addr v0, p1

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    add-float/2addr p1, p2

    invoke-virtual {p0, v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->reflQuadTo(FF)V

    .line 245
    return-void
.end method

.method reflQuadTo(FF)V
    .registers 6

    .line 239
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lastQuad:Z

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v0, :cond_d

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    mul-float/2addr v0, v1

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->cx:F

    sub-float/2addr v0, v2

    goto :goto_f

    :cond_d
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    :goto_f
    iget-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lastQuad:Z

    if-eqz v2, :cond_1a

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    mul-float/2addr v2, v1

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->cy:F

    sub-float/2addr v2, v1

    goto :goto_1c

    :cond_1a
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    .line 240
    :goto_1c
    invoke-virtual {p0, v0, v2, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->quadTo(FFFF)V

    .line 241
    return-void
.end method

.method vRel(F)V
    .registers 4

    .line 218
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->x:F

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->y:F

    add-float/2addr v1, p1

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditButton$G;->lineTo(FF)V

    .line 219
    return-void
.end method
