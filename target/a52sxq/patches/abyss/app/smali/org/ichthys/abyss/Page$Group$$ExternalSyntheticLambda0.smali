.class public final synthetic Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Landroid/widget/SeekBar;

.field public final synthetic f$5:Landroid/widget/TextView;

.field public final synthetic f$6:Ljava/util/function/IntFunction;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/String;ILandroid/widget/SeekBar;Landroid/widget/TextView;Ljava/util/function/IntFunction;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$0:I

    iput p2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput p4, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$3:I

    iput-object p5, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$4:Landroid/widget/SeekBar;

    iput-object p6, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$5:Landroid/widget/TextView;

    iput-object p7, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$6:Ljava/util/function/IntFunction;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget v0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$0:I

    iget v1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget v3, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$3:I

    iget-object v4, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$4:Landroid/widget/SeekBar;

    iget-object v5, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$5:Landroid/widget/TextView;

    iget-object v6, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda0;->f$6:Ljava/util/function/IntFunction;

    invoke-static/range {v0 .. v6}, Lorg/ichthys/abyss/Page$Group;->lambda$slider$0(IILjava/lang/String;ILandroid/widget/SeekBar;Landroid/widget/TextView;Ljava/util/function/IntFunction;)V

    return-void
.end method
