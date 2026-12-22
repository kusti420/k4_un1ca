.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;
.super Ljava/lang/Object;
.source "ShoalEditLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Place"
.end annotation


# instance fields
.field final index:I

.field final kind:I


# direct methods
.method constructor <init>(II)V
    .registers 3

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    .line 74
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    .line 75
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 4

    .line 79
    instance-of v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    if-eqz v0, :cond_14

    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-ne v0, v1, :cond_14

    iget p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    if-ne p1, v0, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return p1
.end method

.method public hashCode()I
    .registers 3

    .line 84
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    .line 89
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-nez v0, :cond_7

    const-string v0, "Big("

    goto :goto_11

    :cond_7
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_f

    const-string v0, "Junction("

    goto :goto_11

    :cond_f
    const-string v0, "Circle("

    :goto_11
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
