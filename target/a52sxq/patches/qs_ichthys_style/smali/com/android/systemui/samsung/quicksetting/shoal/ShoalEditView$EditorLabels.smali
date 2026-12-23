.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;
.super Ljava/lang/Object;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EditorLabels"
.end annotation


# instance fields
.field final all:Ljava/lang/String;

.field final available:Ljava/lang/String;

.field final bigTiles:Ljava/lang/String;

.field final circles:Ljava/lang/String;

.field final collapsed:Ljava/lang/String;

.field final collapsedFull:Ljava/lang/String;

.field final collapsedSlot:Ljava/lang/String;

.field final collapsedTile:Ljava/lang/String;

.field final collapsedTiles:Ljava/lang/String;

.field final deselect:Ljava/lang/String;

.field final done:Ljava/lang/String;

.field final dragToReorder:Ljava/lang/String;

.field final expanded:Ljava/lang/String;

.field final follow:Ljava/lang/String;

.field final hintFollowing:Ljava/lang/String;

.field final hintIdle:Ljava/lang/String;

.field final hintPick:Ljava/lang/String;

.field final hintSelected:Ljava/lang/String;

.field final hintSelectedJunctions:Ljava/lang/String;

.field final makeBig:Ljava/lang/String;

.field final makeSmall:Ljava/lang/String;

.field final noBig:Ljava/lang/String;

.field final noCircles:Ljava/lang/String;

.field final perRow:Ljava/lang/String;

.field final perRowFewer:Ljava/lang/String;

.field final perRowMore:Ljava/lang/String;

.field final placeBigLeft:Ljava/lang/String;

.field final placeBigRight:Ljava/lang/String;

.field final placeCircle:Ljava/lang/String;

.field final placeCollapsed:Ljava/lang/String;

.field final placeJunction:Ljava/lang/String;

.field final rows:Ljava/lang/String;

.field final rowsFewer:Ljava/lang/String;

.field final rowsMore:Ljava/lang/String;

.field final toJunction:Ljava/lang/String;

.field final trayHint:Ljava/lang/String;

.field final trayHintPick:Ljava/lang/String;

.field final trayRemove:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    const-string v0, "Done"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->done:Ljava/lang/String;

    .line 67
    const-string v0, "Expanded"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->expanded:Ljava/lang/String;

    .line 68
    const-string v0, "Collapsed"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsed:Ljava/lang/String;

    .line 69
    const-string v0, "Tiles"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsedTiles:Ljava/lang/String;

    .line 70
    const-string v0, "Follow expanded panel"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->follow:Ljava/lang/String;

    .line 71
    const-string v0, "These are the first tiles of the expanded panel. Add, move or remove one to give this panel tiles of its own."

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintFollowing:Ljava/lang/String;

    .line 72
    const-string v0, "no free place in the panel"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsedFull:Ljava/lang/String;

    .line 73
    const-string v0, "Per row"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRow:Ljava/lang/String;

    .line 74
    const-string v0, "Rows"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rows:Ljava/lang/String;

    .line 75
    const-string v0, "Fewer tiles per row"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRowFewer:Ljava/lang/String;

    .line 76
    const-string v0, "More tiles per row"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->perRowMore:Ljava/lang/String;

    .line 77
    const-string v0, "Fewer rows"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rowsFewer:Ljava/lang/String;

    .line 78
    const-string v0, "More rows"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->rowsMore:Ljava/lang/String;

    .line 79
    const-string v0, "%1$s, collapsed panel, place %2$d"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsedTile:Ljava/lang/String;

    .line 80
    const-string v0, "Collapsed panel, free place"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->collapsedSlot:Ljava/lang/String;

    .line 81
    const-string v0, "Big tiles"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->bigTiles:Ljava/lang/String;

    .line 82
    const-string v0, "Circles"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->circles:Ljava/lang/String;

    .line 83
    const-string v0, "drag to reorder"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->dragToReorder:Ljava/lang/String;

    .line 84
    const-string v0, "Drop a tile here to make it big"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->noBig:Ljava/lang/String;

    .line 85
    const-string v0, "Drop a tile here to make it a circle"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->noCircles:Ljava/lang/String;

    .line 86
    const-string v0, "Hold a tile to move it. Tap one for its options."

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintIdle:Ljava/lang/String;

    .line 87
    const-string v0, "%1$s is selected."

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintSelected:Ljava/lang/String;

    .line 88
    const-string v0, "%1$s is selected. The marked junctions can take it."

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintSelectedJunctions:Ljava/lang/String;

    .line 89
    const-string v0, "Pick a tile below for junction %1$d."

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->hintPick:Ljava/lang/String;

    .line 90
    const-string v0, "for junction %1$d"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->trayHintPick:Ljava/lang/String;

    .line 91
    const-string v0, "junction %1$d"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeJunction:Ljava/lang/String;

    .line 92
    const-string v0, "To junction"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->toJunction:Ljava/lang/String;

    .line 93
    const-string v0, "Available"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->available:Ljava/lang/String;

    .line 94
    const-string v0, "tap to add or drag up"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->trayHint:Ljava/lang/String;

    .line 95
    const-string v0, "drop here to remove"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->trayRemove:Ljava/lang/String;

    .line 96
    const-string v0, "All"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->all:Ljava/lang/String;

    .line 97
    const-string v0, "big tile, row %1$d left"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeBigLeft:Ljava/lang/String;

    .line 98
    const-string v0, "big tile, row %1$d right"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeBigRight:Ljava/lang/String;

    .line 99
    const-string v0, "circle, row %1$d"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeCircle:Ljava/lang/String;

    .line 100
    const-string v0, "collapsed panel, row %1$d"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->placeCollapsed:Ljava/lang/String;

    .line 101
    const-string v0, "Make small"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->makeSmall:Ljava/lang/String;

    .line 102
    const-string v0, "Make big"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->makeBig:Ljava/lang/String;

    .line 103
    const-string v0, "Deselect"

    invoke-static {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;->deselect:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$EditorLabels;-><init>()V

    return-void
.end method
