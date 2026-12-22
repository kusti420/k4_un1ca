.class final Lcom/android/systemui/k4/K4Events$Lines;
.super Ljava/lang/Object;
.source "K4Events.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Events;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Lines"
.end annotation


# instance fields
.field length:I

.field lost:I

.field final queue:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 306
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 307
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/k4/K4Events$Lines;->queue:Ljava/util/ArrayDeque;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/k4/K4Events-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/k4/K4Events$Lines;-><init>()V

    return-void
.end method


# virtual methods
.method add(Ljava/lang/String;)V
    .registers 5

    .line 310
    iget-object v0, p0, Lcom/android/systemui/k4/K4Events$Lines;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {v0, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 311
    iget v0, p0, Lcom/android/systemui/k4/K4Events$Lines;->length:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lcom/android/systemui/k4/K4Events$Lines;->length:I

    .line 312
    :goto_e
    iget p1, p0, Lcom/android/systemui/k4/K4Events$Lines;->length:I

    const v0, 0x8000

    if-le p1, v0, :cond_46

    .line 313
    iget-object p1, p0, Lcom/android/systemui/k4/K4Events$Lines;->queue:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 314
    iget v0, p0, Lcom/android/systemui/k4/K4Events$Lines;->length:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/android/systemui/k4/K4Events$Lines;->length:I

    .line 315
    const/4 v0, 0x0

    :goto_27
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_45

    .line 316
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_42

    iget v1, p0, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    const v2, 0x7fffffff

    if-ge v1, v2, :cond_42

    iget v1, p0, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    .line 315
    :cond_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 317
    :cond_45
    goto :goto_e

    .line 318
    :cond_46
    return-void
.end method

.method prepend(Ljava/lang/String;)V
    .registers 6

    .line 321
    const-string v0, "(?<=\n)"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 322
    const v0, 0x8000

    iget v1, p0, Lcom/android/systemui/k4/K4Events$Lines;->length:I

    sub-int/2addr v0, v1

    .line 323
    array-length v1, p1

    .line 324
    :goto_d
    if-lez v1, :cond_23

    add-int/lit8 v2, v1, -0x1

    aget-object v2, p1, v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v2, v0, :cond_23

    add-int/lit8 v1, v1, -0x1

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v0, v2

    goto :goto_d

    .line 325
    :cond_23
    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_26
    if-lt v0, v1, :cond_3d

    .line 326
    iget-object v2, p0, Lcom/android/systemui/k4/K4Events$Lines;->queue:Ljava/util/ArrayDeque;

    aget-object v3, p1, v0

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    .line 327
    iget v2, p0, Lcom/android/systemui/k4/K4Events$Lines;->length:I

    aget-object v3, p1, v0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Lcom/android/systemui/k4/K4Events$Lines;->length:I

    .line 325
    add-int/lit8 v0, v0, -0x1

    goto :goto_26

    .line 329
    :cond_3d
    if-lez v1, :cond_4b

    iget p1, p0, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    const v0, 0x7fffffff

    if-ge p1, v0, :cond_4b

    iget p1, p0, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/android/systemui/k4/K4Events$Lines;->lost:I

    .line 330
    :cond_4b
    return-void
.end method

.method text()Ljava/lang/String;
    .registers 3

    .line 331
    const-string v0, ""

    iget-object v1, p0, Lcom/android/systemui/k4/K4Events$Lines;->queue:Ljava/util/ArrayDeque;

    invoke-static {v0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
