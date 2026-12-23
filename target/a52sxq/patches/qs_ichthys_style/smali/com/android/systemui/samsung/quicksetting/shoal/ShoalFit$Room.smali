.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;
.super Ljava/lang/Object;
.source "ShoalFit.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Room"
.end annotation


# instance fields
.field circle:I

.field dockGap:I

.field dockShown:Z

.field dockText:I

.field height:I

.field pages:[[I

.field sideFixed:I

.field sliderBelow:Z

.field sliderEdge:I

.field sliderLabel:I

.field sliderShown:Z

.field textFitsSmallTile:Z

.field tileInset:I

.field tilesTop:I


# direct methods
.method constructor <init>()V
    .registers 2

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    const/4 v0, 0x0

    new-array v0, v0, [[I

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalFit$Room;->pages:[[I

    return-void
.end method
