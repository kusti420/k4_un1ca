.class public final synthetic Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/Page$Group;

.field public final synthetic f$1:Lorg/ichthys/abyss/Page;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda25;->f$0:Lorg/ichthys/abyss/Page$Group;

    iput-object p2, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda25;->f$1:Lorg/ichthys/abyss/Page;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda25;->f$0:Lorg/ichthys/abyss/Page$Group;

    iget-object p0, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda25;->f$1:Lorg/ichthys/abyss/Page;

    invoke-static {v0, p0}, Lorg/ichthys/abyss/Sections;->lambda$apps$0(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page;)V

    return-void
.end method
