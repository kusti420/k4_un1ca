.class public final synthetic Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/CheckJobService;

.field public final synthetic f$1:Lcom/android/systemupdater/Ota$Transfer;

.field public final synthetic f$2:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/CheckJobService;Lcom/android/systemupdater/Ota$Transfer;Landroid/app/job/JobParameters;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemupdater/CheckJobService;

    iput-object p2, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iput-object p3, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;->f$2:Landroid/app/job/JobParameters;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemupdater/CheckJobService;

    iget-object v1, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;->f$1:Lcom/android/systemupdater/Ota$Transfer;

    iget-object p0, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda0;->f$2:Landroid/app/job/JobParameters;

    invoke-virtual {v0, v1, p0}, Lcom/android/systemupdater/CheckJobService;->lambda$onStartJob$0$com-android-systemupdater-CheckJobService(Lcom/android/systemupdater/Ota$Transfer;Landroid/app/job/JobParameters;)V

    return-void
.end method
