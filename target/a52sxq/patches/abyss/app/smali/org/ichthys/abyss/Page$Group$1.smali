.class Lorg/ichthys/abyss/Page$Group$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ichthys/abyss/Page$Group;->slider(ILjava/lang/String;IIILjava/util/function/IntFunction;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/ichthys/abyss/Page$Group;

.field final synthetic val$label:Ljava/util/function/IntFunction;

.field final synthetic val$prop:Ljava/lang/String;

.field final synthetic val$tracking:[Z

.field final synthetic val$value:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lorg/ichthys/abyss/Page$Group;Landroid/widget/TextView;Ljava/util/function/IntFunction;[ZLjava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lorg/ichthys/abyss/Page$Group$1;->val$value:Landroid/widget/TextView;

    iput-object p3, p0, Lorg/ichthys/abyss/Page$Group$1;->val$label:Ljava/util/function/IntFunction;

    iput-object p4, p0, Lorg/ichthys/abyss/Page$Group$1;->val$tracking:[Z

    iput-object p5, p0, Lorg/ichthys/abyss/Page$Group$1;->val$prop:Ljava/lang/String;

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Group$1;->this$1:Lorg/ichthys/abyss/Page$Group;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 5

    iget-object p1, p0, Lorg/ichthys/abyss/Page$Group$1;->val$value:Landroid/widget/TextView;

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group$1;->val$label:Ljava/util/function/IntFunction;

    invoke-interface {v0, p2}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_23

    iget-object p1, p0, Lorg/ichthys/abyss/Page$Group$1;->val$tracking:[Z

    const/4 p3, 0x0

    aget-boolean p1, p1, p3

    if-nez p1, :cond_23

    iget-object p1, p0, Lorg/ichthys/abyss/Page$Group$1;->this$1:Lorg/ichthys/abyss/Page$Group;

    iget-object p1, p1, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group$1;->val$prop:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lorg/ichthys/abyss/Page;->setProp(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_23
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group$1;->val$tracking:[Z

    const/4 p1, 0x0

    const/4 v0, 0x1

    aput-boolean v0, p0, p1

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 4

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group$1;->val$tracking:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group$1;->this$1:Lorg/ichthys/abyss/Page$Group;

    iget-object v0, v0, Lorg/ichthys/abyss/Page$Group;->this$0:Lorg/ichthys/abyss/Page;

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group$1;->val$prop:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/ichthys/abyss/Page;->setProp(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method
