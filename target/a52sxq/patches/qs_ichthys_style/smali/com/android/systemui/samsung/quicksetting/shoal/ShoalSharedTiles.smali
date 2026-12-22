.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;
.super Landroid/graphics/drawable/Drawable;
.source "ShoalSharedTiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;
    }
.end annotation


# instance fields
.field private count:I

.field private drawing:Z

.field private grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

.field private gridGeneration:I

.field private final gridXY:[I

.field private host:Landroid/view/ViewGroup;

.field private final hostXY:[I

.field private final pairs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;",
            ">;"
        }
    .end annotation
.end field

.field private progress:F

.field private row:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

.field private rowGeneration:I

.field private final rowXY:[I


# direct methods
.method constructor <init>()V
    .registers 3

    .line 18
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->pairs:Ljava/util/ArrayList;

    .line 25
    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->rowXY:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->gridXY:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->hostXY:[I

    return-void
.end method

.method private matchTiles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;)V
    .registers 10

    .line 97
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    if-ge v1, v2, :cond_14

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->pairs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->restore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 98
    :cond_14
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    .line 100
    nop

    :goto_17
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_78

    .line 101
    invoke-virtual {p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 102
    instance-of v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-eqz v2, :cond_75

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-eqz v2, :cond_75

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v2

    if-nez v2, :cond_32

    goto :goto_75

    .line 103
    :cond_32
    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 104
    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->matching(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    move-result-object v2

    .line 105
    if-eqz v2, :cond_75

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v3

    if-eqz v3, :cond_75

    invoke-virtual {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result v3

    if-nez v3, :cond_47

    goto :goto_75

    .line 106
    :cond_47
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->pairs:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    if-ne v3, v4, :cond_5c

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->pairs:Ljava/util/ArrayList;

    new-instance v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;

    invoke-direct {v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles-IA;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_5c
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->pairs:Ljava/util/ArrayList;

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;

    .line 108
    iput-object v2, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->small:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 109
    iput-object v1, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->large:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 110
    const/4 v3, 0x1

    invoke-virtual {v2, v3, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setInSharedLayer(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;)V

    .line 111
    invoke-virtual {v1, v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setInSharedLayer(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;)V

    .line 100
    :cond_75
    :goto_75
    add-int/lit8 v0, v0, 0x1

    goto :goto_17

    .line 113
    :cond_78
    return-void
.end method

.method private static matching(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;
    .registers 6

    .line 116
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_31

    .line 117
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 118
    instance-of v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    if-nez v2, :cond_10

    goto :goto_2e

    .line 119
    :cond_10
    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 120
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    if-ne v2, v3, :cond_19

    return-object v1

    .line 121
    :cond_19
    iget-object v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v2}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v2

    .line 122
    if-eqz v2, :cond_2e

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->tile:Lcom/android/systemui/plugins/qs/QSTile;

    invoke-interface {v3}, Lcom/android/systemui/plugins/qs/QSTile;->getTileSpec()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2e

    return-object v1

    .line 116
    :cond_2e
    :goto_2e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 124
    :cond_31
    const/4 p0, 0x0

    return-object p0
.end method

.method private static restore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;)V
    .registers 4

    .line 44
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->small:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setInSharedLayer(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;)V

    .line 45
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->large:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    invoke-virtual {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->setInSharedLayer(ZLcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;)V

    .line 46
    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->large:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->small:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 47
    return-void
.end method


# virtual methods
.method clear()V
    .registers 4

    .line 35
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    if-ge v1, v2, :cond_14

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->pairs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->restore(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 36
    :cond_14
    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    .line 37
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroupOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    .line 38
    :cond_23
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    .line 39
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->row:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    .line 40
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    .line 41
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 133
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->drawing:Z

    .line 135
    const/4 v0, 0x0

    move v1, v0

    :goto_5
    :try_start_5
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    if-ge v1, v2, :cond_2d

    .line 136
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->pairs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;

    .line 137
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    .line 138
    iget v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->x:F

    iget v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->y:F

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 139
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->large:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget v5, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->w:F

    iget v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->h:F

    iget v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->progress:F

    invoke-virtual {v4, p1, v5, v2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->drawShared(Landroid/graphics/Canvas;FFF)V

    .line 140
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V
    :try_end_2a
    .catchall {:try_start_5 .. :try_end_2a} :catchall_31

    .line 135
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 143
    :cond_2d
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->drawing:Z

    .line 144
    nop

    .line 145
    return-void

    .line 143
    :catchall_31
    move-exception p1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->drawing:Z

    .line 144
    throw p1
.end method

.method public getOpacity()I
    .registers 2

    .line 149
    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    .line 147
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .line 148
    return-void
.end method

.method tileChanged()V
    .registers 2

    .line 129
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->drawing:Z

    if-nez v0, :cond_7

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->invalidateSelf()V

    .line 130
    :cond_7
    return-void
.end method

.method update(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;FF)V
    .registers 15

    .line 50
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->row:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    if-ne p1, v0, :cond_8

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    if-eq p2, v0, :cond_59

    .line 51
    :cond_8
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->clear()V

    .line 52
    if-eqz p1, :cond_145

    if-eqz p2, :cond_145

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_145

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_1d

    goto/16 :goto_145

    .line 53
    :cond_1d
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    :goto_21
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_42

    .line 54
    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    :goto_29
    if-eqz v1, :cond_38

    .line 55
    if-ne v0, v1, :cond_33

    move-object v1, v0

    check-cast v1, Landroid/view/ViewGroup;

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    goto :goto_38

    .line 54
    :cond_33
    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    goto :goto_29

    .line 57
    :cond_38
    :goto_38
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    if-eqz v1, :cond_3d

    goto :goto_42

    .line 53
    :cond_3d
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_21

    .line 59
    :cond_42
    :goto_42
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    if-nez v0, :cond_47

    return-void

    .line 60
    :cond_47
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->gridGeneration:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->rowGeneration:I

    .line 61
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->row:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    .line 62
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->grid:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;

    .line 63
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getOverlay()Landroid/view/ViewGroupOverlay;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewGroupOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    .line 65
    :cond_59
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    if-nez v0, :cond_5e

    return-void

    .line 67
    :cond_5e
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->progress:F

    cmpl-float v0, v0, p3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_68

    move v0, v1

    goto :goto_69

    :cond_68
    move v0, v2

    .line 68
    :goto_69
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->progress:F

    .line 69
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->rowGeneration:I

    iget v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutGeneration:I

    if-ne v3, v4, :cond_77

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->gridGeneration:I

    iget v4, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->layoutGeneration:I

    if-eq v3, v4, :cond_83

    .line 70
    :cond_77
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->matchTiles(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;)V

    .line 71
    iget v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->layoutGeneration:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->rowGeneration:I

    .line 72
    iget v0, p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->layoutGeneration:I

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->gridGeneration:I

    .line 73
    move v0, v1

    .line 75
    :cond_83
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->hostXY:[I

    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->getLocationInWindow([I)V

    .line 76
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->rowXY:[I

    invoke-virtual {p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getLocationInWindow([I)V

    .line 77
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->gridXY:[I

    invoke-virtual {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalGrid;->getLocationInWindow([I)V

    .line 78
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->rowXY:[I

    aget p1, p1, v1

    int-to-float p1, p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->row:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;

    invoke-virtual {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedRow;->getTranslationY()F

    move-result p2

    sub-float/2addr p1, p2

    .line 79
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->gridXY:[I

    aget p2, p2, v1

    int-to-float p2, p2

    sub-float/2addr p2, p4

    .line 80
    move p4, v2

    :goto_a7
    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->count:I

    if-ge p4, v3, :cond_130

    .line 81
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->pairs:Ljava/util/ArrayList;

    invoke-virtual {v3, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;

    .line 82
    iget-object v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->small:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    iget-object v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->large:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;

    .line 83
    iget-object v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->rowXY:[I

    aget v6, v6, v2

    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getLeft()I

    move-result v7

    add-int/2addr v6, v7

    int-to-float v6, v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->gridXY:[I

    aget v7, v7, v2

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getLeft()I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    invoke-static {v6, v7, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->lerp(FFF)F

    move-result v6

    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->hostXY:[I

    aget v7, v7, v2

    int-to-float v7, v7

    sub-float/2addr v6, v7

    .line 84
    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getTop()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, p1

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getTop()I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v8, p2

    invoke-static {v7, v8, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->lerp(FFF)F

    move-result v7

    iget-object v8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->hostXY:[I

    aget v8, v8, v1

    int-to-float v8, v8

    sub-float/2addr v7, v8

    .line 85
    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getWidth()I

    move-result v9

    int-to-float v9, v9

    invoke-static {v8, v9, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->lerp(FFF)F

    move-result v8

    .line 86
    invoke-virtual {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-static {v4, v5, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMotion;->lerp(FFF)F

    move-result v4

    .line 87
    iget v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->x:F

    cmpl-float v5, v6, v5

    if-nez v5, :cond_122

    iget v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->y:F

    cmpl-float v5, v7, v5

    if-nez v5, :cond_122

    iget v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->w:F

    cmpl-float v5, v8, v5

    if-nez v5, :cond_122

    iget v5, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->h:F

    cmpl-float v5, v4, v5

    if-eqz v5, :cond_120

    goto :goto_122

    :cond_120
    move v5, v2

    goto :goto_123

    :cond_122
    :goto_122
    move v5, v1

    :goto_123
    or-int/2addr v0, v5

    .line 88
    iput v6, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->x:F

    iput v7, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->y:F

    iput v8, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->w:F

    iput v4, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles$Pair;->h:F

    .line 80
    add-int/lit8 p4, p4, 0x1

    goto/16 :goto_a7

    .line 90
    :cond_130
    if-eqz v0, :cond_144

    .line 91
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result p1

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->host:Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getHeight()I

    move-result p2

    invoke-virtual {p0, v2, v2, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->setBounds(IIII)V

    .line 92
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalSharedTiles;->invalidateSelf()V

    .line 94
    :cond_144
    return-void

    .line 52
    :cond_145
    :goto_145
    return-void
.end method
