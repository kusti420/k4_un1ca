.class public final synthetic Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:[Ljava/lang/Process;

.field public final synthetic f$3:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Ljava/io/File;[Ljava/lang/Process;[Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;->f$2:[Ljava/lang/Process;

    iput-object p4, p0, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;->f$3:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;->f$2:[Ljava/lang/Process;

    iget-object v3, p0, Lcom/samsung/android/settings/extended/ui/K4Art$$ExternalSyntheticLambda0;->f$3:[Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/extended/ui/K4Art;->lambda$summary$0(Landroid/content/Context;Ljava/io/File;[Ljava/lang/Process;[Ljava/lang/String;)V

    return-void
.end method
