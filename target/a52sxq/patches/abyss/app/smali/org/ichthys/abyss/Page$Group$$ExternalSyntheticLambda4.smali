.class public final synthetic Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/Page$Group;

.field public final synthetic f$1:Lorg/ichthys/abyss/Page$Choice;

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page$Choice;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;->f$0:Lorg/ichthys/abyss/Page$Group;

    iput-object p2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;->f$1:Lorg/ichthys/abyss/Page$Choice;

    iput-object p3, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;->f$0:Lorg/ichthys/abyss/Page$Group;

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;->f$1:Lorg/ichthys/abyss/Page$Choice;

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;->f$2:Landroid/widget/LinearLayout;

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda4;->f$3:Landroid/widget/TextView;

    invoke-static {v0, v1, v2, p0}, Lorg/ichthys/abyss/Page$Group;->$r8$lambda$IiqzzHexXuZFkKPUPEU53Ikp0mM(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page$Choice;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    return-void
.end method
