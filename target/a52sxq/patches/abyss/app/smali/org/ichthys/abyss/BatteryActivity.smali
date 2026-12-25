.class public final Lorg/ichthys/abyss/BatteryActivity;
.super Landroid/app/Activity;


# static fields
.field private static final CARE:Ljava/lang/String; = "com.samsung.android.lool"


# instance fields
.field private body:Landroid/widget/LinearLayout;

.field private capped:Z

.field private cardColor:I

.field private design:Z

.field private pad:I

.field private period:Lorg/ichthys/abyss/BatteryPeriod;

.field private rowStyle:I

.field private samsung:Landroid/content/Context;

.field private scale:D

.field private scroll:Landroid/widget/ScrollView;

.field private selected:J

.field private skipped:Z


# direct methods
.method public static synthetic $r8$lambda$4SA4h7HXKxbwv8vW0S8boZ7U5RQ(Lorg/ichthys/abyss/BatteryActivity;Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/BatteryActivity;->lambda$show$1(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$P_mXbxynE64bwLCVY9lK7--P_64(Lorg/ichthys/abyss/BatteryActivity;ILandroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/BatteryActivity;->lambda$show$0(ILandroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cqY4rqx3WfX2xxY9iyTTs_1B8ZA(Lorg/ichthys/abyss/BatteryActivity;Lorg/ichthys/abyss/BatteryPeriod;Z)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/BatteryActivity;->lambda$load$0(Lorg/ichthys/abyss/BatteryPeriod;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$spC33OrjT1xEJPZHc37YVj7oJ6c(Lorg/ichthys/abyss/BatteryActivity;JJ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/ichthys/abyss/BatteryActivity;->lambda$onCreate$1(JJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$yjlUdwCfUTsQrCCo3ueQMBxHsLI(Lorg/ichthys/abyss/BatteryActivity;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/BatteryActivity;->lambda$header$0(Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private dim(Ljava/lang/String;I)I
    .registers 6

    iget-object v0, p0, Lorg/ichthys/abyss/BatteryActivity;->samsung:Landroid/content/Context;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "com.samsung.android.lool"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1d

    iget-object p0, p0, Lorg/ichthys/abyss/BatteryActivity;->samsung:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_1d
    int-to-float p1, p2

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private header()V
    .registers 6

    new-instance v0, Landroid/widget/Button;

    const v1, 0x101032b

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const v1, 0x7f04009c

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(I)V

    new-instance v1, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda5;-><init>(Lorg/ichthys/abyss/BatteryActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    const/4 v3, -0x2

    invoke-virtual {v1, v0, v3, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    const v0, 0x7f040123

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "SMWinset.List.Text"

    const/16 v3, 0x16

    invoke-direct {p0, v0, v1, v3}, Lorg/ichthys/abyss/BatteryActivity;->label(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x7f030001

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/BatteryActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const-string v3, "app_usage_detail_category_container_min_height"

    const/16 v4, 0x28

    invoke-direct {p0, v3, v4}, Lorg/ichthys/abyss/BatteryActivity;->dim(Ljava/lang/String;I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v3, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, v1, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget v1, p0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    iget v1, p0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    div-int/lit8 v2, v1, 0x2

    invoke-virtual {v0, v4, v2, v4, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p0, p0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private label(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 8

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    int-to-float p3, p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object p3, p0, Lorg/ichthys/abyss/BatteryActivity;->samsung:Landroid/content/Context;

    const/4 v1, 0x0

    if-eqz p3, :cond_25

    invoke-virtual {p3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const-string v2, "style"

    const-string v3, "com.samsung.android.lool"

    invoke-virtual {p3, p2, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-eqz p2, :cond_25

    :try_start_1c
    new-instance p3, Landroid/widget/TextView;

    iget-object p0, p0, Lorg/ichthys/abyss/BatteryActivity;->samsung:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-direct {p3, p0, v1, v2, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_24} :catch_25

    move-object v0, p3

    :catch_25
    :cond_25
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, 0x7fffffff

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-object v0
.end method

.method private synthetic lambda$header$0(Landroid/view/View;)V
    .registers 2

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->finish()V

    return-void
.end method

.method private synthetic lambda$load$0(Lorg/ichthys/abyss/BatteryPeriod;Z)V
    .registers 9

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_8c

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_8c

    :cond_e
    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "expected_mah"

    iget-wide v2, p1, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v0

    iget-wide v2, p1, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    cmpl-double v0, v0, v2

    if-nez v0, :cond_7e

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "expected_duration_ms"

    iget-wide v2, p1, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v0

    iget-wide v2, p1, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_33

    goto :goto_7e

    :cond_33
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_3e

    iget-boolean p2, p1, Lorg/ichthys/abyss/BatteryPeriod;->invalid:Z

    if-eqz p2, :cond_3c

    goto :goto_3e

    :cond_3c
    move p2, v0

    goto :goto_3f

    :cond_3e
    :goto_3e
    move p2, v1

    :goto_3f
    iput-boolean p2, p0, Lorg/ichthys/abyss/BatteryActivity;->skipped:Z

    iput-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    iget-wide p1, p1, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    iget-wide v2, p0, Lorg/ichthys/abyss/BatteryActivity;->scale:D

    mul-double/2addr p1, v2

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    cmpl-double p1, p1, v2

    if-lez p1, :cond_57

    iget-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    iget-wide p1, p1, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    div-double/2addr v2, p1

    iput-wide v2, p0, Lorg/ichthys/abyss/BatteryActivity;->scale:D

    iput-boolean v1, p0, Lorg/ichthys/abyss/BatteryActivity;->capped:Z

    :cond_57
    move p1, v0

    :goto_58
    iget-object p2, p0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    iget-object p2, p2, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_7a

    iget-object p2, p0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    iget-object p2, p2, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/ichthys/abyss/BatteryPeriod;

    iget-wide v2, p2, Lorg/ichthys/abyss/BatteryPeriod;->start:J

    iget-wide v4, p0, Lorg/ichthys/abyss/BatteryActivity;->selected:J

    cmp-long p2, v2, v4

    if-nez p2, :cond_77

    add-int/lit8 v0, p1, 0x1

    goto :goto_7a

    :cond_77
    add-int/lit8 p1, p1, 0x1

    goto :goto_58

    :cond_7a
    :goto_7a
    invoke-direct {p0, v0}, Lorg/ichthys/abyss/BatteryActivity;->show(I)V

    return-void

    :cond_7e
    :goto_7e
    iget-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-direct {p0}, Lorg/ichthys/abyss/BatteryActivity;->header()V

    const p1, 0x7f040120

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_8c
    :goto_8c
    return-void
.end method

.method static synthetic lambda$onCreate$0(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method private synthetic lambda$onCreate$1(JJ)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/ichthys/abyss/BatteryActivity;->load(JJ)V

    return-void
.end method

.method private synthetic lambda$show$0(ILandroid/view/View;)V
    .registers 7

    iget-object p2, p0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    iget-object p2, p2, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x1

    add-int/2addr p2, v0

    new-array v1, p2, [Ljava/lang/String;

    iget-object v2, p0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    invoke-direct {p0, v2}, Lorg/ichthys/abyss/BatteryActivity;->title(Lorg/ichthys/abyss/BatteryPeriod;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    :goto_15
    if-ge v0, p2, :cond_2c

    iget-object v2, p0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    iget-object v2, v2, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    add-int/lit8 v3, v0, -0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/BatteryPeriod;

    invoke-direct {p0, v2}, Lorg/ichthys/abyss/BatteryActivity;->title(Lorg/ichthys/abyss/BatteryPeriod;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_2c
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f040111

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda4;-><init>(Lorg/ichthys/abyss/BatteryActivity;)V

    invoke-virtual {p2, v1, p1, v0}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private synthetic lambda$show$1(Landroid/content/DialogInterface;I)V
    .registers 3

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    invoke-direct {p0, p2}, Lorg/ichthys/abyss/BatteryActivity;->show(I)V

    return-void
.end method

.method private load(JJ)V
    .registers 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/abyss/out"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lorg/ichthys/abyss/Enter;->state()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lorg/ichthys/abyss/BatterySession;->read(Ljava/io/File;Ljava/lang/String;Ljava/util/List;)Z

    move-result v1

    invoke-static {v0, p1, p2, p3, p4}, Lorg/ichthys/abyss/BatteryPeriod;->of(Ljava/util/List;JJ)Lorg/ichthys/abyss/BatteryPeriod;

    move-result-object p1

    new-instance p2, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0, p1, v1}, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda3;-><init>(Lorg/ichthys/abyss/BatteryActivity;Lorg/ichthys/abyss/BatteryPeriod;Z)V

    invoke-virtual {p0, p2}, Lorg/ichthys/abyss/BatteryActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadLayout()V
    .registers 6

    const-string v0, "com.samsung.android.lool"

    const v1, 0x7f010003

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/BatteryActivity;->getColor(I)I

    move-result v1

    iput v1, p0, Lorg/ichthys/abyss/BatteryActivity;->cardColor:I

    iget-object v1, p0, Lorg/ichthys/abyss/BatteryActivity;->samsung:Landroid/content/Context;

    if-nez v1, :cond_10

    goto :goto_6f

    :cond_10
    :try_start_10
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "winset_content_background_color_theme"

    const-string v3, "color"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_26

    iget-object v3, p0, Lorg/ichthys/abyss/BatteryActivity;->samsung:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->getColor(I)I

    move-result v2

    iput v2, p0, Lorg/ichthys/abyss/BatteryActivity;->cardColor:I

    :cond_26
    const-string v2, "app_usage_detail_fragment"

    const-string v3, "layout"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    const-string v3, "AppUsageDetailContainerStyle.Item"

    const-string v4, "style"

    invoke-virtual {v1, v3, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v2, :cond_6f

    if-nez v0, :cond_3b

    goto :goto_6f

    :cond_3b
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getLayout(I)Landroid/content/res/XmlResourceParser;

    move-result-object v1
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_3f} :catch_6f
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_3f} :catch_6f
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_10 .. :try_end_3f} :catch_6f

    :cond_3f
    :try_start_3f
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->next()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_5d

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3f

    const-string v2, "RelativeLayout"

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->getStyleAttribute()I

    move-result v2

    if-ne v2, v0, :cond_3f

    iput v0, p0, Lorg/ichthys/abyss/BatteryActivity;->rowStyle:I
    :try_end_5d
    .catchall {:try_start_3f .. :try_end_5d} :catchall_63

    :cond_5d
    if-eqz v1, :cond_6f

    :try_start_5f
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_62
    .catch Ljava/lang/RuntimeException; {:try_start_5f .. :try_end_62} :catch_6f
    .catch Ljava/io/IOException; {:try_start_5f .. :try_end_62} :catch_6f
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5f .. :try_end_62} :catch_6f

    return-void

    :catchall_63
    move-exception p0

    if-eqz v1, :cond_6e

    :try_start_66
    invoke-interface {v1}, Landroid/content/res/XmlResourceParser;->close()V
    :try_end_69
    .catchall {:try_start_66 .. :try_end_69} :catchall_6a

    goto :goto_6e

    :catchall_6a
    move-exception v0

    :try_start_6b
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6e
    :goto_6e
    throw p0
    :try_end_6f
    .catch Ljava/lang/RuntimeException; {:try_start_6b .. :try_end_6f} :catch_6f
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_6f} :catch_6f
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6b .. :try_end_6f} :catch_6f

    :catch_6f
    :cond_6f
    :goto_6f
    return-void
.end method

.method private note(I)V
    .registers 2

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/BatteryActivity;->note(Ljava/lang/String;)V

    return-void
.end method

.method private note(Ljava/lang/String;)V
    .registers 5

    const-string v0, "AppUsageDetailItemKeyTextStyle"

    const/16 v1, 0xd

    invoke-direct {p0, p1, v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->label(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p1

    iget v0, p0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    div-int/lit8 v1, v0, 0x4

    div-int/lit8 v0, v0, 0x4

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v1, v2, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p0, p0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static percent(J)Ljava/lang/String;
    .registers 5

    invoke-static {}, Ljava/text/NumberFormat;->getPercentInstance()Ljava/text/NumberFormat;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setMinimumFractionDigits(I)V

    invoke-virtual {v0, v1}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    long-to-double p0, p0

    const-wide v1, 0x408f400000000000L    # 1000.0

    div-double/2addr p0, v1

    invoke-virtual {v0, p0, p1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private row(Landroid/widget/LinearLayout;Ljava/lang/String;IID)V
    .registers 14

    const/4 v0, 0x0

    :try_start_1
    iget v1, p0, Lorg/ichthys/abyss/BatteryActivity;->rowStyle:I

    if-nez v1, :cond_b

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    goto :goto_1b

    :cond_b
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lorg/ichthys/abyss/BatteryActivity;->samsung:Landroid/content/Context;

    iget v3, p0, Lorg/ichthys/abyss/BatteryActivity;->rowStyle:I

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_15} :catch_16

    goto :goto_1b

    :catch_16
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    :goto_1b
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setScreenReaderFocusable(Z)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->fontScale:F

    const v4, 0x3fa66666    # 1.3f

    cmpl-float v3, v3, v4

    if-gez v3, :cond_41

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->screenWidthDp:I

    const/16 v4, 0x168

    if-ge v3, v4, :cond_3f

    goto :goto_41

    :cond_3f
    move v3, v0

    goto :goto_42

    :cond_41
    :goto_41
    move v3, v2

    :goto_42
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v4, "app_usage_detail_item_container_min_height"

    const/16 v5, 0x20

    invoke-direct {p0, v4, v5}, Lorg/ichthys/abyss/BatteryActivity;->dim(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    iget v4, p0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    div-int/lit8 v5, v4, 0x3

    div-int/lit8 v6, v4, 0x3

    invoke-virtual {v1, v4, v5, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-wide/16 v4, 0x0

    cmpl-double v4, p5, v4

    if-lez v4, :cond_77

    invoke-static {p5, p6}, Lorg/ichthys/abyss/BatteryActivity;->time(D)Ljava/lang/String;

    move-result-object p5

    new-instance p6, Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-direct {p6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_79

    :cond_77
    const-string p5, ""

    :goto_79
    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p5, "AppUsageDetailItemKeyTextStyle"

    const/16 p6, 0xd

    invoke-direct {p0, p2, p5, p6}, Lorg/ichthys/abyss/BatteryActivity;->label(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p2

    const/4 v4, -0x2

    if-eqz v3, :cond_97

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_a1

    :cond_97
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v0, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_a1
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-eqz v3, :cond_af

    const v0, 0x800003

    goto :goto_b2

    :cond_af
    const v0, 0x800005

    :goto_b2
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    int-to-long v2, p3

    invoke-static {v2, v3}, Lorg/ichthys/abyss/BatteryActivity;->percent(J)Ljava/lang/String;

    move-result-object p3

    const-string v0, "AppUsageDetailItemValueTextStyle"

    const/16 v2, 0xf

    invoke-direct {p0, p3, v0, v2}, Lorg/ichthys/abyss/BatteryActivity;->label(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p3

    invoke-virtual {p2, p3, v4, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    int-to-double p3, p4

    const-wide/high16 v2, 0x4024000000000000L    # 10.0

    div-double/2addr p3, v2

    invoke-static {p3, p4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string p4, "%.1f mAh"

    invoke-static {p4, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3, p5, p6}, Lorg/ichthys/abyss/BatteryActivity;->label(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {p2, p0, v4, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    invoke-virtual {v1, p2, v4, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private show(I)V
    .registers 24

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v2, v0, Lorg/ichthys/abyss/BatteryActivity;->scroll:Landroid/widget/ScrollView;

    const/4 v3, 0x0

    invoke-virtual {v2, v3, v3}, Landroid/widget/ScrollView;->scrollTo(II)V

    invoke-direct {v0}, Lorg/ichthys/abyss/BatteryActivity;->header()V

    iget-boolean v2, v0, Lorg/ichthys/abyss/BatteryActivity;->skipped:Z

    if-eqz v2, :cond_1c

    const v2, 0x7f040120

    invoke-direct {v0, v2}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_1c
    iget-object v2, v0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    iget-object v2, v2, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2d

    const v1, 0x7f040113

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    return-void

    :cond_2d
    iget-object v2, v0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    if-nez v1, :cond_32

    goto :goto_3c

    :cond_32
    iget-object v2, v2, Lorg/ichthys/abyss/BatteryPeriod;->entries:Ljava/util/List;

    add-int/lit8 v4, v1, -0x1

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ichthys/abyss/BatteryPeriod;

    :goto_3c
    move-object v7, v2

    const-wide/16 v4, 0x0

    if-nez v1, :cond_43

    move-wide v8, v4

    goto :goto_45

    :cond_43
    iget-wide v8, v7, Lorg/ichthys/abyss/BatteryPeriod;->start:J

    :goto_45
    iput-wide v8, v0, Lorg/ichthys/abyss/BatteryActivity;->selected:J

    new-instance v2, Landroid/widget/Button;

    invoke-direct {v2, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-direct {v0, v7}, Lorg/ichthys/abyss/BatteryActivity;->title(Lorg/ichthys/abyss/BatteryPeriod;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setSingleLine(Z)V

    invoke-direct {v0, v7}, Lorg/ichthys/abyss/BatteryActivity;->title(Lorg/ichthys/abyss/BatteryPeriod;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  \u25be"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v6, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda2;

    invoke-direct {v6, v0, v1}, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda2;-><init>(Lorg/ichthys/abyss/BatteryActivity;I)V

    invoke-virtual {v2, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, v0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41f00000    # 30.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-boolean v2, v7, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    const v8, 0x7f040124

    const-wide/high16 v9, 0x4024000000000000L    # 10.0

    if-eqz v2, :cond_96

    invoke-virtual {v0, v8}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_a4

    :cond_96
    iget-wide v11, v7, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    iget-wide v13, v0, Lorg/ichthys/abyss/BatteryActivity;->scale:D

    mul-double/2addr v11, v13

    mul-double/2addr v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->round(D)J

    move-result-wide v11

    invoke-static {v11, v12}, Lorg/ichthys/abyss/BatteryActivity;->percent(J)Ljava/lang/String;

    move-result-object v2

    :goto_a4
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, v0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    if-nez v1, :cond_ca

    iget-wide v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    mul-double/2addr v1, v9

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-double v1, v1

    div-double/2addr v1, v9

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f mAh"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(Ljava/lang/String;)V

    :cond_ca
    iget-boolean v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->crashed:Z

    if-eqz v1, :cond_d4

    const v1, 0x7f040115

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_d4
    iget-boolean v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->clipped:Z

    if-eqz v1, :cond_de

    const v1, 0x7f040134

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_de
    iget-boolean v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->unavailable:Z

    const v2, 0x7f040110

    if-eqz v1, :cond_fe

    iget-wide v8, v7, Lorg/ichthys/abyss/BatteryPeriod;->charging:J

    cmp-long v1, v8, v4

    if-lez v1, :cond_15b

    iget-wide v3, v7, Lorg/ichthys/abyss/BatteryPeriod;->charging:J

    long-to-double v3, v3

    invoke-static {v3, v4}, Lorg/ichthys/abyss/BatteryActivity;->time(D)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/BatteryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(Ljava/lang/String;)V

    return-void

    :cond_fe
    iget-boolean v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->partial:Z

    if-eqz v1, :cond_109

    const v1, 0x7f040138

    :goto_105
    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    goto :goto_11d

    :cond_109
    iget-boolean v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->mixed:Z

    if-eqz v1, :cond_111

    const v1, 0x7f040137

    goto :goto_105

    :cond_111
    iget-boolean v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->coarse:Z

    if-eqz v1, :cond_119

    const v1, 0x7f040114

    goto :goto_105

    :cond_119
    const v1, 0x7f040117

    goto :goto_105

    :goto_11d
    iget-boolean v1, v0, Lorg/ichthys/abyss/BatteryActivity;->capped:Z

    if-eqz v1, :cond_127

    const v1, 0x7f040136

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_127
    iget-boolean v1, v0, Lorg/ichthys/abyss/BatteryActivity;->design:Z

    if-eqz v1, :cond_131

    const v1, 0x7f040135

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_131
    iget-wide v9, v7, Lorg/ichthys/abyss/BatteryPeriod;->charging:J

    cmp-long v1, v9, v4

    if-lez v1, :cond_149

    iget-wide v4, v7, Lorg/ichthys/abyss/BatteryPeriod;->charging:J

    long-to-double v4, v4

    invoke-static {v4, v5}, Lorg/ichthys/abyss/BatteryActivity;->time(D)Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/ichthys/abyss/BatteryActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(Ljava/lang/String;)V

    :cond_149
    iget-wide v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->total:D

    const-wide/16 v9, 0x0

    cmpl-double v1, v1, v9

    if-nez v1, :cond_15c

    iget-boolean v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->partial:Z

    if-nez v1, :cond_15b

    const v1, 0x7f040119

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_15b
    return-void

    :cond_15c
    const v1, 0x7f04011f

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppUsageDetailCategoryTextStyle"

    const/16 v4, 0xe

    invoke-direct {v0, v1, v2, v4}, Lorg/ichthys/abyss/BatteryActivity;->label(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    iget v4, v0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    div-int/lit8 v5, v4, 0x2

    invoke-virtual {v1, v3, v4, v3, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v4, v0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget v4, v0, Lorg/ichthys/abyss/BatteryActivity;->cardColor:I

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget v4, v0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v2, v0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    div-int/lit8 v4, v2, 0x2

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v1, v3, v4, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, v0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v2, 0x7f040118

    invoke-virtual {v0, v2}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v4, 0x7f04011e

    invoke-virtual {v0, v4}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    const v4, 0x7f04010f

    invoke-virtual {v0, v4}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    const v4, 0x7f04011b

    invoke-virtual {v0, v4}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " \u00b7 "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const v5, 0x7f040112

    invoke-virtual {v0, v5}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v19

    const v5, 0x7f040121

    invoke-virtual {v0, v5}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v0, v4}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v21

    const-string v13, "Bluetooth"

    const-string v14, "4G"

    const-string v15, "5G"

    const-string v18, "Wi-Fi"

    move-object/from16 v17, v2

    filled-new-array/range {v11 .. v21}, [Ljava/lang/String;

    move-result-object v11

    iget-wide v4, v0, Lorg/ichthys/abyss/BatteryActivity;->scale:D

    invoke-virtual {v7, v4, v5}, Lorg/ichthys/abyss/BatteryPeriod;->tenths(D)[I

    move-result-object v12

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    invoke-virtual {v7, v4, v5}, Lorg/ichthys/abyss/BatteryPeriod;->tenths(D)[I

    move-result-object v13

    move v14, v3

    :goto_201
    const/16 v2, 0xb

    if-ge v14, v2, :cond_21c

    aget v3, v12, v14

    if-nez v3, :cond_20e

    aget v2, v13, v14

    if-nez v2, :cond_20e

    goto :goto_219

    :cond_20e
    aget-object v2, v11, v14

    aget v4, v13, v14

    iget-object v5, v7, Lorg/ichthys/abyss/BatteryPeriod;->ms:[D

    aget-wide v5, v5, v14

    invoke-direct/range {v0 .. v6}, Lorg/ichthys/abyss/BatteryActivity;->row(Landroid/widget/LinearLayout;Ljava/lang/String;IID)V

    :goto_219
    add-int/lit8 v14, v14, 0x1

    goto :goto_201

    :cond_21c
    iget-object v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    const/4 v2, 0x3

    aget-wide v1, v1, v2

    iget-object v3, v7, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    const/4 v4, 0x4

    aget-wide v3, v3, v4

    add-double/2addr v1, v3

    iget-object v3, v7, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    const/4 v4, 0x5

    aget-wide v3, v3, v4

    add-double/2addr v1, v3

    cmpl-double v1, v1, v9

    if-lez v1, :cond_237

    const v1, 0x7f04011d

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_237
    iget-object v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    const/4 v2, 0x6

    aget-wide v1, v1, v2

    cmpl-double v1, v1, v9

    if-lez v1, :cond_246

    const v1, 0x7f04011a

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_246
    iget-object v1, v7, Lorg/ichthys/abyss/BatteryPeriod;->mah:[D

    const/16 v2, 0xa

    aget-wide v1, v1, v2

    cmpl-double v1, v1, v9

    if-lez v1, :cond_253

    invoke-direct {v0, v8}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    :cond_253
    const v1, 0x7f040122

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    return-void
.end method

.method private static time(D)Ljava/lang/String;
    .registers 4

    double-to-long p0, p0

    const-wide/16 v0, 0x3e8

    div-long/2addr p0, v0

    invoke-static {p0, p1}, Landroid/text/format/DateUtils;->formatElapsedTime(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private title(Lorg/ichthys/abyss/BatteryPeriod;)Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lorg/ichthys/abyss/BatteryActivity;->period:Lorg/ichthys/abyss/BatteryPeriod;

    if-ne p1, v0, :cond_c

    const v0, 0x7f040133

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_59

    :cond_c
    invoke-static {p0}, Landroid/text/format/DateFormat;->getMediumDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    iget-wide v2, p1, Lorg/ichthys/abyss/BatteryPeriod;->start:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    invoke-static {p0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_35

    const-string v2, "Hms"

    goto :goto_37

    :cond_35
    const-string v2, "hms"

    :goto_37
    invoke-static {v1, v2}, Landroid/text/format/DateFormat;->getBestDateTimePattern(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-wide v2, p1, Lorg/ichthys/abyss/BatteryPeriod;->start:J

    invoke-static {v1, v2, v3}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_59
    iget-wide v1, p1, Lorg/ichthys/abyss/BatteryPeriod;->duration:J

    long-to-double v1, v1

    invoke-static {v1, v2}, Lorg/ichthys/abyss/BatteryActivity;->time(D)Ljava/lang/String;

    move-result-object v1

    iget-boolean p1, p1, Lorg/ichthys/abyss/BatteryPeriod;->crashed:Z

    const-string v2, "  \u00b7  "

    if-eqz p1, :cond_7a

    const p1, 0x7f04011c

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/BatteryActivity;->getString(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_7c

    :cond_7a
    const-string p0, ""

    :goto_7c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 13

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/BatteryActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    invoke-virtual {v0}, Landroid/os/UserManager;->isSystemUser()Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->finish()V

    return-void

    :cond_15
    const-wide/16 v0, 0x0

    if-nez p1, :cond_1b

    move-wide v2, v0

    goto :goto_21

    :cond_1b
    const-string v2, "selected"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    :goto_21
    iput-wide v2, p0, Lorg/ichthys/abyss/BatteryActivity;->selected:J

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v2, "start_ms"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "end_ms"

    const-wide v1, 0x7fffffffffffffffL

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v7

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "percent_per_mah"

    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v0

    iput-wide v0, p0, Lorg/ichthys/abyss/BatteryActivity;->scale:D

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "share_capped"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/ichthys/abyss/BatteryActivity;->capped:Z

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "design_estimate"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/ichthys/abyss/BatteryActivity;->design:Z

    iget-wide v2, p0, Lorg/ichthys/abyss/BatteryActivity;->scale:D

    invoke-static {v2, v3}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_74

    iget-wide v2, p0, Lorg/ichthys/abyss/BatteryActivity;->scale:D

    const-wide/16 v9, 0x0

    cmpg-double p1, v2, v9

    if-gez p1, :cond_7d

    :cond_74
    const-wide v2, 0x3f96c16c16c16c17L    # 0.022222222222222223

    iput-wide v2, p0, Lorg/ichthys/abyss/BatteryActivity;->scale:D

    iput-boolean v0, p0, Lorg/ichthys/abyss/BatteryActivity;->design:Z

    :cond_7d
    :try_start_7d
    const-string p1, "com.samsung.android.lool"

    invoke-virtual {p0, p1, v1}, Lorg/ichthys/abyss/BatteryActivity;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->samsung:Landroid/content/Context;
    :try_end_85
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7d .. :try_end_85} :catch_85
    .catch Ljava/lang/SecurityException; {:try_start_7d .. :try_end_85} :catch_85

    :catch_85
    invoke-direct {p0}, Lorg/ichthys/abyss/BatteryActivity;->loadLayout()V

    const-string p1, "winset_activity_margin_horizontal"

    const/16 v2, 0x14

    invoke-direct {p0, p1, v2}, Lorg/ichthys/abyss/BatteryActivity;->dim(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Lorg/ichthys/abyss/BatteryActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result p1

    iget-object v1, p0, Lorg/ichthys/abyss/BatteryActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, p1}, Landroid/widget/ScrollView;->setLayoutDirection(I)V

    iget-object v1, p0, Lorg/ichthys/abyss/BatteryActivity;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    iget-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    iget v0, p0, Lorg/ichthys/abyss/BatteryActivity;->pad:I

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->scroll:Landroid/widget/ScrollView;

    iget-object v0, p0, Lorg/ichthys/abyss/BatteryActivity;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lorg/ichthys/abyss/BatteryActivity;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/BatteryActivity;->setContentView(Landroid/view/View;)V

    invoke-direct {p0}, Lorg/ichthys/abyss/BatteryActivity;->header()V

    const p1, 0x7f040116

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/BatteryActivity;->note(I)V

    new-instance p1, Ljava/lang/Thread;

    new-instance v3, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda1;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lorg/ichthys/abyss/BatteryActivity$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/BatteryActivity;JJ)V

    const-string p0, "AbyssEnergy"

    invoke-direct {p1, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 5

    const-string v0, "selected"

    iget-wide v1, p0, Lorg/ichthys/abyss/BatteryActivity;->selected:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
