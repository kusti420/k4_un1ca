.class Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;
.super Ljava/lang/Object;
.source "SlimRecentsSettingController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->colorDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Landroid/content/Context;)V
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

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;->val$c:Landroid/content/Context;

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    if-nez p2, :cond_0

    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    const p2, 0xffffff

    invoke-static {p1, p2}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mput(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;I)Z

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mrefresh(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$2;->val$c:Landroid/content/Context;

    invoke-static {p1, p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mcolorPicker(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;Landroid/content/Context;)V

    return-void
.end method
