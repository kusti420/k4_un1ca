.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;
.super Ljava/lang/Object;
.source "ShoalNotes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final done:Z

.field final line:I

.field final text:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Z)V
    .registers 4

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->line:I

    .line 156
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->text:Ljava/lang/String;

    .line 157
    iput-boolean p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Item;->done:Z

    .line 158
    return-void
.end method
