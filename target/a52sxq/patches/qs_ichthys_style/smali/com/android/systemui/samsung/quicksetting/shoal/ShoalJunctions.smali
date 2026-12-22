.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;
.super Ljava/lang/Object;
.source "ShoalJunctions.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;,
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;
    }
.end annotation


# static fields
.field static final DEFAULT_BIG:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final JUNCTION_FREE:Ljava/lang/String; = "-"

.field static final NONE:I = -0x1

.field static final PER_PAGE:I = 0x4

.field static final ROWS_PER_PAGE:I = 0x5

.field static final SMALL_PER_PAGE:I = 0x11

.field static final WIDE_PER_PAGE:I = 0xa


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 41
    const-string v0, "Bluetooth"

    const-string v1, "MobileData"

    const-string v2, "Wifi"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->DEFAULT_BIG:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static arrange(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 14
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
            ">;)",
            "Ljava/util/List<",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;",
            ">;"
        }
    .end annotation

    .line 223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 224
    invoke-static {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->pages(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 225
    const/4 v2, 0x0

    move v3, v2

    :goto_b
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_64

    .line 226
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 227
    new-instance v5, Ljava/util/ArrayList;

    array-length v6, v4

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 228
    array-length v6, v4

    move v7, v2

    :goto_1f
    if-ge v7, v6, :cond_2f

    aget v8, v4, v7

    invoke-interface {p0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_1f

    .line 229
    :cond_2f
    mul-int/lit8 v6, v3, 0x4

    invoke-static {v5, p1, p2, v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->layout(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;

    move-result-object v5

    .line 230
    invoke-virtual {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->occupied()[I

    move-result-object v6

    .line 231
    array-length v7, v6

    new-array v7, v7, [I

    .line 232
    move v8, v2

    :goto_3d
    array-length v9, v6

    if-ge v8, v9, :cond_4d

    iget-object v9, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->junctions:[I

    aget v10, v6, v8

    aget v9, v9, v10

    aget v9, v4, v9

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3d

    .line 233
    :cond_4d
    new-instance v8, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;

    iget-object v9, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->wide:[I

    invoke-static {v9, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->map([I[I)[I

    move-result-object v9

    iget-object v5, v5, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->circles:[I

    invoke-static {v5, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->map([I[I)[I

    move-result-object v4

    invoke-direct {v8, v9, v7, v6, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;-><init>([I[I[I[I)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 225
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 235
    :cond_64
    return-object v0
.end method

.method static below(I)I
    .registers 3

    .line 55
    if-ltz p0, :cond_d

    rem-int/lit8 v0, p0, 0x5

    const/4 v1, 0x4

    if-ne v0, v1, :cond_8

    goto :goto_d

    .line 56
    :cond_8
    div-int/lit8 p0, p0, 0x5

    mul-int/2addr p0, v1

    add-int/2addr p0, v0

    return p0

    .line 55
    :cond_d
    :goto_d
    const/4 p0, -0x1

    return p0
.end method

.method static bigSpecs(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 92
    if-nez p0, :cond_2a

    .line 93
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_29

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->DEFAULT_BIG:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 94
    :cond_29
    return-object v0

    .line 96
    :cond_2a
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 97
    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p1, p0

    const/4 v2, 0x0

    :goto_37
    if-ge v2, p1, :cond_57

    aget-object v3, p0, v2

    .line 98
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 99
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_54

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_54

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_54

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    :cond_54
    add-int/lit8 v2, v2, 0x1

    goto :goto_37

    .line 101
    :cond_57
    return-object v0
.end method

.method private static ceil(II)I
    .registers 2

    .line 251
    if-gtz p0, :cond_4

    const/4 p0, 0x0

    goto :goto_8

    :cond_4
    add-int/2addr p0, p1

    add-int/lit8 p0, p0, -0x1

    div-int/2addr p0, p1

    :goto_8
    return p0
.end method

.method static count(I)I
    .registers 2

    .line 61
    const/4 v0, 0x2

    div-int/2addr p0, v0

    .line 62
    if-ge p0, v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 63
    :cond_6
    add-int/lit8 p0, p0, -0x1

    .line 64
    div-int/lit8 v0, p0, 0x5

    .line 65
    sub-int/2addr p0, v0

    return p0
.end method

.method static decodeSlots(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 76
    if-eqz p0, :cond_35

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_35

    .line 77
    :cond_e
    const-string v1, ","

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_34

    aget-object v3, p0, v2

    .line 78
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 79
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2d

    const-string v4, "-"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    :cond_2d
    const/4 v3, 0x0

    :cond_2e
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    .line 81
    :cond_34
    return-object v0

    .line 76
    :cond_35
    :goto_35
    return-object v0
.end method

.method private static ints(Ljava/util/List;)[I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)[I"
        }
    .end annotation

    .line 245
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v1, v0, [I

    .line 246
    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_18

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 247
    :cond_18
    return-object v1
.end method

.method static layout(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;
    .registers 15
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
            ">;I)",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;"
        }
    .end annotation

    .line 138
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 139
    const/4 v1, 0x0

    move v2, v1

    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_25

    .line 140
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 141
    if-eqz v3, :cond_22

    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 143
    :cond_25
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 144
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2e
    :goto_2e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_46

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v4, :cond_2e

    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2e

    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    .line 145
    :cond_46
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 147
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 148
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 149
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_59
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 150
    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 151
    if-eqz v7, :cond_7c

    invoke-virtual {v2, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7c

    invoke-virtual {v5, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7c

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    :cond_7c
    goto :goto_59

    .line 153
    :cond_7d
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 154
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-static {v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->count(I)I

    move-result v5

    new-array v6, v5, [I

    .line 155
    move v7, v1

    :goto_8d
    if-ge v7, v5, :cond_be

    .line 156
    add-int v8, p3, v7

    .line 157
    const/4 v9, 0x0

    if-ltz v8, :cond_a1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v10

    if-ge v8, v10, :cond_a1

    invoke-interface {p2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    goto :goto_a2

    :cond_a1
    move-object v8, v9

    .line 158
    :goto_a2
    if-eqz v8, :cond_b1

    invoke-virtual {p1, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_b1

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljava/lang/Integer;

    .line 159
    :cond_b1
    if-eqz v9, :cond_b8

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v8

    goto :goto_b9

    :cond_b8
    const/4 v8, -0x1

    :goto_b9
    aput v8, v6, v7

    .line 155
    add-int/lit8 v7, v7, 0x1

    goto :goto_8d

    .line 162
    :cond_be
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 163
    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5, p2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v5}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_cc
    :goto_cc
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ed

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 164
    if-eqz v5, :cond_cc

    invoke-virtual {p1, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e1

    goto :goto_cc

    .line 165
    :cond_e1
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 166
    if-eqz v5, :cond_ec

    invoke-virtual {p3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 167
    :cond_ec
    goto :goto_cc

    .line 168
    :cond_ed
    nop

    :goto_ee
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge v1, p1, :cond_11f

    .line 169
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 170
    if-eqz p1, :cond_11c

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-eq p2, v1, :cond_109

    goto :goto_11c

    .line 171
    :cond_109
    invoke-virtual {v3, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_11c

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    :cond_11c
    :goto_11c
    add-int/lit8 v1, v1, 0x1

    goto :goto_ee

    .line 173
    :cond_11f
    new-instance p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;

    invoke-static {v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->ints(Ljava/util/List;)[I

    move-result-object p1

    invoke-static {p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->ints(Ljava/util/List;)[I

    move-result-object p2

    invoke-direct {p0, p1, v6, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;-><init>([I[I[I)V

    return-object p0
.end method

.method private static map([I[I)[I
    .registers 5

    .line 239
    array-length v0, p0

    new-array v0, v0, [I

    .line 240
    const/4 v1, 0x0

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_10

    aget v2, p0, v1

    aget v2, p1, v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 241
    :cond_10
    return-object v0
.end method

.method static pages(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 9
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
            ">;)",
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation

    .line 182
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 183
    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->layout(Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;

    move-result-object p0

    .line 184
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->wide:[I

    array-length p1, p1

    const/16 p2, 0xa

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->ceil(II)I

    move-result p1

    .line 185
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->circles:[I

    array-length p2, p2

    const/16 v2, 0x11

    invoke-static {p2, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->ceil(II)I

    move-result p2

    .line 186
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 p2, 0x1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 187
    nop

    :goto_26
    if-ge v1, p1, :cond_8f

    .line 188
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 189
    mul-int/lit8 v2, v1, 0xa

    :goto_2f
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->wide:[I

    array-length v3, v3

    add-int/lit8 v4, v1, 0x1

    mul-int/lit8 v5, v4, 0xa

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_4a

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->wide:[I

    aget v3, v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2f

    .line 190
    :cond_4a
    mul-int/lit8 v2, v1, 0x4

    :goto_4c
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->junctions:[I

    array-length v3, v3

    mul-int/lit8 v5, v4, 0x4

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_6b

    .line 191
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->junctions:[I

    aget v3, v3, v2

    if-ltz v3, :cond_68

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->junctions:[I

    aget v3, v3, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    :cond_68
    add-int/lit8 v2, v2, 0x1

    goto :goto_4c

    .line 193
    :cond_6b
    mul-int/lit8 v1, v1, 0x11

    :goto_6d
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->circles:[I

    array-length v2, v2

    mul-int/lit8 v3, v4, 0x11

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v1, v2, :cond_86

    .line 194
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->circles:[I

    aget v2, v2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    add-int/lit8 v1, v1, 0x1

    goto :goto_6d

    .line 196
    :cond_86
    invoke-static {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;->ints(Ljava/util/List;)[I

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    move v1, v4

    goto :goto_26

    .line 198
    :cond_8f
    return-object v0
.end method

.method static rowAbove(I)I
    .registers 2

    .line 50
    div-int/lit8 v0, p0, 0x4

    mul-int/lit8 v0, v0, 0x5

    rem-int/lit8 p0, p0, 0x4

    add-int/2addr v0, p0

    return v0
.end method
