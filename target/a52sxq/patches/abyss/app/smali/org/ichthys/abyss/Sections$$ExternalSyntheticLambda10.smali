.class public final synthetic Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/Sections$Section;

.field public final synthetic f$1:Lorg/ichthys/abyss/Page;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/Sections$Section;Lorg/ichthys/abyss/Page;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda10;->f$0:Lorg/ichthys/abyss/Sections$Section;

    iput-object p2, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda10;->f$1:Lorg/ichthys/abyss/Page;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda10;->f$0:Lorg/ichthys/abyss/Sections$Section;

    iget-object p0, p0, Lorg/ichthys/abyss/Sections$$ExternalSyntheticLambda10;->f$1:Lorg/ichthys/abyss/Page;

    invoke-static {v0, p0}, Lorg/ichthys/abyss/Sections;->lambda$system$0(Lorg/ichthys/abyss/Sections$Section;Lorg/ichthys/abyss/Page;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method
