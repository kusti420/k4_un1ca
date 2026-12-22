.class Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;
.super Ljava/lang/Object;
.source "SlimRecentsSettingController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->appsDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

.field final synthetic val$apps:Ljava/util/List;

.field final synthetic val$checked:[Z

.field final synthetic val$chosen:Ljava/util/List;

.field final synthetic val$original:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;[ZLjava/util/List;Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$checked:[Z

    iput-object p3, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$apps:Ljava/util/List;

    iput-object p4, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$original:Ljava/lang/String;

    iput-object p5, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$chosen:Ljava/util/List;

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 p2, 0x0

    :goto_0
    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$checked:[Z

    array-length v1, v0

    if-ge p2, v1, :cond_1

    aget-boolean v0, v0, p2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$apps:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;

    invoke-static {v0, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mid(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$App;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    :try_start_0
    iget-object p2, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$original:Ljava/lang/String;

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {v0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mreadApps(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mfailed(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)Z

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mrefresh(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :cond_2
    iget-object p2, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$chosen:Ljava/util/List;

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->val$apps:Ljava/util/List;

    invoke-static {p2, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$midsOf(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettings;->merge(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mputString(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Ljava/lang/String;)Z

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mrefresh(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V

    return-void

    :catch_0
    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$4;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mfailed(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)Z

    return-void
.end method
