.class public final synthetic Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/telephony/SubscriptionManager;

.field public final synthetic f$1:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;


# direct methods
.method public synthetic constructor <init>(Landroid/telephony/SubscriptionManager;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;->f$0:Landroid/telephony/SubscriptionManager;

    iput-object p2, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;->f$1:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;->f$0:Landroid/telephony/SubscriptionManager;

    iget-object v1, p0, Lcom/android/systemui/k4/K4Network$Session$$ExternalSyntheticLambda4;->f$1:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    invoke-static {v0, v1}, Lcom/android/systemui/k4/K4Network$Session;->lambda$observe$0(Landroid/telephony/SubscriptionManager;Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    return-void
.end method
