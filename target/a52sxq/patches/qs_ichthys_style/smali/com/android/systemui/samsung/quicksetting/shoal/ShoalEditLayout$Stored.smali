.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;
.super Ljava/lang/Object;
.source "ShoalEditLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Stored"
.end annotation


# instance fields
.field final big:Ljava/lang/String;

.field final junctions:Ljava/lang/String;

.field final quick:Ljava/lang/String;

.field final quickOnly:Ljava/lang/String;

.field final tiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 251
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 252
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->tiles:Ljava/util/List;

    .line 253
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->big:Ljava/lang/String;

    .line 254
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->junctions:Ljava/lang/String;

    .line 255
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->quick:Ljava/lang/String;

    .line 256
    iput-object p5, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalEditLayout$Stored;->quickOnly:Ljava/lang/String;

    .line 257
    return-void
.end method
