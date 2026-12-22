.class public final synthetic Lorg/ichthys/abyss/ModuleStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Lorg/ichthys/abyss/ModuleStore$Installed;

    check-cast p2, Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModuleStore;->lambda$list$0(Lorg/ichthys/abyss/ModuleStore$Installed;Lorg/ichthys/abyss/ModuleStore$Installed;)I

    move-result p0

    return p0
.end method
