.class public final synthetic Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/AppOpsManager;

.field public final synthetic f$1:Landroid/app/AppOpsManager$OnOpActiveChangedListener;


# direct methods
.method public synthetic constructor <init>(Landroid/app/AppOpsManager;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;->f$0:Landroid/app/AppOpsManager;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;->f$1:Landroid/app/AppOpsManager$OnOpActiveChangedListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;->f$0:Landroid/app/AppOpsManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda6;->f$1:Landroid/app/AppOpsManager$OnOpActiveChangedListener;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Watch$Session;->lambda$watchCamera$1(Landroid/app/AppOpsManager;Landroid/app/AppOpsManager$OnOpActiveChangedListener;)V

    return-void
.end method
