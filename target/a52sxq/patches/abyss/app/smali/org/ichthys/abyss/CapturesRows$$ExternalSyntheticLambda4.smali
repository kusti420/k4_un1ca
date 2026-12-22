.class public final synthetic Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/CapturesRows;

.field public final synthetic f$1:Lorg/ichthys/abyss/Captures$Loaded;

.field public final synthetic f$2:Lorg/ichthys/abyss/Captures$Item;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;->f$0:Lorg/ichthys/abyss/CapturesRows;

    iput-object p2, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;->f$1:Lorg/ichthys/abyss/Captures$Loaded;

    iput-object p3, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;->f$2:Lorg/ichthys/abyss/Captures$Item;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;->f$0:Lorg/ichthys/abyss/CapturesRows;

    iget-object v1, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;->f$1:Lorg/ichthys/abyss/Captures$Loaded;

    iget-object p0, p0, Lorg/ichthys/abyss/CapturesRows$$ExternalSyntheticLambda4;->f$2:Lorg/ichthys/abyss/Captures$Item;

    invoke-static {v0, v1, p0, p1}, Lorg/ichthys/abyss/CapturesRows;->$r8$lambda$UDUEPgIF5kjZyCOqXJY6E9bJ3kI(Lorg/ichthys/abyss/CapturesRows;Lorg/ichthys/abyss/Captures$Loaded;Lorg/ichthys/abyss/Captures$Item;Landroid/view/View;)Z

    move-result p0

    return p0
.end method
