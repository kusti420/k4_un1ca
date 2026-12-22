.class public final synthetic Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/ichthys/abyss/NetLogActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lorg/ichthys/abyss/NetLogActivity;Landroid/net/Uri;Ljava/io/File;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;->f$0:Lorg/ichthys/abyss/NetLogActivity;

    iput-object p2, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;->f$2:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;->f$0:Lorg/ichthys/abyss/NetLogActivity;

    iget-object v1, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;->f$1:Landroid/net/Uri;

    iget-object p0, p0, Lorg/ichthys/abyss/NetLogActivity$$ExternalSyntheticLambda8;->f$2:Ljava/io/File;

    invoke-static {v0, v1, p0}, Lorg/ichthys/abyss/NetLogActivity;->$r8$lambda$6-74gKp_tAiUTEJF-PLrTO3y_GA(Lorg/ichthys/abyss/NetLogActivity;Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method
