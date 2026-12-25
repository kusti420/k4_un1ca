.class final Lcom/android/systemui/k4/K4Steps$Calls;
.super Landroid/telephony/TelephonyCallback;
.source "K4Steps.java"

# interfaces
.implements Landroid/telephony/TelephonyCallback$PreciseCallStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/k4/K4Steps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Calls"
.end annotation


# instance fields
.field final to:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Landroid/telephony/PreciseCallState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/function/Consumer;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/telephony/PreciseCallState;",
            ">;)V"
        }
    .end annotation

    .line 173
    invoke-direct {p0}, Landroid/telephony/TelephonyCallback;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/k4/K4Steps$Calls;->to:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public onPreciseCallStateChanged(Landroid/telephony/PreciseCallState;)V
    .registers 3

    .line 174
    iget-object v0, p0, Lcom/android/systemui/k4/K4Steps$Calls;->to:Ljava/util/function/Consumer;

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method
