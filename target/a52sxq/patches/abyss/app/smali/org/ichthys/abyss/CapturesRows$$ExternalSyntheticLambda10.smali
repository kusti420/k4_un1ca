.class public final synthetic Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda10;->f$0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda10;->f$0:Ljava/lang/String;

    check-cast p1, Lorg/ichthys/abyss/Captures$Item;

    invoke-static {p0, p1}, Lorg/ichthys/abyss/CapturesRows;->lambda$of$0(Ljava/lang/String;Lorg/ichthys/abyss/Captures$Item;)Z

    move-result p0

    return p0
.end method
