.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/Process;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Process;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Process;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Paths$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Process;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/K4Paths;->lambda$log$0(Ljava/lang/Process;)V

    return-void
.end method
