.class public final Lcom/android/internal/ichthys/config/NixParser;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/ichthys/config/NixParser$Result;
    }
.end annotation


# static fields
.field private static final MAX_DEPTH:I = 0x40

.field public static final NULL:Ljava/lang/Object;


# instance fields
.field private mCol:I

.field private mLine:I

.field private mPos:I

.field private final mPositions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field private final mSrc:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/android/internal/ichthys/config/NixParser$1;

    invoke-direct {v0}, Lcom/android/internal/ichthys/config/NixParser$1;-><init>()V

    sput-object v0, Lcom/android/internal/ichthys/config/NixParser;->NULL:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    iput v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPositions:Ljava/util/Map;

    iput-object p1, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    return-void
.end method

.method private advance()C
    .registers 4

    iget-object v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    iget v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0xa

    const/4 v2, 0x1

    if-ne v0, v1, :cond_19

    iget v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    iput v2, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    return v0

    :cond_19
    iget v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    return v0
.end method

.method private atEnd()Z
    .registers 2

    iget v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    iget-object p0, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-lt v0, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private bind(Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Ljava/lang/String;II)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Object;",
            "Ljava/lang/String;",
            "II)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_52

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p4, v1}, Lcom/android/internal/ichthys/config/NixParser;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_23

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_21
    move-object p1, v2

    goto :goto_2a

    :cond_23
    instance-of p1, v2, Ljava/util/Map;

    if-eqz p1, :cond_2d

    check-cast v2, Ljava/util/Map;

    goto :goto_21

    :goto_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2d
    new-instance p1, Lcom/android/internal/ichthys/config/NixParseException;

    invoke-direct {p0, p4}, Lcom/android/internal/ichthys/config/NixParser;->whereOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\'"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\' is already a value (at "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "), it can\'t also be an attribute set"

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, p5, p6}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw p1

    :cond_52
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p4, p2}, Lcom/android/internal/ichthys/config/NixParser;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_ac

    instance-of p1, v0, Ljava/util/Map;

    const-string p2, "\' already defined at "

    const-string v0, "attribute \'"

    if-eqz p1, :cond_90

    instance-of p1, p3, Ljava/util/Map;

    if-eqz p1, :cond_90

    new-instance p1, Lcom/android/internal/ichthys/config/NixParseException;

    invoke-direct {p0, p4}, Lcom/android/internal/ichthys/config/NixParser;->whereOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, p5, p6}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw p1

    :cond_90
    new-instance p1, Lcom/android/internal/ichthys/config/NixParseException;

    invoke-direct {p0, p4}, Lcom/android/internal/ichthys/config/NixParser;->whereOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, p5, p6}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw p1

    :cond_ac
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0, p4, p3, p5, p6}, Lcom/android/internal/ichthys/config/NixParser;->recordPositions(Ljava/lang/String;Ljava/lang/Object;II)V

    return-void
.end method

.method private error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;
    .registers 4

    new-instance v0, Lcom/android/internal/ichthys/config/NixParseException;

    iget v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    iget p0, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    invoke-direct {v0, p1, v1, p0}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    return-object v0
.end method

.method private expect(C)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v0

    const-string v1, "expected \'"

    if-nez v0, :cond_38

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v0

    if-ne v0, p1, :cond_12

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    return-void

    :cond_12
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v0

    invoke-static {v0}, Lcom/android/internal/ichthys/config/NixParser;->printable(C)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "\', found \'"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "\' but the file ended"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0
.end method

.method private static isIdentPart(C)Z
    .registers 2

    invoke-static {p0}, Lcom/android/internal/ichthys/config/NixParser;->isIdentStart(C)Z

    move-result v0

    if-nez v0, :cond_19

    const/16 v0, 0x30

    if-lt p0, v0, :cond_e

    const/16 v0, 0x39

    if-le p0, v0, :cond_19

    :cond_e
    const/16 v0, 0x27

    if-eq p0, v0, :cond_19

    const/16 v0, 0x2d

    if-ne p0, v0, :cond_17

    goto :goto_19

    :cond_17
    const/4 p0, 0x0

    return p0

    :cond_19
    :goto_19
    const/4 p0, 0x1

    return p0
.end method

.method private static isIdentStart(C)Z
    .registers 2

    const/16 v0, 0x61

    if-lt p0, v0, :cond_8

    const/16 v0, 0x7a

    if-le p0, v0, :cond_14

    :cond_8
    const/16 v0, 0x41

    if-lt p0, v0, :cond_10

    const/16 v0, 0x5a

    if-le p0, v0, :cond_14

    :cond_10
    const/16 v0, 0x5f

    if-ne p0, v0, :cond_16

    :cond_14
    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-object p1

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static join(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->join(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_15
    return-object p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParser$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    new-instance v0, Lcom/android/internal/ichthys/config/NixParser;

    const-string v1, ""

    if-nez p0, :cond_7

    move-object p0, v1

    :cond_7
    invoke-direct {v0, p0}, Lcom/android/internal/ichthys/config/NixParser;-><init>(Ljava/lang/String;)V

    invoke-direct {v0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    invoke-direct {v0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result p0

    if-eqz p0, :cond_20

    new-instance p0, Lcom/android/internal/ichthys/config/NixParser$Result;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v0, v0, Lcom/android/internal/ichthys/config/NixParser;->mPositions:Ljava/util/Map;

    invoke-direct {p0, v1, v0}, Lcom/android/internal/ichthys/config/NixParser$Result;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    return-object p0

    :cond_20
    invoke-direct {v0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result p0

    const/16 v2, 0x7b

    if-ne p0, v2, :cond_45

    const/4 p0, 0x0

    invoke-direct {v0, v1, p0}, Lcom/android/internal/ichthys/config/NixParser;->parseSet(Ljava/lang/String;I)Ljava/util/Map;

    move-result-object p0

    invoke-direct {v0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    invoke-direct {v0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v1

    if-eqz v1, :cond_3e

    new-instance v1, Lcom/android/internal/ichthys/config/NixParser$Result;

    iget-object v0, v0, Lcom/android/internal/ichthys/config/NixParser;->mPositions:Ljava/util/Map;

    invoke-direct {v1, p0, v0}, Lcom/android/internal/ichthys/config/NixParser$Result;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    return-object v1

    :cond_3e
    const-string p0, "unexpected text after the closing \'}\'"

    invoke-direct {v0, p0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_45
    const-string p0, "a config file must be one attribute set: expected \'{\'"

    invoke-direct {v0, p0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0
.end method

.method private parseAttrName()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v0

    if-nez v0, :cond_54

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v0

    const/16 v1, 0x22

    if-ne v0, v1, :cond_13

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->parseString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    invoke-static {v0}, Lcom/android/internal/ichthys/config/NixParser;->isIdentStart(C)Z

    move-result v1

    if-eqz v1, :cond_38

    iget v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    :goto_1b
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v1

    if-nez v1, :cond_2f

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v1

    invoke-static {v1}, Lcom/android/internal/ichthys/config/NixParser;->isIdentPart(C)Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    goto :goto_1b

    :cond_2f
    iget-object v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    iget p0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    invoke-virtual {v1, v0, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_38
    invoke-static {v0}, Lcom/android/internal/ichthys/config/NixParser;->printable(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "expected an attribute name, found \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_54
    const-string v0, "expected an attribute name"

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0
.end method

.method private parseAttrPath()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_5
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->parseAttrName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v1

    if-nez v1, :cond_24

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v1

    const/16 v2, 0x2e

    if-ne v1, v2, :cond_24

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    goto :goto_5

    :cond_24
    return-object v0
.end method

.method private parseList(Ljava/lang/String;I)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    const/16 v0, 0x40

    if-gt p2, v0, :cond_51

    const/16 v0, 0x5b

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->expect(C)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :goto_e
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v1

    if-nez v1, :cond_4a

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v1

    const/16 v2, 0x5d

    if-ne v1, v2, :cond_23

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    return-object v0

    :cond_23
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v2, p2, 0x1

    invoke-direct {p0, v1, v2}, Lcom/android/internal/ichthys/config/NixParser;->parseValue(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_4a
    const-string p1, "unterminated list: missing \']\'"

    invoke-direct {p0, p1}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_51
    const-string p1, "lists nested too deeply"

    invoke-direct {p0, p1}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0
.end method

.method private parseNumber()Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    iget v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    iget v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    iget v2, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v3

    const/16 v4, 0x2d

    if-ne v3, v4, :cond_11

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    :cond_11
    const/4 v3, 0x0

    move v4, v3

    :goto_13
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v5

    if-nez v5, :cond_36

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v5

    const/16 v6, 0x30

    const/4 v7, 0x1

    if-lt v5, v6, :cond_2b

    const/16 v6, 0x39

    if-gt v5, v6, :cond_2b

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    move v4, v7

    goto :goto_13

    :cond_2b
    const/16 v6, 0x2e

    if-ne v5, v6, :cond_36

    if-nez v3, :cond_36

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    move v3, v7

    goto :goto_13

    :cond_36
    iget-object v5, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    iget v6, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    invoke-virtual {v5, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v5, "\'"

    const-string v6, "malformed number \'"

    if-eqz v4, :cond_a1

    const-string v4, "."

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a1

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v4

    if-nez v4, :cond_7e

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v4

    invoke-static {v4}, Lcom/android/internal/ichthys/config/NixParser;->isIdentPart(C)Z

    move-result v4

    if-nez v4, :cond_5d

    goto :goto_7e

    :cond_5d
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v0

    invoke-static {v0}, Lcom/android/internal/ichthys/config/NixParser;->printable(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "...\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_7e
    :goto_7e
    if-eqz v3, :cond_85

    :try_start_80
    invoke-static {v2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_85
    invoke-static {v2}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p0
    :try_end_89
    .catch Ljava/lang/NumberFormatException; {:try_start_80 .. :try_end_89} :catch_8a

    return-object p0

    :catch_8a
    new-instance p0, Lcom/android/internal/ichthys/config/NixParseException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "number out of range \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v0, v1}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw p0

    :cond_a1
    new-instance p0, Lcom/android/internal/ichthys/config/NixParseException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, v0, v1}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw p0
.end method

.method private parseSet(Ljava/lang/String;I)Ljava/util/Map;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    const/16 v0, 0x40

    if-gt p2, v0, :cond_56

    const/16 v0, 0x7b

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->expect(C)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    :goto_e
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v0

    if-nez v0, :cond_4e

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v0

    const/16 v1, 0x7d

    if-ne v0, v1, :cond_23

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    return-object v2

    :cond_23
    iget v6, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    iget v7, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->parseAttrPath()Ljava/util/List;

    move-result-object v3

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    const/16 v0, 0x3d

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->expect(C)V

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    invoke-static {p1, v3}, Lcom/android/internal/ichthys/config/NixParser;->join(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v1, p2, 0x1

    invoke-direct {p0, v0, v1}, Lcom/android/internal/ichthys/config/NixParser;->parseValue(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v4

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->skipSpace()V

    const/16 v0, 0x3b

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->expect(C)V

    move-object v1, p0

    move-object v5, p1

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/ichthys/config/NixParser;->bind(Ljava/util/Map;Ljava/util/List;Ljava/lang/Object;Ljava/lang/String;II)V

    goto :goto_e

    :cond_4e
    move-object v1, p0

    const-string p0, "unterminated attribute set: missing \'}\'"

    invoke-direct {v1, p0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_56
    move-object v1, p0

    const-string p0, "attribute sets nested too deeply"

    invoke-direct {v1, p0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0
.end method

.method private parseString()Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    iget v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    iget v1, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    const/16 v2, 0x22

    invoke-direct {p0, v2}, Lcom/android/internal/ichthys/config/NixParser;->expect(C)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    :goto_e
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v4

    const-string v5, "unterminated string"

    if-nez v4, :cond_8a

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    move-result v4

    if-ne v4, v2, :cond_21

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    const/16 v6, 0x24

    if-ne v4, v6, :cond_3b

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v7

    if-nez v7, :cond_3b

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v7

    const/16 v8, 0x7b

    if-eq v7, v8, :cond_34

    goto :goto_3b

    :cond_34
    const-string v0, "string interpolation (${...}) is not supported; write \\${ for a literal"

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_3b
    :goto_3b
    const/16 v7, 0x5c

    if-eq v4, v7, :cond_43

    :cond_3f
    :goto_3f
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_e

    :cond_43
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v4

    if-nez v4, :cond_84

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    move-result v4

    if-eq v4, v2, :cond_3f

    if-eq v4, v6, :cond_3f

    if-eq v4, v7, :cond_3f

    const/16 v5, 0x6e

    if-eq v4, v5, :cond_81

    const/16 v5, 0x72

    if-eq v4, v5, :cond_7e

    const/16 v5, 0x74

    if-ne v4, v5, :cond_62

    const/16 v4, 0x9

    goto :goto_3f

    :cond_62
    invoke-static {v4}, Lcom/android/internal/ichthys/config/NixParser;->printable(C)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknown escape \'\\"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_7e
    const/16 v4, 0xd

    goto :goto_3f

    :cond_81
    const/16 v4, 0xa

    goto :goto_3f

    :cond_84
    new-instance p0, Lcom/android/internal/ichthys/config/NixParseException;

    invoke-direct {p0, v5, v0, v1}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw p0

    :cond_8a
    new-instance p0, Lcom/android/internal/ichthys/config/NixParseException;

    invoke-direct {p0, v5, v0, v1}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw p0
.end method

.method private parseValue(Ljava/lang/String;I)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v0

    if-nez v0, :cond_b3

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v0

    const/16 v1, 0x7b

    if-ne v0, v1, :cond_13

    invoke-direct {p0, p1, p2}, Lcom/android/internal/ichthys/config/NixParser;->parseSet(Ljava/lang/String;I)Ljava/util/Map;

    move-result-object p0

    return-object p0

    :cond_13
    const/16 v1, 0x5b

    if-ne v0, v1, :cond_1c

    invoke-direct {p0, p1, p2}, Lcom/android/internal/ichthys/config/NixParser;->parseList(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1c
    const/16 p1, 0x22

    if-ne v0, p1, :cond_25

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->parseString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_25
    const/16 p1, 0x2d

    if-eq v0, p1, :cond_ae

    const/16 p1, 0x30

    if-lt v0, p1, :cond_33

    const/16 p1, 0x39

    if-gt v0, p1, :cond_33

    goto/16 :goto_ae

    :cond_33
    invoke-static {v0}, Lcom/android/internal/ichthys/config/NixParser;->isIdentStart(C)Z

    move-result p1

    if-eqz p1, :cond_92

    iget p1, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    iget p2, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->parseAttrName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_ba

    goto :goto_6d

    :sswitch_4d
    const-string v0, "false"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_56

    goto :goto_6d

    :cond_56
    const/4 v1, 0x2

    goto :goto_6d

    :sswitch_58
    const-string v0, "true"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_61

    goto :goto_6d

    :cond_61
    const/4 v1, 0x1

    goto :goto_6d

    :sswitch_63
    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6c

    goto :goto_6d

    :cond_6c
    const/4 v1, 0x0

    :goto_6d
    packed-switch v1, :pswitch_data_c8

    new-instance v0, Lcom/android/internal/ichthys/config/NixParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknown identifier \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\' (strings must be quoted; functions and variables are not supported)"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1, p2}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw v0

    :pswitch_89
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :pswitch_8c
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :pswitch_8f
    sget-object p0, Lcom/android/internal/ichthys/config/NixParser;->NULL:Ljava/lang/Object;

    return-object p0

    :cond_92
    invoke-static {v0}, Lcom/android/internal/ichthys/config/NixParser;->printable(C)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "expected a value, found \'"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :cond_ae
    :goto_ae
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->parseNumber()Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_b3
    const-string p1, "expected a value"

    invoke-direct {p0, p1}, Lcom/android/internal/ichthys/config/NixParser;->error(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParseException;

    move-result-object p0

    throw p0

    :sswitch_data_ba
    .sparse-switch
        0x33c587 -> :sswitch_63
        0x36758e -> :sswitch_58
        0x5cb1923 -> :sswitch_4d
    .end sparse-switch

    :pswitch_data_c8
    .packed-switch 0x0
        :pswitch_8f
        :pswitch_8c
        :pswitch_89
    .end packed-switch
.end method

.method private peek()C
    .registers 2

    iget-object v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    iget p0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    invoke-virtual {v0, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    return p0
.end method

.method private static printable(C)Ljava/lang/String;
    .registers 2

    const/16 v0, 0xa

    if-ne p0, v0, :cond_7

    const-string p0, "\\n"

    return-object p0

    :cond_7
    const/16 v0, 0x9

    if-ne p0, v0, :cond_e

    const-string p0, "\\t"

    return-object p0

    :cond_e
    const/16 v0, 0x20

    if-ge p0, v0, :cond_21

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "\\u%04x"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    invoke-static {p0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private recordPositions(Ljava/lang/String;Ljava/lang/Object;II)V
    .registers 5

    instance-of p2, p2, Ljava/util/Map;

    if-eqz p2, :cond_16

    iget-object p2, p0, Lcom/android/internal/ichthys/config/NixParser;->mPositions:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_15

    iget-object p0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPositions:Ljava/util/Map;

    filled-new-array {p3, p4}, [I

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    return-void

    :cond_16
    iget-object p0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPositions:Ljava/util/Map;

    filled-new-array {p3, p4}, [I

    move-result-object p2

    invoke-interface {p0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private skipSpace()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/ichthys/config/NixParseException;
        }
    .end annotation

    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v0

    if-nez v0, :cond_8b

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_7e

    const/16 v1, 0x9

    if-eq v0, v1, :cond_7e

    const/16 v1, 0xa

    if-eq v0, v1, :cond_7e

    const/16 v2, 0xd

    if-ne v0, v2, :cond_1b

    goto :goto_7e

    :cond_1b
    const/16 v2, 0x23

    if-ne v0, v2, :cond_2f

    :goto_1f
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v0

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    goto :goto_1f

    :cond_2f
    const/16 v1, 0x2f

    if-ne v0, v1, :cond_8b

    iget v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    add-int/lit8 v0, v0, 0x1

    iget-object v2, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_8b

    iget-object v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    iget v2, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x2a

    if-ne v0, v2, :cond_8b

    iget v0, p0, Lcom/android/internal/ichthys/config/NixParser;->mLine:I

    iget v3, p0, Lcom/android/internal/ichthys/config/NixParser;->mCol:I

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    :cond_54
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->atEnd()Z

    move-result v4

    if-nez v4, :cond_83

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->peek()C

    move-result v4

    if-ne v4, v2, :cond_54

    iget v4, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    add-int/lit8 v4, v4, 0x1

    iget-object v5, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_54

    iget-object v4, p0, Lcom/android/internal/ichthys/config/NixParser;->mSrc:Ljava/lang/String;

    iget v5, p0, Lcom/android/internal/ichthys/config/NixParser;->mPos:I

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-ne v4, v1, :cond_54

    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    :cond_7e
    :goto_7e
    invoke-direct {p0}, Lcom/android/internal/ichthys/config/NixParser;->advance()C

    goto/16 :goto_0

    :cond_83
    new-instance p0, Lcom/android/internal/ichthys/config/NixParseException;

    const-string v1, "unterminated block comment"

    invoke-direct {p0, v1, v0, v3}, Lcom/android/internal/ichthys/config/NixParseException;-><init>(Ljava/lang/String;II)V

    throw p0

    :cond_8b
    return-void
.end method

.method private whereOf(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    iget-object p0, p0, Lcom/android/internal/ichthys/config/NixParser;->mPositions:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    if-nez p0, :cond_d

    const-string p0, "?"

    return-object p0

    :cond_d
    const/4 p1, 0x0

    aget p1, p0, p1

    const/4 v0, 0x1

    aget p0, p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
