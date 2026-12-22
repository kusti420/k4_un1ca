.class final Lorg/ichthys/abyss/Captures$Item;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/Captures;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final end:I

.field final kind:Ljava/lang/String;

.field final line:Ljava/lang/String;

.field final owner:Ljava/lang/String;

.field final start:I

.field final tsMs:J


# direct methods
.method constructor <init>(IILjava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/ichthys/abyss/Captures$Item;->start:I

    iput p2, p0, Lorg/ichthys/abyss/Captures$Item;->end:I

    iput-object p3, p0, Lorg/ichthys/abyss/Captures$Item;->kind:Ljava/lang/String;

    iput-object p4, p0, Lorg/ichthys/abyss/Captures$Item;->line:Ljava/lang/String;

    iput-wide p5, p0, Lorg/ichthys/abyss/Captures$Item;->tsMs:J

    iput-object p7, p0, Lorg/ichthys/abyss/Captures$Item;->owner:Ljava/lang/String;

    return-void
.end method
