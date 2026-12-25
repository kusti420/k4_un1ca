.class final Lorg/ichthys/cause/Dump$P;
.super Ljava/lang/Object;
.source "Dump.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/cause/Dump;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "P"
.end annotation


# static fields
.field static final ABORT:Ljava/util/regex/Pattern;

.field static final BLOCKED:Ljava/util/regex/Pattern;

.field static final FRAME:Ljava/util/regex/Pattern;

.field static final LOCK:Ljava/util/regex/Pattern;

.field static final MS:Ljava/util/regex/Pattern;

.field static final NATIVE:Ljava/util/regex/Pattern;

.field static final PLUMBING:Ljava/util/regex/Pattern;

.field static final RUNTIME:Ljava/util/regex/Pattern;

.field static final SIGNAL:Ljava/util/regex/Pattern;

.field static final THREAD:Ljava/util/regex/Pattern;

.field static final THROWN:Ljava/util/regex/Pattern;

.field static final WHO:Ljava/util/regex/Pattern;

.field static budgetNs:J


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 22
    const-string v0, "^\"(.*)\" (?:daemon )?prio=\\d+ tid=(\\d+) (\\w+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->THREAD:Ljava/util/regex/Pattern;

    .line 23
    const-string v0, "^\\s*- waiting to lock <[^>]*> \\(a ([^)]*)\\)(?: held by thread (\\d+))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->LOCK:Ljava/util/regex/Pattern;

    .line 24
    const-string v0, "^\\s*at ([\\w.$]+)\\.([\\w$<>-]+)\\("

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->FRAME:Ljava/util/regex/Pattern;

    .line 25
    const-string v0, "(\\d+) ?ms\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->MS:Ljava/util/regex/Pattern;

    .line 26
    const-string v0, "Blocked in (monitor|handler)(?: ([\\w.$]+))? on [^,(]*\\(([^()]+)\\)(?: for (\\d+)s)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->BLOCKED:Ljava/util/regex/Pattern;

    .line 27
    const-string v0, "^(?:java|javax|kotlin|kotlinx|dalvik|sun|jdk|libcore)\\..*|^android\\.os\\.(?:BinderProxy|MessageQueue|Looper|Handler|HandlerThread|Parcel).*|^com\\.android\\.internal\\.os\\..*|^android\\.app\\.ActivityThread.*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->PLUMBING:Ljava/util/regex/Pattern;

    .line 28
    const-string v0, "^(?:Caused by: )?((?:[\\w$]+\\.)+[\\w$]+)(?::.*)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->THROWN:Ljava/util/regex/Pattern;

    .line 29
    const-string v0, "^(?:Cmdline: .*\\n)?(?:.*\\n){0,40}?pid: \\d+, (?:ppid: \\d+, )?tid: \\d+, name: (.*?)\\s+>>> (.*?) <<<"

    const/16 v1, 0x8

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->WHO:Ljava/util/regex/Pattern;

    .line 30
    const-string v0, "^signal \\d+ \\(([^)]*)\\)"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->SIGNAL:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "^Abort message: \'([^\\n]*?)\'?$"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->ABORT:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "^\\s+#\\d+ pc [0-9a-f]+\\s+(\\S+)(?: \\(offset 0x[0-9a-f]+\\))?(?: \\(([^\\n]*?)\\+\\d+\\))?"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->NATIVE:Ljava/util/regex/Pattern;

    .line 33
    const-string v0, ".*/(?:libc|libc\\+\\+|libart|libbase|liblog|libutils|linker64|linker|libdl|libclang_rt[^/]*)\\.?(?:so)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/cause/Dump$P;->RUNTIME:Ljava/util/regex/Pattern;

    .line 34
    const-wide/32 v0, 0x1dcd6500

    sput-wide v0, Lorg/ichthys/cause/Dump$P;->budgetNs:J

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
