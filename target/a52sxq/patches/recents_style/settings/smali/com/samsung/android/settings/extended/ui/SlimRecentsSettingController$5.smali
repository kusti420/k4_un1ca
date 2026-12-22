.class Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$5;
.super Ljava/lang/Object;
.source "SlimRecentsSettingController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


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

.field final synthetic val$checked:[Z


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;[Z)V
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

    iput-object p2, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$5;->val$checked:[Z

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$5;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$5;->val$checked:[Z

    aput-boolean p3, p0, p2

    return-void
.end method
