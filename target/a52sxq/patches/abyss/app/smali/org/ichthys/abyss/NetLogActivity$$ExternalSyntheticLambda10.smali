.class public final synthetic Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/NetLogActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/NetLogActivity;Ljava/lang/Exception;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda10;->f$0:Lorg/ichthys/abyss/NetLogActivity;

    iput-object p2, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda10;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda10;->f$0:Lorg/ichthys/abyss/NetLogActivity;

    iget-object p0, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda10;->f$1:Ljava/lang/Exception;

    invoke-static {v0, p0}, Lorg/ichthys/abyss/NetLogActivity;->$r8$lambda$A3gGv0nTDCFEGwube2tkbis-NxQ(Lorg/ichthys/abyss/NetLogActivity;Ljava/lang/Exception;)V

    return-void
.end method
