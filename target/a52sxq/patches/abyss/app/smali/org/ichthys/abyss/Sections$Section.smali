.class final Lorg/ichthys/abyss/Sections$Section;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/Sections;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Section"
.end annotation


# instance fields
.field final build:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lorg/ichthys/abyss/Page;",
            ">;"
        }
    .end annotation
.end field

.field final id:Ljava/lang/String;

.field final summary:Ljava/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Function<",
            "Landroid/content/Context;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field final title:I


# direct methods
.method constructor <init>(Ljava/lang/String;ILjava/util/function/Function;Ljava/util/function/Consumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/function/Function<",
            "Landroid/content/Context;",
            "Ljava/lang/CharSequence;",
            ">;",
            "Ljava/util/function/Consumer<",
            "Lorg/ichthys/abyss/Page;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Sections$Section;->id:Ljava/lang/String;

    iput p2, p0, Lorg/ichthys/abyss/Sections$Section;->title:I

    iput-object p3, p0, Lorg/ichthys/abyss/Sections$Section;->summary:Ljava/util/function/Function;

    iput-object p4, p0, Lorg/ichthys/abyss/Sections$Section;->build:Ljava/util/function/Consumer;

    return-void
.end method
