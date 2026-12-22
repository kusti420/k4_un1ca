.class public final synthetic Lorg/ichthys/abyss/ComingNext$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/Page;

.field public final synthetic f$1:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/Page;Landroid/net/Uri;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ComingNext$$ExternalSyntheticLambda0;->f$0:Lorg/ichthys/abyss/Page;

    iput-object p2, p0, Lorg/ichthys/abyss/ComingNext$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/ComingNext$$ExternalSyntheticLambda0;->f$0:Lorg/ichthys/abyss/Page;

    iget-object p0, p0, Lorg/ichthys/abyss/ComingNext$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    invoke-static {v0, p0, p1}, Lorg/ichthys/abyss/ComingNext;->lambda$add$0(Lorg/ichthys/abyss/Page;Landroid/net/Uri;Landroid/view/View;)V

    return-void
.end method
