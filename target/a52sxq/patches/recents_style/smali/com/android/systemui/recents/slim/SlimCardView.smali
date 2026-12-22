.class final Lcom/android/systemui/recents/slim/SlimCardView;
.super Landroid/widget/LinearLayout;
.source "SlimCardView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/recents/slim/SlimCardView$Host;,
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

.method static bridge synthetic -$$Nest$mshowOptions(Lcom/android/systemui/recents/slim/SlimCardView;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->showOptions()V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/systemui/recents/slim/SlimTasks$Item;Lcom/android/systemui/recents/slim/SlimTheme;ZIIZLcom/android/systemui/recents/slim/SlimCardView$Host;)V
    .registers 16

    .line 79
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 68
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    .line 80
    iput-object p2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    .line 81
    iput-object p8, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    .line 82
    iput p6, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mMode:I

    .line 83
    iput-boolean p7, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mPinning:Z

    .line 84
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p7

    .line 85
    invoke-virtual {p7}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p8

    iput p8, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mSlop:I

    .line 86
    invoke-virtual {p7}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p7

    iput p7, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mMinFling:I

    .line 87
    const/4 p7, 0x1

    invoke-virtual {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->setOrientation(I)V

    .line 93
    iget p8, p3, Lcom/android/systemui/recents/slim/SlimTheme;->card:I

    iget v1, p2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->color:I

    invoke-static {p8, v1, p4}, Lcom/android/systemui/recents/slim/SlimLogic;->cardColor(IIZ)I

    move-result p4

    .line 94
    iget p3, p3, Lcom/android/systemui/recents/slim/SlimTheme;->title:I

    invoke-static {p4, p3}, Lcom/android/systemui/recents/slim/SlimLogic;->contentColor(II)I

    move-result p3

    iput p3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    .line 95
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 96
    invoke-virtual {p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 97
    int-to-float p5, p5

    invoke-direct {p0, p5}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p5

    int-to-float p5, p5

    invoke-virtual {p3, p5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 98
    invoke-virtual {p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 99
    invoke-virtual {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->setClipToOutline(Z)V

    .line 102
    const/high16 p3, 0x40000000    # 2.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView;->setElevation(F)V

    .line 104
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 105
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p8, 0x42400000    # 48.0f

    invoke-direct {p0, p8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {p5, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, p5}, Lcom/android/systemui/recents/slim/SlimCardView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance p5, Landroid/widget/LinearLayout;

    invoke-direct {p5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    .line 108
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    invoke-virtual {p5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 109
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {p5, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 110
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, p5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance p5, Landroid/widget/FrameLayout;

    invoke-direct {p5, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 114
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v5

    invoke-direct {p0, p8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v3, Landroid/widget/ImageView;

    invoke-direct {v3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    .line 117
    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v3

    .line 118
    iget-object v4, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {v4, v3, v3, v3, v3}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 119
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 120
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, p8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v5

    invoke-direct {p0, p8}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p8

    invoke-direct {v4, v5, p8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p5, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance p8, Landroid/widget/ImageView;

    invoke-direct {p8, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p8, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    .line 122
    iget-object p8, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    const-string v3, "slim_recents_favorite"

    invoke-static {p1, v3}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p8, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 123
    new-instance p8, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x41900000    # 18.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v3

    const v5, 0x800035

    invoke-direct {p8, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 124
    const/high16 v3, -0x40000000    # -2.0f

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v3

    invoke-virtual {p8, v4, v5, v6, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 125
    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    invoke-virtual {p5, v3, p8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mStar:Landroid/widget/ImageView;

    iget-boolean p8, p2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    const/16 v3, 0x8

    if-eqz p8, :cond_10e

    move p8, v0

    goto :goto_10f

    :cond_10e
    move p8, v3

    :goto_10f
    invoke-virtual {p5, p8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 127
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    new-instance p8, Lcom/android/systemui/recents/slim/SlimCardView$1;

    invoke-direct {p8, p0}, Lcom/android/systemui/recents/slim/SlimCardView$1;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {p5, p8}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 139
    new-instance p5, Landroid/widget/TextView;

    invoke-direct {p5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    .line 140
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->bindHeader()V

    .line 141
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    iget p8, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-virtual {p5, p8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 142
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    iget-object p8, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    invoke-virtual {p8}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p8

    invoke-static {p8, p7}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p7

    invoke-virtual {p5, p7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 143
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    const/4 p7, 0x2

    invoke-virtual {p5, p7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 144
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    sget-object p7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p5, p7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 145
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    invoke-virtual {p5, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 146
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    const/high16 p7, 0x40400000    # 3.0f

    invoke-direct {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p8

    invoke-direct {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v1

    invoke-direct {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v4

    invoke-direct {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p7

    invoke-virtual {p5, p8, v1, v4, p7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    iget-object p7, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    new-instance p8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p8, v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p5, p7, p8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance p5, Landroid/widget/ImageView;

    invoke-direct {p5, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    .line 149
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    const/high16 p7, 0x40a00000    # 5.0f

    invoke-direct {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p8

    invoke-direct {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v1

    invoke-direct {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v4

    invoke-direct {p0, p7}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p7

    invoke-virtual {p5, p8, v1, v4, p7}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 150
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    sget-object p7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p5, p7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 151
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHeader:Landroid/widget/LinearLayout;

    iget-object p7, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    new-instance p8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42080000    # 34.0f

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result v1

    invoke-direct {p8, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p5, p7, p8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    new-instance p7, Lcom/android/systemui/recents/slim/SlimCardView$2;

    invoke-direct {p7, p0}, Lcom/android/systemui/recents/slim/SlimCardView$2;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {p5, p7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    new-instance p5, Landroid/widget/LinearLayout;

    invoke-direct {p5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    .line 164
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 165
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    const/16 p7, 0x11

    invoke-virtual {p5, p7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 166
    iget-object p5, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p5, p4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 167
    iget-object p4, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p4, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 168
    iget-object p4, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    new-instance p5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p5, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p3, p4, p5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    new-instance p3, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    invoke-direct {p3, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    .line 172
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p1, v2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 173
    const/high16 p3, 0x40800000    # 4.0f

    invoke-direct {p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p4

    invoke-direct {p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p5

    invoke-direct {p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p7

    invoke-direct {p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView;->dp(F)I

    move-result p3

    invoke-virtual {p1, p4, p5, p7, p3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 174
    iget-object p3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    invoke-virtual {p0, p3, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget p1, p2, Lcom/android/systemui/recents/slim/SlimTasks$Item;->state:I

    invoke-static {p1, p6}, Lcom/android/systemui/recents/slim/SlimLogic;->isExpanded(II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    .line 177
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->updateButton()V

    .line 178
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    invoke-virtual {p1, v3}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->setVisibility(I)V

    .line 180
    new-instance p1, Lcom/android/systemui/recents/slim/SlimCardView$3;

    invoke-direct {p1, p0}, Lcom/android/systemui/recents/slim/SlimCardView$3;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    new-instance p1, Lcom/android/systemui/recents/slim/SlimCardView$4;

    invoke-direct {p1, p0}, Lcom/android/systemui/recents/slim/SlimCardView$4;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 201
    return-void
.end method

.method private addOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 4

    .line 377
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/recents/slim/SlimCardView;->option(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object p1

    new-instance p2, Lcom/android/systemui/recents/slim/SlimCardView$8;

    invoke-direct {p2, p0, p3}, Lcom/android/systemui/recents/slim/SlimCardView$8;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 392
    return-void
.end method

.method private addSplitOption()V
    .registers 3

    .line 399
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Split screen. Tap, or drag onto another app"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "slim_recents_multiwindow"

    invoke-direct {p0, v1, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->option(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageView;

    move-result-object v0

    .line 400
    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView$9;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimCardView$9;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 440
    return-void
.end method

.method private beginDrag()V
    .registers 3

    .line 454
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 455
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->cancelLongPress()V

    .line 456
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->cancelLongPress()V

    .line 457
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->setPressed(Z)V

    .line 458
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_1c

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 459
    :cond_1c
    return-void
.end method

.method private bindHeader()V
    .registers 5

    .line 204
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 205
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->icon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 206
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mIcon:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "%s. Touch and hold to add to or remove from favourites"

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

    .line 207
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-object v1, v1, Lcom/android/systemui/recents/slim/SlimTasks$Item;->label:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    return-void
.end method

.method private buttonClicked()V
    .registers 5

    .line 258
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_b

    .line 259
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->pin(Lcom/android/systemui/recents/slim/SlimCardView;)V

    goto :goto_69

    .line 260
    :cond_b
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_14

    .line 261
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->showOptions()V

    goto :goto_69

    .line 262
    :cond_14
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_69

    .line 265
    new-instance v0, Landroid/transition/Fade;

    invoke-direct {v0}, Landroid/transition/Fade;-><init>()V

    .line 266
    const-wide/16 v2, 0x96

    invoke-virtual {v0, v2, v3}, Landroid/transition/Fade;->setDuration(J)Landroid/transition/Transition;

    .line 267
    invoke-static {p0, v0}, Landroid/transition/TransitionManager;->beginDelayedTransition(Landroid/view/ViewGroup;Landroid/transition/Transition;)V

    .line 268
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    .line 269
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    invoke-interface {v0, p0, v1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->expandChanged(Lcom/android/systemui/recents/slim/SlimCardView;Z)V

    .line 270
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    if-eqz v0, :cond_41

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->hasThumbnail()Z

    move-result v0

    if-nez v0, :cond_41

    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->wantsThumbnail(Lcom/android/systemui/recents/slim/SlimCardView;)V

    .line 271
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

    .line 272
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

    .line 274
    :cond_69
    :goto_69
    return-void
.end method

.method private dp(F)I
    .registers 3

    .line 224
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

    .line 361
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

    .line 362
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    if-eqz p1, :cond_13

    move v3, v1

    goto :goto_14

    :cond_13
    move v3, v2

    :goto_14
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 363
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

    .line 364
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_30

    iget p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    if-eqz p1, :cond_30

    goto :goto_31

    :cond_30
    move v1, v2

    :goto_31
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 365
    return-void
.end method

.method private option(Ljava/lang/String;Ljava/lang/String;)Landroid/widget/ImageView;
    .registers 7

    .line 368
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 369
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-static {v1, p1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 370
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 371
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 372
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {p2, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    return-object v0
.end method

.method private releaseTracker()V
    .registers 2

    .line 532
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_c

    .line 533
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 534
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    .line 536
    :cond_c
    return-void
.end method

.method private showOptions()V
    .registers 5

    .line 304
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->optionsShown(Lcom/android/systemui/recents/slim/SlimCardView;)V

    .line 305
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 306
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "App info"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/android/systemui/recents/slim/SlimCardView$5;

    invoke-direct {v1, p0}, Lcom/android/systemui/recents/slim/SlimCardView$5;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    const-string v2, "slim_recents_app_info"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->addOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 312
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->dockable:Z

    if-eqz v0, :cond_27

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->addSplitOption()V

    .line 313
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

    .line 319
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Done"

    invoke-static {v0, v1}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "slim_recents_done"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->addOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 320
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 321
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v3}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 322
    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 323
    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v2, v3}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 324
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 325
    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimCardView;->headerVisible(Z)V

    .line 326
    return-void
.end method

.method private startsDragRaw(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 487
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownX:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownY:F

    sub-float/2addr p1, v1

    .line 488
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

    .line 445
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    if-nez v0, :cond_a

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    .line 447
    :cond_a
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 448
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/view/MotionEvent;->setLocation(FF)V

    .line 449
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 450
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 451
    return-void
.end method

.method private updateButton()V
    .registers 5

    .line 231
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iget-boolean v0, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->top:Z

    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mPinning:Z

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mMode:I

    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->hasThumbnail()Z

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->button(ZZIZ)I

    move-result v0

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    .line 232
    nop

    .line 233
    nop

    .line 234
    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    packed-switch v0, :pswitch_data_94

    const/4 v0, 0x0

    move-object v1, v0

    goto :goto_61

    .line 240
    :pswitch_1c
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "slim_recents_options"

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 241
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "Options"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 242
    goto :goto_61

    .line 236
    :pswitch_33
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "slim_recents_pin"

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 237
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "Pin this app"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 238
    goto :goto_61

    .line 244
    :pswitch_4a
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "slim_recents_expand"

    iget v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-static {v0, v1, v2}, Lcom/android/systemui/recents/slim/SlimRes;->drawable(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 245
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "Show or hide the preview"

    invoke-static {v1, v2}, Lcom/android/systemui/recents/slim/SlimText;->get(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 246
    nop

    .line 250
    :goto_61
    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 251
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 252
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

    .line 253
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButton:Landroid/widget/ImageView;

    iget v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mButtonKind:I

    if-eqz v1, :cond_8d

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_8d

    .line 254
    const/4 v1, 0x0

    goto :goto_8f

    :cond_8d
    const/16 v1, 0x8

    .line 253
    :goto_8f
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 255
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

    .line 281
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

    .line 334
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 335
    :cond_9
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->headerVisible(Z)V

    .line 336
    if-eqz p1, :cond_1c

    .line 337
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->clearAnimation()V

    .line 338
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 339
    return-void

    .line 341
    :cond_1c
    new-instance p1, Landroid/view/animation/AlphaAnimation;

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    .line 342
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/animation/AlphaAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 343
    const-wide/16 v0, 0x12c

    invoke-virtual {p1, v0, v1}, Landroid/view/animation/AlphaAnimation;->setDuration(J)V

    .line 344
    new-instance v0, Lcom/android/systemui/recents/slim/SlimCardView$7;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$7;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {p1, v0}, Landroid/view/animation/AlphaAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 356
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->startAnimation(Landroid/view/animation/Animation;)V

    .line 357
    return-void
.end method

.method isExpanded()Z
    .registers 2

    .line 277
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mExpanded:Z

    return v0
.end method

.method leave(F)V
    .registers 4

    .line 540
    iget-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    if-eqz v0, :cond_5

    return-void

    .line 541
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    .line 542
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

    new-instance v0, Lcom/android/systemui/recents/slim/SlimCardView$10;

    invoke-direct {v0, p0}, Lcom/android/systemui/recents/slim/SlimCardView$10;-><init>(Lcom/android/systemui/recents/slim/SlimCardView;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 551
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 552
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 464
    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    if-eqz v1, :cond_7

    const/4 p1, 0x1

    return p1

    .line 465
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    packed-switch v1, :pswitch_data_3c

    :pswitch_e
    goto :goto_32

    .line 473
    :pswitch_f
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->track(Landroid/view/MotionEvent;)V

    .line 474
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    if-nez v1, :cond_32

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->startsDragRaw(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_32

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->beginDrag()V

    goto :goto_32

    .line 467
    :pswitch_20
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownX:F

    .line 468
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownY:F

    .line 469
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 470
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->track(Landroid/view/MotionEvent;)V

    .line 471
    nop

    .line 479
    :cond_32
    :goto_32
    iget-boolean p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z
    :try_end_34
    .catchall {:try_start_1 .. :try_end_34} :catchall_35

    return p1

    .line 480
    :catchall_35
    move-exception p1

    .line 481
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v1, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 482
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

    .line 494
    const/4 v0, 0x0

    :try_start_1
    iget-boolean v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mLeaving:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_7

    return v2

    .line 495
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 496
    if-nez v1, :cond_1b

    .line 497
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    iput v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownX:F

    .line 498
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    iput v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownY:F

    .line 499
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 501
    :cond_1b
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->track(Landroid/view/MotionEvent;)V

    .line 502
    iget-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    const/4 v4, 0x2

    if-nez v3, :cond_2e

    if-ne v1, v4, :cond_2e

    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->startsDragRaw(Landroid/view/MotionEvent;)Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->beginDrag()V

    .line 503
    :cond_2e
    iget-boolean v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    const/4 v5, 0x3

    if-nez v3, :cond_3f

    .line 504
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    .line 505
    if-eq v1, v2, :cond_3b

    if-ne v1, v5, :cond_3e

    :cond_3b
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->releaseTracker()V

    .line 506
    :cond_3e
    return p1

    .line 508
    :cond_3f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v3, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDownX:F

    sub-float/2addr p1, v3

    .line 509
    if-ne v1, v4, :cond_59

    .line 510
    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setTranslationX(F)V

    .line 511
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->swipeAlpha(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setAlpha(F)V

    goto/16 :goto_cd

    .line 512
    :cond_59
    const/4 v3, 0x0

    const-wide/16 v6, 0x96

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    if-ne v1, v2, :cond_ad

    .line 513
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    const/16 v5, 0x3e8

    invoke-virtual {v1, v5}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 514
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    .line 515
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 516
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->releaseTracker()V

    .line 517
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

    .line 518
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

    .line 519
    :cond_ad
    if-ne v1, v5, :cond_cc

    .line 520
    iput-boolean v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mDragging:Z

    .line 521
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->releaseTracker()V

    .line 522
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

    .line 519
    :cond_cc
    :goto_cc
    nop

    .line 524
    :goto_cd
    return v2

    .line 525
    :catchall_ce
    move-exception p1

    .line 526
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mHost:Lcom/android/systemui/recents/slim/SlimCardView$Host;

    invoke-interface {v1, p1}, Lcom/android/systemui/recents/slim/SlimCardView$Host;->fail(Ljava/lang/Throwable;)V

    .line 527
    return v0
.end method

.method optionsVisible()Z
    .registers 2

    .line 329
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

.method redact(Lcom/android/systemui/recents/slim/SlimTheme;)V
    .registers 4

    .line 212
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->bindHeader()V

    .line 213
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/recents/slim/SlimCardView;->hideOptions(Z)V

    .line 214
    iget v0, p1, Lcom/android/systemui/recents/slim/SlimTheme;->card:I

    const/4 v1, 0x0

    invoke-static {v0, v1, v1}, Lcom/android/systemui/recents/slim/SlimLogic;->cardColor(IIZ)I

    move-result v0

    .line 215
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 216
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mOptions:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 217
    iget p1, p1, Lcom/android/systemui/recents/slim/SlimTheme;->title:I

    invoke-static {v0, p1}, Lcom/android/systemui/recents/slim/SlimLogic;->contentColor(II)I

    move-result p1

    iput p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    .line 218
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mName:Landroid/widget/TextView;

    iget v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mContentColor:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 219
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/android/systemui/recents/slim/SlimCardView;->setThumbnail(Landroid/graphics/Bitmap;)V

    .line 220
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->updateButton()V

    .line 221
    return-void
.end method

.method setFavorite(Z)V
    .registers 3

    .line 297
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->item:Lcom/android/systemui/recents/slim/SlimTasks$Item;

    iput-boolean p1, v0, Lcom/android/systemui/recents/slim/SlimTasks$Item;->favorite:Z

    .line 298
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

    .line 299
    return-void
.end method

.method setThumbnail(Landroid/graphics/Bitmap;)V
    .registers 4

    .line 289
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    iget-object v0, v0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mBitmap:Landroid/graphics/Bitmap;

    if-ne p1, v0, :cond_7

    return-void

    .line 290
    :cond_7
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    iput-object p1, v0, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->mBitmap:Landroid/graphics/Bitmap;

    .line 291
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

    .line 292
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimCardView;->mThumb:Lcom/android/systemui/recents/slim/SlimCardView$Thumb;

    invoke-virtual {p1}, Lcom/android/systemui/recents/slim/SlimCardView$Thumb;->invalidate()V

    .line 293
    invoke-direct {p0}, Lcom/android/systemui/recents/slim/SlimCardView;->updateButton()V

    .line 294
    return-void
.end method
