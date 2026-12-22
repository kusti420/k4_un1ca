.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
.super Ljava/lang/Object;
.source "ShoalNotes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Note"
.end annotation


# instance fields
.field final createdAt:J

.field final id:J

.field final onLock:Z

.field final pinned:Z

.field final text:Ljava/lang/String;

.field final tint:I

.field final updatedAt:J


# direct methods
.method constructor <init>(JLjava/lang/String;ZIZJJ)V
    .registers 11

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-wide p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    .line 42
    if-eqz p3, :cond_8

    goto :goto_a

    :cond_8
    const-string p3, ""

    :goto_a
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    .line 43
    iput-boolean p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    .line 44
    const/4 p1, 0x5

    invoke-static {p5, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    .line 45
    iput-boolean p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    .line 46
    iput-wide p7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    .line 47
    iput-wide p9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    .line 48
    return-void
.end method


# virtual methods
.method bodyLines()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 104
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->lines()Ljava/util/List;

    move-result-object v0

    .line 105
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->title()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    move v1, v2

    .line 106
    :goto_e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 107
    nop

    :goto_14
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_36

    .line 108
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 109
    invoke-static {v2, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->parseItem(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    move-result-object v5

    if-nez v5, :cond_33

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_33

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 107
    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 111
    :cond_36
    return-object v3
.end method

.method doneCount()I
    .registers 4

    .line 85
    nop

    .line 86
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    iget-boolean v2, v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    if-eqz v2, :cond_a

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    .line 87
    :cond_1d
    return v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 8

    .line 137
    instance-of v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 138
    :cond_6
    check-cast p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    .line 139
    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iget-wide v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    iget-boolean v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    if-ne v0, v2, :cond_3d

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    iget v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    if-ne v0, v2, :cond_3d

    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    iget-boolean v2, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    if-ne v0, v2, :cond_3d

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    iget-wide v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    cmp-long v0, v2, v4

    if-nez v0, :cond_3d

    iget-wide v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    iget-wide v4, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_3d

    const/4 v1, 0x1

    :cond_3d
    return v1
.end method

.method public hashCode()I
    .registers 3

    .line 145
    iget-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method items()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;",
            ">;"
        }
    .end annotation

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 76
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->lines()Ljava/util/List;

    move-result-object v1

    .line 77
    const/4 v2, 0x0

    :goto_a
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_22

    .line 78
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->parseItem(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    move-result-object v3

    .line 79
    if-eqz v3, :cond_1f

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    :cond_1f
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 81
    :cond_22
    return-object v0
.end method

.method lines()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 64
    nop

    .line 65
    const/4 v1, 0x0

    move v2, v1

    :goto_8
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v1, v3, :cond_30

    .line 66
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eq v1, v3, :cond_22

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_2d

    .line 67
    :cond_22
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    add-int/lit8 v2, v1, 0x1

    .line 65
    :cond_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 71
    :cond_30
    return-object v0
.end method

.method summary()Ljava/lang/String;
    .registers 4

    .line 116
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->title()Ljava/lang/String;

    move-result-object v0

    .line 117
    if-eqz v0, :cond_7

    return-object v0

    .line 118
    :cond_7
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->lines()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 119
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_26

    goto :goto_f

    .line 120
    :cond_26
    const/4 v0, 0x0

    invoke-static {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->parseItem(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    move-result-object v0

    .line 121
    if-eqz v0, :cond_30

    iget-object v0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->text:Ljava/lang/String;

    goto :goto_34

    :cond_30
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_34
    return-object v0

    .line 123
    :cond_35
    const-string v0, ""

    return-object v0
.end method

.method title()Ljava/lang/String;
    .registers 8

    .line 92
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->lines()Ljava/util/List;

    move-result-object v0

    .line 93
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_d

    return-object v3

    .line 94
    :cond_d
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 95
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x30

    if-le v4, v5, :cond_27

    goto :goto_4f

    .line 96
    :cond_27
    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->parseItem(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    move-result-object v4

    if-eqz v4, :cond_2e

    return-object v3

    .line 97
    :cond_2e
    nop

    .line 98
    const/4 v4, 0x1

    move v5, v4

    :goto_31
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_4b

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_48

    move v1, v4

    :cond_48
    add-int/lit8 v5, v5, 0x1

    goto :goto_31

    .line 99
    :cond_4b
    if-eqz v1, :cond_4e

    move-object v3, v2

    :cond_4e
    return-object v3

    .line 95
    :cond_4f
    :goto_4f
    return-object v3
.end method

.method withItemDone(IZJ)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 7

    .line 127
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->lines()Ljava/util/List;

    move-result-object v0

    .line 128
    if-ltz p1, :cond_2e

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lt p1, v1, :cond_d

    goto :goto_2e

    .line 129
    :cond_d
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->parseItem(ILjava/lang/String;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;

    move-result-object v1

    .line 130
    if-nez v1, :cond_1a

    return-object p0

    .line 131
    :cond_1a
    iget-object v1, v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->text:Ljava/lang/String;

    invoke-static {v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;->itemLine(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 132
    const-string p1, "\n"

    invoke-static {p1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p3, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->withText(Ljava/lang/String;J)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    move-result-object p1

    return-object p1

    .line 128
    :cond_2e
    :goto_2e
    return-object p0
.end method

.method withOnLock(Z)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 13

    .line 59
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    iget-wide v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    iget-wide v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->updatedAt:J

    move v6, p1

    invoke-direct/range {v0 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;-><init>(JLjava/lang/String;ZIZJJ)V

    return-object v0
.end method

.method withPinned(ZJ)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 15

    .line 55
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->text:Ljava/lang/String;

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    iget-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    iget-wide v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    move v4, p1

    move-wide v9, p2

    invoke-direct/range {v0 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;-><init>(JLjava/lang/String;ZIZJJ)V

    return-object v0
.end method

.method withText(Ljava/lang/String;J)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;
    .registers 15

    .line 51
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;

    iget-wide v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->id:J

    iget-boolean v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->pinned:Z

    iget v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->tint:I

    iget-boolean v6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->onLock:Z

    iget-wide v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;->createdAt:J

    move-object v3, p1

    move-wide v9, p2

    invoke-direct/range {v0 .. v10}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Note;-><init>(JLjava/lang/String;ZIZJJ)V

    return-object v0
.end method
