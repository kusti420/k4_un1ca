.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;
.super Ljava/lang/Object;
.source "ShoalIcons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Glyph"
.end annotation


# instance fields
.field final box:[F

.field final child:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field final inner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;

.field final outer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;

.field final retryAfter:J


# direct methods
.method constructor <init>([FLandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;J)V
    .registers 6

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-wide p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->retryAfter:J

    .line 73
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->box:[F

    .line 74
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;

    invoke-direct {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;-><init>(Landroid/graphics/drawable/Drawable;)V

    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->outer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;

    .line 75
    const/4 p1, 0x0

    if-nez p3, :cond_13

    move-object p2, p1

    goto :goto_18

    :cond_13
    new-instance p2, Ljava/lang/ref/WeakReference;

    invoke-direct {p2, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :goto_18
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->child:Ljava/lang/ref/WeakReference;

    .line 76
    if-nez p3, :cond_1d

    goto :goto_22

    :cond_1d
    new-instance p1, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;

    invoke-direct {p1, p3}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;-><init>(Landroid/graphics/drawable/Drawable;)V

    :goto_22
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->inner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;

    .line 77
    return-void
.end method


# virtual methods
.method matches(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)Z
    .registers 4

    .line 80
    iget-object v0, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->outer:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;

    invoke-virtual {v0, p1}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->matches(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->child:Ljava/lang/ref/WeakReference;

    if-nez p2, :cond_f

    if-nez p1, :cond_23

    goto :goto_21

    :cond_f
    if-eqz p1, :cond_23

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->child:Ljava/lang/ref/WeakReference;

    .line 81
    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p2, :cond_23

    iget-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$Glyph;->inner:Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;

    invoke-virtual {p1, p2}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalIcons$State;->matches(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_23

    :goto_21
    const/4 p1, 0x1

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    .line 80
    :goto_24
    return p1
.end method
