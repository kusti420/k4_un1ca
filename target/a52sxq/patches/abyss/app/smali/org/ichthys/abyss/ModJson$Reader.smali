.class final Lorg/ichthys/abyss/ModJson$Reader;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModJson;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Reader"
.end annotation


# instance fields
.field pos:I

.field final s:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;
    .registers 5

    new-instance v0, Ljava/lang/IllegalArgumentException;

    iget p0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "JSON at "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method expect(C)V
    .registers 4

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModJson$Reader;->peek(C)Z

    move-result v0

    if-eqz v0, :cond_d

    iget p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    return-void

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "expected \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0
.end method

.method number()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    :goto_2
    iget v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    iget-object v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_23

    iget-object v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    iget v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const-string v2, "+-0123456789.eE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_23

    iget v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    goto :goto_2

    :cond_23
    iget-object v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    iget v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_73

    const/16 v1, 0x2e

    :try_start_33
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_52

    const/16 v1, 0x65

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_52

    const/16 v1, 0x45

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_52

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_52
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0
    :try_end_5a
    .catch Ljava/lang/NumberFormatException; {:try_start_33 .. :try_end_5a} :catch_5b

    return-object p0

    :catch_5b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bad number \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_73
    const-string v0, "unexpected character"

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0
.end method

.method peek(C)Z
    .registers 4

    iget v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    iget-object v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_16

    iget-object v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    iget p0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-ne p0, p1, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method string()Ljava/lang/String;
    .registers 8

    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModJson$Reader;->expect(C)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :goto_a
    iget v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    iget-object v3, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_be

    iget-object v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    iget v3, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v0, :cond_27

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_27
    const/16 v3, 0x5c

    if-eq v2, v3, :cond_2f

    :goto_2b
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_a

    :cond_2f
    iget v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    iget-object v4, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const-string v5, "bad escape"

    if-ge v2, v4, :cond_b9

    iget-object v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    iget v4, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v6, v4, 0x1

    iput v6, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-eq v2, v0, :cond_b4

    const/16 v4, 0x2f

    if-eq v2, v4, :cond_af

    if-eq v2, v3, :cond_aa

    const/16 v3, 0x62

    if-eq v2, v3, :cond_a7

    const/16 v3, 0x66

    if-eq v2, v3, :cond_a4

    const/16 v3, 0x6e

    if-eq v2, v3, :cond_a1

    const/16 v3, 0x72

    if-eq v2, v3, :cond_9e

    const/16 v3, 0x74

    if-eq v2, v3, :cond_9b

    const/16 v3, 0x75

    if-ne v2, v3, :cond_96

    iget v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v2, v2, 0x4

    iget-object v3, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v2, v3, :cond_8f

    iget-object v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    iget v3, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v4, v3, 0x4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v2, v2, 0x4

    iput v2, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    goto/16 :goto_a

    :cond_8f
    const-string v0, "bad \\u escape"

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_96
    invoke-virtual {p0, v5}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_9b
    const/16 v2, 0x9

    goto :goto_2b

    :cond_9e
    const/16 v2, 0xd

    goto :goto_2b

    :cond_a1
    const/16 v2, 0xa

    goto :goto_2b

    :cond_a4
    const/16 v2, 0xc

    goto :goto_2b

    :cond_a7
    const/16 v2, 0x8

    goto :goto_2b

    :cond_aa
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_a

    :cond_af
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_a

    :cond_b4
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_a

    :cond_b9
    invoke-virtual {p0, v5}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_be
    const-string v0, "unterminated string"

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0
.end method

.method value(I)Ljava/lang/Object;
    .registers 8

    const/16 v0, 0x40

    if-gt p1, v0, :cond_104

    iget v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    iget-object v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_fd

    iget-object v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    iget v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x7b

    const/16 v2, 0x2c

    const/16 v3, 0x22

    if-ne v0, v1, :cond_77

    iget v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    const/16 v1, 0x7d

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModJson$Reader;->peek(C)Z

    move-result v4

    if-eqz v4, :cond_3b

    :goto_34
    iget p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    return-object v0

    :cond_3b
    :goto_3b
    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/ModJson$Reader;->peek(C)Z

    move-result v4

    if-eqz v4, :cond_70

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->string()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    const/16 v5, 0x3a

    invoke-virtual {p0, v5}, Lorg/ichthys/abyss/ModJson$Reader;->expect(C)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    add-int/lit8 v5, p1, 0x1

    invoke-virtual {p0, v5}, Lorg/ichthys/abyss/ModJson$Reader;->value(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/ModJson$Reader;->peek(C)Z

    move-result v4

    if-eqz v4, :cond_6c

    iget v4, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v4, v4, 0x1

    iput v4, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    goto :goto_3b

    :cond_6c
    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModJson$Reader;->expect(C)V

    return-object v0

    :cond_70
    const-string p1, "expected a key"

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_77
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_b2

    iget v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    const/16 v1, 0x5d

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModJson$Reader;->peek(C)Z

    move-result v3

    if-eqz v3, :cond_92

    goto :goto_34

    :cond_92
    :goto_92
    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {p0, v3}, Lorg/ichthys/abyss/ModJson$Reader;->value(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/ModJson$Reader;->peek(C)Z

    move-result v3

    if-eqz v3, :cond_ae

    iget v3, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    goto :goto_92

    :cond_ae
    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/ModJson$Reader;->expect(C)V

    return-object v0

    :cond_b2
    if-ne v0, v3, :cond_b9

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->string()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b9
    iget-object p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    const-string v0, "true"

    iget v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_ce

    iget p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 p1, p1, 0x4

    iput p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_ce
    iget-object p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    const-string v0, "false"

    iget v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_e3

    iget p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 p1, p1, 0x5

    iput p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_e3
    iget-object p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    const-string v0, "null"

    iget v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_f8

    iget p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 p1, p1, 0x4

    iput p1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    sget-object p0, Lorg/ichthys/abyss/ModJson;->NULL:Ljava/lang/Object;

    return-object p0

    :cond_f8
    invoke-virtual {p0}, Lorg/ichthys/abyss/ModJson$Reader;->number()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_fd
    const-string p1, "unexpected end"

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0

    :cond_104
    const-string p1, "nested too deep"

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0
.end method

.method ws()V
    .registers 3

    :goto_0
    iget v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    iget-object v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_21

    iget-object v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->s:Ljava/lang/String;

    iget v1, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const-string v1, " \t\r\n"

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_21

    iget v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    goto :goto_0

    :cond_21
    return-void
.end method
