.class public final Lcom/samsung/android/settings/extended/picker/PickerTitles;
.super Ljava/lang/Object;
.source "PickerTitles.java"

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;


# static fields
.field private static final TAG:Ljava/lang/String; = "PickerTitles"

.field private static sLogged:Z


# instance fields
.field private final mTitle:I

.field private final mTitleFrame:I


# direct methods
.method private constructor <init>(II)V
    .registers 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput p1, p0, Lcom/samsung/android/settings/extended/picker/PickerTitles;->mTitle:I

    .line 25
    iput p2, p0, Lcom/samsung/android/settings/extended/picker/PickerTitles;->mTitleFrame:I

    return-void
.end method

.method private static logOnce(Ljava/lang/String;)V
    .registers 2

    .line 61
    sget-boolean v0, Lcom/samsung/android/settings/extended/picker/PickerTitles;->sLogged:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 62
    sput-boolean v0, Lcom/samsung/android/settings/extended/picker/PickerTitles;->sLogged:Z

    .line 63
    const-string v0, "PickerTitles"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static wrap(Landroidx/recyclerview/widget/RecyclerView;)V
    .registers 7

    .line 29
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "title"

    const-string v4, "id"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1c

    .line 32
    const-string p0, "no id/title, app names stay on one line"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/picker/PickerTitles;->logOnce(Ljava/lang/String;)V

    return-void

    .line 35
    :cond_1c
    new-instance v2, Lcom/samsung/android/settings/extended/picker/PickerTitles;

    .line 36
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v5, "title_frame"

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v5, v4, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-direct {v2, v1, v0}, Lcom/samsung/android/settings/extended/picker/PickerTitles;-><init>(II)V

    .line 37
    invoke-virtual {p0, v2}, Landroidx/recyclerview/widget/RecyclerView;->addOnChildAttachStateChangeListener(Landroidx/recyclerview/widget/RecyclerView$OnChildAttachStateChangeListener;)V

    const/4 v0, 0x0

    .line 38
    :goto_33
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_43

    .line 39
    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/samsung/android/settings/extended/picker/PickerTitles;->onChildViewAttachedToWindow(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    :cond_43
    return-void
.end method


# virtual methods
.method public onChildViewAttachedToWindow(Landroid/view/View;)V
    .registers 4

    .line 45
    iget v0, p0, Lcom/samsung/android/settings/extended/picker/PickerTitles;->mTitle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 46
    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_1a

    .line 47
    check-cast v0, Landroid/widget/TextView;

    const/4 p0, 0x0

    .line 48
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 p0, 0x2

    .line 49
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 50
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-void

    .line 51
    :cond_1a
    iget p0, p0, Lcom/samsung/android/settings/extended/picker/PickerTitles;->mTitleFrame:I

    if-eqz p0, :cond_29

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_29

    .line 53
    const-string p0, "row without a title view, its name stays on one line"

    invoke-static {p0}, Lcom/samsung/android/settings/extended/picker/PickerTitles;->logOnce(Ljava/lang/String;)V

    :cond_29
    return-void
.end method

.method public onChildViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method
