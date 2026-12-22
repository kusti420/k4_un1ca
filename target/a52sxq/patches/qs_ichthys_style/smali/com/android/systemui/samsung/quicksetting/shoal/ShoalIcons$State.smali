.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;
.super Ljava/lang/Object;
.source "ShoalIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field final alpha:I

.field final direction:I

.field final level:I

.field final state:[I


# direct methods
.method constructor <init>(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    .line 53
    if-eqz v0, :cond_10

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->state:[I

    .line 54
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->level:I

    .line 55
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getLayoutDirection()I

    move-result v0

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->direction:I

    .line 56
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->alpha:I

    .line 57
    return-void
.end method


# virtual methods
.method matches(Landroid/graphics/drawable/Drawable;)Z
    .registers 4

    .line 60
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->level:I

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v1

    if-ne v0, v1, :cond_26

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->direction:I

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getLayoutDirection()I

    move-result v1

    if-ne v0, v1, :cond_26

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->alpha:I

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v1

    if-ne v0, v1, :cond_26

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->state:[I

    .line 61
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result p1

    if-eqz p1, :cond_26

    const/4 p1, 0x1

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    .line 60
    :goto_27
    return p1
.end method
