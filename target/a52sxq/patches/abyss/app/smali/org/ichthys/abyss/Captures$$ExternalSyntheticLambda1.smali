.class public final synthetic Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Supplier;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Supplier;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda1;->f$0:Ljava/util/function/Supplier;

    iput-object p2, p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda1;->f$0:Ljava/util/function/Supplier;

    iget-object p0, p0, Lorg/ichthys/abyss/Captures$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    invoke-static {v0, p0}, Lorg/ichthys/abyss/Captures;->lambda$load$0(Ljava/util/function/Supplier;Ljava/util/List;)Ljava/util/function/Predicate;

    move-result-object p0

    return-object p0
.end method
