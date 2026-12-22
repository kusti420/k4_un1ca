.class public final synthetic Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/CapturesRows;

.field public final synthetic f$1:Lorg/ichthys/abyss/Captures$Item;

.field public final synthetic f$2:Lorg/ichthys/abyss/Captures$Loaded;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Item;Lorg/ichthys/abyss/Captures$Loaded;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;->f$0:Lorg/ichthys/abyss/CapturesRows;

    iput-object p2, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;->f$1:Lorg/ichthys/abyss/Captures$Item;

    iput-object p3, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;->f$2:Lorg/ichthys/abyss/Captures$Loaded;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;->f$0:Lorg/ichthys/abyss/CapturesRows;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;->f$1:Lorg/ichthys/abyss/Captures$Item;

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda0;->f$2:Lorg/ichthys/abyss/Captures$Loaded;

    invoke-static {v0, v1, p0, p1, p2}, Lorg/ichthys/abyss/CapturesRows;->$r8$lambda$dRliXUmAMLSjssPls2935Ld1fdA(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Item;Lorg/ichthys/abyss/Captures$Loaded;Landroid/content/DialogInterface;I)V

    return-void
.end method
