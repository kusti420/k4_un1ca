.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;
.super Ljava/lang/Object;
.source "ShoalNotes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Edit"
.end annotation


# instance fields
.field final cursor:I

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 334
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;->text:Ljava/lang/String;

    .line 335
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Edit;->cursor:I

    .line 336
    return-void
.end method
