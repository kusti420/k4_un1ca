.class Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$6;
.super Ljava/lang/Object;
.source "SlimRecentsSettingController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->iconPackDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

.field final synthetic val$packs:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$6;->val$packs:Ljava/util/List;

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$6;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$6;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    if-gtz p2, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$6;->val$packs:Ljava/util/List;

    add-int/lit8 p2, p2, -0x1

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    const/4 v1, 0x0

    aget-object p2, p2, v1

    :goto_0
    invoke-static {v0, p2}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mputString(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Ljava/lang/String;)Z

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$6;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mrefresh(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V

    return-void
.end method
