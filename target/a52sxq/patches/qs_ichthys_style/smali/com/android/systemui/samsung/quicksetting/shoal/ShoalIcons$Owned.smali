.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;
.super Landroid/graphics/drawable/DrawableWrapper;
.source "ShoalIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Owned"
.end annotation


# instance fields
.field private final height:I

.field private final width:I


# direct methods
.method constructor <init>(Landroid/graphics/drawable/Drawable;II)V
    .registers 4

    .line 239
    invoke-direct {p0, p1}, Landroid/graphics/drawable/DrawableWrapper;-><init>(Landroid/graphics/drawable/Drawable;)V

    .line 240
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;->width:I

    .line 241
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;->height:I

    .line 242
    return-void
.end method


# virtual methods
.method public getIntrinsicHeight()I
    .registers 2

    .line 251
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;->height:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    .line 246
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Owned;->width:I

    return v0
.end method
