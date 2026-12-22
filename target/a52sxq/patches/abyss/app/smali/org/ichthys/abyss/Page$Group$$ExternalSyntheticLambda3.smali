.class public final synthetic Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Landroid/widget/Switch;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>([ZLandroid/widget/Switch;Ljava/lang/String;Z)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;->f$0:[Z

    iput-object p2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;->f$1:Landroid/widget/Switch;

    iput-object p3, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iput-boolean p4, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;->f$0:[Z

    iget-object v1, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;->f$1:Landroid/widget/Switch;

    iget-object v2, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iget-boolean p0, p0, Lorg/ichthys/abyss/Page$Group$$ExternalSyntheticLambda3;->f$3:Z

    invoke-static {v0, v1, v2, p0}, Lorg/ichthys/abyss/Page$Group;->lambda$toggle$2([ZLandroid/widget/Switch;Ljava/lang/String;Z)V

    return-void
.end method
