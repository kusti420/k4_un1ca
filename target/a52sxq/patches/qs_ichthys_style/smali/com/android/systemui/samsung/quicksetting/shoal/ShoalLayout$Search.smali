.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;
.super Ljava/lang/Object;
.source "ShoalLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Search"
.end annotation


# instance fields
.field best:[[I

.field bestScore:I

.field cand:[[I

.field cost:[[I

.field final count:I

.field from:[[I

.field final max:I

.field n:[I

.field offs:[I

.field rows:I

.field shifts:I

.field sizes:[I


# direct methods
.method constructor <init>(II)V
    .registers 4

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    const v0, 0x7fffffff

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->bestScore:I

    .line 91
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->count:I

    .line 92
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->max:I

    .line 93
    return-void
.end method

.method private offsets()Z
    .registers 13

    .line 138
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ge v1, v2, :cond_2f

    .line 139
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->max:I

    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    aget v5, v5, v1

    sub-int/2addr v2, v5

    .line 140
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cand:[[I

    aget-object v5, v5, v1

    aput v2, v5, v0

    .line 141
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cand:[[I

    aget-object v5, v5, v1

    add-int/lit8 v6, v2, -0x1

    aput v6, v5, v4

    .line 142
    iget-object v5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cand:[[I

    aget-object v5, v5, v1

    add-int/lit8 v6, v2, 0x1

    aput v6, v5, v3

    .line 143
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->n:[I

    if-lt v2, v4, :cond_2a

    const/4 v4, 0x3

    :cond_2a
    aput v4, v3, v1

    .line 138
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 145
    :cond_2f
    move v1, v0

    :goto_30
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->n:[I

    aget v2, v2, v0

    if-ge v1, v2, :cond_44

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    aget-object v2, v2, v0

    if-nez v1, :cond_3e

    move v5, v0

    goto :goto_3f

    :cond_3e
    move v5, v4

    :goto_3f
    aput v5, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    .line 146
    :cond_44
    move v1, v4

    :goto_45
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    const v5, 0x1fffffff

    const/4 v6, -0x1

    if-ge v1, v2, :cond_ac

    .line 147
    move v2, v0

    :goto_4e
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->n:[I

    aget v7, v7, v1

    if-ge v2, v7, :cond_a9

    .line 148
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    aget-object v7, v7, v1

    aput v5, v7, v2

    .line 149
    iget-object v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->from:[[I

    aget-object v7, v7, v1

    aput v6, v7, v2

    .line 150
    if-nez v2, :cond_64

    move v7, v0

    goto :goto_65

    :cond_64
    move v7, v4

    .line 151
    :goto_65
    move v8, v0

    :goto_66
    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->n:[I

    add-int/lit8 v10, v1, -0x1

    aget v9, v9, v10

    if-ge v8, v9, :cond_a6

    .line 152
    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    aget-object v9, v9, v10

    aget v9, v9, v8

    if-lt v9, v5, :cond_77

    goto :goto_a3

    .line 153
    :cond_77
    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cand:[[I

    aget-object v9, v9, v1

    aget v9, v9, v2

    iget-object v11, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cand:[[I

    aget-object v11, v11, v10

    aget v11, v11, v8

    sub-int/2addr v9, v11

    rem-int/2addr v9, v3

    if-nez v9, :cond_88

    goto :goto_a3

    .line 154
    :cond_88
    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    aget-object v9, v9, v10

    aget v9, v9, v8

    add-int/2addr v9, v7

    .line 155
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    aget-object v10, v10, v1

    aget v10, v10, v2

    if-ge v9, v10, :cond_a3

    .line 156
    iget-object v10, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    aget-object v10, v10, v1

    aput v9, v10, v2

    .line 157
    iget-object v9, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->from:[[I

    aget-object v9, v9, v1

    aput v8, v9, v2

    .line 151
    :cond_a3
    :goto_a3
    add-int/lit8 v8, v8, 0x1

    goto :goto_66

    .line 147
    :cond_a6
    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    .line 146
    :cond_a9
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    .line 162
    :cond_ac
    nop

    .line 163
    move v1, v0

    :goto_ae
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->n:[I

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    sub-int/2addr v3, v4

    aget v2, v2, v3

    if-ge v1, v2, :cond_dc

    .line 164
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    sub-int/2addr v3, v4

    aget-object v2, v2, v3

    aget v2, v2, v1

    if-ge v2, v5, :cond_d9

    if-ltz v6, :cond_d8

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    sub-int/2addr v3, v4

    aget-object v2, v2, v3

    aget v2, v2, v1

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    iget v7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    sub-int/2addr v7, v4

    aget-object v3, v3, v7

    aget v3, v3, v6

    if-ge v2, v3, :cond_d9

    :cond_d8
    move v6, v1

    .line 163
    :cond_d9
    add-int/lit8 v1, v1, 0x1

    goto :goto_ae

    .line 166
    :cond_dc
    if-gez v6, :cond_df

    return v0

    .line 167
    :cond_df
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    sub-int/2addr v1, v4

    aget-object v0, v0, v1

    aget v0, v0, v6

    iput v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->shifts:I

    .line 168
    nop

    .line 169
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    sub-int/2addr v0, v4

    :goto_ee
    if-ltz v0, :cond_103

    .line 170
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->offs:[I

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cand:[[I

    aget-object v2, v2, v0

    aget v2, v2, v6

    aput v2, v1, v0

    .line 171
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->from:[[I

    aget-object v1, v1, v0

    aget v6, v1, v6

    .line 169
    add-int/lit8 v0, v0, -0x1

    goto :goto_ee

    .line 173
    :cond_103
    return v4
.end method

.method private visit(II)V
    .registers 8

    .line 107
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    const/4 v1, 0x1

    if-ne p1, v0, :cond_8d

    .line 108
    if-nez p2, :cond_8c

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->offsets()Z

    move-result p1

    if-nez p1, :cond_f

    goto/16 :goto_8c

    .line 109
    :cond_f
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    const/4 p2, 0x0

    aget p1, p1, p2

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    aget v0, v0, p2

    .line 110
    nop

    .line 111
    move v2, p2

    move v3, v2

    :goto_1b
    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    if-ge v2, v4, :cond_3c

    .line 112
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    aget v4, v4, v2

    invoke-static {p1, v4}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 113
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    aget v4, v4, v2

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 114
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    aget v4, v4, v2

    if-ne v4, v1, :cond_37

    move v4, v1

    goto :goto_38

    :cond_37
    move v4, p2

    :goto_38
    or-int/2addr v3, v4

    .line 111
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 116
    :cond_3c
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    mul-int/lit16 v2, v2, 0x3e8

    sub-int/2addr p1, v0

    mul-int/lit8 p1, p1, 0xa

    add-int/2addr v2, p1

    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->shifts:I

    mul-int/lit8 p1, p1, 0xf

    add-int/2addr v2, p1

    .line 117
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->count:I

    const/4 v0, 0x2

    if-le p1, v0, :cond_52

    if-eqz v3, :cond_52

    add-int/lit8 v2, v2, 0x28

    .line 118
    :cond_52
    move p1, p2

    :cond_53
    :goto_53
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    sub-int/2addr v0, v1

    if-ge p1, v0, :cond_67

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    aget v0, v0, p1

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    add-int/lit8 p1, p1, 0x1

    aget v3, v3, p1

    if-ge v0, v3, :cond_53

    add-int/lit8 v2, v2, 0x1

    goto :goto_53

    .line 119
    :cond_67
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->bestScore:I

    if-ge v2, p1, :cond_8b

    .line 120
    iput v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->bestScore:I

    .line 121
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    new-array p1, p1, [[I

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->best:[[I

    .line 122
    nop

    :goto_74
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    if-ge p2, p1, :cond_8b

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->best:[[I

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    aget v0, v0, p2

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->offs:[I

    aget v1, v1, p2

    filled-new-array {v0, v1}, [I

    move-result-object v0

    aput-object v0, p1, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_74

    .line 124
    :cond_8b
    return-void

    .line 108
    :cond_8c
    :goto_8c
    return-void

    .line 126
    :cond_8d
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    sub-int/2addr v0, p1

    sub-int/2addr v0, v1

    .line 127
    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->max:I

    :goto_93
    if-lt v2, v1, :cond_ab

    .line 128
    sub-int v3, p2, v2

    .line 129
    if-lt v3, v0, :cond_a8

    iget v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->max:I

    mul-int/2addr v4, v0

    if-le v3, v4, :cond_9f

    goto :goto_a8

    .line 130
    :cond_9f
    iget-object v4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    aput v2, v4, p1

    .line 131
    add-int/lit8 v4, p1, 0x1

    invoke-direct {p0, v4, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->visit(II)V

    .line 127
    :cond_a8
    :goto_a8
    add-int/lit8 v2, v2, -0x1

    goto :goto_93

    .line 133
    :cond_ab
    return-void
.end method


# virtual methods
.method run(I)V
    .registers 8

    .line 96
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->rows:I

    .line 97
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->sizes:[I

    .line 98
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->offs:[I

    .line 99
    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x3

    aput v3, v1, v2

    const/4 v4, 0x0

    aput p1, v1, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cand:[[I

    .line 100
    new-array v1, v0, [I

    aput v3, v1, v2

    aput p1, v1, v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->cost:[[I

    .line 101
    new-array v0, v0, [I

    aput v3, v0, v2

    aput p1, v0, v4

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->from:[[I

    .line 102
    new-array p1, p1, [I

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->n:[I

    .line 103
    iget p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->count:I

    invoke-direct {p0, v4, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalLayout$Search;->visit(II)V

    .line 104
    return-void
.end method
