.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;
.super Ljava/lang/Object;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Drag"
.end annotation


# instance fields
.field final grabX:F

.field final grabY:F

.field final page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

.field final shadow:Landroid/graphics/Bitmap;

.field final spec:Ljava/lang/String;

.field final type:I

.field x:F

.field y:F


# direct methods
.method constructor <init>(Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Landroid/graphics/Bitmap;FFFF)V
    .registers 9

    .line 163
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 164
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->spec:Ljava/lang/String;

    .line 165
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->type:I

    .line 166
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->page:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;

    .line 167
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->shadow:Landroid/graphics/Bitmap;

    .line 168
    iput p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->grabX:F

    .line 169
    iput p6, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->grabY:F

    .line 170
    iput p7, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->x:F

    .line 171
    iput p8, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Drag;->y:F

    .line 172
    return-void
.end method
