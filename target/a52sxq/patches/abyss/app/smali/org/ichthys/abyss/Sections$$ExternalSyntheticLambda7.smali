.class public final synthetic Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/Page;

.field public final synthetic f$1:Lorg/ichthys/abyss/ModuleStore$Installed;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda7;->f$0:Lorg/ichthys/abyss/Page;

    iput-object p2, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda7;->f$1:Lorg/ichthys/abyss/ModuleStore$Installed;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda7;->f$0:Lorg/ichthys/abyss/Page;

    iget-object p0, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda7;->f$1:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-static {v0, p0}, Lorg/ichthys/abyss/Sections;->lambda$apps$2(Lorg/ichthys/abyss/Page;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    return-void
.end method
