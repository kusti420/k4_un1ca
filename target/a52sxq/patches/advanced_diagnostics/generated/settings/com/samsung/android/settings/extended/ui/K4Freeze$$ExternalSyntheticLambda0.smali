.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Process;

.field public final synthetic f$1:Ljava/lang/StringBuilder;

.field public final synthetic f$2:[Z


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Process;Ljava/lang/StringBuilder;[Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Process;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;->f$1:Ljava/lang/StringBuilder;

    iput-object p3, p0, Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;->f$2:[Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Process;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;->f$1:Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4Freeze$$ExternalSyntheticLambda0;->f$2:[Z

    invoke-static {v0, v1, v2}, Lcom/samsung/android/settings/extended/ui/K4Freeze;->lambda$dump$0(Ljava/lang/Process;Ljava/lang/StringBuilder;[Z)V

    return-void
.end method
