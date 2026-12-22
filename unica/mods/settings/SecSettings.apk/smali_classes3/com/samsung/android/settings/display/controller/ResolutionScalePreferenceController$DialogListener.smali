.class final Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController$DialogListener;
.super Ljava/lang/Object;
.source "ResolutionScalePreferenceController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "DialogListener"
.end annotation


# Type 0: resolution chooser item, 1: "Keep", 2: "Revert"


# instance fields
.field public final f$0:Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;

.field public final mType:I


# direct methods
.method constructor <init>(Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController$DialogListener;->f$0:Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;

    iput p2, p0, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController$DialogListener;->mType:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController$DialogListener;->f$0:Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;

    iget v1, p0, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController$DialogListener;->mType:I

    if-nez v1, :cond_0

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    invoke-virtual {v0, p2}, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;->onModeSelected(I)V

    return-void

    :cond_0
    const/4 p0, 0x1

    if-ne v1, p0, :cond_1

    invoke-virtual {v0}, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;->onKeep()V

    return-void

    :cond_1
    invoke-virtual {v0}, Lcom/samsung/android/settings/display/controller/ResolutionScalePreferenceController;->onRevert()V

    return-void
.end method
