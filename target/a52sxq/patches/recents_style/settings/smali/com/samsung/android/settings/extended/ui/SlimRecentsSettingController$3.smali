.class Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$3;
.super Ljava/lang/Object;
.source "SlimRecentsSettingController.java"

# interfaces
.implements Landroidx/picker3/app/SeslColorPickerDialog$OnColorSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->colorPicker(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$3;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorSet(I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$3;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    const/high16 v1, -0x1000000

    or-int/2addr p1, v1

    invoke-static {v0, p1}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mput(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;I)Z

    iget-object p0, p0, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController$3;->this$0:Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;->-$$Nest$mrefresh(Lcom/samsung/android/settings/extended/ui/SlimRecentsSettingController;)V

    return-void
.end method
