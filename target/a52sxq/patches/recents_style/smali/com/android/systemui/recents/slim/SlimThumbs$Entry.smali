.class final Lcom/android/systemui/recents/slim/SlimThumbs$Entry;
.super Ljava/lang/Object;
.source "SlimThumbs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/recents/slim/SlimThumbs;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field bitmap:Landroid/graphics/Bitmap;

.field key:J

.field final width:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    iput p1, p0, Lcom/android/systemui/recents/slim/SlimThumbs$Entry;->width:I

    .line 46
    return-void
.end method
