.class final Lcom/android/systemui/recents/slim/SlimCardView;
.super Landroid/widget/LinearLayout;
.source "SlimCardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/recents/slim/SlimCardView$Host;,
        Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;,
        Lcom/android/systemui/recents/slim/SlimCardView$Thumb;
    }
.end annotation


# instance fields
.field final item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

.field private final mButton:Landroid/widget/ImageView;

.field private mButtonKind:I

.field private mContentColor:I

.field private mDownX:F

.field private mDownY:F

.field private mDragging:Z

.field private mExpanded:Z

.field private final mHeader:Landroid/widget/LinearLayout;

.field private final mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

.field private final mIcon:Landroid/widget/ImageView;

.field private mLeaving:Z

.field private final mMinFling:I

.field private final mMode:I

.field private final mName:Landroid/widget/TextView;

.field private final mOptions:Landroid/widget/LinearLayout;

.field private final mPinning:Z

.field private final mSlop:I

.field private final mStar:Landroid/widget/ImageView;

.field private final mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

.field private mVelocity:Landroid/view/VelocityTracker;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHost(Lcom/android/systemui/recents/slim/SlimCardView;)Lcom/android/systemui/recents/slim/SlimCardView$Host;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOptions(Lcom/android/systemui/recents/slim/SlimCardView;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mbuttonClicked(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->buttonClicked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lcom/android/systemui/recents/slim/SlimCardView;F)I
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mpreviewAction(Lcom/android/systemui/recents/slim/SlimCardView;)Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->previewAction()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpreviewButton(Lcom/android/systemui/recents/slim/SlimCardView;Landroid/view/View;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->previewButton(Landroid/view/View;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowOptions(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->showOptions()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;Lcom/android/systemui/recents/slim/SlimTheme;ZIIZLcom/android/systemui/recents/slim/SlimCardView$Host;)V
    .registers 25

    .line 81
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p6

    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 70
    const/4 v5, 0x0

    iput v5, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    .line 82
    iput-object v2, v0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 83
    move-object/from16 v6, p8

    iput-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    .line 84
    iput v4, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mMode:I

    .line 85
    move/from16 v6, p7

    iput-boolean v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mPinning:Z

    .line 86
    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v6

    .line 87
    invoke-virtual {v6}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v7

    iput v7, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mSlop:I

    .line 88
    invoke-virtual {v6}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v6

    iput v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mMinFling:I

    .line 89
    const/4 v6, 0x1

    invoke-virtual {v0, v6}, Lcom/android/systemui/recents/slim/SlimCardView;->setOrientation(I)V

    .line 95
    iget v7, v3, Lcom/android/systemui/recents/slim/SlimTheme;->card:I

    iget v8, v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->color:I

    move/from16 v9, p4

    invoke-static {v7, v8, v9}, Lcom/android/systemui/recents/slim/SlimLogic;->cardColor(IIZ)I

    move-result v7

    .line 96
    iget v3, v3, Lcom/android/systemui/recents/slim/SlimTheme;->title:I

    invoke-static {v7, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->contentColor(II)I

    move-result v3

    iput v3, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    .line 97
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 98
    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 99
    move/from16 v8, p5

    int-to-float v8, v8

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v3, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 100
    invoke-virtual {v0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 101
    invoke-virtual {v0, v6}, Lcom/android/systemui/recents/slim/SlimCardView;->setClipToOutline(Z)V

    .line 104
    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->setElevation(F)V

    .line 106
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 107
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42400000    # 48.0f

    invoke-direct {v0, v9}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v8, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    .line 110
    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 111
    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 112
    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 116
    iget-object v12, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v14

    invoke-direct {v0, v9}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v15

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v12, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    .line 119
    const/high16 v12, 0x40e00000    # 7.0f

    invoke-direct {v0, v12}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v12

    .line 120
    iget-object v13, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {v13, v12, v12, v12, v12}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 121
    iget-object v12, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 122
    iget-object v12, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v9}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v14

    invoke-direct {v0, v9}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v15

    invoke-direct {v13, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v12, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v12, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    .line 124
    iget-object v12, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    const-string v13, "slim_recents_favorite"

    invoke-static {v1, v13}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 125
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x41900000    # 18.0f

    invoke-direct {v0, v13}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v13

    const v15, 0x800035

    invoke-direct {v12, v14, v13, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 126
    const/high16 v13, -0x40000000    # -2.0f

    invoke-direct {v0, v13}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v14

    invoke-direct {v0, v13}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v15

    invoke-direct {v0, v13}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v11

    invoke-direct {v0, v13}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v13

    invoke-virtual {v12, v14, v15, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 127
    iget-object v11, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    invoke-virtual {v8, v11, v12}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    iget-boolean v11, v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    const/16 v12, 0x8

    if-eqz v11, :cond_120

    move v11, v5

    goto :goto_121

    :cond_120
    move v11, v12

    :goto_121
    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 129
    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    new-instance v11, Lcom/android/systemui/recents/slim/SlimCardView$1;

    invoke-direct {v11, v0}, Lcom/android/systemui/recents/slim/SlimCardView$1;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v8, v11}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 141
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    .line 142
    invoke-direct {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->bindHeader()V

    .line 143
    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    iget v11, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 144
    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    iget-object v11, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    invoke-virtual {v11}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v11

    invoke-static {v11, v6}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 145
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 146
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 147
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    const/high16 v8, 0x40400000    # 3.0f

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v11

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v13

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v8

    invoke-virtual {v6, v10, v11, v13, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 148
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 149
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    invoke-direct {v0, v9}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v8

    iget-object v9, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    .line 150
    invoke-virtual {v9}, Landroid/widget/TextView;->getPaddingTop()I

    move-result v9

    iget-object v10, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/TextView;->getPaddingBottom()I

    move-result v10

    add-int/2addr v9, v10

    iget-object v10, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    invoke-virtual {v10}, Landroid/widget/TextView;->getLineHeight()I

    move-result v10

    .line 149
    invoke-static {v8, v9, v10}, Lcom/android/systemui/recents/slim/SlimLogic;->titleLines(III)I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 151
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, -0x1

    invoke-direct {v9, v5, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    .line 153
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    new-instance v8, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;

    const/4 v9, 0x0

    invoke-direct {v8, v0, v9}, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;Lcom/android/systemui/recents/slim/SlimCardView-IA;)V

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 154
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v9

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v10

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v11

    invoke-direct {v0, v8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v8

    invoke-virtual {v6, v9, v10, v11, v8}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 155
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 156
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    iget-object v8, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42080000    # 34.0f

    invoke-direct {v0, v10}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v10

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    new-instance v8, Lcom/android/systemui/recents/slim/SlimCardView$2;

    invoke-direct {v8, v0}, Lcom/android/systemui/recents/slim/SlimCardView$2;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    .line 169
    iget-object v6, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 170
    iget-object v5, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 171
    iget-object v5, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 172
    iget-object v5, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 173
    iget-object v5, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v6, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    new-instance v3, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    invoke-direct {v3, v1}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    .line 177
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 178
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v7

    invoke-direct {v0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v3

    invoke-virtual {v1, v5, v6, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 179
    iget-object v3, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    invoke-virtual {v0, v3, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    iget v1, v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    invoke-static {v1, v4}, Lcom/android/systemui/recents/slim/SlimLogic;->isExpanded(II)Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    .line 182
    invoke-direct {v0}, Lcom/android/systemui/recents/slim/SlimCardView;->updateButton()V

    .line 183
    iget-object v1, v0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    invoke-virtual {v1, v12}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->setVisibility(I)V

    .line 185
    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView$3;

    invoke-direct {v1, v0}, Lcom/android/systemui/recents/slim/SlimCardView$3;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView$4;

    invoke-direct {v1, v0}, Lcom/android/systemui/recents/slim/SlimCardView$4;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 206
    return-void
.end method

.method private addOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4

    .line 422
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimCardView;->option(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object p1

    new-instance p2, Lcom/android/systemui/recents/slim/SlimCardView$8;

    invoke-direct {p2, p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView$8;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 437
    return-void
.end method

.method private addSplitOption()V
    .registers 3

    .line 444
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Split screen. Tap, or drag onto another app"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "slim_recents_multiwindow"

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->option(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v0

    .line 446
    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView$9;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimCardView$9;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 457
    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView$10;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimCardView$10;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 500
    return-void
.end method

.method private beginDrag()V
    .registers 3

    .line 514
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 515
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->cancelLongPress()V

    .line 516
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->cancelLongPress()V

    .line 517
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->setPressed(Z)V

    .line 518
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_1c

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 519
    :cond_1c
    return-void
.end method

.method private bindHeader()V
    .registers 5

    .line 209
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 210
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 211
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "%s. Touch and hold to add to or remove from favorites"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v2, v2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "%s"

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 212
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->speakFavorite()V

    .line 214
    return-void
.end method

.method private buttonClicked()V
    .registers 5

    .line 301
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    .line 302
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->pin(Lcom/android/systemui/recents/slim/SlimCardView;)V

    goto :goto_69

    .line 303
    :cond_b
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_14

    .line 304
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->showOptions()V

    goto :goto_69

    .line 305
    :cond_14
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_69

    .line 308
    new-instance v0, Landroid/transition/Fade;

    invoke-direct {v0}, Landroid/transition/Fade;-><init>()V

    .line 309
    const-wide/16 v2, 0x96

    invoke-virtual {v0, v2, v3}, Landroid/transition/Fade;->setDuration(J)Landroid/transition/Transition;

    .line 310
    invoke-static {p0, v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    .line 311
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    .line 312
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    invoke-interface {v0, p0, v1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->expandChanged(Lcom/android/systemui/recents/slim/SlimCardView;Z)V

    .line 313
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    if-eqz v0, :cond_41

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->hasThumbnail()Z

    move-result v0

    if-nez v0, :cond_41

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->wantsThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;)V

    .line 314
    :cond_41
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    if-eqz v1, :cond_4e

    const/high16 v1, -0x3ccc0000    # -180.0f

    goto :goto_4f

    :cond_4e
    const/4 v1, 0x0

    :goto_4f
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->rotation(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 315
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    if-eqz v1, :cond_64

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->hasThumbnail()Z

    move-result v1

    if-eqz v1, :cond_64

    const/4 v1, 0x0

    goto :goto_66

    :cond_64
    const/16 v1, 0x8

    :goto_66
    invoke-virtual {v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->setVisibility(I)V

    .line 317
    :cond_69
    :goto_69
    return-void
.end method

.method private dp(F)I
    .registers 3

    .line 235
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private headerVisible(Z)V
    .registers 6

    .line 405
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_9

    move v3, v1

    goto :goto_a

    :cond_9
    move v3, v2

    :goto_a
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 406
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    if-eqz p1, :cond_13

    move v3, v1

    goto :goto_14

    :cond_13
    move v3, v2

    :goto_14
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 407
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    if-eqz p1, :cond_23

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v3, v3, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    if-eqz v3, :cond_23

    move v3, v1

    goto :goto_24

    :cond_23
    move v3, v2

    :goto_24
    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 408
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_30

    iget p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    if-eqz p1, :cond_30

    goto :goto_31

    :cond_30
    move v1, v2

    :goto_31
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 409
    return-void
.end method

.method private option(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageView;
    .registers 7

    .line 412
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 413
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-static {v1, p1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 414
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 415
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 416
    new-instance p1, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/systemui/recents/slim/SlimCardView$ButtonRole;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;Lcom/android/systemui/recents/slim/SlimCardView-IA;)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 417
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {p2, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    return-object v0
.end method

.method private previewAction()Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;
    .registers 2

    .line 296
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    if-eqz v0, :cond_7

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_COLLAPSE:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    goto :goto_9

    .line 297
    :cond_7
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_EXPAND:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 296
    :goto_9
    return-object v0
.end method

.method private previewButton(Landroid/view/View;)Z
    .registers 3

    .line 292
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    if-ne p1, v0, :cond_a

    iget p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_a

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private releaseTracker()V
    .registers 2

    .line 615
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_c

    .line 616
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 617
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    .line 619
    :cond_c
    return-void
.end method

.method private showOptions()V
    .registers 5

    .line 348
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->optionsShown(Lcom/android/systemui/recents/slim/SlimCardView;)V

    .line 349
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 350
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "App info"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView$5;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimCardView$5;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    const-string v2, "slim_recents_app_info"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->addOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 356
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->dockable:Z

    if-eqz v0, :cond_27

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->addSplitOption()V

    .line 357
    :cond_27
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Force stop"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView$6;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimCardView$6;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    const-string v2, "slim_recents_kill_app"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->addOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 363
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Done"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "slim_recents_done"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->addOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 364
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 365
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 366
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 367
    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v2, v3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 368
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 369
    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->headerVisible(Z)V

    .line 370
    return-void
.end method

.method private speakFavorite()V
    .registers 4

    .line 218
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    if-eqz v1, :cond_13

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "Favorite"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setStateDescription(Ljava/lang/CharSequence;)V

    .line 219
    return-void
.end method

.method private startsDragRaw(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 547
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownX:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownY:F

    sub-float/2addr p1, v1

    .line 548
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mSlop:I

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_27

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, v0, p1

    if-lez p1, :cond_27

    const/4 p1, 0x1

    goto :goto_28

    :cond_27
    const/4 p1, 0x0

    :goto_28
    return p1
.end method

.method private track(Landroid/view/MotionEvent;)V
    .registers 4

    .line 505
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    if-nez v0, :cond_a

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    .line 507
    :cond_a
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 508
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/view/MotionEvent;->setLocation(FF)V

    .line 509
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 510
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 511
    return-void
.end method

.method private updateButton()V
    .registers 5

    .line 242
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mPinning:Z

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mMode:I

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->hasThumbnail()Z

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->button(ZZIZ)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    .line 243
    nop

    .line 244
    nop

    .line 245
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    packed-switch v0, :pswitch_data_94

    const/4 v0, 0x0

    move-object v1, v0

    goto :goto_61

    .line 251
    :pswitch_1c
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "slim_recents_options"

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 252
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "Options"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 253
    goto :goto_61

    .line 247
    :pswitch_33
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "slim_recents_pin"

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 248
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "Pin this app"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 249
    goto :goto_61

    .line 255
    :pswitch_4a
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "slim_recents_expand"

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 256
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "Show or hide the preview"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 257
    nop

    .line 261
    :goto_61
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 262
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 263
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_79

    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    if-eqz v1, :cond_79

    const/high16 v1, -0x3ccc0000    # -180.0f

    goto :goto_7a

    :cond_79
    const/4 v1, 0x0

    :goto_7a
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setRotation(F)V

    .line 264
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    if-eqz v1, :cond_8d

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_8d

    .line 265
    const/4 v1, 0x0

    goto :goto_8f

    :cond_8d
    const/16 v1, 0x8

    .line 264
    :goto_8f
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 266
    return-void

    nop

    :pswitch_data_94
    .packed-switch 0x1
        :pswitch_4a
        :pswitch_33
        :pswitch_1c
    .end packed-switch
.end method


# virtual methods
.method hasThumbnail()Z
    .registers 2

    .line 324
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method hideOptions(Z)V
    .registers 4

    .line 378
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 379
    :cond_9
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->headerVisible(Z)V

    .line 380
    if-eqz p1, :cond_1c

    .line 381
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->clearAnimation()V

    .line 382
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 383
    return-void

    .line 385
    :cond_1c
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 386
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 387
    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 388
    new-instance v0, Lcom/android/systemui/recents/slim/SlimCardView$7;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$7;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 400
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 401
    return-void
.end method

.method isExpanded()Z
    .registers 2

    .line 320
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    return v0
.end method

.method leave(F)V
    .registers 4

    .line 623
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    if-eqz v0, :cond_5

    return-void

    .line 624
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    .line 625
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x96

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/android/systemui/recents/slim/SlimCardView$11;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$11;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 634
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 635
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    .line 595
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 596
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    if-eqz v0, :cond_8

    return-void

    .line 597
    :cond_8
    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_DISMISS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 598
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setDismissable(Z)V

    .line 599
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 524
    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    if-eqz v1, :cond_7

    const/4 p1, 0x1

    return p1

    .line 525
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    packed-switch v1, :pswitch_data_3c

    :pswitch_e
    goto :goto_32

    .line 533
    :pswitch_f
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->track(Landroid/view/MotionEvent;)V

    .line 534
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    if-nez v1, :cond_32

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->startsDragRaw(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_32

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->beginDrag()V

    goto :goto_32

    .line 527
    :pswitch_20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownX:F

    .line 528
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownY:F

    .line 529
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 530
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->track(Landroid/view/MotionEvent;)V

    .line 531
    nop

    .line 539
    :cond_32
    :goto_32
    iget-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_35

    return p1

    .line 540
    :catchall_35
    move-exception p1

    .line 541
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v1, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 542
    return v0

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_20
        :pswitch_e
        :pswitch_f
    .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    .line 554
    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_7

    return v2

    .line 555
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 556
    if-nez v1, :cond_1b

    .line 557
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    iput v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownX:F

    .line 558
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iput v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownY:F

    .line 559
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 561
    :cond_1b
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->track(Landroid/view/MotionEvent;)V

    .line 562
    iget-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    const/4 v4, 0x2

    if-nez v3, :cond_2e

    if-ne v1, v4, :cond_2e

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->startsDragRaw(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->beginDrag()V

    .line 563
    :cond_2e
    iget-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    const/4 v5, 0x3

    if-nez v3, :cond_3f

    .line 564
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    .line 565
    if-eq v1, v2, :cond_3b

    if-ne v1, v5, :cond_3e

    :cond_3b
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->releaseTracker()V

    .line 566
    :cond_3e
    return p1

    .line 568
    :cond_3f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownX:F

    sub-float/2addr p1, v3

    .line 569
    if-ne v1, v4, :cond_59

    .line 570
    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setTranslationX(F)V

    .line 571
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->swipeAlpha(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setAlpha(F)V

    goto/16 :goto_cd

    .line 572
    :cond_59
    const/4 v3, 0x0

    const-wide/16 v6, 0x96

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    if-ne v1, v2, :cond_ad

    .line 573
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    const/16 v5, 0x3e8

    invoke-virtual {v1, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 574
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    .line 575
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 576
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->releaseTracker()V

    .line 577
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    iget v9, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mMinFling:I

    int-to-float v9, v9

    invoke-static {p1, v5, v1, v9}, Lcom/android/systemui/recents/slim/SlimLogic;->dismiss(FFFF)Z

    move-result v1

    if-eqz v1, :cond_95

    cmpl-float p1, p1, v8

    if-ltz p1, :cond_8b

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    goto :goto_91

    :cond_8b
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getWidth()I

    move-result p1

    neg-int p1, p1

    int-to-float p1, p1

    :goto_91
    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->leave(F)V

    goto :goto_cc

    .line 578
    :cond_95
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_cc

    .line 579
    :cond_ad
    if-ne v1, v5, :cond_cc

    .line 580
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 581
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->releaseTracker()V

    .line 582
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_cb
    .catchall {:try_start_1 .. :try_end_cb} :catchall_ce

    goto :goto_cd

    .line 579
    :cond_cc
    :goto_cc
    nop

    .line 584
    :goto_cd
    return v2

    .line 585
    :catchall_ce
    move-exception p1

    .line 586
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v1, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 587
    return v0
.end method

.method optionsVisible()Z
    .registers 2

    .line 373
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 4

    .line 603
    const/high16 v0, 0x100000

    if-eq p1, v0, :cond_9

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p1

    return p1

    .line 604
    :cond_9
    iget-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_f

    return p2

    .line 606
    :cond_f
    :try_start_f
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->leave(F)V
    :try_end_17
    .catchall {:try_start_f .. :try_end_17} :catchall_19

    .line 607
    const/4 p1, 0x1

    return p1

    .line 608
    :catchall_19
    move-exception p1

    .line 609
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v0, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 610
    return p2
.end method

.method redact(Lcom/android/systemui/recents/slim/SlimTheme;)V
    .registers 4

    .line 223
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->bindHeader()V

    .line 224
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->hideOptions(Z)V

    .line 225
    iget v0, p1, Lcom/android/systemui/recents/slim/SlimTheme;->card:I

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->cardColor(IIZ)I

    move-result v0

    .line 226
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 227
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 228
    iget p1, p1, Lcom/android/systemui/recents/slim/SlimTheme;->title:I

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->contentColor(II)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    .line 229
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 230
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setThumbnail(Landroid/graphics/Bitmap;)V

    .line 231
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->updateButton()V

    .line 232
    return-void
.end method

.method setFavorite(Z)V
    .registers 3

    .line 340
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iput-boolean p1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    .line 341
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x0

    goto :goto_14

    :cond_12
    const/16 p1, 0x8

    :goto_14
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 342
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->speakFavorite()V

    .line 343
    return-void
.end method

.method setThumbnail(Landroid/graphics/Bitmap;)V
    .registers 4

    .line 332
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mBitmap:Landroid/graphics/Bitmap;

    if-ne p1, v0, :cond_7

    return-void

    .line 333
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    iput-object p1, v0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mBitmap:Landroid/graphics/Bitmap;

    .line 334
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    if-eqz p1, :cond_21

    iget-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    if-eqz p1, :cond_21

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget p1, p1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mMode:I

    invoke-static {p1, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->expandVisible(II)Z

    move-result p1

    if-eqz p1, :cond_21

    const/4 p1, 0x0

    goto :goto_23

    :cond_21
    const/16 p1, 0x8

    :goto_23
    invoke-virtual {v0, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->setVisibility(I)V

    .line 335
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    invoke-virtual {p1}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->invalidate()V

    .line 336
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->updateButton()V

    .line 337
    return-void
.end method
