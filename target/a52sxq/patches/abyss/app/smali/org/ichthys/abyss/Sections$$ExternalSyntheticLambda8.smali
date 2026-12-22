.class public final synthetic Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/Page;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/Page;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda8;->f$0:Lorg/ichthys/abyss/Page;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda8;->f$0:Lorg/ichthys/abyss/Page;

    invoke-static {p0}, Lorg/ichthys/abyss/Sections;->lambda$apps$3(Lorg/ichthys/abyss/Page;)V

    return-void
.end method
