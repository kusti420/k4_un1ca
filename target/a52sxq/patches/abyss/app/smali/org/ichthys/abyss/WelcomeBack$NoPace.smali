.class final enum Lorg/ichthys/abyss/WelcomeBack$NoPace;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/WelcomeBack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "NoPace"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ichthys/abyss/WelcomeBack$NoPace;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ichthys/abyss/WelcomeBack$NoPace;

.field public static final enum MIXED:Lorg/ichthys/abyss/WelcomeBack$NoPace;

.field public static final enum SHORT:Lorg/ichthys/abyss/WelcomeBack$NoPace;


# direct methods
.method private static synthetic $values()[Lorg/ichthys/abyss/WelcomeBack$NoPace;
    .registers 2

    sget-object v0, Lorg/ichthys/abyss/WelcomeBack$NoPace;->SHORT:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    sget-object v1, Lorg/ichthys/abyss/WelcomeBack$NoPace;->MIXED:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    filled-new-array {v0, v1}, [Lorg/ichthys/abyss/WelcomeBack$NoPace;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lorg/ichthys/abyss/WelcomeBack$NoPace;

    const-string v1, "SHORT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/WelcomeBack$NoPace;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ichthys/abyss/WelcomeBack$NoPace;->SHORT:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    new-instance v0, Lorg/ichthys/abyss/WelcomeBack$NoPace;

    const-string v1, "MIXED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/ichthys/abyss/WelcomeBack$NoPace;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ichthys/abyss/WelcomeBack$NoPace;->MIXED:Lorg/ichthys/abyss/WelcomeBack$NoPace;

    invoke-static {}, Lorg/ichthys/abyss/WelcomeBack$NoPace;->$values()[Lorg/ichthys/abyss/WelcomeBack$NoPace;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/WelcomeBack$NoPace;->$VALUES:[Lorg/ichthys/abyss/WelcomeBack$NoPace;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ichthys/abyss/WelcomeBack$NoPace;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lorg/ichthys/abyss/WelcomeBack$NoPace;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ichthys/abyss/WelcomeBack$NoPace;

    return-object p0
.end method

.method public static values()[Lorg/ichthys/abyss/WelcomeBack$NoPace;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/WelcomeBack$NoPace;->$VALUES:[Lorg/ichthys/abyss/WelcomeBack$NoPace;

    invoke-virtual {v0}, [Lorg/ichthys/abyss/WelcomeBack$NoPace;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ichthys/abyss/WelcomeBack$NoPace;

    return-object v0
.end method
