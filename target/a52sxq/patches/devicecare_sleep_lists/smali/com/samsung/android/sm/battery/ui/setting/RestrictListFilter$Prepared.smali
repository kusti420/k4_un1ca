.class final Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;
.super Ljava/util/ArrayList;
.source "RestrictListFilter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Prepared"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final context:Landroid/content/Context;

.field final converted:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final type:I


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .registers 4

    .line 253
    invoke-direct {p0, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 250
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->converted:Ljava/util/HashMap;

    .line 254
    iput-object p1, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->context:Landroid/content/Context;

    .line 255
    iput p2, p0, Lcom/samsung/android/sm/battery/ui/setting/RestrictListFilter$Prepared;->type:I

    .line 256
    return-void
.end method
