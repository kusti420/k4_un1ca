.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
.super Ljava/lang/Object;
.source "ShoalEditLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;
    }
.end annotation


# static fields
.field static final BIG:I = 0x0

.field static final CIRCLE:I = 0x2

.field static final JUNCTION:I = 0x1

.field static final NONE:I = -0x1

.field static final PER_PAGE:I = 0x4

.field static final ROWS_PER_PAGE:I = 0x5

.field static final TRAY:I = 0x3


# instance fields
.field final big:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final circles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final collapsed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final slots:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    .line 35
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    .line 36
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    .line 37
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    .line 38
    return-void
.end method

.method static below(I)I
    .registers 3

    .line 51
    if-ltz p0, :cond_d

    rem-int/lit8 v0, p0, 0x5

    const/4 v1, 0x4

    if-ne v0, v1, :cond_8

    goto :goto_d

    .line 52
    :cond_8
    div-int/lit8 p0, p0, 0x5

    mul-int/2addr p0, v1

    add-int/2addr p0, v0

    return p0

    .line 51
    :cond_d
    :goto_d
    const/4 p0, -0x1

    return p0
.end method

.method static collapsedPlace(Ljava/util/List;Ljava/lang/String;II)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 394
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 395
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 396
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-lt p0, p3, :cond_10

    const/4 p0, 0x0

    return-object p0

    .line 397
    :cond_10
    invoke-static {v0, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->inserted(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static collapsedToTray(Ljava/util/List;Ljava/lang/String;Z)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 402
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 403
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 404
    if-eqz p2, :cond_11

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return-object v0
.end method

.method static decode(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;"
        }
    .end annotation

    .line 288
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, p3, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->decode(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p0

    return-object p0
.end method

.method static decode(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;"
        }
    .end annotation

    .line 296
    invoke-static {p0, p4, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->expandedSpecs(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p4

    .line 297
    invoke-static {p1, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->bigSpecs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 298
    invoke-static {p2, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->junctionSlots(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 297
    invoke-static {p4, p1, p2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->ofOrdered(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    .line 299
    invoke-static {p3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->pickedQuick(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->withCollapsed(Ljava/util/List;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p0

    return-object p0
.end method

.method static honeycombRowOf(II)I
    .registers 6

    .line 411
    nop

    .line 412
    const/4 v0, 0x6

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;->honeycombRows(II)[[I

    move-result-object p1

    .line 413
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_9
    array-length v3, p1

    if-ge v1, v3, :cond_17

    .line 414
    aget-object v3, p1, v1

    aget v3, v3, v0

    add-int/2addr v2, v3

    .line 415
    if-ge p0, v2, :cond_14

    return v1

    .line 413
    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 417
    :cond_17
    return v0
.end method

.method static inserted(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 342
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 343
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 344
    invoke-interface {p0, v0, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 345
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 346
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p2

    invoke-interface {p0, p1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 347
    return-object v1
.end method

.method static junctionCount(I)I
    .registers 2

    .line 57
    const/4 v0, 0x2

    div-int/2addr p0, v0

    .line 58
    if-ge p0, v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 59
    :cond_6
    add-int/lit8 p0, p0, -0x1

    .line 60
    div-int/lit8 v0, p0, 0x5

    .line 61
    sub-int/2addr p0, v0

    return p0
.end method

.method static of(Ljava/util/List;Ljava/util/Collection;Ljava/util/List;Ljava/util/List;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;"
        }
    .end annotation

    .line 357
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 358
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 359
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 360
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_13
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_33

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_2e

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    goto :goto_2f

    :cond_2e
    const/4 v3, 0x0

    :goto_2f
    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    .line 361
    :cond_33
    :goto_33
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4f

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_4f

    .line 362
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_33

    .line 364
    :cond_4f
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 365
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 366
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_62
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_83

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 367
    invoke-virtual {v1, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_75

    goto :goto_62

    .line 368
    :cond_75
    invoke-interface {p2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7f

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_82

    :cond_7f
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 369
    :goto_82
    goto :goto_62

    .line 370
    :cond_83
    new-instance p0, Ljava/util/LinkedHashSet;

    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 371
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_8c
    :goto_8c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_a2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-interface {v0, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8c

    invoke-virtual {p0, p3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_8c

    .line 372
    :cond_a2
    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {p2, p1, v2, v3, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object p2
.end method

.method static ofOrdered(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;"
        }
    .end annotation

    .line 381
    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->of(Ljava/util/List;Ljava/util/Collection;Ljava/util/List;Ljava/util/List;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p0

    .line 382
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 383
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 384
    :cond_2b
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {p1, p2, p3, v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object p1
.end method

.method static rowAbove(I)I
    .registers 2

    .line 44
    div-int/lit8 v0, p0, 0x4

    mul-int/lit8 v0, v0, 0x5

    rem-int/lit8 p0, p0, 0x4

    add-int/2addr v0, p0

    return v0
.end method

.method private trimmed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 6

    .line 334
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_19

    goto :goto_48

    .line 335
    :cond_19
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 336
    :goto_20
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3c

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3c

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_20

    .line 337
    :cond_3c
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {v1, v2, v0, v3, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v1

    .line 334
    :cond_48
    :goto_48
    return-object p0
.end method

.method private withSlot(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 6

    .line 327
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 328
    :goto_7
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v2, p1, 0x1

    if-ge v1, v2, :cond_14

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 329
    :cond_14
    invoke-virtual {v0, p1, p2}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 330
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {p1, p2, v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object p1
.end method

.method private without(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 7

    .line 317
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 318
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 319
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 320
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v3, 0x0

    :cond_2e
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 321
    :cond_32
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 322
    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 323
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object p1
.end method


# virtual methods
.method collapsedOnly()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 220
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->tileSpecs()Ljava/util/List;

    move-result-object v0

    .line 221
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 222
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_f
    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 223
    :cond_25
    return-object v1
.end method

.method collapsedOr(Ljava/util/List;I)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 312
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    return-object p1

    .line 313
    :cond_b
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {p2, v2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-interface {p1, v1, p2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method contains(Ljava/lang/String;)Z
    .registers 2

    .line 127
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->placeOf(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    return p1
.end method

.method displaced()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 102
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v1

    :goto_9
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_27

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_24

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 103
    :cond_27
    return-object v0
.end method

.method dropOn(Ljava/lang/String;IIZ)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 7

    .line 236
    nop

    .line 237
    const/4 v0, 0x0

    if-nez p2, :cond_9

    invoke-virtual {p0, p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toBig(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    goto :goto_24

    .line 238
    :cond_9
    const/4 v1, 0x1

    if-ne p2, v1, :cond_11

    invoke-virtual {p0, p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toJunction(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    goto :goto_24

    .line 239
    :cond_11
    const/4 v1, 0x2

    if-ne p2, v1, :cond_19

    invoke-virtual {p0, p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toCircle(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    goto :goto_24

    .line 240
    :cond_19
    const/4 p3, 0x3

    if-ne p2, p3, :cond_23

    if-eqz p4, :cond_23

    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->remove(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    goto :goto_24

    .line 241
    :cond_23
    move-object p1, v0

    :goto_24
    if-eqz p1, :cond_2d

    invoke-virtual {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2d

    move-object v0, p1

    :cond_2d
    return-object v0
.end method

.method encode(Ljava/util/Collection;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;"
        }
    .end annotation

    .line 266
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 267
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->tileSpecs()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 269
    :cond_29
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 270
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsedOnly()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_36
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_55

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 271
    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_54

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_54

    .line 272
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 275
    :cond_54
    goto :goto_36

    .line 276
    :cond_55
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 277
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_60
    :goto_60
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_76

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_60

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 278
    :cond_76
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 279
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_81
    :goto_81
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_97

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_81

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_81

    .line 280
    :cond_97
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 281
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_a2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_bc

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_b7

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b7

    goto :goto_b8

    :cond_b7
    const/4 v5, 0x0

    :goto_b8
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    .line 282
    :cond_bc
    move-object v4, v0

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->encodeBig(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->encodeJunctions(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    .line 283
    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    move-object v4, v2

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;-><init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    .line 422
    instance-of v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 423
    :cond_6
    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    .line 424
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    const/4 v1, 0x1

    :cond_31
    return v1
.end method

.method freeJunctionFor(Ljava/lang/String;)I
    .registers 4

    .line 197
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 198
    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionTile(I)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_14

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toJunction(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v1

    if-eqz v1, :cond_14

    return v0

    .line 197
    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 200
    :cond_17
    const/4 p1, -0x1

    return p1
.end method

.method public hashCode()I
    .registers 5

    .line 429
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method junctionCount()I
    .registers 2

    .line 96
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount(I)I

    move-result v0

    return v0
.end method

.method junctionTile(I)Ljava/lang/String;
    .registers 3

    .line 115
    if-ltz p1, :cond_19

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v0

    if-ge p1, v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_19

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_1a

    :cond_19
    const/4 p1, 0x0

    :goto_1a
    return-object p1
.end method

.method junctionsFor(Ljava/lang/String;)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 205
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 206
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v2

    if-ge v1, v2, :cond_1c

    invoke-virtual {p0, p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toJunction(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v2

    if-eqz v2, :cond_19

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 207
    :cond_1c
    return-object v0
.end method

.method placeOf(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;
    .registers 4

    .line 131
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 132
    if-ltz v0, :cond_f

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;-><init>(II)V

    return-object p1

    .line 133
    :cond_f
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 134
    if-ltz v0, :cond_24

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v1

    if-ge v0, v1, :cond_24

    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    const/4 v1, 0x1

    invoke-direct {p1, v1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;-><init>(II)V

    return-object p1

    .line 135
    :cond_24
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->shownCircles()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 136
    if-ltz p1, :cond_35

    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;-><init>(II)V

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    :goto_36
    return-object v0
.end method

.method remove(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 2

    .line 215
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->without(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    invoke-direct {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->trimmed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    return-object p1
.end method

.method shownCircles()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->displaced()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 109
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 110
    return-object v0
.end method

.method tileSpecs()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 120
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 121
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_d

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 122
    :cond_1f
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 123
    return-object v0
.end method

.method toBig(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 3

    .line 148
    const v0, 0x7fffffff

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toBig(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    return-object p1
.end method

.method toBig(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 6

    .line 143
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->without(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    .line 144
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-static {v2, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->inserted(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    iget-object p2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {v1, p1, p2, v2, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->trimmed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    return-object p1
.end method

.method toCircle(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 3

    .line 162
    const v0, 0x7fffffff

    invoke-virtual {p0, p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->toCircle(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    return-object p1
.end method

.method toCircle(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 8

    .line 156
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->without(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v0

    .line 157
    const v1, 0x7fffffff

    if-ne p2, v1, :cond_a

    goto :goto_13

    :cond_a
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->displaced()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr p2, v1

    .line 158
    :goto_13
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    invoke-static {v4, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->inserted(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    iget-object p2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {v1, v2, v3, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    invoke-direct {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->trimmed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    return-object p1
.end method

.method toJunction(Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 11

    .line 170
    const/4 v0, 0x0

    if-gez p2, :cond_4

    return-object v0

    .line 171
    :cond_4
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->placeOf(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    move-result-object v1

    .line 172
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;

    const/4 v3, 0x1

    invoke-direct {v2, v3, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;-><init>(II)V

    invoke-virtual {v2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_15

    return-object v0

    .line 173
    :cond_15
    invoke-direct {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->without(Ljava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object v2

    .line 174
    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge p2, v4, :cond_2a

    iget-object v4, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-interface {v4, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_2b

    :cond_2a
    move-object v4, v0

    .line 175
    :goto_2b
    invoke-direct {v2, p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->withSlot(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    .line 176
    if-eqz v4, :cond_8e

    .line 177
    if-nez v1, :cond_4d

    .line 178
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 179
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 180
    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 181
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget-object v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {v2, v3, v4, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 182
    move-object p1, v2

    goto :goto_8e

    :cond_4d
    iget v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-nez v2, :cond_66

    .line 183
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    invoke-static {v3, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->inserted(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object v1

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {v2, v1, v3, v4, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    move-object p1, v2

    goto :goto_8e

    .line 184
    :cond_66
    iget v2, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->kind:I

    if-ne v2, v3, :cond_71

    .line 185
    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    invoke-direct {p1, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->withSlot(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    goto :goto_8e

    .line 187
    :cond_71
    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v3, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget-object v5, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v6, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    iget v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Place;->index:I

    .line 188
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->displaced()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    sub-int/2addr v1, v7

    invoke-static {v6, v1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->inserted(Ljava/util/List;ILjava/lang/String;)Ljava/util/List;

    move-result-object v1

    iget-object p1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-direct {v2, v3, v5, v1, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    move-object p1, v2

    .line 191
    :cond_8e
    :goto_8e
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->junctionCount()I

    move-result v1

    if-lt p2, v1, :cond_95

    return-object v0

    .line 192
    :cond_95
    invoke-direct {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->trimmed()Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    .line 434
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->collapsed:Ljava/util/List;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ShoalEditLayout(big="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", slots="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", circles="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", collapsed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method withCollapsed(Ljava/util/List;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;"
        }
    .end annotation

    .line 304
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->big:Ljava/util/List;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->slots:Ljava/util/List;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;->circles:Ljava/util/List;

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method
