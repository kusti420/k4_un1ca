.class public final synthetic Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda6;->f$0:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda6;->f$0:Ljava/lang/Runnable;

    invoke-static {p0, p1}, Lorg/ichthys/abyss/Page$Group;->lambda$navRow$0(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
