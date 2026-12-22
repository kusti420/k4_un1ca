.class public final synthetic Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Predicate;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda2;->f$0:Ljava/util/function/Predicate;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda2;->f$0:Ljava/util/function/Predicate;

    invoke-static {p0}, Lorg/ichthys/abyss/CapturesRows;->lambda$new$0(Ljava/util/function/Predicate;)Ljava/util/function/Predicate;

    move-result-object p0

    return-object p0
.end method
