.class final Lcom/android/systemui/recents/slim/SlimIcons;
.super Ljava/lang/Object;
.source "SlimIcons.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "SlimRecents"


# instance fields
.field private final mBacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private mFactor:F

.field private final mFilter:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mPack:Ljava/lang/String;

.field private final mRandom:Ljava/util/Random;

.field private mRes:Landroid/content/res/Resources;

.field private mUpon:Landroid/graphics/Bitmap;


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mFilter:Ljava/util/Map;

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mBacks:Ljava/util/List;

    .line 37
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mFactor:F

    .line 39
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mRandom:Ljava/util/Random;

    .line 42
    iput-object p1, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mPack:Ljava/lang/String;

    .line 43
    return-void
.end method

.method private bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 3

    .line 111
    invoke-direct {p0, p1}, Lcom/android/systemui/recents/slim/SlimIcons;->drawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 112
    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_f

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    return-object p1
.end method

.method private compose(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 12

    .line 137
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mBacks:Ljava/util/List;

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mRandom:Ljava/util/Random;

    iget-object v2, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mBacks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 138
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 139
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 140
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 141
    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v4, v0, v5, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 142
    iget v5, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mFactor:F

    invoke-static {v0}, Lcom/android/systemui/recents/slim/SlimIcons;->opaque(Landroid/graphics/Bitmap;)Z

    move-result v0

    invoke-static {v5, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->iconPackFactor(FZ)F

    move-result v0

    .line 143
    int-to-float v5, v1

    mul-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    int-to-float v7, v2

    mul-float/2addr v7, v0

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 144
    sub-int v7, v1, v5

    const/4 v8, 0x2

    div-int/2addr v7, v8

    sub-int v9, v2, v0

    div-int/2addr v9, v8

    add-int/2addr v5, v7

    add-int/2addr v0, v9

    invoke-virtual {p1, v7, v9, v5, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 145
    invoke-virtual {p1, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 146
    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mUpon:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_65

    iget-object p1, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mUpon:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Rect;

    const/4 v5, 0x0

    invoke-direct {v0, v5, v5, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v8}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v4, p1, v6, v0, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 147
    :cond_65
    return-object v3
.end method

.method private drawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 6

    .line 105
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 106
    :cond_4
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mRes:Landroid/content/res/Resources;

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mPack:Ljava/lang/String;

    invoke-virtual {v1, p1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 107
    if-eqz p1, :cond_16

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v1, p1, v0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_16
    return-object v0
.end method

.method static load(Landroid/content/Context;Ljava/lang/String;J)Lcom/android/systemui/recents/slim/SlimIcons;
    .registers 5

    .line 47
    if-eqz p1, :cond_21

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_21

    .line 48
    :cond_d
    sget-object v0, Lcom/android/systemui/recents/slim/SlimTasks;->labels:Lcom/android/systemui/recents/slim/SlimLabelCache;

    invoke-virtual {v0, p2, p3}, Lcom/android/systemui/recents/slim/SlimLabelCache;->pack(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/recents/slim/SlimIcons;

    .line 49
    if-nez v0, :cond_20

    .line 50
    invoke-static {p0, p1}, Lcom/android/systemui/recents/slim/SlimIcons;->read(Landroid/content/Context;Ljava/lang/String;)Lcom/android/systemui/recents/slim/SlimIcons;

    move-result-object v0

    .line 51
    sget-object p0, Lcom/android/systemui/recents/slim/SlimTasks;->labels:Lcom/android/systemui/recents/slim/SlimLabelCache;

    invoke-virtual {p0, p2, p3, v0}, Lcom/android/systemui/recents/slim/SlimLabelCache;->savePack(JLjava/lang/Object;)V

    .line 53
    :cond_20
    return-object v0

    .line 47
    :cond_21
    :goto_21
    const/4 p0, 0x0

    return-object p0
.end method

.method private static opaque(Landroid/graphics/Bitmap;)Z
    .registers 7

    .line 153
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 154
    const/4 v2, 0x0

    move v3, v2

    :goto_f
    if-ge v3, v1, :cond_24

    .line 155
    invoke-virtual {p0, v3, v3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v4

    ushr-int/lit8 v4, v4, 0x18

    const/16 v5, 0x10

    if-le v4, v5, :cond_1c

    return v0

    .line 154
    :cond_1c
    div-int/lit8 v4, v1, 0x10

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v4
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_26

    add-int/2addr v3, v4

    goto :goto_f

    .line 160
    :cond_24
    nop

    .line 161
    return v2

    .line 157
    :catchall_26
    move-exception p0

    .line 159
    return v0
.end method

.method private static read(Landroid/content/Context;Ljava/lang/String;)Lcom/android/systemui/recents/slim/SlimIcons;
    .registers 11

    .line 57
    const-string v0, "icon pack "

    const-string v1, "SlimRecents"

    new-instance v2, Lcom/android/systemui/recents/slim/SlimIcons;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/systemui/recents/slim/SlimIcons;-><init>(Ljava/lang/String;)V

    .line 59
    const/4 v3, 0x0

    :try_start_e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    iget-object v4, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mPack:Ljava/lang/String;

    invoke-virtual {p0, v4}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p0

    iput-object p0, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mRes:Landroid/content/res/Resources;

    .line 60
    iget-object p0, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mRes:Landroid/content/res/Resources;

    const-string v4, "appfilter"

    const-string v5, "xml"

    iget-object v6, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mPack:Ljava/lang/String;

    invoke-virtual {p0, v4, v5, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 61
    if-nez p0, :cond_45

    .line 62
    iget-object p0, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mPack:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " has no res/xml/appfilter.xml"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    return-object v3

    .line 65
    :cond_45
    iget-object v4, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mRes:Landroid/content/res/Resources;

    invoke-virtual {v4, p0}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object p0

    .line 66
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v4

    :goto_4f
    const/4 v5, 0x1

    if-eq v4, v5, :cond_109

    .line 67
    const/4 v5, 0x2

    if-eq v4, v5, :cond_57

    goto/16 :goto_103

    .line 68
    :cond_57
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    .line 69
    const-string v5, "iconback"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_89

    .line 70
    nop

    :goto_65
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v4

    if-ge v6, v4, :cond_103

    .line 71
    invoke-interface {p0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "img"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_86

    .line 72
    invoke-interface {p0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/android/systemui/recents/slim/SlimIcons;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 73
    if-eqz v4, :cond_86

    iget-object v5, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mBacks:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 70
    :cond_86
    add-int/lit8 v6, v6, 0x1

    goto :goto_65

    .line 76
    :cond_89
    const-string v5, "iconupon"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a2

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v5

    if-lez v5, :cond_a2

    .line 77
    invoke-interface {p0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/android/systemui/recents/slim/SlimIcons;->bitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mUpon:Landroid/graphics/Bitmap;

    goto :goto_103

    .line 78
    :cond_a2
    const-string v5, "scale"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_bd

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v5
    :try_end_ae
    .catchall {:try_start_e .. :try_end_ae} :catchall_146

    if-lez v5, :cond_bd

    .line 80
    :try_start_b0
    invoke-interface {p0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    iput v4, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mFactor:F
    :try_end_ba
    .catch Ljava/lang/NumberFormatException; {:try_start_b0 .. :try_end_ba} :catch_bb
    .catchall {:try_start_b0 .. :try_end_ba} :catchall_146

    goto :goto_bc

    .line 81
    :catch_bb
    move-exception v4

    .line 83
    :goto_bc
    goto :goto_103

    .line 84
    :cond_bd
    :try_start_bd
    const-string v5, "item"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_103

    .line 85
    nop

    .line 86
    move-object v4, v3

    move-object v5, v4

    :goto_c8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v7

    if-ge v6, v7, :cond_f2

    .line 87
    const-string v7, "component"

    invoke-interface {p0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_df

    invoke-interface {p0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_ef

    .line 88
    :cond_df
    const-string v7, "drawable"

    invoke-interface {p0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ef

    invoke-interface {p0, v6}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    .line 86
    :cond_ef
    :goto_ef
    add-int/lit8 v6, v6, 0x1

    goto :goto_c8

    .line 90
    :cond_f2
    if-eqz v4, :cond_103

    if-eqz v5, :cond_103

    iget-object v6, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mFilter:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_103

    .line 91
    iget-object v6, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mFilter:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    :cond_103
    :goto_103
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v4

    goto/16 :goto_4f

    .line 95
    :cond_109
    iget-object p0, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mPack:Ljava/lang/String;

    iget-object v4, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mFilter:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v4

    iget-object v5, v2, Lcom/android/systemui/recents/slim/SlimIcons;->mBacks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v6, ": "

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " icons, "

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v4, " backs"

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_145
    .catchall {:try_start_bd .. :try_end_145} :catchall_146

    .line 97
    return-object v2

    .line 98
    :catchall_146
    move-exception p0

    .line 99
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 100
    return-object v3
.end method


# virtual methods
.method icon(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 8

    .line 118
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 119
    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mFilter:Ljava/util/Map;

    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/systemui/recents/slim/SlimLogic;->appfilterKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 120
    if-nez v1, :cond_41

    .line 121
    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 122
    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    .line 123
    :goto_2a
    if-eqz v0, :cond_41

    iget-object v1, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mFilter:Ljava/util/Map;

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/systemui/recents/slim/SlimLogic;->appfilterKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/String;

    .line 125
    :cond_41
    invoke-direct {p0, v1}, Lcom/android/systemui/recents/slim/SlimIcons;->drawable(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 126
    if-eqz v0, :cond_48

    return-object v0

    .line 127
    :cond_48
    iget-object v0, p0, Lcom/android/systemui/recents/slim/SlimIcons;->mBacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_61

    if-nez p3, :cond_53

    goto :goto_61

    .line 128
    :cond_53
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-direct {p0, p3}, Lcom/android/systemui/recents/slim/SlimIcons;->compose(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_60
    .catchall {:try_start_0 .. :try_end_60} :catchall_62

    return-object v0

    .line 127
    :cond_61
    :goto_61
    return-object p3

    .line 129
    :catchall_62
    move-exception p1

    .line 130
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "icon pack icon for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "SlimRecents"

    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 131
    return-object p3
.end method
