.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;
.super Ljava/lang/Object;
.source "ShoalJunctions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Layout"
.end annotation


# instance fields
.field final circles:[I

.field final junctions:[I

.field final wide:[I


# direct methods
.method constructor <init>([I[I[I)V
    .registers 4

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->wide:[I

    .line 114
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->junctions:[I

    .line 115
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->circles:[I

    .line 116
    return-void
.end method


# virtual methods
.method occupied()[I
    .registers 7

    .line 120
    nop

    .line 121
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->junctions:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_7
    if-ge v3, v1, :cond_12

    aget v5, v0, v3

    if-ltz v5, :cond_f

    add-int/lit8 v4, v4, 0x1

    :cond_f
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 122
    :cond_12
    new-array v0, v4, [I

    .line 123
    nop

    .line 124
    move v1, v2

    :goto_16
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->junctions:[I

    array-length v3, v3

    if-ge v2, v3, :cond_29

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalJunctions$Layout;->junctions:[I

    aget v3, v3, v2

    if-ltz v3, :cond_26

    add-int/lit8 v3, v1, 0x1

    aput v2, v0, v1

    move v1, v3

    :cond_26
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    .line 125
    :cond_29
    return-object v0
.end method
