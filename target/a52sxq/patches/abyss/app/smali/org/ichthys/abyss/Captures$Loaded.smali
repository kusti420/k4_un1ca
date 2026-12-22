.class final Lorg/ichthys/abyss/Captures$Loaded;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/Captures;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Loaded"
.end annotation


# instance fields
.field final error:Z

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;"
        }
    .end annotation
.end field

.field final source:[B


# direct methods
.method constructor <init>([BLjava/util/List;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/Captures$Item;",
            ">;Z)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/Captures$Loaded;->source:[B

    iput-object p2, p0, Lorg/ichthys/abyss/Captures$Loaded;->items:Ljava/util/List;

    iput-boolean p3, p0, Lorg/ichthys/abyss/Captures$Loaded;->error:Z

    return-void
.end method
