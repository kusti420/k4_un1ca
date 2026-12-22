.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3;
.super Ljava/lang/Object;
.source "ShoalHeader.java"

# interfaces
.implements Lcom/android/systemui/settings/UserTracker$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 151
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onUserChanged$0(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V
    .registers 1

    .line 153
    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$mresetFormats(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    return-void
.end method


# virtual methods
.method public onUserChanged(ILandroid/content/Context;)V
    .registers 3

    .line 153
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_14

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    new-instance p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$3$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    const-string p1, "clock user"

    invoke-static {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$smguarded(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 154
    :cond_14
    return-void
.end method
