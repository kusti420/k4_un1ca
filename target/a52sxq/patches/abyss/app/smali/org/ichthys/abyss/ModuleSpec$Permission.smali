.class final Lorg/ichthys/abyss/ModuleSpec$Permission;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Permission"
.end annotation


# instance fields
.field final cap:Ljava/lang/String;

.field final words:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Permission;->words:Ljava/lang/String;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec$Permission;->cap:Ljava/lang/String;

    return-void
.end method
