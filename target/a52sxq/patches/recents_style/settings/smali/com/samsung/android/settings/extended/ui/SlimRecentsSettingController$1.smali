.class Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$1;
.super Ljava/lang/Object;
.source "SlimRecentsSettingController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->choiceDialog(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

.field final synthetic val$values:[I


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;[I)V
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

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$1;->val$values:[I

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$1;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    if-ltz p2, :cond_0

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$1;->val$values:[I

    array-length v1, v0

    if-ge p2, v1, :cond_0

    iget-object v1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$1;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    aget p2, v0, p2

    invoke-static {v1, p2}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mput(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;I)Z

    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$1;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mrefresh(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V

    return-void
.end method
