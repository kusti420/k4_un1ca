.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$$ExternalSyntheticLambda4;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->lambda$showResetDialog$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView(Landroid/content/DialogInterface;)V

    return-void
.end method
