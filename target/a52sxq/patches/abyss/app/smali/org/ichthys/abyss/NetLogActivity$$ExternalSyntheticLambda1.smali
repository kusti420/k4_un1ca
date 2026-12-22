.class public final synthetic Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/NetLogActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/NetLogActivity;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda1;->f$0:Lorg/ichthys/abyss/NetLogActivity;

    iput-object p2, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda1;->f$0:Lorg/ichthys/abyss/NetLogActivity;

    iget-object p0, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    invoke-static {v0, p0}, Lorg/ichthys/abyss/NetLogActivity;->$r8$lambda$btIfcFBcHhWPy42nEMzSzLmbKOc(Lorg/ichthys/abyss/NetLogActivity;Ljava/lang/String;)V

    return-void
.end method
