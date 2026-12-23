.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroid/content/ContentResolver;

.field public final synthetic f$1:Landroid/database/ContentObserver;

.field public final synthetic f$2:Ljava/lang/Runnable;

.field public final synthetic f$3:Lcom/android/systemui/statusbar/phone/SystemUIDialog;


# direct methods
.method public synthetic constructor <init>(Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/Runnable;Lcom/android/systemui/statusbar/phone/SystemUIDialog;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;->f$0:Landroid/content/ContentResolver;

    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;->f$1:Landroid/database/ContentObserver;

    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;->f$2:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;->f$3:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;->f$0:Landroid/content/ContentResolver;

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;->f$1:Landroid/database/ContentObserver;

    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;->f$2:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda27;->f$3:Lcom/android/systemui/statusbar/phone/SystemUIDialog;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs;->lambda$follow$1(Landroid/content/ContentResolver;Landroid/database/ContentObserver;Ljava/lang/Runnable;Lcom/android/systemui/statusbar/phone/SystemUIDialog;Landroid/content/DialogInterface;)V

    return-void
.end method
