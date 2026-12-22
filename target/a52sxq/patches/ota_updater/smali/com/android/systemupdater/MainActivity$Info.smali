.class final enum Lcom/android/systemupdater/MainActivity$Info;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemupdater/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Info"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/systemupdater/MainActivity$Info;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/android/systemupdater/MainActivity$Info;

.field public static final enum CHECKING:Lcom/android/systemupdater/MainActivity$Info;

.field public static final enum ERROR:Lcom/android/systemupdater/MainActivity$Info;

.field public static final enum LATEST:Lcom/android/systemupdater/MainActivity$Info;


# direct methods
.method private static synthetic $values()[Lcom/android/systemupdater/MainActivity$Info;
    .registers 3

    sget-object v0, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    sget-object v1, Lcom/android/systemupdater/MainActivity$Info;->LATEST:Lcom/android/systemupdater/MainActivity$Info;

    sget-object v2, Lcom/android/systemupdater/MainActivity$Info;->ERROR:Lcom/android/systemupdater/MainActivity$Info;

    filled-new-array {v0, v1, v2}, [Lcom/android/systemupdater/MainActivity$Info;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/android/systemupdater/MainActivity$Info;

    const-string v1, "CHECKING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/MainActivity$Info;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemupdater/MainActivity$Info;->CHECKING:Lcom/android/systemupdater/MainActivity$Info;

    new-instance v0, Lcom/android/systemupdater/MainActivity$Info;

    const-string v1, "LATEST"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/MainActivity$Info;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemupdater/MainActivity$Info;->LATEST:Lcom/android/systemupdater/MainActivity$Info;

    new-instance v0, Lcom/android/systemupdater/MainActivity$Info;

    const-string v1, "ERROR"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/android/systemupdater/MainActivity$Info;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/android/systemupdater/MainActivity$Info;->ERROR:Lcom/android/systemupdater/MainActivity$Info;

    invoke-static {}, Lcom/android/systemupdater/MainActivity$Info;->$values()[Lcom/android/systemupdater/MainActivity$Info;

    move-result-object v0

    sput-object v0, Lcom/android/systemupdater/MainActivity$Info;->$VALUES:[Lcom/android/systemupdater/MainActivity$Info;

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

.method public static valueOf(Ljava/lang/String;)Lcom/android/systemupdater/MainActivity$Info;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    const-class v0, Lcom/android/systemupdater/MainActivity$Info;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/android/systemupdater/MainActivity$Info;

    return-object p0
.end method

.method public static values()[Lcom/android/systemupdater/MainActivity$Info;
    .registers 1

    sget-object v0, Lcom/android/systemupdater/MainActivity$Info;->$VALUES:[Lcom/android/systemupdater/MainActivity$Info;

    invoke-virtual {v0}, [Lcom/android/systemupdater/MainActivity$Info;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/systemupdater/MainActivity$Info;

    return-object v0
.end method
