.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;
.super Ljava/lang/Object;
.source "ShoalEditTiles.java"

# interfaces
.implements Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTileRules$Categorized;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Tile"
.end annotation


# instance fields
.field category:I

.field current:Z

.field filledLive:Z

.field icon:Landroid/graphics/drawable/Drawable;

.field label:Ljava/lang/CharSequence;

.field liveSource:Lcom/android/systemui/plugins/qs/QSTile;

.field final removable:Z

.field final spec:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->removable:Z

    .line 60
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    .line 61
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    .line 62
    const/4 p1, 0x7

    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->category:I

    .line 63
    return-void
.end method


# virtual methods
.method public category()I
    .registers 2

    .line 67
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->category:I

    return v0
.end method

.method public name()Ljava/lang/String;
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->label:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    :cond_b
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;->spec:Ljava/lang/String;

    :goto_d
    return-object v0
.end method
