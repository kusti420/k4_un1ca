.class public final Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;
.super Ljava/lang/Object;
.source "VolumeDialogSlidersInteractor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;,
        Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;,
        Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;
    }
.end annotation


# static fields
.field private static final DEFAULT_STREAM:I = 0x3

.field static final STREAMS_SORTER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private accum:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

.field private final isTv:Z

.field private lastExpanded:Ljava/lang/Boolean;

.field private lastState:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

.field private final listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;",
            ">;"
        }
    .end annotation
.end field

.field private value:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 236
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->STREAMS_SORTER:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 3

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->listeners:Ljava/util/ArrayList;

    .line 76
    iput-boolean p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->isTv:Z

    .line 77
    return-void
.end method

.method private combineAndReduce()V
    .registers 10

    .line 103
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lastState:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    if-eqz v0, :cond_c7

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lastExpanded:Ljava/lang/Boolean;

    if-nez v0, :cond_a

    goto/16 :goto_c7

    .line 104
    :cond_a
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    new-instance v1, Ljava/util/LinkedHashSet;

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lastState:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    iget-object v3, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lastExpanded:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    iget-boolean v4, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->isTv:Z

    invoke-static {v2, v3, v4}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->sliderTypes(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;ZZ)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lastExpanded:Ljava/lang/Boolean;

    .line 105
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;-><init>(Ljava/util/LinkedHashSet;Z)V

    .line 109
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->accum:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    if-eqz v1, :cond_8f

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->accum:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    iget-boolean v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->expanded:Z

    iget-boolean v2, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->expanded:Z

    if-ne v1, v2, :cond_8f

    .line 110
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->accum:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    iget-object v1, v1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-virtual {v1}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 111
    const/4 v2, 0x1

    move v3, v2

    .line 112
    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8f

    .line 113
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    .line 114
    iget v5, v4, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->kind:I

    const/4 v6, 0x0

    if-eqz v5, :cond_61

    iget-object v5, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lastState:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    iget-object v5, v5, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    iget v7, v4, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    .line 115
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_61

    move v5, v2

    goto :goto_62

    :cond_61
    move v5, v6

    .line 116
    :goto_62
    iget v7, v4, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    const/16 v8, 0xa

    if-eq v7, v8, :cond_74

    iget v7, v4, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    const/16 v8, 0x16

    if-eq v7, v8, :cond_74

    iget v7, v4, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    const/16 v8, 0x15

    if-ne v7, v8, :cond_7e

    :cond_74
    iget-object v7, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    .line 119
    invoke-virtual {v7, v4}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_7e

    move v4, v2

    goto :goto_7f

    :cond_7e
    move v4, v6

    .line 120
    :goto_7f
    if-nez v5, :cond_83

    if-eqz v4, :cond_8c

    .line 121
    :cond_83
    if-eqz v3, :cond_89

    .line 122
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->accum:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    .line 123
    goto :goto_8f

    .line 125
    :cond_89
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 127
    :cond_8c
    nop

    .line 128
    move v3, v6

    goto :goto_3e

    .line 130
    :cond_8f
    :goto_8f
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->accum:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    invoke-static {v1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->reduce(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;)Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->accum:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    .line 131
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->accum:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    invoke-static {v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->toModel(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;)Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    move-result-object v0

    .line 132
    if-eqz v0, :cond_c6

    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->value:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    invoke-virtual {v0, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a8

    goto :goto_c6

    .line 133
    :cond_a8
    iput-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->value:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    .line 134
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->listeners:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;

    invoke-interface {v2, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;->onSliders(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V

    goto :goto_b5

    .line 135
    :cond_c5
    return-void

    .line 132
    :cond_c6
    :goto_c6
    return-void

    .line 103
    :cond_c7
    :goto_c7
    return-void
.end method

.method static isOneUiExpandable(I)Z
    .registers 3

    .line 227
    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eq p0, v0, :cond_11

    const/4 v0, 0x2

    if-eq p0, v0, :cond_11

    const/4 v0, 0x5

    if-eq p0, v0, :cond_11

    if-eq p0, v1, :cond_11

    const/4 v0, 0x4

    if-ne p0, v0, :cond_10

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :cond_11
    :goto_11
    return v1
.end method

.method static synthetic lambda$static$0(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)I
    .registers 2

    .line 237
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->priority(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)I

    move-result p0

    invoke-static {p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->priority(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)I

    move-result p1

    sub-int/2addr p0, p1

    return p0
.end method

.method static priority(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)I
    .registers 6

    .line 240
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    if-eqz v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 241
    :cond_6
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-ne v0, v2, :cond_d

    return v1

    .line 242
    :cond_d
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    const/16 v3, 0xa

    const/4 v4, 0x2

    if-ne v0, v3, :cond_15

    return v4

    .line 243
    :cond_15
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    if-ne v0, v4, :cond_1a

    return v2

    .line 244
    :cond_1a
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    const/4 v2, 0x5

    if-ne v0, v2, :cond_21

    const/4 p0, 0x4

    return p0

    .line 245
    :cond_21
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    if-nez v0, :cond_26

    return v2

    .line 246
    :cond_26
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    if-ne v0, v1, :cond_2c

    const/4 p0, 0x6

    return p0

    .line 247
    :cond_2c
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isDynamic:Z

    if-eqz v0, :cond_32

    const/4 p0, 0x7

    return p0

    .line 248
    :cond_32
    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    return p0
.end method

.method static reduce(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;)Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;
    .registers 7

    .line 138
    if-nez p0, :cond_3

    return-object p1

    .line 139
    :cond_3
    iget-boolean v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->expanded:Z

    iget-boolean v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->expanded:Z

    if-eq v0, v1, :cond_a

    .line 141
    return-object p1

    .line 147
    :cond_a
    iget-object v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_66

    .line 148
    iget-object v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    .line 149
    iget v1, v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->audioStream:I

    .line 150
    const/4 v2, 0x6

    if-eqz v1, :cond_25

    if-ne v1, v2, :cond_66

    .line 151
    :cond_25
    const/4 v3, 0x0

    if-nez v1, :cond_29

    .line 152
    goto :goto_2a

    :cond_29
    move v2, v3

    .line 153
    :goto_2a
    new-instance v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    invoke-direct {v1, v3, v2}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;-><init>(II)V

    .line 154
    iget-object v2, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_66

    .line 155
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 156
    iget-object p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_42
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_59

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    invoke-virtual {v3, v1}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_55

    move-object v3, v0

    :cond_55
    invoke-virtual {v2, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_42

    .line 157
    :cond_59
    iget-object p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-virtual {v2, p0}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 158
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    iget-boolean p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->expanded:Z

    invoke-direct {p0, v2, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;-><init>(Ljava/util/LinkedHashSet;Z)V

    return-object p0

    .line 162
    :cond_66
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    iget-object v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    .line 163
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;

    iget-object p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    iget-boolean p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->expanded:Z

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;-><init>(Ljava/util/LinkedHashSet;Z)V

    return-object v0
.end method

.method static shouldShowSliders(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;ZZ)Z
    .registers 7

    .line 190
    const/4 v0, 0x1

    if-nez p3, :cond_c

    iget-object v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->dualAddress:Ljava/lang/String;

    if-nez v1, :cond_b

    iget-boolean v1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->separateApp:Z

    if-eqz v1, :cond_c

    :cond_b
    return v0

    .line 191
    :cond_c
    const/16 v1, 0xa

    const/4 v2, 0x0

    if-eqz p2, :cond_2a

    iget-boolean p2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    if-nez p2, :cond_29

    iget p2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    invoke-static {p2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->isOneUiExpandable(I)Z

    move-result p2

    if-nez p2, :cond_29

    if-nez p3, :cond_28

    iget p1, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    if-ne p1, v1, :cond_28

    iget-boolean p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->shouldShowA11ySlider:Z

    if-eqz p0, :cond_28

    goto :goto_29

    :cond_28
    move v0, v2

    :cond_29
    :goto_29
    return v0

    .line 195
    :cond_2a
    iget-boolean p2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isActive:Z

    if-eqz p2, :cond_2f

    .line 196
    return v0

    .line 199
    :cond_2f
    if-nez p3, :cond_4b

    .line 200
    iget p2, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    if-ne p2, v1, :cond_38

    .line 201
    iget-boolean p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->shouldShowA11ySlider:Z

    return p0

    .line 205
    :cond_38
    iget p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    const/16 p2, 0x63

    if-ne p0, p2, :cond_3f

    .line 206
    return v0

    .line 209
    :cond_3f
    iget p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    const/4 p2, 0x3

    if-eq p0, p2, :cond_4a

    iget-boolean p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->isDynamic:Z

    if-eqz p0, :cond_49

    goto :goto_4a

    :cond_49
    move v0, v2

    :cond_4a
    :goto_4a
    return v0

    .line 212
    :cond_4b
    return v2
.end method

.method static sliderTypes(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;ZZ)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;",
            "ZZ)",
            "Ljava/util/List<",
            "Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;",
            ">;"
        }
    .end annotation

    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 175
    iget-object v1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    .line 176
    invoke-static {p0, v2, p1, p2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->shouldShowSliders(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;ZZ)Z

    move-result v3

    if-eqz v3, :cond_24

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 177
    :cond_24
    goto :goto_f

    .line 178
    :cond_25
    sget-object p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->STREAMS_SORTER:Ljava/util/Comparator;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 179
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_33
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;

    invoke-static {p2}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->toType(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_33

    .line 181
    :cond_47
    return-object p0
.end method

.method static toModel(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;)Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;
    .registers 5

    .line 167
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 168
    :cond_a
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$SliderAccum;->types:Ljava/util/LinkedHashSet;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 169
    new-instance p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    const/4 v2, 0x1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;Ljava/util/List;)V

    return-object p0
.end method

.method static toType(Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;)Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;
    .registers 3

    .line 216
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    const/16 v1, 0x63

    if-ne v0, v1, :cond_f

    .line 217
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    const/4 v1, 0x2

    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    invoke-direct {v0, v1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;-><init>(II)V

    return-object v0

    .line 218
    :cond_f
    iget v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_1e

    .line 219
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    const/4 v1, 0x1

    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    invoke-direct {v0, v1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;-><init>(II)V

    return-object v0

    .line 221
    :cond_1e
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;

    const/4 v1, 0x0

    iget p0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogStreamModel;->stream:I

    invoke-direct {v0, v1, p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderType;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$observe$0$com-android-systemui-volume-oneui-VolumeDialogSlidersInteractor(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;)V
    .registers 3

    .line 99
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public observe(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;)Ljava/lang/Runnable;
    .registers 3

    .line 97
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->value:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->value:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    invoke-interface {p1, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;->onSliders(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;)V

    .line 99
    :cond_e
    new-instance v0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$Listener;)V

    return-object v0
.end method

.method public onExpanded(Z)V
    .registers 2

    .line 88
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lastExpanded:Ljava/lang/Boolean;

    .line 89
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->combineAndReduce()V

    .line 90
    return-void
.end method

.method public onState(Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;)V
    .registers 3

    .line 81
    iget-object v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->streamModels:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 82
    :cond_9
    iput-object p1, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->lastState:Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;

    .line 83
    invoke-direct {p0}, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->combineAndReduce()V

    .line 84
    return-void
.end method

.method public value()Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;
    .registers 2

    .line 93
    iget-object v0, p0, Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor;->value:Lcom/android/systemui/volume/oneui/VolumeDialogSlidersInteractor$VolumeDialogSlidersModel;

    return-object v0
.end method
