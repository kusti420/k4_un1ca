.class public final synthetic Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/app/AppOpsManager$OnOpActiveChangedListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/k4/K4Watch$Session;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/k4/K4Watch$Session;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/k4/K4Watch$Session;

    return-void
.end method


# virtual methods
.method public final onOpActiveChanged(Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Watch$Session$$ExternalSyntheticLambda5;->f$0:Lcom/android/systemui/k4/K4Watch$Session;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/android/systemui/k4/K4Watch$Session;->lambda$watchCamera$0$com-android-systemui-k4-K4Watch$Session(Ljava/lang/String;ILjava/lang/String;Z)V

    return-void
.end method
