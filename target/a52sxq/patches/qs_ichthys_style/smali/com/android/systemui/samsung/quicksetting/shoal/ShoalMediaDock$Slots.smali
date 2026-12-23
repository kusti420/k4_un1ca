.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;
.super Ljava/lang/Object;
.source "ShoalMediaDock.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slots"
.end annotation


# instance fields
.field final actions:J

.field final appContext:Landroid/content/Context;

.field final customs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/media/session/PlaybackState$CustomAction;",
            ">;"
        }
    .end annotation
.end field

.field extra:Landroid/media/session/PlaybackState$CustomAction;

.field final kinds:[I

.field private nextCustom:I

.field final reserveNext:Z

.field final reservePrev:Z


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)V
    .registers 8

    .line 1180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1218
    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->kinds:[I

    .line 1181
    if-eqz p3, :cond_f

    invoke-virtual {p3}, Landroid/media/session/PlaybackState;->getActions()J

    move-result-wide v0

    goto :goto_11

    :cond_f
    const-wide/16 v0, 0x0

    :goto_11
    iput-wide v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->actions:J

    .line 1182
    nop

    .line 1184
    const/4 v0, 0x0

    if-eqz p3, :cond_1f

    :try_start_17
    invoke-virtual {p3}, Landroid/media/session/PlaybackState;->getCustomActions()Ljava/util/List;

    move-result-object p3
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_1c

    goto :goto_20

    .line 1185
    :catchall_1c
    move-exception p3

    move-object p3, v0

    goto :goto_21

    .line 1184
    :cond_1f
    move-object p3, v0

    .line 1186
    :goto_20
    nop

    .line 1187
    :goto_21
    if-eqz p3, :cond_24

    goto :goto_29

    :cond_24
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    :goto_29
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->customs:Ljava/util/List;

    .line 1188
    nop

    .line 1190
    :try_start_2c
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getExtras()Landroid/os/Bundle;

    move-result-object p3
    :try_end_30
    .catchall {:try_start_2c .. :try_end_30} :catchall_31

    .line 1192
    goto :goto_33

    .line 1191
    :catchall_31
    move-exception p3

    move-object p3, v0

    .line 1193
    :goto_33
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p3, :cond_41

    const-string v3, "android.media.playback.ALWAYS_RESERVE_SPACE_FOR.ACTION_SKIP_TO_PREVIOUS"

    invoke-virtual {p3, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_41

    move v3, v1

    goto :goto_42

    :cond_41
    move v3, v2

    :goto_42
    iput-boolean v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->reservePrev:Z

    .line 1194
    if-eqz p3, :cond_4f

    const-string v3, "android.media.playback.ALWAYS_RESERVE_SPACE_FOR.ACTION_SKIP_TO_NEXT"

    invoke-virtual {p3, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    if-eqz p3, :cond_4f

    goto :goto_50

    :cond_4f
    move v1, v2

    :goto_50
    iput-boolean v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->reserveNext:Z

    .line 1195
    nop

    .line 1197
    :try_start_53
    invoke-virtual {p2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0
    :try_end_5b
    .catchall {:try_start_53 .. :try_end_5b} :catchall_5c

    .line 1199
    goto :goto_5d

    .line 1198
    :catchall_5c
    move-exception p1

    .line 1200
    :goto_5d
    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->appContext:Landroid/content/Context;

    .line 1201
    return-void
.end method

.method static of(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;Z)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;
    .registers 12

    .line 1204
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;-><init>(Landroid/content/Context;Landroid/media/session/MediaController;Landroid/media/session/PlaybackState;)V

    .line 1205
    iget-wide p0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->actions:J

    const-wide/16 v1, 0x0

    cmp-long p0, p0, v1

    const/4 p1, 0x0

    const/4 p2, 0x1

    if-eqz p0, :cond_11

    move p0, p2

    goto :goto_12

    :cond_11
    move p0, p1

    .line 1206
    :goto_12
    if-eqz p0, :cond_20

    iget-wide v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->actions:J

    const-wide/16 v5, 0x10

    and-long/2addr v3, v5

    cmp-long v3, v3, v1

    if-eqz v3, :cond_1e

    goto :goto_20

    :cond_1e
    move v3, p1

    goto :goto_21

    :cond_20
    :goto_20
    move v3, p2

    .line 1207
    :goto_21
    if-eqz p0, :cond_2f

    iget-wide v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->actions:J

    const-wide/16 v6, 0x20

    and-long/2addr v4, v6

    cmp-long p0, v4, v1

    if-eqz p0, :cond_2d

    goto :goto_2f

    :cond_2d
    move p0, p1

    goto :goto_30

    :cond_2f
    :goto_2f
    move p0, p2

    .line 1208
    :goto_30
    iget-object v1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->customs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-boolean v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->reservePrev:Z

    invoke-static {v3, v1, p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->slot(ZIIZ)I

    move-result v1

    .line 1209
    const/4 v2, 0x2

    if-ne v1, v2, :cond_44

    iget v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->nextCustom:I

    add-int/2addr v3, p2

    iput v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->nextCustom:I

    .line 1210
    :cond_44
    iget-object v3, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->customs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget v4, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->nextCustom:I

    iget-boolean v5, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->reserveNext:Z

    invoke-static {p0, v3, v4, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaMath;->slot(ZIIZ)I

    move-result p0

    .line 1211
    if-ne p0, v2, :cond_59

    iget v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->nextCustom:I

    add-int/2addr v2, p2

    iput v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->nextCustom:I

    .line 1212
    :cond_59
    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->kinds:[I

    aput v1, v2, p1

    .line 1213
    iget-object p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->kinds:[I

    aput p0, p1, p2

    .line 1214
    if-eqz p3, :cond_79

    iget p0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->nextCustom:I

    iget-object p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->customs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge p0, p1, :cond_79

    iget-object p0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->customs:Ljava/util/List;

    iget p1, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->nextCustom:I

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/session/PlaybackState$CustomAction;

    iput-object p0, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->extra:Landroid/media/session/PlaybackState$CustomAction;

    .line 1215
    :cond_79
    return-object v0
.end method


# virtual methods
.method apply(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;IILjava/lang/String;)V
    .registers 8

    .line 1222
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->kinds:[I

    aget v0, v0, p3

    .line 1223
    const/4 v1, 0x0

    iput-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    .line 1224
    iput-object v1, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    .line 1225
    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_4c

    .line 1240
    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setGlyph(I)V

    .line 1241
    invoke-virtual {p1, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1242
    invoke-virtual {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 1243
    invoke-virtual {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setUsable(Z)V

    goto :goto_47

    .line 1237
    :pswitch_1b
    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 1238
    goto :goto_47

    .line 1233
    :pswitch_20
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->customs:Ljava/util/List;

    if-nez p3, :cond_26

    :cond_24
    move v1, v2

    goto :goto_2d

    :cond_26
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->kinds:[I

    aget p3, p3, v2

    const/4 p4, 0x2

    if-ne p3, p4, :cond_24

    :goto_2d
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/media/session/PlaybackState$CustomAction;

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->applyCustom(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;Landroid/media/session/PlaybackState$CustomAction;)V

    .line 1234
    invoke-virtual {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 1235
    goto :goto_47

    .line 1227
    :pswitch_3a
    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setGlyph(I)V

    .line 1228
    invoke-virtual {p1, p4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1229
    invoke-virtual {p1, v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setVisibility(I)V

    .line 1230
    invoke-virtual {p1, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setUsable(Z)V

    .line 1231
    nop

    .line 1246
    :goto_47
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->invalidate()V

    .line 1247
    return-void

    nop

    :pswitch_data_4c
    .packed-switch 0x1
        :pswitch_3a
        :pswitch_20
        :pswitch_1b
    .end packed-switch
.end method

.method applyCustom(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;Landroid/media/session/PlaybackState$CustomAction;)V
    .registers 6

    .line 1250
    invoke-virtual {p2}, Landroid/media/session/PlaybackState$CustomAction;->getAction()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->custom:Ljava/lang/String;

    .line 1251
    nop

    .line 1253
    const/4 v0, 0x0

    :try_start_8
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->appContext:Landroid/content/Context;

    if-eqz v1, :cond_1d

    invoke-virtual {p2}, Landroid/media/session/PlaybackState$CustomAction;->getIcon()I

    move-result v1

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$Slots;->appContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/media/session/PlaybackState$CustomAction;->getIcon()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1
    :try_end_1c
    .catchall {:try_start_8 .. :try_end_1c} :catchall_1f

    goto :goto_1e

    .line 1255
    :cond_1d
    move-object v1, v0

    :goto_1e
    goto :goto_21

    .line 1254
    :catchall_1f
    move-exception v1

    move-object v1, v0

    .line 1256
    :goto_21
    if-eqz v1, :cond_27

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_27
    iput-object v0, p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->icon:Landroid/graphics/drawable/Drawable;

    .line 1257
    invoke-virtual {p2}, Landroid/media/session/PlaybackState$CustomAction;->getName()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1258
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->setUsable(Z)V

    .line 1259
    invoke-virtual {p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalMediaDock$GlyphButton;->invalidate()V

    .line 1260
    return-void
.end method
