.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/os/CancellationSignal;

.field public final synthetic f$2:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/os/CancellationSignal;[Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;->f$1:Landroid/os/CancellationSignal;

    iput-object p3, p0, Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;->f$2:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;->f$1:Landroid/os/CancellationSignal;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4Media$$ExternalSyntheticLambda0;->f$2:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4Media;->lambda$rows$0(Landroid/content/Context;Landroid/os/CancellationSignal;[Ljava/lang/String;)V

    return-void
.end method
