.class final Lorg/ichthys/abyss/Page$Choice;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/Page;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Choice"
.end annotation


# instance fields
.field final def:Ljava/lang/String;

.field private final labelFmt:I

.field private final labels:[I

.field private final max:I

.field private final min:I

.field private final numeric:Z

.field private final otherFmt:I

.field final prop:Ljava/lang/String;

.field final values:[Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;ZIII)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Choice;->prop:Ljava/lang/String;

    iput-object p2, p0, Lorg/ichthys/abyss/Page$Choice;->values:[Ljava/lang/String;

    iput-object p3, p0, Lorg/ichthys/abyss/Page$Choice;->labels:[I

    iput p4, p0, Lorg/ichthys/abyss/Page$Choice;->labelFmt:I

    iput-object p5, p0, Lorg/ichthys/abyss/Page$Choice;->def:Ljava/lang/String;

    iput-boolean p6, p0, Lorg/ichthys/abyss/Page$Choice;->numeric:Z

    iput p7, p0, Lorg/ichthys/abyss/Page$Choice;->min:I

    iput p8, p0, Lorg/ichthys/abyss/Page$Choice;->max:I

    iput p9, p0, Lorg/ichthys/abyss/Page$Choice;->otherFmt:I

    return-void
.end method

.method constructor <init>(Ljava/lang/String;[Ljava/lang/String;[ILjava/lang/String;)V
    .registers 15

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v9}, Lorg/ichthys/abyss/Page$Choice;-><init>(Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;ZIII)V

    return-void
.end method

.method static ints(Ljava/lang/String;[IIIIII)Lorg/ichthys/abyss/Page$Choice;
    .registers 18

    array-length v0, p1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    :goto_4
    array-length v1, p1

    if-ge v0, v1, :cond_12

    aget v1, p1, v0

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_12
    new-instance v1, Lorg/ichthys/abyss/Page$Choice;

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v4, 0x0

    move-object v2, p0

    move v5, p2

    move v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-direct/range {v1 .. v10}, Lorg/ichthys/abyss/Page$Choice;-><init>(Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;ZIII)V

    return-object v1
.end method

.method static ints(Ljava/lang/String;[I[IIIII)Lorg/ichthys/abyss/Page$Choice;
    .registers 18

    array-length v0, p1

    new-array v3, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    :goto_4
    array-length v1, p1

    if-ge v0, v1, :cond_12

    aget v1, p1, v0

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_12
    new-instance v1, Lorg/ichthys/abyss/Page$Choice;

    invoke-static {p3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v5, 0x0

    move-object v2, p0

    move-object v4, p2

    move v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-direct/range {v1 .. v10}, Lorg/ichthys/abyss/Page$Choice;-><init>(Ljava/lang/String;[Ljava/lang/String;[IILjava/lang/String;ZIII)V

    return-object v1
.end method


# virtual methods
.method current(Landroid/content/Context;)Ljava/lang/CharSequence;
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Choice;->prop:Ljava/lang/String;

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/Page$Choice;->resolve(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_13

    invoke-virtual {p0, p1, v1}, Lorg/ichthys/abyss/Page$Choice;->label(Landroid/content/Context;I)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0

    :cond_13
    invoke-virtual {p0, p1, v0}, Lorg/ichthys/abyss/Page$Choice;->otherText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method label(Landroid/content/Context;I)Ljava/lang/CharSequence;
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Choice;->labels:[I

    if-eqz v0, :cond_b

    aget p0, v0, p2

    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    iget v0, p0, Lorg/ichthys/abyss/Page$Choice;->labelFmt:I

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Choice;->values:[Ljava/lang/String;

    aget-object p0, p0, p2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method otherText(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/CharSequence;
    .registers 5

    iget-boolean v0, p0, Lorg/ichthys/abyss/Page$Choice;->numeric:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    iget p0, p0, Lorg/ichthys/abyss/Page$Choice;->otherFmt:I

    if-nez p0, :cond_a

    goto :goto_1f

    :cond_a
    :try_start_a
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_1e
    .catch Ljava/lang/NumberFormatException; {:try_start_a .. :try_end_1e} :catch_1f

    return-object p0

    :catch_1f
    :cond_1f
    :goto_1f
    return-object v1
.end method

.method resolve(Ljava/lang/String;)I
    .registers 7

    if-nez p1, :cond_5

    const-string p1, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_9
    iget-boolean v0, p0, Lorg/ichthys/abyss/Page$Choice;->numeric:Z

    if-eqz v0, :cond_2a

    :try_start_d
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_11
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_11} :catch_12

    goto :goto_18

    :catch_12
    iget-object p1, p0, Lorg/ichthys/abyss/Page$Choice;->def:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    :goto_18
    iget v0, p0, Lorg/ichthys/abyss/Page$Choice;->min:I

    if-lt p1, v0, :cond_20

    iget v0, p0, Lorg/ichthys/abyss/Page$Choice;->max:I

    if-le p1, v0, :cond_26

    :cond_20
    iget-object p1, p0, Lorg/ichthys/abyss/Page$Choice;->def:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    :cond_26
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    :cond_2a
    const/4 v0, 0x0

    const/4 v1, -0x1

    move v2, v0

    :goto_2d
    iget-object v3, p0, Lorg/ichthys/abyss/Page$Choice;->values:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_3e

    aget-object v3, v3, v2

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3b

    move v1, v2

    :cond_3b
    add-int/lit8 v2, v2, 0x1

    goto :goto_2d

    :cond_3e
    if-gez v1, :cond_5a

    iget-boolean p1, p0, Lorg/ichthys/abyss/Page$Choice;->numeric:Z

    if-eqz p1, :cond_45

    goto :goto_5a

    :cond_45
    move p1, v0

    :goto_46
    iget-object v1, p0, Lorg/ichthys/abyss/Page$Choice;->values:[Ljava/lang/String;

    array-length v2, v1

    if-ge p1, v2, :cond_59

    aget-object v1, v1, p1

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Choice;->def:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_56

    return p1

    :cond_56
    add-int/lit8 p1, p1, 0x1

    goto :goto_46

    :cond_59
    return v0

    :cond_5a
    :goto_5a
    return v1
.end method

.method size()I
    .registers 1

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Choice;->values:[Ljava/lang/String;

    array-length p0, p0

    return p0
.end method
