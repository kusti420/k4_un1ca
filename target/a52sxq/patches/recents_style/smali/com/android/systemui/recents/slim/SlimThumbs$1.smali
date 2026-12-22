.class Lcom/android/systemui/recents/slim/SlimThumbs$1;
.super Ljava/util/LinkedHashMap;
.source "SlimThumbs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimThumbs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/Integer;",
        "Lcom/android/systemui/recents/slim/SlimThumbs$Entry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(IFZ)V
    .registers 4

    .line 61
    invoke-direct {p0, p1, p2, p3}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Lcom/android/systemui/recents/slim/SlimThumbs$Entry;",
            ">;)Z"
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/android/systemui/recents/slim/SlimThumbs$1;->size()I

    move-result v0

    const/16 v1, 0x14

    if-gt v0, v1, :cond_a

    const/4 p1, 0x0

    return p1

    .line 65
    :cond_a
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->bitmap:Landroid/graphics/Bitmap;

    .line 66
    const/4 p1, 0x1

    return p1
.end method
