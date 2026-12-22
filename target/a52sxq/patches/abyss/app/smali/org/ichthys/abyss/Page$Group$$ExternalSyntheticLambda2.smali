.class public final synthetic Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/Switch;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/Switch;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda2;->f$0:Landroid/widget/Switch;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda2;->f$0:Landroid/widget/Switch;

    invoke-static {p0, p1}, Lorg/ichthys/abyss/Page$Group;->lambda$toggle$1(Landroid/widget/Switch;Landroid/view/View;)V

    return-void
.end method
