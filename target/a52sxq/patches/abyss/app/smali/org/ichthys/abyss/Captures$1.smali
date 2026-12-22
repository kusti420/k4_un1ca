.class Lorg/ichthys/abyss/Captures$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/function/Predicate;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ichthys/abyss/Captures;->counts(Ljava/util/List;)Ljava/util/Map;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Predicate<",
        "Lorg/ichthys/abyss/Captures$Item;",
        ">;"
    }
.end annotation


# instance fields
.field remaining:I

.field final synthetic val$counts:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lorg/ichthys/abyss/Captures$1;->val$counts:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    iput p1, p0, Lorg/ichthys/abyss/Captures$1;->remaining:I

    return-void
.end method


# virtual methods
.method public bridge synthetic test(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    check-cast p1, Lorg/ichthys/abyss/Captures$Item;

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/Captures$1;->test(Lorg/ichthys/abyss/Captures$Item;)Z

    move-result p0

    return p0
.end method

.method public test(Lorg/ichthys/abyss/Captures$Item;)Z
    .registers 7

    iget-object v0, p0, Lorg/ichthys/abyss/Captures$1;->val$counts:Ljava/util/Map;

    iget-object v1, p1, Lorg/ichthys/abyss/Captures$Item;->owner:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v1, 0x1

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x7d0

    if-ge v2, v3, :cond_31

    iget-object v2, p0, Lorg/ichthys/abyss/Captures$1;->val$counts:Ljava/util/Map;

    iget-object p1, p1, Lorg/ichthys/abyss/Captures$Item;->owner:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p1, v1

    if-ne p1, v3, :cond_31

    iget p1, p0, Lorg/ichthys/abyss/Captures$1;->remaining:I

    sub-int/2addr p1, v1

    iput p1, p0, Lorg/ichthys/abyss/Captures$1;->remaining:I

    :cond_31
    iget p0, p0, Lorg/ichthys/abyss/Captures$1;->remaining:I

    if-lez p0, :cond_36

    return v1

    :cond_36
    const/4 p0, 0x0

    return p0
.end method
