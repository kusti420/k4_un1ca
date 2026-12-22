.class final Lorg/ichthys/abyss/ModulePackage$Entry;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModulePackage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field final data:[B

.field final executable:Z

.field final path:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Z[B)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModulePackage$Entry;->path:Ljava/lang/String;

    iput-boolean p2, p0, Lorg/ichthys/abyss/ModulePackage$Entry;->executable:Z

    iput-object p3, p0, Lorg/ichthys/abyss/ModulePackage$Entry;->data:[B

    return-void
.end method
