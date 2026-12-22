.class final Lorg/ichthys/abyss/ModJson;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModJson$Reader;
    }
.end annotation


# static fields
.field static final NULL:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/ichthys/abyss/ModJson$1;

    invoke-direct {v0}, Lorg/ichthys/abyss/ModJson$1;-><init>()V

    sput-object v0, Lorg/ichthys/abyss/ModJson;->NULL:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static indent(Ljava/lang/StringBuilder;I)V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    if-ge v0, p1, :cond_b

    const-string v1, "  "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_b
    return-void
.end method

.method static list(Ljava/lang/Object;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    instance-of v0, p0, Ljava/util/List;

    if-eqz v0, :cond_7

    check-cast p0, Ljava/util/List;

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method static map(Ljava/lang/Object;)Ljava/util/Map;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    instance-of v0, p0, Ljava/util/Map;

    if-eqz v0, :cond_7

    check-cast p0, Ljava/util/Map;

    return-object p0

    :cond_7
    const/4 p0, 0x0

    return-object p0
.end method

.method static parse(Ljava/lang/String;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Lorg/ichthys/abyss/ModJson$Reader;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/ModJson$Reader;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/ModJson$Reader;->value(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0}, Lorg/ichthys/abyss/ModJson$Reader;->ws()V

    iget v2, v0, Lorg/ichthys/abyss/ModJson$Reader;->pos:I

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-ne v2, p0, :cond_19

    return-object v1

    :cond_19
    const-string p0, "trailing characters"

    invoke-virtual {v0, p0}, Lorg/ichthys/abyss/ModJson$Reader;->err(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object p0

    throw p0
.end method

.method static quote(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 6

    const/16 v0, 0x22

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_4d

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x9

    if-eq v2, v3, :cond_45

    const/16 v3, 0xa

    if-eq v2, v3, :cond_42

    const/16 v3, 0xd

    if-eq v2, v3, :cond_3f

    if-eq v2, v0, :cond_3c

    const/16 v3, 0x5c

    if-eq v2, v3, :cond_39

    const/16 v3, 0x20

    if-ge v2, v3, :cond_35

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "\\u%04x"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_47

    :cond_35
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4a

    :cond_39
    const-string v2, "\\\\"

    goto :goto_47

    :cond_3c
    const-string v2, "\\\""

    goto :goto_47

    :cond_3f
    const-string v2, "\\r"

    goto :goto_47

    :cond_42
    const-string v2, "\\n"

    goto :goto_47

    :cond_45
    const-string v2, "\\t"

    :goto_47
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_4a
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_4d
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method static str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_5

    move-object p0, v0

    goto :goto_9

    :cond_5
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_9
    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_10

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_10
    return-object v0
.end method

.method static write(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/StringBuilder;Ljava/lang/Object;I)V

    const/16 p0, 0xa

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static write(Ljava/lang/StringBuilder;Ljava/lang/Object;I)V
    .registers 11

    const-string v0, "null"

    if-eqz p1, :cond_158

    sget-object v1, Lorg/ichthys/abyss/ModJson;->NULL:Ljava/lang/Object;

    if-eq p1, v1, :cond_158

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    instance-of v1, p1, Ljava/lang/String;

    if-nez v1, :cond_18

    goto/16 :goto_158

    :cond_18
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_22

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModJson;->quote(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void

    :cond_22
    instance-of v1, p1, Ljava/lang/Boolean;

    if-nez v1, :cond_154

    instance-of v1, p1, Ljava/lang/Long;

    if-nez v1, :cond_154

    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_30

    goto/16 :goto_154

    :cond_30
    instance-of v1, p1, Ljava/lang/Double;

    if-eqz v1, :cond_6e

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v1

    if-nez v1, :cond_6a

    invoke-static {p1, p2}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v1

    if-eqz v1, :cond_47

    goto :goto_6a

    :cond_47
    invoke-static {p1, p2}, Ljava/lang/Math;->rint(D)D

    move-result-wide v0

    cmpl-double v0, p1, v0

    if-nez v0, :cond_66

    invoke-static {p1, p2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    const-wide v2, 0x430c6bf526340000L    # 1.0E15

    cmpg-double v0, v0, v2

    if-gez v0, :cond_66

    double-to-long p1, p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ".0"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_66
    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    return-void

    :cond_6a
    :goto_6a
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_6e
    instance-of v0, p1, Ljava/util/Map;

    const-string v1, ",\n"

    const-string v2, "\n"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_d0

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_86

    const-string p1, "{}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_86
    const-string v0, "{\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_93
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    add-int/lit8 v6, p2, 0x1

    invoke-static {p0, v6}, Lorg/ichthys/abyss/ModJson;->indent(Ljava/lang/StringBuilder;I)V

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {p0, v7}, Lorg/ichthys/abyss/ModJson;->quote(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    const-string v7, ": "

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {p0, v5, v6}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/StringBuilder;Ljava/lang/Object;I)V

    add-int/2addr v3, v4

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v5

    if-ge v3, v5, :cond_c2

    move-object v5, v1

    goto :goto_c3

    :cond_c2
    move-object v5, v2

    :goto_c3
    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_93

    :cond_c7
    invoke-static {p0, p2}, Lorg/ichthys/abyss/ModJson;->indent(Ljava/lang/StringBuilder;I)V

    const/16 p1, 0x7d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_d0
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_14c

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e2

    const-string p1, "[]"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :cond_e2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v5, v4

    :goto_e7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_fe

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Ljava/util/Map;

    if-nez v7, :cond_fb

    instance-of v6, v6, Ljava/util/List;

    if-nez v6, :cond_fb

    move v6, v4

    goto :goto_fc

    :cond_fb
    move v6, v3

    :goto_fc
    and-int/2addr v5, v6

    goto :goto_e7

    :cond_fe
    const/16 v0, 0x5d

    if-eqz v5, :cond_122

    const/16 v1, 0x5b

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_107
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v3, v1, :cond_11e

    if-lez v3, :cond_114

    const-string v1, ", "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_114
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v1, p2}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/StringBuilder;Ljava/lang/Object;I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_107

    :cond_11e
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_122
    const-string v4, "[\n"

    :goto_124
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_145

    add-int/lit8 v4, p2, 0x1

    invoke-static {p0, v4}, Lorg/ichthys/abyss/ModJson;->indent(Ljava/lang/StringBuilder;I)V

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {p0, v5, v4}, Lorg/ichthys/abyss/ModJson;->write(Ljava/lang/StringBuilder;Ljava/lang/Object;I)V

    add-int/lit8 v3, v3, 0x1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_143

    move-object v4, v1

    goto :goto_124

    :cond_143
    move-object v4, v2

    goto :goto_124

    :cond_145
    invoke-static {p0, p2}, Lorg/ichthys/abyss/ModJson;->indent(Ljava/lang/StringBuilder;I)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_14c
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModJson;->quote(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    return-void

    :cond_154
    :goto_154
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    return-void

    :cond_158
    :goto_158
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method
