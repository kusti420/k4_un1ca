.class final Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleSettingsActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Draft"
.end annotation


# instance fields
.field final baseline:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final id:Ljava/lang/String;

.field final installed:Ljava/lang/Object;

.field final tree:Ljava/lang/Object;

.field final values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final version:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/ichthys/abyss/ModuleStore$Installed;Ljava/util/Map;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleStore$Installed;",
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

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->baseline:Ljava/util/Map;

    iget-object p2, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->id:Ljava/lang/String;

    invoke-virtual {p1}, Lorg/ichthys/abyss/ModuleStore$Installed;->version()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->version:Ljava/lang/String;

    iget-object p2, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string v0, "tree_sha256"

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->tree:Ljava/lang/Object;

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string p2, "installed_at_ms"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->installed:Ljava/lang/Object;

    iput-object p3, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->values:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method matches(Lorg/ichthys/abyss/ModuleStore$Installed;)Z
    .registers 5

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->id:Ljava/lang/String;

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->version:Ljava/lang/String;

    invoke-virtual {p1}, Lorg/ichthys/abyss/ModuleStore$Installed;->version()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->tree:Ljava/lang/Object;

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_40

    iget-object v1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string v2, "tree_sha256"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSettingsActivity$Draft;->installed:Ljava/lang/Object;

    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_40

    iget-object p1, p1, Lorg/ichthys/abyss/ModuleStore$Installed;->install:Ljava/util/Map;

    const-string v0, "installed_at_ms"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    const/4 p0, 0x1

    return p0

    :cond_40
    const/4 p0, 0x0

    return p0
.end method
