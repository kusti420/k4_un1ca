.class Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;
.super Landroid/content/BroadcastReceiver;
.source "ShoalHeader.java"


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

    .line 129
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 133
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 134
    const-string p2, "android.media.INTERNAL_RINGER_MODE_CHANGED_ACTION"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_16

    .line 135
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$fgetringer(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$RingerPill;->refresh()V

    .line 136
    return-void

    .line 138
    :cond_16
    const-string p2, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_26

    const-string p2, "android.intent.action.TIME_SET"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2b

    .line 139
    :cond_26
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-static {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->-$$Nest$mresetFormats(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;)V

    .line 141
    :cond_2b
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader$2;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->invalidate()V
    :try_end_30
    .catchall {:try_start_0 .. :try_end_30} :catchall_31

    .line 144
    goto :goto_39

    .line 142
    :catchall_31
    move-exception p1

    .line 143
    const-string p2, "ShoalQs"

    const-string v0, "header receiver"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 145
    :goto_39
    return-void
.end method
