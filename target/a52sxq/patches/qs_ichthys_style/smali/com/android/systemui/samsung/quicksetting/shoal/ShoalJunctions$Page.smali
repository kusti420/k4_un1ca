.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;
.super Ljava/lang/Object;
.source "ShoalJunctions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Page"
.end annotation


# instance fields
.field final circles:[I

.field final junctionAt:[I

.field final junctionTiles:[I

.field final wide:[I


# direct methods
.method constructor <init>([I[I[I[I)V
    .registers 5

    .line 210
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 211
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->wide:[I

    .line 212
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->junctionTiles:[I

    .line 213
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->junctionAt:[I

    .line 214
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Page;->circles:[I

    .line 215
    return-void
.end method
