.class public final synthetic Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemupdater/CheckJobService;

.field public final synthetic f$1:Landroid/app/job/JobParameters;

.field public final synthetic f$2:Lcom/android/systemupdater/Ota$Transfer;

.field public final synthetic f$3:Lcom/android/systemupdater/Ota$Meta;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemupdater/CheckJobService;Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemupdater/CheckJobService;

    iput-object p2, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;->f$1:Landroid/app/job/JobParameters;

    iput-object p3, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;->f$2:Lcom/android/systemupdater/Ota$Transfer;

    iput-object p4, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;->f$3:Lcom/android/systemupdater/Ota$Meta;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;->f$0:Lcom/android/systemupdater/CheckJobService;

    iget-object v1, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;->f$1:Landroid/app/job/JobParameters;

    iget-object v2, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;->f$2:Lcom/android/systemupdater/Ota$Transfer;

    iget-object p0, p0, Lcom/android/systemupdater/CheckJobService$$ExternalSyntheticLambda1;->f$3:Lcom/android/systemupdater/Ota$Meta;

    invoke-virtual {v0, v1, v2, p0}, Lcom/android/systemupdater/CheckJobService;->lambda$onStartJob$1$com-android-systemupdater-CheckJobService(Landroid/app/job/JobParameters;Lcom/android/systemupdater/Ota$Transfer;Lcom/android/systemupdater/Ota$Meta;)V

    return-void
.end method
