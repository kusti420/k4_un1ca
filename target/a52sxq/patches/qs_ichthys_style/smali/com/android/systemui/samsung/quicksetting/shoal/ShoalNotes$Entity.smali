.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;
.super Ljava/lang/Object;
.source "ShoalNotes.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entity"
.end annotation


# instance fields
.field final end:I

.field final kind:I

.field final start:I

.field final value:Ljava/lang/String;


# direct methods
.method constructor <init>(IIILjava/lang/String;)V
    .registers 5

    .line 396
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 397
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->kind:I

    .line 398
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->start:I

    .line 399
    iput p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->end:I

    .line 400
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalNotes$Entity;->value:Ljava/lang/String;

    .line 401
    return-void
.end method
