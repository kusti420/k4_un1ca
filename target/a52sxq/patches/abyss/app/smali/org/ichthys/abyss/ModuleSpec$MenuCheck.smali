.class final Lorg/ichthys/abyss/ModuleSpec$MenuCheck;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MenuCheck"
.end annotation


# instance fields
.field final asNames:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field bursts:Z

.field final c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

.field continuous:Z

.field loads:Z

.field final netLiteral:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final netSettings:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final required:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field screens:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final settings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/ModuleSpec$Setting;",
            ">;"
        }
    .end annotation
.end field

.field streams:Z


# direct methods
.method constructor <init>(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/List;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleSpec$Ctx;",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/ModuleSpec$Setting;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->netSettings:Ljava/util/Set;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->netLiteral:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->asNames:Ljava/util/Set;

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->settings:Ljava/util/List;

    iput-object p3, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method addAs(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    const-string v0, "[a-z][a-z0-9_]{0,31}"

    invoke-static {v0, p1}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetRESERVED_NS()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    const-string v2, "menu:get"

    invoke-static {v0, v1, v2, p2}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->asNames:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_21
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetRESERVED_NS()Ljava/util/Set;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "as = \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\" is not allowed (lower case, not one of "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0
.end method

.method check(Ljava/util/Map;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "start"

    const-string v3, "screens"

    const-string v4, "menu"

    if-eqz v1, :cond_4f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "x-"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_35

    goto :goto_8

    :cond_35
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "unknown key \'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_4f
    const-wide/16 v0, 0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_188

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    invoke-virtual {v0, p1, v3}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->screens:Ljava/util/Map;

    if-eqz v0, :cond_17f

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17f

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    invoke-virtual {v0, p1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->screens:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_165

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->screens:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_87
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "screens."

    if-eqz v1, :cond_121

    const-string v3, "items"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "as"

    if-eqz v3, :cond_e1

    const-string v5, "row"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v6

    if-eqz v6, :cond_e1

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    invoke-static {v3, v4}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_e1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".items.row.as"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v5}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->addAs(Ljava/lang/String;Ljava/lang/String;)V

    :cond_e1
    invoke-static {v1}, Lorg/ichthys/abyss/ModJson;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_87

    const/4 v3, 0x0

    :goto_e8
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_87

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    invoke-static {v5, v4}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_11e

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".items["

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "].as"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v5, v6}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->addAs(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11e
    add-int/lit8 v3, v3, 0x1

    goto :goto_e8

    :cond_121
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "a screen is an attribute set"

    invoke-virtual {p0, p1, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_13c
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->screens:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_146
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_164

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->screen(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_146

    :cond_164
    return-void

    :cond_165
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "start screen \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' does not exist"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_17f
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    const-string p1, "a menu needs at least one screen"

    invoke-virtual {p0, v3, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_188
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    const-string p1, "menu = 1; is required (menu api 1)"

    invoke-virtual {p0, v4, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0
.end method

.method checkHoles(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/lang/String;Ljava/lang/Object;Ljava/util/Set;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleSpec$Ctx;",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    instance-of v0, p3, Ljava/lang/String;

    if-eqz v0, :cond_1c

    :try_start_4
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p0, p2, p3, p4}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    :try_end_9
    .catch Lorg/ichthys/abyss/ModuleSpec$Invalid; {:try_start_4 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSpec$Invalid;->getMessage()Ljava/lang/String;

    move-result-object p0

    const-string p3, "^[^ ]+ "

    const-string p4, ""

    invoke-virtual {p0, p3, p4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_1c
    invoke-static {p3}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_5c

    invoke-static {p3}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_2e
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, v1, v0, p4}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->checkHoles(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/lang/String;Ljava/lang/Object;Ljava/util/Set;)V

    goto :goto_2e

    :cond_5c
    return-void
.end method

.method holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    sget-object v3, Lorg/ichthys/abyss/ModuleSpec;->HOLE:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    :cond_c
    :goto_c
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_190

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    invoke-virtual {v3, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, -0x1

    sparse-switch v8, :sswitch_data_192

    :goto_28
    move v6, v10

    goto :goto_5e

    :sswitch_2a
    const-string v6, "settings"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_33

    goto :goto_28

    :cond_33
    const/4 v6, 0x4

    goto :goto_5e

    :sswitch_35
    const-string v6, "value"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3e

    goto :goto_28

    :cond_3e
    const/4 v6, 0x3

    goto :goto_5e

    :sswitch_40
    const-string v8, "state"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5e

    goto :goto_28

    :sswitch_49
    const-string v6, "time"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_52

    goto :goto_28

    :cond_52
    move v6, v4

    goto :goto_5e

    :sswitch_54
    const-string v6, "battery"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5d

    goto :goto_28

    :cond_5d
    move v6, v9

    :cond_5e
    :goto_5e
    const-string v8, ")"

    packed-switch v6, :pswitch_data_1a8

    move-object/from16 v6, p3

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_89

    const-string v4, "stream"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    const-string v4, "data"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    const-string v4, "row"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c

    iget-object v4, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->asNames:Ljava/util/Set;

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_89
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "unknown hole $"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " here ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :pswitch_a9
    move-object/from16 v6, p3

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v4, :cond_b6

    invoke-virtual {v7, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_b8

    :cond_b6
    const-string v5, ""

    :goto_b8
    const/16 v7, 0x2e

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    const/4 v11, 0x0

    if-lez v10, :cond_d3

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    add-int/2addr v10, v4

    invoke-virtual {v5, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    invoke-virtual {v5, v9, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    goto :goto_d4

    :cond_d3
    move-object v10, v11

    :goto_d4
    iget-object v7, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->settings:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_da
    :goto_da
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_f0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v13, v12, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_da

    move-object v11, v12

    goto :goto_da

    :cond_f0
    const-string v7, "\' ("

    if-eqz v11, :cond_16e

    invoke-virtual {v11}, Lorg/ichthys/abyss/ModuleSpec$Setting;->isSecret()Z

    move-result v12

    const-string v13, "\'"

    if-nez v12, :cond_156

    if-eqz v10, :cond_c

    iget-object v12, v11, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move v14, v9

    :goto_105
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_12e

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [Ljava/lang/String;

    const-string v4, "set"

    move/from16 v16, v9

    iget-object v9, v11, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_127

    aget-object v4, v15, v16

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_127

    const/4 v4, 0x1

    goto :goto_129

    :cond_127
    move/from16 v4, v16

    :goto_129
    or-int/2addr v14, v4

    move/from16 v9, v16

    const/4 v4, 0x1

    goto :goto_105

    :cond_12e
    if-eqz v14, :cond_132

    goto/16 :goto_c

    :cond_132
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\' is not a choice of the set \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_156
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' is a secret and can never be shown or sent by a menu"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_16e
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "no setting \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :pswitch_18c
    move-object/from16 v6, p3

    goto/16 :goto_c

    :cond_190
    return-void

    nop

    :sswitch_data_192
    .sparse-switch
        -0x13be51f3 -> :sswitch_54
        0x3652cd -> :sswitch_49
        0x68ac491 -> :sswitch_40
        0x6ac9171 -> :sswitch_35
        0x5582bc23 -> :sswitch_2a
    .end sparse-switch

    :pswitch_data_1a8
    .packed-switch 0x0
        :pswitch_18c
        :pswitch_18c
        :pswitch_18c
        :pswitch_18c
        :pswitch_a9
    .end packed-switch
.end method

.method item(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Z)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_8
    :goto_8
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v1, "."

    if-eqz v0, :cond_55

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetITEM_KEYS()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "x-"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_29

    goto :goto_8

    :cond_29
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "unknown key \'"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\' in an item"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_55
    iget-object p4, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".label"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "label"

    invoke-virtual {p4, p2, v3, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p4, p3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    const-string v0, "$"

    invoke-virtual {p4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a9

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p4

    const/16 v0, 0x1c

    if-gt p4, v0, :cond_91

    goto :goto_a9

    :cond_91
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "label is longer than 28 characters"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_a9
    :goto_a9
    const-string p4, "sub"

    invoke-interface {p2, p4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_da

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".sub"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, p2, p4, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p0, v0, p4, p3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    :cond_da
    const-string p4, "when"

    const-string v0, "unless"

    filled-new-array {p4, v0}, [Ljava/lang/String;

    move-result-object p4

    const/4 v0, 0x0

    move v2, v0

    :goto_e4
    const/4 v3, 0x2

    if-ge v2, v3, :cond_172

    aget-object v3, p4, v2

    invoke-interface {p2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16e

    iget-object v4, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v5, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "menu:item-when"

    invoke-static {v4, v5, v7, v6}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, p2, v3, v5}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lorg/ichthys/abyss/ModuleSpec;->HOLE:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-eqz v5, :cond_144

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, v4, p3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    goto :goto_16e

    :cond_144
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " is one hole, e.g. \"$settings.showAll\""

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_16e
    :goto_16e
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_e4

    :cond_172
    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetITEM_ACTIONS()Ljava/util/List;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    const/4 v2, 0x0

    :cond_17b
    :goto_17b
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1c5

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {p2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17b

    if-nez v2, :cond_191

    move-object v2, v4

    goto :goto_17b

    :cond_191
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "an item has one action (\'"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\' and \'"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\')"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_1c5
    if-eqz v2, :cond_3bb

    const-string p4, "as"

    invoke-interface {p2, p4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p4

    const-string v4, "goto"

    const-string v5, "stream"

    if-eqz p4, :cond_212

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_212

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const-string v6, ".as"

    if-eqz p4, :cond_1fa

    iget-object p4, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v7, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v8, "media:stream:screen"

    invoke-static {p4, v7, v8, v6}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_212

    :cond_1fa
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "as names the row passed on by goto or stream"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_212
    :goto_212
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result p4

    const-string v6, "media"

    const/4 v7, -0x1

    sparse-switch p4, :sswitch_data_3d8

    :goto_21f
    move v0, v7

    goto :goto_25b

    :sswitch_221
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_228

    goto :goto_21f

    :cond_228
    const/4 v0, 0x5

    goto :goto_25b

    :sswitch_22a
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_231

    goto :goto_21f

    :cond_231
    const/4 v0, 0x4

    goto :goto_25b

    :sswitch_233
    const-string p4, "back"

    invoke-virtual {v2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_23c

    goto :goto_21f

    :cond_23c
    const/4 v0, 0x3

    goto :goto_25b

    :sswitch_23e
    const-string p4, "run"

    invoke-virtual {v2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_247

    goto :goto_21f

    :cond_247
    move v0, v3

    goto :goto_25b

    :sswitch_249
    const-string p4, "battery"

    invoke-virtual {v2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_252

    goto :goto_21f

    :cond_252
    const/4 v0, 0x1

    goto :goto_25b

    :sswitch_254
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_25b

    goto :goto_21f

    :cond_25b
    :goto_25b
    packed-switch v0, :pswitch_data_3f2

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    instance-of p4, p4, Ljava/lang/String;

    if-eqz p4, :cond_358

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, p4, v0, p3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    goto/16 :goto_358

    :pswitch_283
    iget-object p3, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".media"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p2, v6, p4}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "next"

    const-string v1, "prev"

    const-string v2, "play"

    const-string v3, "pause"

    const-string v4, "toggle"

    filled-new-array {v2, v3, v4, p4, v1}, [Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2b4

    goto/16 :goto_358

    :cond_2b4
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "media is play, pause, toggle, next or prev"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :pswitch_2cc
    iget-object p3, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".goto"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p2, v4, p4}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iget-object p4, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->screens:Ljava/util/Map;

    invoke-interface {p4, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_2ec

    goto :goto_358

    :cond_2ec
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "screen \'"

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\' does not exist"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :pswitch_315
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".run"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "run starts a script; a pure module has none"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :pswitch_32f
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".stream"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p2, v5, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0, p4, v0, p3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->stream(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;)V

    :cond_358
    :goto_358
    :pswitch_358
    const-string p3, "reply"

    invoke-interface {p2, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_398

    iget-object p4, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".reply"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, p2, p3, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p4, "(phrase:[a-z0-9_-]+|buzz:[.\\- ]{1,15}|bell:(info|done|needs-you))"

    invoke-static {p4, p3}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_380

    goto :goto_398

    :cond_380
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "reply is phrase:ID, buzz:PATTERN or bell:LEVEL"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_398
    :goto_398
    const-string p3, "args"

    invoke-interface {p2, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3a1

    return-void

    :cond_3a1
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".args"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "args go to a script; a pure module has none"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_3bb
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetITEM_ACTIONS()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "an item needs one of "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :sswitch_data_3d8
    .sparse-switch
        -0x352ab080 -> :sswitch_254
        -0x13be51f3 -> :sswitch_249
        0x1ba8b -> :sswitch_23e
        0x2e04e7 -> :sswitch_233
        0x308163 -> :sswitch_22a
        0x62f6fe4 -> :sswitch_221
    .end sparse-switch

    :pswitch_data_3f2
    .packed-switch 0x0
        :pswitch_32f
        :pswitch_358
        :pswitch_315
        :pswitch_358
        :pswitch_2cc
        :pswitch_283
    .end packed-switch
.end method

.method lines(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    const/4 v3, 0x0

    :goto_5
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1c8

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v5, p1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "["

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v6, p2

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_37

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v4, v7, v1}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    goto/16 :goto_1c4

    :cond_37
    invoke-static {v7}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    if-nez v7, :cond_51

    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    if-eqz p4, :cond_44

    const-string v1, "style?; }"

    goto :goto_46

    :cond_44
    const-string v1, "}"

    :goto_46
    const-string v2, "a line is a string or { text; when?; unless?; "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v4, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_51
    invoke-interface {v7}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_59
    :goto_59
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "unless"

    const-string v11, "when"

    const-string v12, "text"

    const-string v13, "style"

    const-string v14, "."

    if-eqz v9, :cond_b2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    filled-new-array {v12, v11, v10}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_59

    if-eqz p4, :cond_86

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_86

    goto :goto_59

    :cond_86
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "unknown key \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' in a line"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_b2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".text"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v15, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v7, v12, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v8, v2, v1}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    filled-new-array {v11, v10}, [Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x0

    :goto_e0
    const/4 v9, 0x2

    if-ge v8, v9, :cond_16e

    aget-object v9, v2, v8

    invoke-interface {v7, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_16a

    iget-object v10, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v11, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v15, "menu:get"

    invoke-static {v10, v11, v15, v12}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v7, v9, v11}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v11, Lorg/ichthys/abyss/ModuleSpec;->HOLE:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-eqz v11, :cond_140

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9, v10, v1}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    goto :goto_16a

    :cond_140
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is one hole, e.g. \"$data.item\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_16a
    :goto_16a
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_e0

    :cond_16e
    invoke-interface {v7, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c4

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetLINE_STYLES()Ljava/util/List;

    move-result-object v2

    iget-object v8, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ".style"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v7, v13, v9}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_196

    goto :goto_1c4

    :cond_196
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, ", "

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetLINE_STYLES()Ljava/util/List;

    move-result-object v3

    invoke-static {v2, v3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "style is "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_1c4
    :goto_1c4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_5

    :cond_1c8
    return-void
.end method

.method pointer(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    invoke-interface {p1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_15

    :cond_7
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    invoke-virtual {v0, p1, p2, p3}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_16

    :goto_15
    return-void

    :cond_16
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " is a JSON pointer (\"/item/ends_at_ms\")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0
.end method

.method screen(Ljava/lang/String;Ljava/util/Map;)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "screens."

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "[a-z][a-z0-9_-]{0,31}"

    invoke-static {v4, v1}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6e3

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_24
    :goto_24
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "\'"

    const-string v7, "."

    const-string v8, "unknown key \'"

    if-eqz v5, :cond_79

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetSCREEN_KEYS()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_24

    const-string v9, "x-"

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_49

    goto :goto_24

    :cond_49
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\' on screen \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_79
    const-string v1, "kind"

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, ".kind"

    const-string v9, "list"

    if-eqz v4, :cond_9b

    iget-object v4, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v2, v1, v10}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_9c

    :cond_9b
    move-object v1, v9

    :goto_9c
    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetSCREEN_KINDS()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6bc

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v10, "text"

    if-nez v4, :cond_dc

    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b5

    goto :goto_dc

    :cond_b5
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' screens run something; a pure module can\'t use them yet"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_dc
    :goto_dc
    new-instance v4, Ljava/util/HashSet;

    iget-object v5, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->asNames:Ljava/util/Set;

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const-string v5, "stream"

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v5, "get"

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const/4 v12, 0x1

    if-eqz v6, :cond_353

    iget-object v13, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v14, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x0

    const-string v11, ".get"

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    move/from16 v16, v6

    const-string v6, "menu:get"

    invoke-static {v13, v14, v6, v15}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v12, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->loads:Z

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v2, v5, v11}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_12e
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_171

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetGET_KEYS()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_145

    goto :goto_12e

    :cond_145
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".get."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' in get"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_171
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ".get.url"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v13, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v14, "url"

    invoke-virtual {v13, v5, v14, v11}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v6, v11, v4}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->url(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    const-string v6, "at"

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_208

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v11, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ".get.at"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v15, "menu:get-at"

    invoke-static {v6, v11, v15, v13}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v13, "at"

    invoke-virtual {v6, v5, v13, v11}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v11, "/"

    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1f0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v6, v4}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    goto :goto_208

    :cond_1f0
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "at is a JSON pointer (\"/$station.key\")"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_208
    :goto_208
    const-string v6, "every"

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, p1

    invoke-static {v5, v6}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_257

    if-eqz v11, :cond_22b

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetDURATION()Ljava/util/regex/Pattern;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-eqz v11, :cond_22b

    goto :goto_257

    :cond_22b
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".get."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " must be a duration like \"30s\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_257
    :goto_257
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ".get.refreshAt"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v11, "refreshAt"

    invoke-virtual {v0, v5, v11, v6}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->pointer(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ".get.page"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v13, "page"

    invoke-virtual {v6, v5, v13, v11}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    if-eqz v5, :cond_34d

    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_290
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v13, "value"

    if-eqz v11, :cond_2dd

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    const-string v14, "param"

    const-string v15, "label"

    filled-new-array {v14, v13, v15}, [Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2b1

    goto :goto_290

    :cond_2b1
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".get.page."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' in page"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_2dd
    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, ".get.page.param"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v14, "param"

    invoke-virtual {v6, v5, v14, v11}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v11, "[A-Za-z0-9_.-]{1,32}"

    invoke-static {v11, v6}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_333

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ".get.page.value"

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v13, v6}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->pointer(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_319

    goto :goto_34d

    :cond_319
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".get.page"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "page needs value (a JSON pointer)"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_333
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".get.page.param"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "page.param is a query name"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_34d
    :goto_34d
    const-string v5, "data"

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_357

    :cond_353
    move/from16 v16, v6

    const/16 p1, 0x0

    :goto_357
    const-string v5, "error"

    const-string v6, "guide"

    const-string v11, "title"

    const-string v13, "sub"

    const-string v14, "empty"

    filled-new-array {v11, v13, v14, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    move/from16 v6, p1

    :goto_367
    const/4 v11, 0x5

    if-ge v6, v11, :cond_3a2

    aget-object v11, v5, v6

    invoke-interface {v2, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_39f

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    iget-object v14, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v2, v11, v15}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v13, v11, v4}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    :cond_39f
    add-int/lit8 v6, v6, 0x1

    goto :goto_367

    :cond_3a2
    const-string v5, "header"

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_40a

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v7, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ".header"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v14, "menu:header"

    invoke-static {v6, v7, v14, v11}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3f2

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v2, v5, v7}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optList(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v5, v4, v12}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->lines(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;Z)V

    goto :goto_40a

    :cond_3f2
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "header goes on a list screen (a text screen has lines)"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_40a
    :goto_40a
    invoke-virtual {v10, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v5, "items"

    const-string v6, ".items"

    if-eqz v1, :cond_46e

    iget-object v1, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".lines"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "lines"

    invoke-virtual {v1, v2, v8, v7}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optList(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_465

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".lines"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    move/from16 v8, p1

    invoke-virtual {v0, v7, v1, v4, v8}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->lines(Ljava/lang/String;Ljava/util/List;Ljava/util/Set;Z)V

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44d

    goto/16 :goto_6b2

    :cond_44d
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "a text screen has lines, not items"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_465
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    const-string v1, "a text screen needs lines"

    invoke-virtual {v0, v3, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_46e
    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    if-eqz v7, :cond_648

    invoke-static {v1}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_484
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v7, "order"

    const-string v9, "row"

    if-eqz v5, :cond_4d1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v10, "from"

    filled-new-array {v10, v9, v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4a5

    goto :goto_484

    :cond_4a5
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".items."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' in items"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_4d1
    iget-object v2, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".items.from"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v10, "from"

    invoke-virtual {v2, v1, v10, v5}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "$data"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    const-string v10, ".items.row"

    if-eqz v5, :cond_55e

    if-eqz v16, :cond_546

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v2, v4}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    iget-object v2, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v1, v9, v5}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_52e

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v5, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_5b4

    :cond_52e
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "a list from $data needs a row template"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_546
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "$data needs a get on this screen"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_55e
    const-string v5, "$stream."

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5da

    iget-object v5, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v11, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "media:stream:screen"

    invoke-static {v5, v11, v14, v13}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5, v2, v4}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    iget-object v2, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v1, v9, v5}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_5c2

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v5, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    :goto_5b4
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v2, v5, v12}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->item(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Z)V

    goto :goto_5fa

    :cond_5c2
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "a list from $stream needs a row template"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_5da
    const-string v4, "$state."

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_630

    iget-object v2, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v4, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "menu:from-state"

    invoke-static {v2, v4, v6, v5}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5fa
    invoke-static {v1, v7}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b2

    const-string v1, "reverse"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6b2

    const-string v1, "as-is"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_616

    goto/16 :goto_6b2

    :cond_616
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".items.order"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "order is \"as-is\" or \"reverse\""

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_630
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "items.from is $data.\u2026, $stream.\u2026 or $state.\u2026"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_648
    iget-object v1, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v2, v5, v6}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optList(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_6b3

    const/4 v8, 0x0

    :goto_660
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v8, v2, :cond_6b2

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_690

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".items["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "]"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v2, v4, v6}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->item(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;Z)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_660

    :cond_690
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".items["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "an item is an attribute set"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_6b2
    :goto_6b2
    return-void

    :cond_6b3
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    const-string v1, "a list screen needs items"

    invoke-virtual {v0, v3, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_6bc
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "unknown screen kind \'"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_6e3
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "screen name \'"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' must match [a-z][a-z0-9_-]{0,31}"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v3, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0
.end method

.method stream(Ljava/lang/String;Ljava/util/Map;Ljava/util/Set;)V
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v4, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v5, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    const-string v6, "media:stream"

    invoke-static {v4, v5, v6, v1}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x1

    iput-boolean v4, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->streams:Z

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-string v7, "unknown key \'"

    const-string v8, "."

    if-eqz v6, :cond_61

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetSTREAM_KEYS()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_37

    goto :goto_1c

    :cond_37
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' in stream"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_61
    const-string v5, "protocol"

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const-string v9, ".protocol"

    const-string v10, "http"

    if-eqz v6, :cond_83

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v6, v2, v5, v11}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_84

    :cond_83
    move-object v5, v10

    :goto_84
    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetSTREAM_PROTOCOLS()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_373

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v11, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "media:stream:"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6, v11, v12, v9}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_bb

    iput-boolean v4, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->continuous:Z

    goto :goto_bd

    :cond_bb
    iput-boolean v4, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->bursts:Z

    :goto_bd
    const-string v6, "icy"

    invoke-interface {v2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11e

    iget-object v9, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v11, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ".icy"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v14, "media:stream:icy"

    invoke-static {v9, v11, v14, v12}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    instance-of v6, v6, Ljava/lang/Boolean;

    if-eqz v6, :cond_106

    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_ee

    goto :goto_11e

    :cond_ee
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "icy is for protocol = \"http\" streams"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_106
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "icy is true or false"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_11e
    :goto_11e
    const-string v5, "url"

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const-string v9, "formats"

    invoke-interface {v2, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-eq v6, v9, :cond_36a

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15b

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".url"

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v10, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v2, v5, v9}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v6, v9, v3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->url(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    :cond_15b
    const-string v6, "mobile"

    invoke-interface {v2, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x0

    if-eqz v9, :cond_24b

    iget-object v9, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v11, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ".mobile"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v14, "media:stream:mobile"

    invoke-static {v9, v11, v14, v12}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v2, v6, v11}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_19b
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, ".mobile."

    if-eqz v11, :cond_1de

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$sfgetMOBILE_KEYS()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1b4

    goto :goto_19b

    :cond_1b4
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' in mobile"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_1de
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".mobile.url"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v11, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v6, v5, v9}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v7, v5, v3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->url(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    const-string v5, "format"

    const-string v7, "when"

    filled-new-array {v5, v7}, [Ljava/lang/String;

    move-result-object v5

    move v7, v10

    :goto_210
    const/4 v9, 0x2

    if-ge v7, v9, :cond_24b

    aget-object v9, v5, v7

    invoke-interface {v6, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_248

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iget-object v13, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v6, v9, v14}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v11, v9, v3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    :cond_248
    add-int/lit8 v7, v7, 0x1

    goto :goto_210

    :cond_24b
    const-string v5, "now"

    invoke-interface {v2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "media:stream:screen"

    if-eqz v6, :cond_26d

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v9, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ".now"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v6, v9, v7, v11}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    :cond_26d
    const-string v17, "tag"

    const-string v18, "title"

    const-string v12, "formats"

    const-string v13, "format"

    const-string v14, "prebuffer"

    const-string v15, "songs"

    const-string v16, "now"

    filled-new-array/range {v12 .. v18}, [Ljava/lang/String;

    move-result-object v6

    move v9, v10

    :goto_280
    const/4 v11, 0x7

    if-ge v9, v11, :cond_2de

    aget-object v11, v6, v9

    invoke-interface {v2, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2db

    iget-object v12, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v2, v11, v13}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13, v12, v3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    const-string v13, "songs"

    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_2c6

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2db

    :cond_2c6
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v12, v3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->url(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    :cond_2db
    add-int/lit8 v9, v9, 0x1

    goto :goto_280

    :cond_2de
    const-string v3, "show"

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_369

    iget-object v5, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".show"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v2, v3, v6}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->screens:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "kind"

    if-eqz v2, :cond_318

    const-string v5, "text"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_318

    goto :goto_319

    :cond_318
    move v4, v10

    :goto_319
    if-eqz v2, :cond_321

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_32f

    :cond_321
    if-eqz v2, :cond_34e

    const-string v5, "list"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_34e

    :cond_32f
    const-string v3, "header"

    invoke-interface {v2, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_34e

    iget-object v2, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->required:Ljava/util/Set;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v0, v7, v1}, Lorg/ichthys/abyss/ModuleSpec;->-$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_34e
    if-eqz v4, :cond_351

    goto :goto_369

    :cond_351
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "show names a text screen of this menu, or a list screen with a header"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_369
    :goto_369
    return-void

    :cond_36a
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    const-string v2, "a stream has url or formats (one of them)"

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_373
    iget-object v0, v0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "unknown stream protocol \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0
.end method

.method url(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->holes(Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    sget-object p3, Lorg/ichthys/abyss/ModuleSpec;->HOLE:Ljava/util/regex/Pattern;

    invoke-virtual {p3, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p3

    invoke-virtual {p3}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v0

    if-eqz v0, :cond_2b

    const-string p1, "settings"

    const/4 p2, 0x1

    invoke-virtual {p3, p2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2a

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->netSettings:Ljava/util/Set;

    const/4 p1, 0x2

    invoke-virtual {p3, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2a
    return-void

    :cond_2b
    invoke-static {p2}, Lorg/ichthys/abyss/ModuleSpec;->origin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_37

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->netLiteral:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    :cond_37
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->c:Lorg/ichthys/abyss/ModuleSpec$Ctx;

    const-string p2, "a URL starts with http(s)://host or a hole"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0
.end method
