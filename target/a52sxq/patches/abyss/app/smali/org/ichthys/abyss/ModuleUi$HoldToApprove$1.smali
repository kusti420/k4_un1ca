.class Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleUi$HoldToApprove;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ichthys/abyss/ModuleUi$HoldToApprove;


# direct methods
.method constructor <init>(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;->this$0:Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;->this$0:Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->-$$Nest$fgetmHolding(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;->this$0:Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->-$$Nest$fputmHolding(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;Z)V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;->this$0:Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setPressed(Z)V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;->this$0:Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->-$$Nest$fgetmLabel(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;->this$0:Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->performHapticFeedback(I)Z

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$1;->this$0:Lorg/ichthys/abyss/ModuleUi$HoldToApprove;

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove;->-$$Nest$fgetmDone(Lorg/ichthys/abyss/ModuleUi$HoldToApprove;)Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;

    move-result-object p0

    invoke-interface {p0}, Lorg/ichthys/abyss/ModuleUi$HoldToApprove$Done;->approved()V

    return-void
.end method
