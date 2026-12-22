.class public final synthetic Lorg/ichthys/abyss/ModuleSpec$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/ichthys/abyss/ModuleSpec$FileText;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/ModulePackage;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/ModulePackage;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$$ExternalSyntheticLambda0;->f$0:Lorg/ichthys/abyss/ModulePackage;

    return-void
.end method


# virtual methods
.method public final text(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$$ExternalSyntheticLambda0;->f$0:Lorg/ichthys/abyss/ModulePackage;

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModulePackage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
