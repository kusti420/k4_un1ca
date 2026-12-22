.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;
.super Ljava/lang/Object;
.source "ShoalCollapsedClock.java"


# static fields
.field private static final KEEPER:Landroid/view/View$OnLayoutChangeListener;

.field private static final MAX_FIXES:I = 0x14

.field static final PROP:Ljava/lang/String; = "persist.sys.qs_panel_clock"

.field private static final SAMSUNG_VIEWS:[Ljava/lang/String;

.field private static sFixes:I

.field private static sHeader:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

.field private static final sHidden:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final sHiddenWas:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static sRow:Landroid/view/View;

.field private static sRowHeightWas:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 54
    const-string v0, "header_clock"

    const-string v1, "header_date"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->SAMSUNG_VIEWS:[Ljava/lang/String;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHidden:Ljava/util/ArrayList;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHiddenWas:Ljava/util/ArrayList;

    .line 67
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->KEEPER:Landroid/view/View$OnLayoutChangeListener;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static enabled()Z
    .registers 2

    .line 51
    const-string v0, "persist.sys.qs_panel_clock"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .registers 5

    .line 131
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 132
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 133
    if-eqz p1, :cond_19

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    goto :goto_1a

    :cond_19
    const/4 p0, 0x0

    :goto_1a
    return-object p0
.end method

.method static install(Lcom/android/systemui/qs/SecQuickQSPanel;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)V
    .registers 12

    .line 85
    const-string v0, "ShoalQs"

    :try_start_2
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->uninstall()V

    .line 86
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->enabled()Z

    move-result v1

    if-nez v1, :cond_c

    return-void

    .line 87
    :cond_c
    invoke-virtual {p0}, Lcom/android/systemui/qs/SecQuickQSPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-nez v1, :cond_15

    return-void

    .line 88
    :cond_15
    invoke-virtual {p0}, Lcom/android/systemui/qs/SecQuickQSPanel;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 89
    const-string v2, "quick_qs_date_buttons"

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 90
    if-eqz v1, :cond_2a

    const-string v2, "container_for_immersive_pop_over"

    invoke-static {v1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    goto :goto_2b

    :cond_2a
    const/4 v2, 0x0

    .line 91
    :goto_2b
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_ef

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    if-nez v3, :cond_37

    goto/16 :goto_ef

    .line 95
    :cond_37
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 96
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->SAMSUNG_VIEWS:[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_41
    if-ge v7, v5, :cond_6e

    aget-object v8, v4, v7

    .line 97
    invoke-static {v2, v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->find(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 98
    if-nez v9, :cond_68

    .line 99
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "collapsed clock: no "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", Samsung\'s clock stays"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    return-void

    .line 102
    :cond_68
    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    add-int/lit8 v7, v7, 0x1

    goto :goto_41

    .line 104
    :cond_6e
    invoke-virtual {p0}, Lcom/android/systemui/qs/SecQuickQSPanel;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->createCollapsed(Landroid/content/Context;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelView;)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    move-result-object p0

    .line 105
    if-nez p0, :cond_79

    return-void

    .line 106
    :cond_79
    sput-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHeader:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    .line 107
    sput-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRow:Landroid/view/View;

    .line 108
    sput v6, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sFixes:I

    .line 109
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_83
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 110
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHiddenWas:Ljava/util/ArrayList;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 113
    goto :goto_83

    .line 114
    :cond_a7
    move-object p1, v2

    check-cast p1, Landroid/view/ViewGroup;

    instance-of v2, v2, Landroid/widget/LinearLayout;

    const/4 v3, -0x1

    const/4 v4, -0x2

    if-eqz v2, :cond_b6

    .line 115
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    goto :goto_bb

    .line 116
    :cond_b6
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 114
    :goto_bb
    invoke-virtual {p1, p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    .line 118
    iget p1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    sput p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRowHeightWas:I

    .line 119
    iput v4, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 120
    invoke-virtual {v1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    sget-object p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->KEEPER:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v1, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 122
    sget p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRowHeightWas:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "collapsed clock: IchthysOS clock in quick_qs_date_buttons (row height was "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " px)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 127
    goto :goto_fe

    .line 92
    :cond_ef
    :goto_ef
    const-string p0, "collapsed clock: Samsung\'s header row not found, its clock stays"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f4
    .catchall {:try_start_2 .. :try_end_f4} :catchall_f5

    .line 93
    return-void

    .line 124
    :catchall_f5
    move-exception p0

    .line 125
    const-string p1, "collapsed clock failed, Samsung\'s clock stays"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 126
    invoke-static {}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->uninstall()V

    .line 128
    :goto_fe
    return-void
.end method

.method static synthetic lambda$static$0(Landroid/view/View;IIIIIIII)V
    .registers 9

    .line 69
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 70
    sget-object p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRow:Landroid/view/View;

    if-ne p0, p2, :cond_2e

    sget-object p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHeader:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz p2, :cond_2e

    if-eqz p1, :cond_2e

    iget p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 p3, -0x2

    if-ne p2, p3, :cond_14

    goto :goto_2e

    .line 71
    :cond_14
    sget p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sFixes:I

    add-int/lit8 p2, p2, 0x1

    sput p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sFixes:I

    const/16 p4, 0x14

    if-le p2, p4, :cond_1f

    return-void

    .line 72
    :cond_1f
    iget p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    sput p2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRowHeightWas:I

    .line 73
    iput p3, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 74
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_2d
    .catchall {:try_start_0 .. :try_end_2d} :catchall_2f

    .line 79
    goto :goto_37

    .line 70
    :cond_2e
    :goto_2e
    return-void

    .line 77
    :catchall_2f
    move-exception p0

    .line 78
    const-string p1, "ShoalQs"

    const-string p2, "collapsed clock: row height"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 80
    :goto_37
    return-void
.end method

.method static synthetic lambda$static$1(Landroid/view/View;)V
    .registers 2

    .line 75
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRow:Landroid/view/View;

    if-ne p0, v0, :cond_b

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    :cond_b
    return-void
.end method

.method static rehide()V
    .registers 4

    .line 139
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHeader:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-nez v0, :cond_5

    return-void

    .line 140
    :cond_5
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 141
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_22

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_22
    .catchall {:try_start_0 .. :try_end_22} :catchall_24

    .line 142
    :cond_22
    goto :goto_b

    .line 145
    :cond_23
    goto :goto_2c

    .line 143
    :catchall_24
    move-exception v0

    .line 144
    const-string v1, "ShoalQs"

    const-string v2, "collapsed clock: rehide"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 146
    :goto_2c
    return-void
.end method

.method static restyle()V
    .registers 3

    .line 150
    :try_start_0
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHeader:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    if-eqz v0, :cond_9

    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHeader:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->restyle()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    .line 153
    :cond_9
    goto :goto_12

    .line 151
    :catchall_a
    move-exception v0

    .line 152
    const-string v1, "ShoalQs"

    const-string v2, "collapsed clock: restyle"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 154
    :goto_12
    return-void
.end method

.method static uninstall()V
    .registers 6

    .line 158
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHeader:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    .line 159
    sget-object v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRow:Landroid/view/View;

    .line 160
    const/4 v2, 0x0

    sput-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHeader:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;

    .line 161
    sput-object v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRow:Landroid/view/View;

    .line 163
    const-string v2, "ShoalQs"

    if-eqz v0, :cond_26

    :try_start_d
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_26

    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeader;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_1f

    goto :goto_26

    .line 164
    :catchall_1f
    move-exception v0

    .line 165
    const-string v3, "collapsed clock: remove"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_27

    .line 166
    :cond_26
    :goto_26
    nop

    .line 168
    :goto_27
    const/4 v0, 0x0

    :goto_28
    :try_start_28
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_52

    .line 169
    sget-object v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 170
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-ne v4, v5, :cond_4f

    sget-object v4, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHiddenWas:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V
    :try_end_4f
    .catchall {:try_start_28 .. :try_end_4f} :catchall_53

    .line 168
    :cond_4f
    add-int/lit8 v0, v0, 0x1

    goto :goto_28

    .line 174
    :cond_52
    goto :goto_59

    .line 172
    :catchall_53
    move-exception v0

    .line 173
    const-string v3, "collapsed clock: show"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    :goto_59
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHidden:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 176
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sHiddenWas:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 178
    if-eqz v1, :cond_84

    .line 179
    :try_start_65
    sget-object v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->KEEPER:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v1, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 180
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 181
    if-eqz v0, :cond_84

    iget v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v4, -0x2

    if-ne v3, v4, :cond_84

    .line 182
    sget v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalCollapsedClock;->sRowHeightWas:I

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 183
    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_7c
    .catchall {:try_start_65 .. :try_end_7c} :catchall_7d

    goto :goto_84

    .line 186
    :catchall_7d
    move-exception v0

    .line 187
    const-string v1, "collapsed clock: row"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_85

    .line 188
    :cond_84
    :goto_84
    nop

    .line 189
    :goto_85
    return-void
.end method
