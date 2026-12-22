.class public final synthetic Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Ljava/util/function/Supplier;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda7;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda7;->f$1:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda7;->f$0:Landroid/widget/TextView;

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda7;->f$1:Ljava/util/function/Supplier;

    invoke-static {v0, p0}, Lorg/ichthys/abyss/Page$Group;->lambda$navRow$1(Landroid/widget/TextView;Ljava/util/function/Supplier;)V

    return-void
.end method
