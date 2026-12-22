.class public final synthetic Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/Page$Group;

.field public final synthetic f$1:Lorg/ichthys/abyss/Page$Choice;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page$Choice;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;->f$0:Lorg/ichthys/abyss/Page$Group;

    iput-object p2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;->f$1:Lorg/ichthys/abyss/Page$Choice;

    iput-object p3, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;->f$0:Lorg/ichthys/abyss/Page$Group;

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;->f$1:Lorg/ichthys/abyss/Page$Choice;

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iget-object p0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda5;->f$3:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p0, p1}, Lorg/ichthys/abyss/Page$Group;->$r8$lambda$mibi9zJH3ZtKBrnK81a1QT3z8FA(Lorg/ichthys/abyss/Page$Group;Lorg/ichthys/abyss/Page$Choice;Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
