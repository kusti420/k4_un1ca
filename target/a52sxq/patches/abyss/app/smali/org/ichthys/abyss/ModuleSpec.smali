.class final Lorg/ichthys/abyss/ModuleSpec;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModuleSpec$Setting;,
        Lorg/ichthys/abyss/ModuleSpec$FileText;,
        Lorg/ichthys/abyss/ModuleSpec$Invalid;,
        Lorg/ichthys/abyss/ModuleSpec$Ctx;,
        Lorg/ichthys/abyss/ModuleSpec$MenuCheck;,
        Lorg/ichthys/abyss/ModuleSpec$Permission;,
        Lorg/ichthys/abyss/ModuleSpec$Words;
    }
.end annotation


# static fields
.field static final API_LEVELS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field static final BURSTS:Ljava/lang/String; = "Wi-Fi in Abyss while it plays: a short burst every so often (15 seconds to a few minutes), not all the time."

.field static final CAPTURES:Ljava/lang/String; = "Saves the song you hear when you press Volume Down + Power (to Captures)."

.field static final CATEGORIES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final CHOICE:Ljava/lang/String; = "%1$s: not one of the choices"

.field static final CHOICE_LIST:Ljava/lang/String; = "%1$s must be a list of choices"

.field static final CONTINUOUS:Ljava/lang/String; = "Wi-Fi in Abyss the whole time it plays: a live stream keeps Wi-Fi on, so it uses more battery than music on the phone."

.field private static final DURATION:Ljava/util/regex/Pattern;

.field static final ENGLISH:Lorg/ichthys/abyss/ModuleSpec$Words;

.field private static final ENV:Ljava/util/regex/Pattern;

.field static final FALLBACK_FEATURES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final FEATURE:Ljava/util/regex/Pattern;

.field static final FEATURES_FILE:Ljava/lang/String; = "/system_ext/etc/abyss/features"

.field private static final GET_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final HOLE:Ljava/util/regex/Pattern;

.field static final ID:Ljava/util/regex/Pattern;

.field private static final ITEM_ACTIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final ITEM_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final LENGTH:Ljava/lang/String; = "%1$s: %2$s to %3$s characters"

.field private static final LINE_STYLES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final LOADS:Ljava/lang/String; = "Wi-Fi in Abyss for a moment when you open one of its lists."

.field static final LOOK:Ljava/lang/String; = "%1$s doesn\'t look right"

.field private static final MANIFEST_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final MEDIA:Ljava/lang/String; = "Plays audio through your headphones."

.field private static final MOBILE_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final NEEDED:Ljava/lang/String; = "%1$s is needed"

.field static final NET:Ljava/lang/String; = "Network: only %1$s, on the internet. Links it hands back must point to the same address."

.field static final NET_LAN:Ljava/lang/String; = "Network: only %1$s, on your home network. Links it hands back must point to the same address."

.field static final NUMBER:Ljava/lang/String; = "%1$s must be a number"

.field static final ON_OFF:Ljava/lang/String; = "%1$s must be on or off"

.field static final PICK_MAX:Ljava/lang/String; = "%1$s: pick at most %2$s"

.field static final PICK_MIN:Ljava/lang/String; = "%1$s: pick at least %2$s"

.field static final PURE:Ljava/lang/String; = "Runs no code of its own: Abyss draws its screens and plays its audio. It can\'t read your files, other modules or your keys."

.field static final RANGE:Ljava/lang/String; = "%1$s must be %2$s to %3$s"

.field static final RANGE_UNIT:Ljava/lang/String; = "%1$s must be %2$s to %3$s %4$s"

.field private static final RESERVED_ENV:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final RESERVED_NS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SCREEN_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SCREEN_KINDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SEMVER:Ljava/util/regex/Pattern;

.field private static final SETTING_KEY:Ljava/util/regex/Pattern;

.field private static final SETTING_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final SET_VALUE:Ljava/util/regex/Pattern;

.field private static final STREAM_KEYS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final STREAM_PROTOCOLS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final TEXT:Ljava/lang/String; = "%1$s must be text"

.field static final WHOLE:Ljava/lang/String; = "%1$s must be a whole number"


# instance fields
.field final about:Ljava/lang/String;

.field final authors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final bursts:Z

.field final captures:Z

.field final category:Ljava/lang/String;

.field final continuous:Z

.field final id:Ljava/lang/String;

.field final loads:Z

.field final manifest:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final menu:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final name:Ljava/lang/String;

.field final netLiteral:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final netSettings:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final runtime:Ljava/lang/String;

.field final settings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/ModuleSpec$Setting;",
            ">;"
        }
    .end annotation
.end field

.field final streams:Z

.field final version:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$sfgetDURATION()Ljava/util/regex/Pattern;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->DURATION:Ljava/util/regex/Pattern;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetGET_KEYS()Ljava/util/Set;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->GET_KEYS:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetITEM_ACTIONS()Ljava/util/List;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->ITEM_ACTIONS:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetITEM_KEYS()Ljava/util/Set;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->ITEM_KEYS:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetLINE_STYLES()Ljava/util/List;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->LINE_STYLES:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMOBILE_KEYS()Ljava/util/Set;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->MOBILE_KEYS:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetRESERVED_NS()Ljava/util/Set;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->RESERVED_NS:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSCREEN_KEYS()Ljava/util/Set;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->SCREEN_KEYS:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSCREEN_KINDS()Ljava/util/Set;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->SCREEN_KINDS:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSTREAM_KEYS()Ljava/util/Set;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->STREAM_KEYS:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSTREAM_PROTOCOLS()Ljava/util/Set;
    .registers 1

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->STREAM_PROTOCOLS:Ljava/util/Set;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smneedFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lorg/ichthys/abyss/ModuleSpec;->needFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 28

    const-wide/16 v0, 0x1

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->API_LEVELS:Ljava/util/List;

    const-string v19, "media:stream:mobile"

    const-string v20, "media:stream:aac"

    const-string v1, "apps"

    const-string v2, "settings"

    const-string v3, "menu:get"

    const-string v4, "media:stream"

    const-string v5, "media:stream:radio-v1"

    const-string v6, "media:stream:http"

    const-string v7, "media:stream:screen"

    const-string v8, "media:stream:icy"

    const-string v9, "menu:header"

    const-string v10, "menu:header-loading"

    const-string v11, "menu:get-at"

    const-string v12, "net:https"

    const-string v13, "capture:fields"

    const-string v14, "post:capture"

    const-string v15, "needs:media"

    const-string v16, "radio:wifi"

    const-string v17, "menu:item-when"

    const-string v18, "settings:set"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->FALLBACK_FEATURES:Ljava/util/List;

    new-instance v0, Ljava/util/HashSet;

    const-string v6, "tools"

    const-string v7, "games"

    const-string v1, "music"

    const-string v2, "spoken"

    const-string v3, "time"

    const-string v4, "home"

    const-string v5, "info"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->CATEGORIES:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v26, "capture"

    const-string v27, "data"

    const-string v1, "id"

    const-string v2, "name"

    const-string v3, "version"

    const-string v4, "api"

    const-string v5, "requires"

    const-string v6, "category"

    const-string v7, "runtime"

    const-string v8, "about"

    const-string v9, "authors"

    const-string v10, "license"

    const-string v11, "icon"

    const-string v12, "menu"

    const-string v13, "scripts"

    const-string v14, "connectors"

    const-string v15, "secrets"

    const-string v16, "settings"

    const-string v17, "actions"

    const-string v18, "suggest"

    const-string v19, "oci"

    const-string v20, "bell"

    const-string v21, "state"

    const-string v22, "events"

    const-string v23, "accepts"

    const-string v24, "tiles"

    const-string v25, "fetch"

    filled-new-array/range {v1 .. v27}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->MANIFEST_KEYS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v16, "pick"

    const-string v17, "test"

    const-string v1, "type"

    const-string v2, "label"

    const-string v3, "help"

    const-string v4, "default"

    const-string v5, "optional"

    const-string v6, "env"

    const-string v7, "min"

    const-string v8, "max"

    const-string v9, "step"

    const-string v10, "integer"

    const-string v11, "unit"

    const-string v12, "minLength"

    const-string v13, "maxLength"

    const-string v14, "pattern"

    const-string v15, "choices"

    filled-new-array/range {v1 .. v17}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->SETTING_KEYS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v14, "ENV"

    const-string v15, "CDPATH"

    const-string v1, "PATH"

    const-string v2, "HOME"

    const-string v3, "SHELL"

    const-string v4, "USER"

    const-string v5, "LOGNAME"

    const-string v6, "PWD"

    const-string v7, "OLDPWD"

    const-string v8, "IFS"

    const-string v9, "TMPDIR"

    const-string v10, "TERM"

    const-string v11, "LANG"

    const-string v12, "PREFIX"

    const-string v13, "BASH_ENV"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->RESERVED_ENV:Ljava/util/Set;

    const-string v0, "[a-z0-9][a-z0-9-]{0,31}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->ID:Ljava/util/regex/Pattern;

    const-string v0, "[0-9]+\\.[0-9]+\\.[0-9]+([-+][0-9A-Za-z.-]+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->SEMVER:Ljava/util/regex/Pattern;

    const-string v0, "[a-zA-Z][a-zA-Z0-9]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->SETTING_KEY:Ljava/util/regex/Pattern;

    const-string v0, "[A-Za-z0-9_]+(-[A-Za-z0-9_]+)*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->SET_VALUE:Ljava/util/regex/Pattern;

    const-string v0, "[A-Z_][A-Z0-9_]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->ENV:Ljava/util/regex/Pattern;

    const-string v0, "([a-z0-9][a-z0-9-]*(:[a-z0-9][a-z0-9-]*)*|x-[a-z0-9]{2,16}(:[a-z0-9][a-z0-9-]*)+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->FEATURE:Ljava/util/regex/Pattern;

    const-string v0, "\\$([A-Za-z_][A-Za-z0-9_]*)((?:\\.[A-Za-z0-9_]+(?:-[A-Za-z0-9_]+)*)*)(?::(time|clock|dur)\\b)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->HOLE:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/HashSet;

    const-string v5, "confirm"

    const-string v6, "progress"

    const-string v1, "list"

    const-string v2, "text"

    const-string v3, "number"

    const-string v4, "choice"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->SCREEN_KINDS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v17, "guide"

    const-string v18, "header"

    const-string v1, "kind"

    const-string v2, "title"

    const-string v3, "sub"

    const-string v4, "items"

    const-string v5, "lines"

    const-string v6, "min"

    const-string v7, "max"

    const-string v8, "step"

    const-string v9, "value"

    const-string v10, "run"

    const-string v11, "args"

    const-string v12, "choices"

    const-string v13, "text"

    const-string v14, "get"

    const-string v15, "empty"

    const-string v16, "error"

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->SCREEN_KEYS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v17, "when"

    const-string v18, "unless"

    const-string v1, "label"

    const-string v2, "sub"

    const-string v3, "run"

    const-string v4, "goto"

    const-string v5, "back"

    const-string v6, "media"

    const-string v7, "say"

    const-string v8, "buzz"

    const-string v9, "show"

    const-string v10, "timer"

    const-string v11, "pick"

    const-string v12, "battery"

    const-string v13, "stream"

    const-string v14, "args"

    const-string v15, "reply"

    const-string v16, "as"

    filled-new-array/range {v1 .. v18}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->ITEM_KEYS:Ljava/util/Set;

    const-string v11, "battery"

    const-string v12, "stream"

    const-string v2, "run"

    const-string v3, "goto"

    const-string v4, "back"

    const-string v5, "media"

    const-string v6, "say"

    const-string v7, "buzz"

    const-string v8, "show"

    const-string v9, "timer"

    const-string v10, "pick"

    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->ITEM_ACTIONS:Ljava/util/List;

    new-instance v0, Ljava/util/HashSet;

    const-string v11, "icy"

    const-string v12, "mobile"

    const-string v1, "protocol"

    const-string v2, "url"

    const-string v3, "formats"

    const-string v4, "format"

    const-string v5, "prebuffer"

    const-string v6, "songs"

    const-string v7, "now"

    const-string v8, "tag"

    const-string v9, "title"

    const-string v10, "show"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->STREAM_KEYS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v1, "format"

    const-string v2, "when"

    const-string v3, "url"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->MOBILE_KEYS:Ljava/util/Set;

    const-string v0, "dim"

    const-string v1, "head"

    const-string v2, "big"

    const-string v4, "plain"

    filled-new-array {v2, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->LINE_STYLES:Ljava/util/List;

    new-instance v0, Ljava/util/HashSet;

    const-string v1, "radio-v1"

    const-string v2, "http"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->STREAM_PROTOCOLS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v1, "page"

    const-string v2, "at"

    const-string v4, "every"

    const-string v5, "refreshAt"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->GET_KEYS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v9, "abyss"

    const-string v10, "pub"

    const-string v1, "state"

    const-string v2, "settings"

    const-string v3, "battery"

    const-string v4, "time"

    const-string v5, "value"

    const-string v6, "data"

    const-string v7, "row"

    const-string v8, "stream"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->RESERVED_NS:Ljava/util/Set;

    const-string v0, "[0-9]+(ms|s|m|h)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->DURATION:Ljava/util/regex/Pattern;

    new-instance v0, Lorg/ichthys/abyss/ModuleSpec$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/ichthys/abyss/ModuleSpec$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lorg/ichthys/abyss/ModuleSpec;->ENGLISH:Lorg/ichthys/abyss/ModuleSpec$Words;

    return-void
.end method

.method private constructor <init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/util/Set;Ljava/util/Set;ZZZZZ)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/ModuleSpec$Setting;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;ZZZZZ)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleSpec;->manifest:Ljava/util/Map;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec;->menu:Ljava/util/Map;

    iput-object p3, p0, Lorg/ichthys/abyss/ModuleSpec;->settings:Ljava/util/List;

    iput-object p4, p0, Lorg/ichthys/abyss/ModuleSpec;->netSettings:Ljava/util/Set;

    iput-object p5, p0, Lorg/ichthys/abyss/ModuleSpec;->netLiteral:Ljava/util/Set;

    iput-boolean p6, p0, Lorg/ichthys/abyss/ModuleSpec;->streams:Z

    iput-boolean p7, p0, Lorg/ichthys/abyss/ModuleSpec;->continuous:Z

    iput-boolean p8, p0, Lorg/ichthys/abyss/ModuleSpec;->bursts:Z

    iput-boolean p9, p0, Lorg/ichthys/abyss/ModuleSpec;->loads:Z

    iput-boolean p10, p0, Lorg/ichthys/abyss/ModuleSpec;->captures:Z

    const-string p2, "id"

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    const-string p2, "name"

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec;->name:Ljava/lang/String;

    const-string p2, "version"

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec;->version:Ljava/lang/String;

    const-string p2, "about"

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec;->about:Ljava/lang/String;

    const-string p2, "category"

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec;->category:Ljava/lang/String;

    const-string p2, "runtime"

    invoke-static {p1, p2}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec;->runtime:Ljava/lang/String;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const-string p3, "authors"

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModJson;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_6e

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_6e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5c

    :cond_6e
    iput-object p2, p0, Lorg/ichthys/abyss/ModuleSpec;->authors:Ljava/util/List;

    return-void
.end method

.method static fmt(Ljava/lang/Double;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    const-string p0, "\u2026"

    return-object p0

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->rint(D)D

    move-result-wide v2

    cmpl-double v0, v0, v2

    if-nez v0, :cond_1e

    invoke-virtual {p0}, Ljava/lang/Double;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1e
    invoke-virtual {p0}, Ljava/lang/Double;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static isLan(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    :try_start_4
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0
    :try_end_c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_c} :catch_80

    if-nez p0, :cond_f

    return v0

    :cond_f
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, ".local"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_7f

    const-string v1, ".lan"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7f

    const-string v1, ".home.arpa"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7f

    const-string v1, "localhost"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    goto :goto_7f

    :cond_37
    const-string v1, "([0-9]{1,3})\\.([0-9]{1,3})\\.([0-9]{1,3})\\.[0-9]{1,3}"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_48

    return v0

    :cond_48
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/16 v3, 0xa

    if-eq v1, v3, :cond_7f

    const/16 v3, 0x7f

    if-eq v1, v3, :cond_7f

    const/16 v3, 0xc0

    if-ne v1, v3, :cond_69

    const/16 v3, 0xa8

    if-eq p0, v3, :cond_7f

    :cond_69
    const/16 v3, 0xac

    if-ne v1, v3, :cond_75

    const/16 v3, 0x10

    if-lt p0, v3, :cond_75

    const/16 v3, 0x1f

    if-le p0, v3, :cond_7f

    :cond_75
    const/16 v3, 0xa9

    if-ne v1, v3, :cond_7e

    const/16 v1, 0xfe

    if-ne p0, v1, :cond_7e

    goto :goto_7f

    :cond_7e
    return v0

    :cond_7f
    :goto_7f
    return v2

    :catch_80
    return v0
.end method

.method static synthetic lambda$static$0(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static needFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModuleSpec$Ctx;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    return-void

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "uses `"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "`: add \""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\" to requires.features"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p3, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0
.end method

.method private static nix(Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParser$Result;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Lcom/android/internal/ichthys/config/NixParser;->parse(Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParser$Result;

    move-result-object p0
    :try_end_4
    .catch Lcom/android/internal/ichthys/config/NixParseException; {:try_start_0 .. :try_end_4} :catch_5

    return-object p0

    :catch_5
    move-exception p1

    new-instance v0, Lorg/ichthys/abyss/ModuleSpec$Invalid;

    invoke-virtual {p1}, Lcom/android/internal/ichthys/config/NixParseException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/ModuleSpec$Invalid;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static num(Ljava/lang/Object;)Ljava/lang/Double;
    .registers 3

    instance-of v0, p0, Ljava/lang/Long;

    if-eqz v0, :cond_10

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    long-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_10
    instance-of v0, p0, Ljava/lang/Double;

    if-eqz v0, :cond_17

    check-cast p0, Ljava/lang/Double;

    return-object p0

    :cond_17
    const/4 p0, 0x0

    return-object p0
.end method

.method static origin(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const-string v1, "(https?)://([A-Za-z0-9.-]+|\\[[0-9A-Fa-f:.]+\\])(:[0-9]{1,5})?(?:[/?#].*)?"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_19

    return-object v0

    :cond_19
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_39

    const-string p0, ""

    goto :goto_3d

    :cond_39
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    :goto_3d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "://"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static parse(Ljava/lang/String;Ljava/util/Set;Lorg/ichthys/abyss/ModuleSpec$FileText;Ljava/util/Set;)Lorg/ichthys/abyss/ModuleSpec;
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/ichthys/abyss/ModuleSpec$FileText;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/ichthys/abyss/ModuleSpec;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    if-eqz v0, :cond_5c2

    const-string v3, "abyss-app.nix"

    invoke-static {v3, v0}, Lorg/ichthys/abyss/ModuleSpec;->nix(Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParser$Result;

    move-result-object v0

    iget-object v4, v0, Lcom/android/internal/ichthys/config/NixParser$Result;->root:Ljava/util/Map;

    new-instance v5, Lorg/ichthys/abyss/ModuleSpec$Ctx;

    invoke-direct {v5, v3, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;-><init>(Ljava/lang/String;Lcom/android/internal/ichthys/config/NixParser$Result;)V

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v6, "caps"

    const-string v7, "\'"

    if-eqz v3, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v8, Lorg/ichthys/abyss/ModuleSpec;->MANIFEST_KEYS:Ljava/util/Set;

    invoke-interface {v8, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1d

    const-string v8, "x-"

    invoke-virtual {v3, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1d

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    const-string v0, "\'caps\' is derived from what the app uses; don\'t write it"

    goto :goto_57

    :cond_46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown key \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_57
    invoke-virtual {v5, v3, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_5c
    const-string v0, "id"

    invoke-virtual {v5, v4, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v8, Lorg/ichthys/abyss/ModuleSpec;->ID:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->matches()Z

    move-result v3

    if-eqz v3, :cond_5bb

    const-string v0, "name"

    invoke-virtual {v5, v4, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v8, 0x18

    if-gt v3, v8, :cond_5b4

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->SEMVER:Ljava/util/regex/Pattern;

    const-string v3, "version"

    invoke-virtual {v5, v4, v3}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_5ad

    const-string v0, "api"

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v8, v3, Ljava/lang/Long;

    if-eqz v8, :cond_5a6

    sget-object v8, Lorg/ichthys/abyss/ModuleSpec;->API_LEVELS:Ljava/util/List;

    invoke-interface {v8, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, " (needs a newer IchthysOS)"

    const-string v11, "needs app API "

    if-eqz v9, :cond_582

    const-string v0, "category"

    invoke-virtual {v5, v4, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v8, Lorg/ichthys/abyss/ModuleSpec;->CATEGORIES:Ljava/util/Set;

    invoke-interface {v8, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_55e

    const-string v0, "runtime"

    invoke-interface {v4, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_bf

    invoke-interface {v4, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    goto :goto_c1

    :cond_bf
    const-string v3, "script"

    :goto_c1
    const-string v8, "pure"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_542

    const-string v3, "about"

    invoke-virtual {v5, v4, v3}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    const/16 v12, 0x78

    if-gt v9, v12, :cond_53b

    const-string v21, "data"

    const-string v22, "events"

    const-string v13, "scripts"

    const-string v14, "connectors"

    const-string v15, "secrets"

    const-string v16, "actions"

    const-string v17, "oci"

    const-string v18, "fetch"

    const-string v19, "tiles"

    const-string v20, "accepts"

    filled-new-array/range {v13 .. v22}, [Ljava/lang/String;

    move-result-object v3

    const/4 v12, 0x0

    :goto_f0
    const/16 v13, 0xa

    if-ge v12, v13, :cond_12f

    aget-object v13, v3, v12

    invoke-interface {v4, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    if-eqz v14, :cond_12c

    instance-of v15, v14, Ljava/util/List;

    if-eqz v15, :cond_109

    move-object v15, v14

    check-cast v15, Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_12c

    :cond_109
    instance-of v15, v14, Ljava/util/Map;

    if-eqz v15, :cond_116

    check-cast v14, Ljava/util/Map;

    invoke-interface {v14}, Ljava/util/Map;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_116

    goto :goto_12c

    :cond_116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not supported for a pure module in this IchthysOS"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v13, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_12c
    :goto_12c
    add-int/lit8 v12, v12, 0x1

    goto :goto_f0

    :cond_12f
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v12, "requires"

    invoke-virtual {v5, v4, v12}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v12

    const-string v13, "requires.features"

    if-eqz v12, :cond_21f

    invoke-interface {v12}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_146
    :goto_146
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    const/16 p0, 0x0

    const-string v9, "abyss"

    if-eqz v15, :cond_189

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_146

    const-string v9, "features"

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_165

    goto :goto_146

    :cond_165
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "requires."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknown key \'requires."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_189
    invoke-interface {v12, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    if-eqz v9, :cond_1d8

    instance-of v14, v9, Ljava/lang/Long;

    if-eqz v14, :cond_1cf

    move-object v14, v9

    check-cast v14, Ljava/lang/Long;

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    const-wide/16 v17, 0x1

    cmp-long v15, v15, v17

    if-ltz v15, :cond_1cf

    invoke-virtual {v14}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    sget-object v16, Lorg/ichthys/abyss/ModuleSpec;->API_LEVELS:Ljava/util/List;

    invoke-static/range {v16 .. v16}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Long;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v14, v14, v16

    if-gtz v14, :cond_1b5

    goto :goto_1d8

    :cond_1b5
    invoke-static {v9}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "requires.abyss"

    invoke-virtual {v5, v1, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_1cf
    const-string v0, "requires.abyss"

    const-string v1, "requires.abyss must be an integer \u2265 1"

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_1d8
    :goto_1d8
    const-string v9, "features"

    invoke-virtual {v5, v12, v9, v13}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optList(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    if-eqz v9, :cond_221

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1e4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_221

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    instance-of v11, v10, Ljava/lang/String;

    if-eqz v11, :cond_205

    sget-object v11, Lorg/ichthys/abyss/ModuleSpec;->FEATURE:Ljava/util/regex/Pattern;

    move-object v12, v10

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-eqz v11, :cond_205

    invoke-interface {v3, v12}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1e4

    :cond_205
    invoke-static {v10}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "bad feature name \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v13, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_21f
    const/16 p0, 0x0

    :cond_221
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_225
    :goto_225
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_252

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    if-eqz v2, :cond_225

    invoke-interface {v2, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_23a

    goto :goto_225

    :cond_23a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "needs `"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "`; this IchthysOS doesn\'t have it yet"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v13, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_252
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "settings"

    invoke-virtual {v5, v4, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    new-instance v11, Ljava/util/HashSet;

    invoke-direct {v11}, Ljava/util/HashSet;-><init>()V

    if-eqz v9, :cond_2d6

    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_26c
    :goto_26c
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2d6

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    invoke-static {v5, v14, v13}, Lorg/ichthys/abyss/ModuleSpec;->setting(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/lang/String;Ljava/lang/Object;)Lorg/ichthys/abyss/ModuleSpec$Setting;

    move-result-object v13

    iget-object v14, v13, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    invoke-interface {v11, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2b1

    invoke-interface {v10, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v14, "set"

    iget-object v15, v13, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_26c

    iget-object v13, v13, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "settings."

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "settings:set"

    invoke-static {v5, v3, v14, v13}, Lorg/ichthys/abyss/ModuleSpec;->needFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_26c

    :cond_2b1
    iget-object v0, v13, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "settings."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v13, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "two settings use the variable "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_2d6
    const-string v11, "icon"

    invoke-static {v4, v11}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_2fd

    invoke-interface {v1, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2e5

    goto :goto_2fd

    :cond_2e5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "icon \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not in the module"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v11, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_2fd
    :goto_2fd
    const-string v11, "capture"

    invoke-interface {v4, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-eqz v12, :cond_3f1

    invoke-static {v12}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v14

    if-eqz v14, :cond_3ea

    invoke-interface {v14}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v15

    invoke-interface {v15}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_313
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    const/16 p3, 0x1

    const-string v13, "fields"

    move-object/from16 v17, v15

    const-string v15, "kind"

    if-eqz v16, :cond_36d

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v18, v6

    move-object/from16 v6, v16

    check-cast v6, Ljava/lang/String;

    move-object/from16 v16, v2

    const-string v2, "line"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_366

    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_366

    invoke-virtual {v6, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_342

    goto :goto_366

    :cond_342
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "capture."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknown key \'capture."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_366
    :goto_366
    move-object/from16 v2, v16

    move-object/from16 v15, v17

    move-object/from16 v6, v18

    goto :goto_313

    :cond_36d
    move-object/from16 v16, v2

    move-object/from16 v18, v6

    const-string v2, "line"

    const-string v6, "capture.line"

    invoke-virtual {v5, v14, v2, v6}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {v14, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_384

    invoke-interface {v14, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_389

    :cond_384
    const-string v2, "capture:fields"

    invoke-static {v5, v3, v2, v11}, Lorg/ichthys/abyss/ModuleSpec;->needFeature(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    :cond_389
    invoke-static {v14, v15}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v14, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3a7

    if-eqz v2, :cond_39e

    const-string v6, "[a-z][a-z0-9-]{0,31}"

    invoke-static {v6, v2}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_39e

    goto :goto_3a7

    :cond_39e
    const-string v0, "capture.kind"

    const-string v1, "capture.kind must match [a-z][a-z0-9-]{0,31}"

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_3a7
    :goto_3a7
    const-string v2, "capture.fields"

    invoke-virtual {v5, v14, v13, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optMap(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    if-eqz v2, :cond_3e7

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3b7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3e7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    instance-of v7, v7, Ljava/lang/String;

    if-eqz v7, :cond_3cc

    goto :goto_3b7

    :cond_3cc
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "capture.fields."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "a capture field is a string"

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_3e7
    move/from16 v17, p3

    goto :goto_3f9

    :cond_3ea
    const-string v0, "a pure module\'s capture must be { line = \u2026; }"

    invoke-virtual {v5, v11, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_3f1
    move-object/from16 v16, v2

    move-object/from16 v18, v6

    const/16 p3, 0x1

    move/from16 v17, p0

    :goto_3f9
    const-string v2, "menu"

    invoke-virtual {v5, v4, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40c

    move-object/from16 v1, p2

    invoke-interface {v1, v2}, Lorg/ichthys/abyss/ModuleSpec$FileText;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_40d

    :cond_40c
    const/4 v1, 0x0

    :goto_40d
    if-eqz v1, :cond_521

    invoke-static {v2, v1}, Lorg/ichthys/abyss/ModuleSpec;->nix(Ljava/lang/String;Ljava/lang/String;)Lcom/android/internal/ichthys/config/NixParser$Result;

    move-result-object v1

    new-instance v6, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;

    new-instance v7, Lorg/ichthys/abyss/ModuleSpec$Ctx;

    invoke-direct {v7, v2, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;-><init>(Ljava/lang/String;Lcom/android/internal/ichthys/config/NixParser$Result;)V

    invoke-direct {v6, v7, v10, v3}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;-><init>(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/util/List;Ljava/util/Set;)V

    iget-object v2, v1, Lcom/android/internal/ichthys/config/NixParser$Result;->root:Ljava/util/Map;

    invoke-virtual {v6, v2}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->check(Ljava/util/Map;)V

    if-eqz v12, :cond_42d

    const-string v2, "stream"

    invoke-static {v2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v6, v5, v11, v12, v2}, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->checkHoles(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/lang/String;Ljava/lang/Object;Ljava/util/Set;)V

    :cond_42d
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v4}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    invoke-interface {v2, v0, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v9, :cond_500

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_440
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4fb

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ichthys/abyss/ModuleSpec$Setting;

    new-instance v5, Ljava/util/LinkedHashMap;

    iget-object v7, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const-string v7, "env"

    iget-object v8, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    invoke-interface {v5, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v7, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->optional:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    const-string v8, "optional"

    invoke-interface {v5, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v7, "enum"

    iget-object v8, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_481

    const-string v7, "set"

    iget-object v8, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4b4

    :cond_481
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v8, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_48c
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4af

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Ljava/lang/String;

    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v13, "value"

    aget-object v14, v11, p0

    invoke-interface {v12, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v13, "label"

    aget-object v11, v11, p3

    invoke-interface {v12, v13, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v7, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_48c

    :cond_4af
    const-string v8, "choices"

    invoke-interface {v5, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4b4
    const-string v7, "number"

    iget-object v8, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4d4

    iget-wide v7, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->step:D

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    const-string v8, "step"

    invoke-interface {v5, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-boolean v7, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->integer:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    const-string v8, "integer"

    invoke-interface {v5, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4d4
    const-string v7, "text"

    iget-object v8, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4e8

    const-string v7, "secret"

    iget-object v8, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4f4

    :cond_4e8
    iget v7, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->maxLength:I

    int-to-long v7, v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const-string v8, "maxLength"

    invoke-interface {v5, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4f4
    iget-object v4, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_440

    :cond_4fb
    move-object/from16 v4, v16

    invoke-interface {v2, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_500
    new-instance v7, Lorg/ichthys/abyss/ModuleSpec;

    iget-object v9, v1, Lcom/android/internal/ichthys/config/NixParser$Result;->root:Ljava/util/Map;

    iget-object v11, v6, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->netSettings:Ljava/util/Set;

    iget-object v12, v6, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->netLiteral:Ljava/util/Set;

    iget-boolean v13, v6, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->streams:Z

    iget-boolean v14, v6, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->continuous:Z

    iget-boolean v15, v6, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->bursts:Z

    iget-boolean v0, v6, Lorg/ichthys/abyss/ModuleSpec$MenuCheck;->loads:Z

    move/from16 v16, v0

    move-object v8, v2

    invoke-direct/range {v7 .. v17}, Lorg/ichthys/abyss/ModuleSpec;-><init>(Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Ljava/util/Set;Ljava/util/Set;ZZZZZ)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lorg/ichthys/abyss/ModuleSpec;->caps(Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-interface {v8, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v7

    :cond_521
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "menu \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' is not in the module"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "menu"

    invoke-virtual {v5, v1, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_53b
    const-string v0, "about is longer than 120 characters"

    invoke-virtual {v5, v3, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_542
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "runtime \""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\": only declarative (\"pure\") modules can be installed from a file in this IchthysOS; script and container modules come with Termux staging (v1.1/v1.2)"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_55e
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "unknown category \'"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\' (one of "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_582
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "; this IchthysOS has "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_5a6
    const-string v1, "api must be an integer"

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_5ad
    const-string v0, "version must be semver (1.2.3)"

    invoke-virtual {v5, v3, v0}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_5b4
    const-string v1, "name is longer than 24 characters"

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_5bb
    const-string v1, "id must match [a-z0-9][a-z0-9-]{0,31}"

    invoke-virtual {v5, v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object v0

    throw v0

    :cond_5c2
    new-instance v0, Lorg/ichthys/abyss/ModuleSpec$Invalid;

    const-string v1, "abyss-app.nix: missing (not an Abyss app)"

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/ModuleSpec$Invalid;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static parse(Lorg/ichthys/abyss/ModulePackage;Ljava/util/Set;)Lorg/ichthys/abyss/ModuleSpec;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModulePackage;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/ichthys/abyss/ModuleSpec;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    const-string v0, "abyss-app.nix"

    invoke-virtual {p0, v0}, Lorg/ichthys/abyss/ModulePackage;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/ModulePackage;->files:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lorg/ichthys/abyss/ModuleSpec$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lorg/ichthys/abyss/ModuleSpec$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/ModulePackage;)V

    invoke-static {v0, v1, v2, p1}, Lorg/ichthys/abyss/ModuleSpec;->parse(Ljava/lang/String;Ljava/util/Set;Lorg/ichthys/abyss/ModuleSpec$FileText;Ljava/util/Set;)Lorg/ichthys/abyss/ModuleSpec;

    move-result-object p0

    return-object p0
.end method

.method static servedFeatures()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    const-string v1, "/system_ext/etc/abyss/features"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_43

    :try_start_12
    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-static {v0, v2}, Ljava/nio/file/Files;->readAllLines(Ljava/nio/file/Path;Ljava/nio/charset/Charset;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_20
    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_42

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_20

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_20

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_41
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_41} :catch_43

    goto :goto_20

    :cond_42
    return-object v1

    :catch_43
    :cond_43
    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->FALLBACK_FEATURES:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object v1
.end method

.method private static setting(Lorg/ichthys/abyss/ModuleSpec$Ctx;Ljava/lang/String;Ljava/lang/Object;)Lorg/ichthys/abyss/ModuleSpec$Setting;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/ichthys/abyss/ModuleSpec$Invalid;
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "settings."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lorg/ichthys/abyss/ModuleSpec;->SETTING_KEY:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_48f

    invoke-static {p2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    if-eqz p2, :cond_488

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "\'"

    if-eqz v2, :cond_71

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v4, Lorg/ichthys/abyss/ModuleSpec;->SETTING_KEYS:Ljava/util/Set;

    invoke-interface {v4, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3f

    goto :goto_28

    :cond_3f
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown key \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\' in setting \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_71
    new-instance v1, Lorg/ichthys/abyss/ModuleSpec$Setting;

    invoke-direct {v1}, Lorg/ichthys/abyss/ModuleSpec$Setting;-><init>()V

    iput-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".type"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "type"

    invoke-virtual {p0, p2, v5, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    const-string v9, "secret"

    const-string v10, "set"

    const-string v5, "text"

    const-string v6, "number"

    const-string v7, "bool"

    const-string v8, "enum"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iget-object v5, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_472

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".label"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "label"

    invoke-virtual {p0, p2, v5, v2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->reqStr(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v6, 0x20

    if-gt v2, v6, :cond_45c

    const-string v2, "help"

    invoke-static {p2, v2}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->help:Ljava/lang/String;

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->help:Ljava/lang/String;

    if-eqz v2, :cond_ff

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->help:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v4, 0x78

    if-gt v2, v4, :cond_e7

    goto :goto_ff

    :cond_e7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".help"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "help is longer than 120 characters"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_ff
    :goto_ff
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v4, "optional"

    invoke-interface {p2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->optional:Z

    const-string v2, "env"

    invoke-interface {p2, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11a

    invoke-static {p2, v2}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_11e

    :cond_11a
    invoke-static {p1}, Lorg/ichthys/abyss/ModuleSpec;->upperSnake(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_11e
    iput-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    if-eqz p1, :cond_431

    sget-object p1, Lorg/ichthys/abyss/ModuleSpec;->ENV:Ljava/util/regex/Pattern;

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-eqz p1, :cond_431

    sget-object p1, Lorg/ichthys/abyss/ModuleSpec;->RESERVED_ENV:Ljava/util/Set;

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_431

    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    const-string v2, "ABYSS_"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_431

    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    const-string v2, "LD_"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_431

    const-string p1, "min"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleSpec;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    const-string p1, "max"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleSpec;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    const-string p1, "step"

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a3

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lorg/ichthys/abyss/ModuleSpec;->num(Ljava/lang/Object;)Ljava/lang/Double;

    move-result-object p1

    if-eqz p1, :cond_18b

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmpg-double v2, v6, v8

    if-lez v2, :cond_18b

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    iput-wide v6, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->step:D

    goto :goto_1a3

    :cond_18b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".step"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "step must be a positive number"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_1a3
    :goto_1a3
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v2, "integer"

    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->integer:Z

    const-string p1, "unit"

    invoke-static {p2, p1}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->unit:Ljava/lang/String;

    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->unit:Ljava/lang/String;

    if-eqz p1, :cond_1e0

    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->unit:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/16 v2, 0x8

    if-gt p1, v2, :cond_1c8

    goto :goto_1e0

    :cond_1c8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".unit"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "unit is longer than 8 characters"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_1e0
    :goto_1e0
    const-string p1, "minLength"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/Long;

    if-eqz v2, :cond_1f7

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    long-to-int p1, v6

    iput p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->minLength:I

    :cond_1f7
    const-string p1, "maxLength"

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/Long;

    if-eqz v2, :cond_233

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    const-wide/16 v8, 0x1

    cmp-long p1, v6, v8

    if-ltz p1, :cond_21b

    const-wide/16 v8, 0x3e8

    cmp-long p1, v6, v8

    if-gtz p1, :cond_21b

    long-to-int p1, v6

    iput p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->maxLength:I

    goto :goto_233

    :cond_21b
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".maxLength"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "maxLength must be 1..1000"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_233
    :goto_233
    const-string p1, "pattern"

    invoke-static {p2, p1}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->pattern:Ljava/lang/String;

    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->pattern:Ljava/lang/String;

    if-eqz p1, :cond_25d

    :try_start_23f
    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->pattern:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    :try_end_244
    .catch Ljava/util/regex/PatternSyntaxException; {:try_start_23f .. :try_end_244} :catch_245

    goto :goto_25d

    :catch_245
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".pattern"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "pattern is not a valid regular expression"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_25d
    :goto_25d
    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    const-string v2, "enum"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v4, "set"

    if-nez p1, :cond_271

    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_396

    :cond_271
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".choices"

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v7, "choices"

    invoke-virtual {p0, p2, v7, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->optList(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_40a

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x2

    if-lt v7, v8, :cond_40a

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    const/16 v9, 0x14

    if-le v7, v9, :cond_29b

    goto/16 :goto_40a

    :cond_29b
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_29f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v7, v2, Ljava/lang/String;

    if-eqz v7, :cond_2b9

    iget-object v7, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    check-cast v2, Ljava/lang/String;

    filled-new-array {v2, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29f

    :cond_2b9
    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    if-eqz v7, :cond_2f9

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    const-string v9, "value"

    invoke-static {v7, v9}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2f9

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    invoke-static {v7, v5}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_2f9

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v7

    if-ne v7, v8, :cond_2f9

    iget-object v7, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v10

    invoke-static {v10, v9}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v2}, Lorg/ichthys/abyss/ModJson;->map(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v2, v5}, Lorg/ichthys/abyss/ModJson;->str(Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v9, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_29f

    :cond_2f9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "a choice is \"value\" or { value; label; }"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_30f
    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_396

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_322
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_396

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v7, v4, v5

    invoke-interface {p1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36f

    sget-object v7, Lorg/ichthys/abyss/ModuleSpec;->SET_VALUE:Ljava/util/regex/Pattern;

    aget-object v8, v4, v5

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v7

    if-eqz v7, :cond_346

    goto :goto_322

    :cond_346
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aget-object p2, v4, v5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "a set\'s values are letters, digits, _ and - (\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\')"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_36f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aget-object p2, v4, v5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "duplicate set value \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_396
    const-string p1, "pick"

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_403

    const-string p1, "test"

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_403

    const-string p1, "default"

    invoke-interface {p2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_402

    invoke-virtual {v1}, Lorg/ichthys/abyss/ModuleSpec$Setting;->isSecret()Z

    move-result v2

    const-string v3, ".default"

    if-nez v2, :cond_3ec

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    iget-object p1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    invoke-virtual {v1, p1}, Lorg/ichthys/abyss/ModuleSpec$Setting;->check(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_3c5

    goto :goto_402

    :cond_3c5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "default fails its own rules ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_3ec
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "a secret has no default: nobody ships a key"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_402
    :goto_402
    return-object v1

    :cond_403
    const-string p1, "pick/test call a connector; a pure module has none"

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_40a
    :goto_40a
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_424

    const-string p2, "an enum"

    goto :goto_426

    :cond_424
    const-string p2, "a set"

    :goto_426
    const-string v0, " needs 2 to 20 choices"

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_431
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".env"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->env:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "variable name \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\' is not allowed"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_45c
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "label is longer than 32 characters"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_472
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "type must be text, number, bool, enum, set or secret"

    invoke-virtual {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_488
    const-string p1, "a setting is { type; label; \u2026 }"

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0

    :cond_48f
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "setting name \'"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\' must match [a-zA-Z][a-zA-Z0-9]*"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/ichthys/abyss/ModuleSpec$Ctx;->err(Ljava/lang/String;Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Invalid;

    move-result-object p0

    throw p0
.end method

.method static upperSnake(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_27

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v3

    if-eqz v3, :cond_1d

    if-lez v1, :cond_1d

    const/16 v3, 0x5f

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1d
    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method caps(Ljava/util/Map;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec;->netSettings:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, " (links from it: same origin only)"

    if-eqz v2, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez p1, :cond_b

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "net $settings."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_30
    const-string v1, "net "

    const-string v2, " lan"

    const-string v4, ""

    if-eqz p1, :cond_6b

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleSpec;->netOrigins(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_40
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_99

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lorg/ichthys/abyss/ModuleSpec;->isLan(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_54

    move-object v6, v2

    goto :goto_55

    :cond_54
    move-object v6, v4

    :goto_55
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_40

    :cond_6b
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec;->netLiteral:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_71
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_99

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lorg/ichthys/abyss/ModuleSpec;->isLan(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_85

    move-object v5, v2

    goto :goto_86

    :cond_85
    move-object v5, v4

    :goto_86
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_71

    :cond_99
    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec;->loads:Z

    if-eqz p1, :cond_a2

    const-string p1, "lease wifi while a screen loads"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a2
    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec;->bursts:Z

    if-eqz p1, :cond_ab

    const-string p1, "lease wifi bursts while playing"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_ab
    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec;->continuous:Z

    if-eqz p1, :cond_b4

    const-string p1, "lease wifi while playing"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_b4
    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec;->streams:Z

    if-eqz p1, :cond_bd

    const-string p1, "needs media"

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_bd
    iget-boolean p0, p0, Lorg/ichthys/abyss/ModuleSpec;->captures:Z

    if-eqz p0, :cond_c6

    const-string p0, "post capture"

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c6
    return-object v0
.end method

.method netOrigins(Ljava/util/Map;)Ljava/util/Set;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashSet;

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec;->netLiteral:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec;->netSettings:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x0

    if-nez p1, :cond_1e

    move-object v4, v3

    goto :goto_22

    :cond_1e
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    :goto_22
    if-nez v4, :cond_30

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/ModuleSpec;->setting(Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Setting;

    move-result-object v5

    if-eqz v5, :cond_30

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/ModuleSpec;->setting(Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Setting;

    move-result-object v2

    iget-object v4, v2, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    :cond_30
    instance-of v2, v4, Ljava/lang/String;

    if-eqz v2, :cond_3a

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lorg/ichthys/abyss/ModuleSpec;->origin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_3a
    if-eqz v3, :cond_d

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_40
    return-object v0
.end method

.method permissions(Ljava/util/Map;Lorg/ichthys/abyss/ModuleSpec$Words;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Lorg/ichthys/abyss/ModuleSpec$Words;",
            ")",
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/ModuleSpec$Permission;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/ModuleSpec;->netOrigins(Ljava/util/Map;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Lorg/ichthys/abyss/ModuleSpec$Permission;

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleSpec;->isLan(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_24

    const-string v3, "Network: only %1$s, on your home network. Links it hands back must point to the same address."

    goto :goto_26

    :cond_24
    const-string v3, "Network: only %1$s, on the internet. Links it hands back must point to the same address."

    :goto_26
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p2, v3, v4}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleSpec;->isLan(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_37

    const-string v4, " lan"

    goto :goto_39

    :cond_37
    const-string v4, ""

    :goto_39
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "net "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lorg/ichthys/abyss/ModuleSpec$Permission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_51
    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec;->bursts:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_68

    new-instance p1, Lorg/ichthys/abyss/ModuleSpec$Permission;

    const-string v2, "Wi-Fi in Abyss while it plays: a short burst every so often (15 seconds to a few minutes), not all the time."

    new-array v3, v1, [Ljava/lang/Object;

    invoke-interface {p2, v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "lease wifi bursts while playing"

    invoke-direct {p1, v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Permission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_68
    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec;->continuous:Z

    if-eqz p1, :cond_7e

    new-instance p1, Lorg/ichthys/abyss/ModuleSpec$Permission;

    const-string v2, "Wi-Fi in Abyss the whole time it plays: a live stream keeps Wi-Fi on, so it uses more battery than music on the phone."

    new-array v3, v1, [Ljava/lang/Object;

    invoke-interface {p2, v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "lease wifi while playing"

    invoke-direct {p1, v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Permission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7e
    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec;->streams:Z

    if-eqz p1, :cond_94

    new-instance p1, Lorg/ichthys/abyss/ModuleSpec$Permission;

    const-string v2, "Plays audio through your headphones."

    new-array v3, v1, [Ljava/lang/Object;

    invoke-interface {p2, v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "needs media"

    invoke-direct {p1, v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Permission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_94
    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec;->loads:Z

    if-eqz p1, :cond_aa

    new-instance p1, Lorg/ichthys/abyss/ModuleSpec$Permission;

    const-string v2, "Wi-Fi in Abyss for a moment when you open one of its lists."

    new-array v3, v1, [Ljava/lang/Object;

    invoke-interface {p2, v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "lease wifi while a screen loads"

    invoke-direct {p1, v2, v3}, Lorg/ichthys/abyss/ModuleSpec$Permission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_aa
    iget-boolean p0, p0, Lorg/ichthys/abyss/ModuleSpec;->captures:Z

    if-eqz p0, :cond_c0

    new-instance p0, Lorg/ichthys/abyss/ModuleSpec$Permission;

    const-string p1, "Saves the song you hear when you press Volume Down + Power (to Captures)."

    new-array v2, v1, [Ljava/lang/Object;

    invoke-interface {p2, p1, v2}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "post capture"

    invoke-direct {p0, p1, v2}, Lorg/ichthys/abyss/ModuleSpec$Permission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c0
    new-instance p0, Lorg/ichthys/abyss/ModuleSpec$Permission;

    const-string p1, "Runs no code of its own: Abyss draws its screens and plays its audio. It can\'t read your files, other modules or your keys."

    new-array v1, v1, [Ljava/lang/Object;

    invoke-interface {p2, p1, v1}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "runtime pure"

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModuleSpec$Permission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method setting(Ljava/lang/String;)Lorg/ichthys/abyss/ModuleSpec$Setting;
    .registers 4

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec;->settings:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v1, v0, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    return-object v0

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method
