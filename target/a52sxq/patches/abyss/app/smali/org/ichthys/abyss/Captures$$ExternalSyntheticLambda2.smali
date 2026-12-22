.class public final synthetic Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda2;->f$0:Ljava/util/function/Predicate;

    iput-object p2, p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda2;->f$0:Ljava/util/function/Predicate;

    iget-object p0, p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda2;->f$1:Ljava/util/List;

    check-cast p1, Lorg/ichthys/abyss/Captures$Item;

    invoke-static {v0, p0, p1}, Lorg/ichthys/abyss/Captures;->lambda$load$1(Ljava/util/function/Predicate;Ljava/util/List;Lorg/ichthys/abyss/Captures$Item;)Z

    move-result p0

    return p0
.end method
