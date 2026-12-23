.class Lcom/android/systemui/k4/K4Network$Session$5;
.super Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;
.source "K4Network.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemui/k4/K4Network$Session;->observe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/systemui/k4/K4Network$Session;


# direct methods
.method constructor <init>(Lcom/android/systemui/k4/K4Network$Session;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 729
    iput-object p1, p0, Lcom/android/systemui/k4/K4Network$Session$5;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-direct {p0}, Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSubscriptionsChanged()V
    .registers 2

    .line 730
    iget-object v0, p0, Lcom/android/systemui/k4/K4Network$Session$5;->this$1:Lcom/android/systemui/k4/K4Network$Session;

    invoke-virtual {v0}, Lcom/android/systemui/k4/K4Network$Session;->sim()V

    return-void
.end method
