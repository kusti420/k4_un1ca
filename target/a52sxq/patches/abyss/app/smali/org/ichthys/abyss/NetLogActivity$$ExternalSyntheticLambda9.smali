.class public final synthetic Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/NetLogActivity;

.field public final synthetic f$1:Lorg/ichthys/abyss/NetLog$Unmaskable;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/NetLogActivity;Lorg/ichthys/abyss/NetLog$Unmaskable;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda9;->f$0:Lorg/ichthys/abyss/NetLogActivity;

    iput-object p2, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda9;->f$1:Lorg/ichthys/abyss/NetLog$Unmaskable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda9;->f$0:Lorg/ichthys/abyss/NetLogActivity;

    iget-object p0, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda9;->f$1:Lorg/ichthys/abyss/NetLog$Unmaskable;

    invoke-static {v0, p0}, Lorg/ichthys/abyss/NetLogActivity;->$r8$lambda$B5H7vP-7Su-mwO3nD7cykP9fFrA(Lorg/ichthys/abyss/NetLogActivity;Lorg/ichthys/abyss/NetLog$Unmaskable;)V

    return-void
.end method
