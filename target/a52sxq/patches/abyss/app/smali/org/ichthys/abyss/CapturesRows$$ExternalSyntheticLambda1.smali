.class public final synthetic Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/CapturesRows;

.field public final synthetic f$1:Lorg/ichthys/abyss/Captures$Loaded;

.field public final synthetic f$2:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;->f$0:Lorg/ichthys/abyss/CapturesRows;

    iput-object p2, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;->f$1:Lorg/ichthys/abyss/Captures$Loaded;

    iput-object p3, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;->f$0:Lorg/ichthys/abyss/CapturesRows;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;->f$1:Lorg/ichthys/abyss/Captures$Loaded;

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda1;->f$2:Ljava/util/List;

    invoke-static {v0, v1, p0, p1, p2}, Lorg/ichthys/abyss/CapturesRows;->$r8$lambda$pd9DUO2ix2aJIDYBwNrHl3zL58E(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Loaded;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method
