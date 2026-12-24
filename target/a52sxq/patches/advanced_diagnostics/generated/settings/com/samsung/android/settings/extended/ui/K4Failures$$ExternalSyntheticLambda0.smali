.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/StringBuffer;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Ljava/lang/StringBuffer;Landroid/content/Context;J)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuffer;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iput-wide p3, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iget-wide v2, p0, Lcom/samsung/android/settings/extended/ui/K4Failures$$ExternalSyntheticLambda0;->f$2:J

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/extended/ui/K4Failures;->lambda$summary$0(Ljava/lang/StringBuffer;Landroid/content/Context;J)V

    return-void
.end method
