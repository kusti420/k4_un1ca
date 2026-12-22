.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;
.super Ljava/lang/Object;
.source "ShoalTorchDrag.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;
    }
.end annotation


# instance fields
.field private downX:F

.field private downY:F

.field dragging:Z

.field private gaveUp:Z

.field private final host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

.field level:I

.field final levels:I

.field on:Z


# direct methods
.method constructor <init>(IILcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;)V
    .registers 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->gaveUp:Z

    .line 43
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->levels:I

    .line 44
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->level:I

    .line 45
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    .line 46
    return-void
.end method


# virtual methods
.method cancel()V
    .registers 3

    .line 128
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    .line 129
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    .line 130
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->gaveUp:Z

    .line 131
    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->step()I

    move-result v0

    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->choose(IZ)V

    .line 132
    :cond_11
    return-void
.end method

.method choose(IZ)V
    .registers 6

    .line 58
    const/4 v0, 0x0

    if-gez p1, :cond_5

    move p1, v0

    goto :goto_b

    :cond_5
    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->levels:I

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 59
    :goto_b
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->step()I

    move-result v1

    const/4 v2, 0x1

    if-eq p1, v1, :cond_14

    move v1, v2

    goto :goto_15

    :cond_14
    move v1, v0

    .line 60
    :goto_15
    if-nez v1, :cond_1c

    if-eqz p2, :cond_1b

    if-gtz p1, :cond_1c

    :cond_1b
    return-void

    .line 61
    :cond_1c
    if-lez p1, :cond_28

    .line 62
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->level:I

    .line 63
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    .line 64
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {v0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->set(IZ)V

    goto :goto_2f

    .line 66
    :cond_28
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    .line 67
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->off()V

    .line 69
    :goto_2f
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->changed()V

    .line 70
    return-void
.end method

.method down(FFF)V
    .registers 5

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    .line 82
    cmpg-float p3, p2, p3

    if-gez p3, :cond_8

    const/4 v0, 0x1

    :cond_8
    iput-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->gaveUp:Z

    .line 83
    iput p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->downX:F

    .line 84
    iput p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->downY:F

    .line 85
    return-void
.end method

.method move(FFFFFZ)V
    .registers 10

    .line 89
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->gaveUp:Z

    if-eqz v0, :cond_5

    return-void

    .line 90
    :cond_5
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    if-nez v0, :cond_3a

    .line 91
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->downX:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->downY:F

    sub-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    .line 92
    cmpl-float v1, v0, p3

    const/4 v2, 0x1

    if-lez v1, :cond_34

    cmpl-float v0, v0, p2

    if-lez v0, :cond_34

    .line 93
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->usable()Z

    move-result p2

    if-nez p2, :cond_2c

    .line 94
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->gaveUp:Z

    .line 95
    return-void

    .line 97
    :cond_2c
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    .line 98
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->keep()V

    goto :goto_3a

    .line 99
    :cond_34
    cmpl-float p2, p2, p3

    if-lez p2, :cond_3a

    .line 100
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->gaveUp:Z

    .line 103
    :cond_3a
    :goto_3a
    iget-boolean p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    if-eqz p2, :cond_53

    .line 104
    iget p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->levels:I

    invoke-static {p1, p4, p5, p6, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->stepAt(FFFZI)I

    move-result p1

    .line 105
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->step()I

    move-result p2

    if-eq p1, p2, :cond_53

    .line 106
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->tick()V

    .line 107
    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->choose(IZ)V

    .line 110
    :cond_53
    return-void
.end method

.method step()I
    .registers 4

    .line 50
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    iget v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->level:I

    iget v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->levels:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->shownStep(ZII)I

    move-result v0

    return v0
.end method

.method toggle()V
    .registers 3

    .line 74
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->on:Z

    .line 75
    if-nez v0, :cond_d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->usable()Z

    move-result v1

    if-nez v1, :cond_d

    return-void

    .line 76
    :cond_d
    const/4 v1, 0x0

    if-nez v0, :cond_13

    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->level:I

    goto :goto_14

    :cond_13
    move v0, v1

    :goto_14
    invoke-virtual {p0, v0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->choose(IZ)V

    .line 77
    return-void
.end method

.method up(FFFZ)V
    .registers 9

    .line 114
    iget-boolean v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_e

    iget-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->gaveUp:Z

    if-nez v1, :cond_e

    move v1, v3

    goto :goto_f

    :cond_e
    move v1, v2

    .line 115
    :goto_f
    iput-boolean v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->dragging:Z

    .line 116
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->gaveUp:Z

    .line 117
    if-eqz v0, :cond_1d

    .line 118
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->step()I

    move-result p1

    invoke-virtual {p0, p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->choose(IZ)V

    goto :goto_3b

    .line 119
    :cond_1d
    if-eqz v1, :cond_3b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->usable()Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 120
    iget v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->levels:I

    invoke-static {p1, p2, p3, p4, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchLevels;->stepAt(FFFZI)I

    move-result p1

    .line 121
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->step()I

    move-result p2

    if-eq p1, p2, :cond_38

    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->host:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;

    invoke-interface {p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag$Host;->tick()V

    .line 122
    :cond_38
    invoke-virtual {p0, p1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalTorchDrag;->choose(IZ)V

    .line 124
    :cond_3b
    :goto_3b
    return-void
.end method
