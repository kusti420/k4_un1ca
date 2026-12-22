.class final Lorg/ichthys/abyss/ModuleStore$Installed;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Installed"
.end annotation


# instance fields
.field final dir:Ljava/io/File;

.field final id:Ljava/lang/String;

.field final install:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final manifest:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->dir:Ljava/io/File;

    iput-object p3, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->manifest:Ljava/util/Map;

    iput-object p4, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    return-void
.end method

.method static synthetic lambda$spec$0(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method approvedNet()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string v0, "approved"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    if-nez p0, :cond_10

    const/4 p0, 0x0

    goto :goto_1a

    :cond_10
    const-string v0, "net"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    :goto_1a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_37

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_25
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_37
    return-object v0
.end method

.method fingerprint()Ljava/lang/String;
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string v0, "signer"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    const-string v0, "fingerprint"

    invoke-static {p0, v0}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method name()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->manifest:Ljava/util/Map;

    const-string v1, "name"

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    return-object p0

    :cond_d
    return-object v0
.end method

.method spec()Lorg/ichthys/abyss/ModuleSpec;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->dir:Ljava/io/File;

    const-string v2, "tree"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, ""

    invoke-static {v0, v2, v1}, Lorg/ichthys/abyss/ModuleStore;->-$$Nest$smlistFiles(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "abyss-app.nix"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    new-instance v1, Lorg/ichthys/abyss/ModuleStore$Installed$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lorg/ichthys/abyss/ModuleStore$Installed$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;)V

    const/4 v0, 0x0

    invoke-static {v2, v3, v1, v0}, Lorg/ichthys/abyss/ModuleSpec;->parse(Ljava/lang/String;Ljava/util/Set;Lorg/ichthys/abyss/ModuleSpec$FileText;Ljava/util/Set;)Lorg/ichthys/abyss/ModuleSpec;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    new-instance v2, Ljava/io/File;

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->dir:Ljava/io/File;

    const-string v3, "install.json"

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lorg/ichthys/abyss/ModuleStore;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/ichthys/abyss/ModJson;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_47

    return-object v0

    :cond_47
    new-instance p0, Lorg/ichthys/abyss/ModuleSpec$Invalid;

    const-string v0, "module changed while reading"

    invoke-direct {p0, v0}, Lorg/ichthys/abyss/ModuleSpec$Invalid;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method version()Ljava/lang/String;
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleStore$Installed;->manifest:Ljava/util/Map;

    const-string v0, "version"

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
