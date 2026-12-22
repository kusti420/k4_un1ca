.class public final synthetic Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/ModulesActivity;

.field public final synthetic f$1:Lorg/ichthys/abyss/ModuleStore$Installed;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/ModulesActivity;Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda0;->f$0:Lorg/ichthys/abyss/ModulesActivity;

    iput-object p2, p0, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda0;->f$1:Lorg/ichthys/abyss/ModuleStore$Installed;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda0;->f$0:Lorg/ichthys/abyss/ModulesActivity;

    iget-object p0, p0, Lorg/ichthys/abyss/ModulesActivity$$ExternalSyntheticLambda0;->f$1:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-static {v0, p0, p1}, Lorg/ichthys/abyss/ModulesActivity;->$r8$lambda$6zQrhTsMRoIFWmqUHpa3EiSaw3s(Lorg/ichthys/abyss/ModulesActivity;Lorg/ichthys/abyss/ModuleStore$Installed;Landroid/view/View;)V

    return-void
.end method
