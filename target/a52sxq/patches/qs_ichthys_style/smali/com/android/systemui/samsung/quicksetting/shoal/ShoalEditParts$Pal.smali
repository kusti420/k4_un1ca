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

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static of(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;
    .registers 3

    .line 89
    iget-object p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;->theme:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;

    .line 90
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;-><init>()V

    .line 91
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->ink:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->ink:I

    .line 92
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->container:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->track:I

    .line 93
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->containerBorder:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->hairline:I

    .line 94
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileInactiveFill:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->tileOff:I

    .line 95
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editText:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onTileOff:I

    .line 96
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editLabel:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->label:I

    .line 97
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->editMuted:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->muted:I

    .line 98
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->dotInactive:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->dotInactive:I

    .line 99
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accent:I

    .line 100
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveContent:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->onAccent:I

    .line 101
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    iput v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentText:I

    .line 102
    iget p0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTheme;->tileActiveFill:I

    iput p0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;->accentGraphic:I

    .line 103
    return-object v0
.end method
