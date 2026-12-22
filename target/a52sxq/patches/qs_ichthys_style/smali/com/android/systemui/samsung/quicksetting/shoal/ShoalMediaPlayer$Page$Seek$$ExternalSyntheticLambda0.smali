.class public final synthetic Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;F)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda0;->f$1:F

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda0;->f$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek$$ExternalSyntheticLambda0;->f$1:F

    invoke-virtual {v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaPlayer$Page$Seek;->lambda$onTouchEvent$0$com-android-systemui-samsung-quicksetting-shoal-ShoalMediaPlayer$Page$Seek(F)V

    return-void
.end method
