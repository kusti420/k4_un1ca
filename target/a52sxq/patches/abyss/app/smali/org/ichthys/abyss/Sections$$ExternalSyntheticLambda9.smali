.class public final synthetic Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda9;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda9;->f$0:Ljava/util/Set;

    check-cast p1, Lorg/ichthys/abyss/Captures$Item;

    invoke-static {p0, p1}, Lorg/ichthys/abyss/Sections;->lambda$advanced$3(Ljava/util/Set;Lorg/ichthys/abyss/Captures$Item;)Z

    move-result p0

    return p0
.end method
