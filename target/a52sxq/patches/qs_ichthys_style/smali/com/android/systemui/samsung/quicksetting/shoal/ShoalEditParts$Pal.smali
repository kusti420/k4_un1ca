.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;
.super Ljava/lang/Object;
.source "ShoalEditParts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pal"
.end annotation


# instance fields
.field accent:I

.field accentGraphic:I

.field accentText:I

.field dotInactive:I

.field hairline:I

.field ink:I

.field label:I

.field muted:I

.field onAccent:I

.field onTileOff:I

.field tileOff:I

.field track:I


# direct methods
.method constructor <init>()V
    .registers 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static of(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;
    .registers 5

    .line 99
    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 100
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;-><init>()V

    .line 101
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->ink:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->ink:I

    .line 102
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->container:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->track:I

    .line 103
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->containerBorder:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->hairline:I

    .line 104
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveFill:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->tileOff:I

    .line 105
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editText:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    .line 106
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editLabel:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    .line 107
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editMuted:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    .line 108
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotInactive:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->dotInactive:I

    .line 109
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accent:I

    .line 110
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveContent:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onAccent:I

    .line 112
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->notesCard:I

    iget v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->container:I

    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->notesCard:I

    .line 113
    invoke-static {v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->over(II)I

    move-result p0

    filled-new-array {v2, p0}, [I

    move-result-object p0

    .line 112
    const-wide v2, 0x4012666666666666L    # 4.6

    invoke-static {v1, v2, v3, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalColor;->readable(ID[I)I

    move-result p0

    iput p0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    .line 114
    return-object v0
.end method
