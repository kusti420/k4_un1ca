.class final Lorg/ichthys/cause/Cause$Mask;
.super Ljava/lang/Object;
.source "Cause.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/cause/Cause;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Mask"
.end annotation


# static fields
.field static final FILE:Ljava/util/regex/Pattern;

.field static final IP4:Ljava/util/regex/Pattern;

.field static final IP6:Ljava/util/regex/Pattern;

.field static final MAC:Ljava/util/regex/Pattern;

.field static final MAIL:Ljava/util/regex/Pattern;

.field static final NUMBER:Ljava/util/regex/Pattern;

.field static final OTHER:Ljava/util/regex/Pattern;

.field static final QUOTED:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    const-string v0, "\"[^\"]*\"|\'[^\']*\'"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Cause$Mask;->QUOTED:Ljava/util/regex/Pattern;

    .line 26
    const-string v0, "(?i)(?<![0-9a-f:])[0-9a-f]{2}(?::[0-9a-f]{2}){5}(?![0-9a-f:])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Cause$Mask;->MAC:Ljava/util/regex/Pattern;

    .line 27
    const-string v0, "(?i)(?<![0-9a-z_:])(?:[0-9a-f]{1,4}:){3,7}(?::?[0-9a-f]{1,4})?(?![0-9a-z_])|(?<![0-9a-z_:])[0-9a-f]{1,4}::(?=[0-9a-f:]*\\d)[0-9a-f:]++(?![0-9a-z_])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Cause$Mask;->IP6:Ljava/util/regex/Pattern;

    .line 28
    const-string v0, "(?<![\\d.])\\d{1,3}(?:\\.\\d{1,3}){3}(?![\\d.])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Cause$Mask;->IP4:Ljava/util/regex/Pattern;

    .line 29
    const-string v0, "[\\w.+-]+@[A-Za-z][\\w-]*\\.[A-Za-z]\\w*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Cause$Mask;->MAIL:Ljava/util/regex/Pattern;

    .line 30
    const-string v0, "(?:/sdcard|/storage|/data/media|/mnt/user)/[^\\s:)]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Cause$Mask;->FILE:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "\\+?\\d[\\d ()-]{5,}\\d"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Cause$Mask;->NUMBER:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "[^A-Za-z0-9._:/@+,()#>$-]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Cause$Mask;->OTHER:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
