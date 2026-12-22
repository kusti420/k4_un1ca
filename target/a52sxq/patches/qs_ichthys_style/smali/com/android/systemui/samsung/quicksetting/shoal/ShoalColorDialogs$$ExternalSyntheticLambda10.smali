.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$$ExternalSyntheticLambda10;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;

    invoke-virtual {v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColorDialogs$VolumeShortcut;->change(Landroid/widget/CompoundButton;Z)V

    return-void
.end method
