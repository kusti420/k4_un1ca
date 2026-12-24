.class abstract Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;
.super Landroid/widget/LinearLayout;
.source "ShoalEditView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "Page"
.end annotation


# instance fields
.field final content:Landroid/widget/LinearLayout;

.field final scroll:Landroid/widget/ScrollView;

.field selected:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

.field final tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;


# direct methods
.method constructor <init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V
    .registers 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1211
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    .line 1212
    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1213
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->setOrientation(I)V

    .line 1214
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->setClipChildren(Z)V

    .line 1215
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->scroll:Landroid/widget/ScrollView;

    .line 1216
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1217
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->scroll:Landroid/widget/ScrollView;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 1218
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setClipChildren(Z)V

    .line 1219
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->content:Landroid/widget/LinearLayout;

    .line 1220
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1221
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1222
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 1224
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v2

    .line 1225
    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->content:Landroid/widget/LinearLayout;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {p1, v4}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {p1, v5}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v5

    invoke-virtual {v3, v2, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1226
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->scroll:Landroid/widget/ScrollView;

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->content:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1228
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v5, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, v2, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1233
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->scroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1239
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-direct {v1, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    .line 1243
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1244
    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 1245
    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1246
    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->tray:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Tray;

    invoke-virtual {p0, p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1247
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/view/View;IIIIIIII)V
    .registers 9

    .line 1234
    nop

    .line 1235
    new-instance p5, Landroid/graphics/Rect;

    sub-int/2addr p3, p1

    add-int/lit16 p3, p3, 0x4000

    sub-int/2addr p4, p2

    const/16 p1, -0x4000

    invoke-direct {p5, p1, p1, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1236
    invoke-virtual {p0}, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p5, p1}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19

    invoke-virtual {p0, p5}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 1237
    :cond_19
    return-void
.end method


# virtual methods
.method add(Landroid/view/View;II)V
    .registers 6

    .line 1250
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1251
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    int-to-float p3, p3

    invoke-static {p2, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$mpx(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;F)I

    move-result p2

    iput p2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1252
    iget-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->content:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1253
    return-void
.end method

.method bounds(Landroid/view/View;)Landroid/graphics/RectF;
    .registers 3

    .line 1282
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {p1, v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts;->boundsIn(Landroid/view/View;Landroid/view/View;)Landroid/graphics/RectF;

    move-result-object p1

    return-object p1
.end method

.method abstract dragEnded()V
.end method

.method abstract drop()V
.end method

.method abstract hover(FF)V
.end method

.method synthetic lambda$tileView$0$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Page(Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    .line 1297
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->onTrayClick(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$tileView$1$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Page(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;Ljava/lang/String;Landroid/view/View;)Z
    .registers 5

    .line 1299
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/4 v0, 0x1

    invoke-virtual {p3, p1, p2, v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->beginDrag(Landroid/view/View;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)V

    .line 1300
    return v0
.end method

.method synthetic lambda$tileView$2$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Page(Ljava/lang/String;Landroid/view/View;)V
    .registers 3

    .line 1303
    invoke-virtual {p0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->onTileClick(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$tileView$3$com-android-systemui-samsung-quicksetting-shoal-ShoalEditView$Page(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;Ljava/lang/String;Landroid/view/View;)Z
    .registers 5

    .line 1305
    iget-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    const/4 v0, 0x0

    invoke-virtual {p3, p1, p2, v0, p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->beginDrag(Landroid/view/View;Ljava/lang/String;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;)V

    .line 1306
    const/4 p1, 0x1

    return p1
.end method

.method onAddDragStart()V
    .registers 1

    .line 1269
    return-void
.end method

.method onDragStart()V
    .registers 2

    .line 1273
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->selected:Ljava/lang/String;

    .line 1274
    return-void
.end method

.method onTileClick(Ljava/lang/String;)V
    .registers 3

    .line 1277
    if-eqz p1, :cond_b

    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->selected:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const/4 p1, 0x0

    :cond_b
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->selected:Ljava/lang/String;

    .line 1278
    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->render()V

    .line 1279
    return-void
.end method

.method abstract onTrayClick(Ljava/lang/String;)V
.end method

.method abstract render()V
.end method

.method abstract restyle()V
.end method

.method tileView(Ljava/util/HashMap;Ljava/lang/String;I)Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;",
            ">;",
            "Ljava/lang/String;",
            "I)",
            "Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;"
        }
    .end annotation

    .line 1287
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    .line 1288
    iget-object v1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetbySpec(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    .line 1289
    if-nez v1, :cond_22

    .line 1290
    new-instance v1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    invoke-direct {v1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;-><init>(Ljava/lang/String;)V

    .line 1291
    iget-object v2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    invoke-static {v2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->-$$Nest$fgetbySpec(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;)Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1293
    :cond_22
    if-eqz v0, :cond_28

    iget-object v2, v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->tile:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;

    if-eq v2, v1, :cond_5d

    .line 1294
    :cond_28
    new-instance v0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;

    invoke-virtual {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;->this$0:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;

    iget-object v3, v3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView;->pal:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;

    invoke-direct {v0, v2, p3, v1, v3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;-><init>(Landroid/content/Context;ILcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTiles$Tile;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditParts$Pal;)V

    .line 1295
    nop

    .line 1296
    const/4 v1, 0x2

    if-ne p3, v1, :cond_4a

    .line 1297
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda0;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1298
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda1;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_5a

    .line 1303
    :cond_4a
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda2;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1304
    new-instance p3, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0, v0, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page$$ExternalSyntheticLambda3;-><init>(Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditView$Page;Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1309
    :goto_5a
    invoke-virtual {p1, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1311
    :cond_5d
    invoke-virtual {v0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditTileView;->syncTile()V

    .line 1312
    return-object v0
.end method
