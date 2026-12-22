.class public final synthetic Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/ModuleInstallActivity;

.field public final synthetic f$1:Lorg/ichthys/abyss/ModulePackage;

.field public final synthetic f$2:Lorg/ichthys/abyss/ModuleSpec;

.field public final synthetic f$3:Lorg/ichthys/abyss/ModuleStore$Installed;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/ModuleInstallActivity;Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;->f$0:Lorg/ichthys/abyss/ModuleInstallActivity;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;->f$1:Lorg/ichthys/abyss/ModulePackage;

    iput-object p3, p0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;->f$2:Lorg/ichthys/abyss/ModuleSpec;

    iput-object p4, p0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;->f$3:Lorg/ichthys/abyss/ModuleStore$Installed;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;->f$0:Lorg/ichthys/abyss/ModuleInstallActivity;

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;->f$1:Lorg/ichthys/abyss/ModulePackage;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;->f$2:Lorg/ichthys/abyss/ModuleSpec;

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleInstallActivity$$ExternalSyntheticLambda3;->f$3:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-static {v0, v1, v2, p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->$r8$lambda$cnrb-EpN3Bw3d_nijtBHiIGYqwU(Lorg/ichthys/abyss/ModuleInstallActivity;Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;)V

    return-void
.end method
