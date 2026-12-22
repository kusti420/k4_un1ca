.class public final synthetic Lorg/ichthys/abyss/ModuleStore$Installed$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/ichthys/abyss/ModuleSpec$FileText;


# instance fields
.field public final synthetic f$0:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleStore$Installed$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final text(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleStore$Installed$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    invoke-static {p0, p1}, Lorg/ichthys/abyss/ModuleStore$Installed;->lambda$spec$0(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
