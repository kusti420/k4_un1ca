.class final Lcom/samsung/android/settings/extended/ui/K4BootEvidence;
.super Ljava/lang/Object;
.source "K4BootEvidence.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;
    }
.end annotation


# static fields
.field private static final BUILDS:Ljava/util/regex/Pattern;

.field private static final DFC:Ljava/lang/String; = "(rmnet_dfc: (?:added|removed|dropped|stopped|resumed) mux=[0-9]{1,3} bearer=[0-9]{1,3} t=[0-9]{1,12} stopped=-?[0-9]{1,12} grant=[0-9]{1,10} tx_off=[0-9] rat=-?[0-9]{1,3} off=[0-9]{1,10} on=[0-9]{1,10} held=[0-9]{1,10} held_all=[0-9]{1,10} wd=[0-9]{1,10})$"

.field private static final END_SUSPEND:Ljava/util/regex/Pattern;

.field private static final EVENTS:Ljava/util/regex/Pattern;

.field private static final FILE:Ljava/lang/String; = "(?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6})"

.field private static final INPUT_TIMEOUT:Ljava/util/regex/Pattern;

.field private static final MOD:Ljava/lang/String; = "(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?"

.field private static final MODULE:Ljava/util/regex/Pattern;

.field private static final MODULES:Ljava/util/regex/Pattern;

.field private static final PANIC:Ljava/lang/String; = "(Oops(?:: Fatal exception(?: in interrupt)?| - BUG: Fatal exception)?|Fatal exception(?: in interrupt)?|hung_task: blocked tasks|softlockup: hung tasks|Hard LOCKUP|RCU Stall|Attempted to kill init|Attempted to kill the idle task|sysrq triggered crash|Asynchronous SError Interrupt|panic_on_warn set|Out of memory)"

.field private static final PERSONAL:Ljava/util/regex/Pattern;

.field private static final PREFIX:Ljava/util/regex/Pattern;

.field private static final REGISTER:Ljava/util/regex/Pattern;

.field private static final REGISTERS:Ljava/util/regex/Pattern;

.field private static final RELEASE:Ljava/util/regex/Pattern;

.field private static final RULES:[Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

.field private static final SCREEN_ON:Ljava/util/regex/Pattern;

.field private static final SUB:Ljava/lang/String; = "(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws)"

.field private static final SYM:Ljava/lang/String; = "([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})"

.field private static final VERSION:Ljava/lang/String; = "[0-9]{1,4}\\.[0-9]{1,4}\\.[0-9]{1,6}(-degoogled)?"

.field private static final WLAN:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 12
    const-string v0, "[0-9]{1,4}\\.[0-9]{1,4}\\.[0-9]{1,6}(-degoogled)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->RELEASE:Ljava/util/regex/Pattern;

    .line 13
    const-string v0, "[0-9]{10,11}:(unknown|[0-9]{1,4}\\.[0-9]{1,4}\\.[0-9]{1,6}(-degoogled)?)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->BUILDS:Ljava/util/regex/Pattern;

    .line 14
    const-string v0, "[0-9]{10,11}:(unknown|user|update|battery|thermal|rescueparty|bootchecker|kernel_panic|watchdog)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->EVENTS:Ljava/util/regex/Pattern;

    .line 90
    const-string v0, "([0-9][ .:-]?){7}|([0-9A-Fa-f]{2}[:.-]){5}[0-9A-Fa-f]{2}|[0-9A-Fa-f]{0,4}(:[0-9A-Fa-f]{0,4}){2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->PERSONAL:Ljava/util/regex/Pattern;

    .line 129
    const/16 v0, 0x2c

    new-array v0, v0, [Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    .line 130
    const-string v1, "^Kernel panic - not syncing: (Oops(?:: Fatal exception(?: in interrupt)?| - BUG: Fatal exception)?|Fatal exception(?: in interrupt)?|hung_task: blocked tasks|softlockup: hung tasks|Hard LOCKUP|RCU Stall|Attempted to kill init|Attempted to kill the idle task|sysrq triggered crash|Asynchronous SError Interrupt|panic_on_warn set|Out of memory)"

    const-string v2, "Kernel panic - not syncing: $1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 131
    const-string v1, "^Kernel panic - not syncing: subsys-restart: Resetting the SoC - (wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws) crashed"

    const-string v2, "Kernel panic - not syncing: subsys-restart $1 crashed"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 133
    const-string v1, "^Kernel panic - not syncing"

    const-string v2, "Kernel panic - not syncing: -"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 134
    const-string v1, "^Unable to handle kernel (NULL pointer dereference|paging request|read from unreadable memory|write to read-only memory|execute from non-executable memory|access to user memory outside uaccess routines) at virtual address ([0-9a-f]{16})"

    const-string v2, "Unable to handle kernel $1 at virtual address $2"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 137
    const-string v1, "^Internal error: (Oops(?: - [A-Za-z]{1,20})?|synchronous external abort|SP/PC alignment exception): ([0-9a-f]{1,16}) \\[#([0-9]{1,3})\\]"

    const-string v2, "Internal error: $1: $2 [#$3]"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 139
    const-string v1, "^kernel BUG at (?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6})"

    const-string v2, "kernel BUG at $1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 140
    const-string v1, "^BUG: (KASAN|KFENCE): ([a-z]+(?:[ -][a-z]+){0,4}) in ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})"

    const-string v2, "BUG: $1: $2 in $3"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 141
    const-string v1, "^BUG: (scheduling while atomic|spinlock lockup suspected|spinlock recursion|sleeping function called from invalid context|workqueue lockup|Bad page state|Bad page map|list corruption)"

    const-string v2, "BUG: $1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 143
    const-string v1, "^(?:watchdog: )?BUG: (soft|hard) lockup - CPU#([0-9]{1,2}) stuck for ([0-9]{1,5})s"

    const-string v2, "BUG: $1 lockup - CPU#$2 stuck for $3s"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 145
    const-string v1, "^WARNING: CPU: ([0-9]{1,2}) PID: [0-9]{1,7} at (?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6}) ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?"

    const-string v2, "WARNING: CPU: $1 at $2 $3 [$4]"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 147
    const-string v1, "^(Watchdog (?:bark|bite))"

    const-string v2, "$1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xa

    aput-object v1, v0, v3

    .line 148
    const-string v1, "^INFO: task .*:[0-9]{1,7} blocked for more than ([0-9]{1,6}) seconds"

    const-string v3, "INFO: task - blocked for more than $1 seconds"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xb

    aput-object v1, v0, v3

    .line 150
    const-string v1, "^rcu: INFO: (rcu_[a-z]+) (self-detected stall|detected stalls|detected expedited stalls)"

    const-string v3, "rcu: $1 $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xc

    aput-object v1, v0, v3

    .line 151
    const-string v1, "^SError Interrupt on CPU([0-9]{1,2}), code 0x([0-9a-f]{1,16})"

    const-string v3, "SError Interrupt on CPU$1, code 0x$2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xd

    aput-object v1, v0, v3

    .line 152
    const-string v1, "^UBSAN: (array-index-out-of-bounds|shift-out-of-bounds|signed-integer-overflow|misaligned-access|null-ptr-deref|object-size-mismatch|load of invalid value|Undefined behaviour)(?: in (?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6}))?"

    const-string v3, "UBSAN: $1 $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xe

    aput-object v1, v0, v3

    .line 155
    const-string v1, "^UBSAN: "

    const-string v3, "UBSAN: -"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xf

    aput-object v1, v0, v3

    .line 156
    const-string v1, "^CFI failure at ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6}) \\(target: ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})"

    const-string v3, "CFI failure at $1 target $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x10

    aput-object v1, v0, v3

    .line 157
    const-string v1, "^remoteproc remoteproc[0-9]{1,2}: (crash detected|handling crash #[0-9]{1,3}) in [a-z0-9:]{0,12}(?:remoteproc-)?(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws)(?:@[0-9a-f]{1,8})?(?:: type (fatal error|watchdog|mmufault))?"

    const-string v3, "remoteproc: $1 in $2 $3"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x11

    aput-object v1, v0, v3

    .line 160
    const-string v1, "^(?:qcom_q6v5_pas|qcom_q6v5|subsys-pil-tz) [a-z0-9:,._-]{0,30}?(?:remoteproc-)?(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws)(?:@[0-9a-f]{1,8})?: (fatal error received|watchdog received|rproc crash)(?:: (?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6}))?"

    const-string v3, "remoteproc: $1 $2 $3"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x12

    aput-object v1, v0, v3

    .line 163
    const-string v1, "^subsys-restart: (?:subsystem_restart_dev\\(\\): )?.{0,20}?(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws) crash"

    const-string v3, "subsys-restart: $1 crash"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x13

    aput-object v1, v0, v3

    .line 164
    const-string v1, "^(Mem abort info:|Data abort info:|Call trace:|---\\[ end trace)"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x14

    aput-object v1, v0, v3

    .line 165
    const-string v1, "^ESR = 0x([0-9a-f]{1,16})$"

    const-string v3, "ESR = 0x$1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x15

    aput-object v1, v0, v3

    .line 166
    const-string v1, "^EC = 0x([0-9a-f]{1,2}): (DABT|IABT) \\((current|lower) EL\\)"

    const-string v3, "EC = 0x$1: $2 $3 EL"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x16

    aput-object v1, v0, v3

    .line 167
    const-string v1, "^FSC = 0x([0-9a-f]{1,2}): (level [0-3] (?:translation|permission|access flag) fault)"

    const-string v3, "FSC = 0x$1: $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x17

    aput-object v1, v0, v3

    .line 168
    const-string v1, "^(pc|lr) : ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?"

    const-string v3, "$1 : $2 [$3]"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x18

    aput-object v1, v0, v3

    .line 169
    const-string v1, "^([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?$"

    const-string v3, "$1 [$2]"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x19

    aput-object v1, v0, v3

    .line 170
    const-string v1, "^CPU: ([0-9]{1,2}) (?:UID: [0-9]{1,7} )?PID: ([0-9]{1,7}) Comm: .*?(?: ([0-9]\\.[0-9]{1,3}\\.[0-9]{1,3}-[0-9a-z]{1,8}(?:-g[0-9a-f]{7,16})?)(?: #[0-9]+.*)?)?$"

    const-string v3, "CPU: $1 PID: $2 Comm: - $3"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1a

    aput-object v1, v0, v3

    .line 173
    const-string v1, "^Workqueue: .* ([a-z_][a-z0-9_]{2,60})(?: \\[([a-z0-9_]{1,40})\\])?$"

    const-string v3, "Workqueue: - $1 [$2]"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1b

    aput-object v1, v0, v3

    .line 174
    const-string v1, "(?:^|: )(Watchdog (?:bark|bite))"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1c

    aput-object v1, v0, v3

    .line 175
    const-string v1, "^(POFF|OFF|ON|PON|FAULT[0-9]?|WARM RESET|S3 RESET) ?: ?([A-Z][A-Z0-9_]{1,30})(?:\\[[A-Z]\\])?"

    const-string v3, "$1 : $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1d

    aput-object v1, v0, v3

    .line 176
    const-string v1, "^PM: PON by ([A-Z0-9_]{2,20})$"

    const-string v3, "PM: PON by $1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1e

    aput-object v1, v0, v3

    .line 177
    const-string v1, "^\\(sec_debug_update_restart_reason\\) .{0,20}?pon reason = 0x([0-9a-f]{1,4})"

    const-string v3, "pon reason = 0x$1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1f

    aput-object v1, v0, v3

    .line 178
    const-string v1, "^\\(sec_debug_update_restart_reason\\) reboot cmd : (shell|recovery|bootloader|download|userrequested)\\b"

    const-string v3, "reboot cmd : $1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x20

    aput-object v1, v0, v3

    .line 180
    const-string v1, "^reboot: (Restarting system|Power down|System halted)"

    const-string v3, "reboot: $1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x21

    aput-object v1, v0, v3

    .line 181
    const-string v1, "(?i)^thermal thermal_zone([0-9]{1,3}): .{0,30}?critical temperature reached ?\\(?([0-9]{1,7})"

    const-string v3, "thermal zone $1 critical temperature $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x22

    aput-object v1, v0, v3

    .line 183
    const-string v1, "(?i)^(?:[a-z_-]{1,20}: )?thermal shutdown"

    const-string v3, "thermal shutdown"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x23

    aput-object v1, v0, v3

    .line 184
    const-string v1, "^(UVLO) on (PM[0-9A-Z]{3,8})$"

    const-string v3, "$1 on $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x24

    aput-object v1, v0, v3

    .line 185
    const-string v1, "(?i)^(?:[a-z0-9_-]{1,30}: )?(under-?voltage)"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x25

    aput-object v1, v0, v3

    .line 186
    const-string v1, "^ufshcd-qcom [0-9a-f]{1,8}\\.ufsh?c: (saved_err=0x[0-9a-f]{1,8}, saved_uic_err=0x[0-9a-f]{1,8})"

    const-string v3, "ufs $1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x26

    aput-object v1, v0, v3

    .line 187
    const-string v1, "^ufshcd-qcom [0-9a-f]{1,8}\\.ufsh?c: (ufshcd_[a-z_]{3,50}): .{0,60}?(?:err|failed)[a-z =]{0,12}(-[0-9]{1,5})"

    const-string v3, "ufs $1 error $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x27

    aput-object v1, v0, v3

    .line 189
    const-string v1, "^(mmc[0-9]): (?:error (-[0-9]{1,5})|(Timeout waiting for hardware (?:cmd )?interrupt))"

    const-string v3, "$1: error $2$3"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x28

    aput-object v1, v0, v3

    .line 190
    const-string v1, "I/O error, dev (sd[a-z][0-9]{0,3}|mmcblk[0-9]{1,2}(?:p[0-9]{1,3})?), sector ([0-9]{1,12})"

    const-string v3, "I/O error, dev $1, sector $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x29

    aput-object v1, v0, v3

    .line 192
    const-string v1, "^(rmnet_dfc: (?:added|removed|dropped|stopped|resumed) mux=[0-9]{1,3} bearer=[0-9]{1,3} t=[0-9]{1,12} stopped=-?[0-9]{1,12} grant=[0-9]{1,10} tx_off=[0-9] rat=-?[0-9]{1,3} off=[0-9]{1,10} on=[0-9]{1,10} held=[0-9]{1,10} held_all=[0-9]{1,10} wd=[0-9]{1,10})$"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v2, 0x2a

    aput-object v1, v0, v2

    .line 193
    const-string v1, "^rmnet_dfc: (flow add failed mux=[0-9]{1,3} bearer=[0-9]{1,3} rc=-?[0-9]{1,5})$"

    const-string v2, "rmnet_dfc: $1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v2, 0x2b

    aput-object v1, v0, v2

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->RULES:[Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    .line 196
    const-string v0, "^(?:<[0-9]{1,3}>)?\\s*(?:\\[\\s*([0-9]{1,8}\\.[0-9]{6})\\])?\\s*(?:\\[[^\\]]{0,60}\\]\\s*)?(?:\\{[0-9]{1,12}\\}\\s*|[A-Z] -\\s+[0-9]{1,10} - )?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->PREFIX:Ljava/util/regex/Pattern;

    .line 198
    const-string v0, "^(?:(?:x[0-9]{1,2} ?|sp ): [0-9a-f]{16} ?){1,4}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->REGISTERS:Ljava/util/regex/Pattern;

    .line 200
    const-string v0, "(x[0-9]{1,2}|sp) ?: ([0-9a-f]{16})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->REGISTER:Ljava/util/regex/Pattern;

    .line 201
    const-string v0, "^(?:Modules linked in:)?(?: ?[a-z0-9_]{1,40}\\([A-Z]{1,6}\\))+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULES:Ljava/util/regex/Pattern;

    .line 202
    const-string v0, "[a-z0-9_]{1,40}\\([A-Z]{1,6}\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULE:Ljava/util/regex/Pattern;

    .line 309
    const-string v0, "powermanagerservice(: |\\x00)screen on took ([0-9]{1,9}) ms(?=[\\r\\n\\x00]|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->SCREEN_ON:Ljava/util/regex/Pattern;

    .line 311
    const-string v0, "activitymanager(: |\\x00)(reason: )?input dispatching timed out[ .(]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->INPUT_TIMEOUT:Ljava/util/regex/Pattern;

    .line 313
    const-string v0, "android\\.system\\.suspend-service(: |\\x00)!@systemsuspend: write mem\\+[\\r\\n\\x00]*\\z"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->END_SUSPEND:Ljava/util/regex/Pattern;

    .line 325
    const-string v0, "wlan_forced_stop"

    const-string v1, "wlan driver forced stop"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "wow_refused"

    const-string v1, "fw not ready to wow"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "wmi_tlv_error"

    const-string v1, "wmitlv_check_tlv_params"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "rxdma_ring_error"

    const-string v1, "whal_wmac_rxdma2reo_ring_empty_check"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "wlan_recovering"

    const-string v1, "is_driver_recovering 1"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "icnss_shutdown"

    const-string v1, "received shutdown indication"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "wlan_fw_ready"

    const-string v1, "wlan fw is ready"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "wpss_crash"

    const-string v1, "crash detected in 8a00000.remoteproc-wpss"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "remoteproc_crash"

    const-string v1, "crash detected in"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "remoteproc_fatal"

    const-string v1, "fatal error received"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "remoteproc_watchdog"

    const-string v1, "watchdog received"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    filled-new-array/range {v2 .. v12}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WLAN:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static allowed(Ljava/lang/String;[Z)Ljava/lang/String;
    .registers 11

    .line 211
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->REGISTERS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const-string v1, ""

    const/4 v2, 0x1

    if-eqz v0, :cond_4e

    .line 212
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 213
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->REGISTER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 214
    :goto_1a
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_29

    const-string v0, " "

    goto :goto_2a

    :cond_29
    move-object v0, v1

    :goto_2a
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ": "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->register(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1a

    .line 215
    :cond_49
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 217
    :cond_4e
    const-string v0, "Modules linked in:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d7

    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULES:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_64

    goto/16 :goto_d7

    .line 223
    :cond_64
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->RULES:[Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_69
    if-ge v5, v3, :cond_d5

    aget-object v6, v0, v5

    .line 224
    iget-object v7, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v7, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 225
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-nez v8, :cond_7c

    .line 223
    add-int/lit8 v5, v5, 0x1

    goto :goto_69

    .line 226
    :cond_7c
    iget-boolean p0, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->headline:Z

    aput-boolean p0, p1, v4

    .line 227
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 228
    nop

    :goto_86
    iget-object p1, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v4, p1, :cond_c6

    .line 229
    iget-object p1, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 230
    const/16 v0, 0x24

    if-ne p1, v0, :cond_c1

    add-int/lit8 v0, v4, 0x1

    iget-object v3, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_c1

    iget-object v3, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_c1

    .line 231
    iget-object p1, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/lit8 p1, p1, -0x30

    invoke-virtual {v7, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 232
    if-eqz p1, :cond_bf

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    :cond_bf
    move v4, v0

    goto :goto_c4

    .line 234
    :cond_c1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 228
    :goto_c4
    add-int/2addr v4, v2

    goto :goto_86

    .line 237
    :cond_c6
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, " []"

    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 239
    :cond_d5
    const/4 p0, 0x0

    return-object p0

    .line 218
    :cond_d7
    :goto_d7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "modules:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 219
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 220
    :goto_e4
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_100

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const/16 v1, 0x8c

    if-ge v0, v1, :cond_100

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_e4

    .line 221
    :cond_100
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static cause(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 80
    if-eqz p0, :cond_70

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_70

    const-string v0, "unavailable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_70

    .line 81
    :cond_11
    const-string v0, "rwc=[0-9]{1,10} new=[01] [A-Za-z0-9_=|:.() /-]{1,91}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    const-string p0, "unreadable"

    return-object p0

    .line 83
    :cond_1c
    const-string v0, " new="

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x20

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 84
    sget-object v2, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->PERSONAL:Ljava/util/regex/Pattern;

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/16 v3, 0x5f

    if-eqz v2, :cond_5b

    .line 85
    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "withheld"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :cond_5b
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x7c

    const/16 v1, 0x2c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2f

    const/16 v1, 0x3a

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :cond_70
    :goto_70
    const-string p0, "unknown"

    return-object p0
.end method

.method static console(Ljava/lang/String;I)Ljava/lang/String;
    .registers 14

    .line 247
    const-string v0, "\nBoot info:\nLast boot reason:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    .line 248
    const/4 v1, 0x0

    if-gez v0, :cond_a

    goto :goto_e

    :cond_a
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :goto_e
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 249
    array-length v0, p0

    new-array v0, v0, [Ljava/lang/String;

    .line 250
    array-length v2, p0

    new-array v2, v2, [Z

    .line 251
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 252
    nop

    .line 253
    array-length v4, p0

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    move v6, v1

    :goto_24
    if-ltz v4, :cond_c2

    .line 254
    aget-object v7, p0, v4

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 255
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_34

    goto/16 :goto_be

    .line 256
    :cond_34
    add-int/lit8 v6, v6, 0x1

    .line 257
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0x7d0

    if-le v8, v9, :cond_42

    invoke-virtual {v7, v1, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 258
    :cond_42
    sget-object v8, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->PREFIX:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    .line 259
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_53

    invoke-virtual {v8, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    goto :goto_54

    :cond_53
    const/4 v9, 0x0

    .line 260
    :goto_54
    new-array v10, v5, [Z

    aput-boolean v1, v10, v1

    .line 261
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->end()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v10}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->allowed(Ljava/lang/String;[Z)Ljava/lang/String;

    move-result-object v7

    .line 262
    if-eqz v7, :cond_be

    if-nez v9, :cond_73

    invoke-virtual {v3, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_73

    goto :goto_be

    .line 263
    :cond_73
    if-eqz v9, :cond_8c

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 264
    :cond_8c
    const/16 v8, 0x20

    const/16 v9, 0x5f

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x2f

    const/16 v9, 0x3a

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x2b

    const/16 v9, 0x40

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    const-string v8, "[^a-zA-Z0-9._,:@=-]"

    const-string v9, "-"

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 265
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0xdc

    if-le v8, v9, :cond_b8

    invoke-virtual {v7, v1, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    :cond_b8
    aput-object v7, v0, v4

    .line 266
    aget-boolean v7, v10, v1

    aput-boolean v7, v2, v4

    .line 253
    :cond_be
    :goto_be
    add-int/lit8 v4, v4, -0x1

    goto/16 :goto_24

    .line 268
    :cond_c2
    array-length v3, p0

    new-array v3, v3, [Z

    .line 269
    nop

    .line 270
    move v4, v1

    move v7, v4

    move v8, v7

    :goto_c9
    const/4 v9, 0x2

    if-ge v4, v9, :cond_101

    .line 271
    array-length v9, p0

    sub-int/2addr v9, v5

    :goto_ce
    if-ltz v9, :cond_fe

    const/16 v10, 0xa0

    if-ge v7, v10, :cond_fe

    .line 272
    aget-object v10, v0, v9

    if-eqz v10, :cond_fb

    aget-boolean v10, v2, v9

    if-nez v4, :cond_de

    move v11, v5

    goto :goto_df

    :cond_de
    move v11, v1

    :goto_df
    if-eq v10, v11, :cond_e2

    goto :goto_fb

    .line 274
    :cond_e2
    aget-object v10, v0, v9

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v10, v8

    add-int/lit8 v10, v10, 0x16

    if-le v10, p1, :cond_ee

    goto :goto_fb

    .line 275
    :cond_ee
    aget-object v10, v0, v9

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v10, v10, 0x16

    add-int/2addr v8, v10

    .line 276
    aput-boolean v5, v3, v9

    .line 277
    add-int/lit8 v7, v7, 0x1

    .line 271
    :cond_fb
    :goto_fb
    add-int/lit8 v9, v9, -0x1

    goto :goto_ce

    .line 270
    :cond_fe
    add-int/lit8 v4, v4, 0x1

    goto :goto_c9

    .line 280
    :cond_101
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sub-int/2addr v6, v7

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 281
    nop

    :goto_10c
    array-length v2, p0

    if-ge v1, v2, :cond_121

    aget-boolean v2, v3, v1

    if-eqz v2, :cond_11e

    const/16 v2, 0xa

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-object v4, v0, v1

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11e
    add-int/lit8 v1, v1, 0x1

    goto :goto_10c

    .line 282
    :cond_121
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;
    .registers 4

    .line 109
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0, p1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method static history(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 8

    .line 17
    if-eqz p1, :cond_5

    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->BUILDS:Ljava/util/regex/Pattern;

    goto :goto_7

    :cond_5
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->EVENTS:Ljava/util/regex/Pattern;

    .line 18
    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    nop

    .line 20
    const-string v1, ","

    const/16 v2, 0x19

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_18
    if-ge v2, v1, :cond_3d

    aget-object v4, p0, v2

    .line 21
    invoke-virtual {p1, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/regex/Matcher;->matches()Z

    move-result v5

    if-nez v5, :cond_27

    goto :goto_3a

    .line 22
    :cond_27
    add-int/lit8 v5, v3, 0x1

    if-lez v3, :cond_30

    const/16 v3, 0x2c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 23
    :cond_30
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    const/16 v3, 0xc

    if-ne v5, v3, :cond_39

    move v3, v5

    goto :goto_3d

    :cond_39
    move v3, v5

    .line 20
    :goto_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 26
    :cond_3d
    :goto_3d
    if-nez v3, :cond_42

    const-string p0, "none"

    goto :goto_46

    :cond_42
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_46
    return-object p0
.end method

.method static synthetic lambda$wlan$0(Ljava/lang/Integer;Ljava/lang/Integer;)Ljava/lang/Integer;
    .registers 2

    .line 360
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p0, p1

    const/16 p1, 0x270f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static raw(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 66
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1d

    .line 67
    :cond_9
    const-string v0, "src=(proc|ap_health|none) rr=([0-9]{1,10}|na) pon=([0-9a-f]{16}|na) fault=([0-9a-f]{16}|na)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 68
    const/16 v0, 0x20

    const/16 v1, 0x2c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    goto :goto_1c

    :cond_1a
    const-string p0, "invalid"

    .line 67
    :goto_1c
    return-object p0

    .line 66
    :cond_1d
    :goto_1d
    const-string p0, "unavailable"

    return-object p0
.end method

.method static read(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 293
    const v0, 0x40001

    new-array v1, v0, [B

    .line 294
    const/4 v2, 0x0

    move v3, v2

    .line 295
    :goto_7
    if-ge v3, v0, :cond_1e

    .line 296
    sub-int v4, v0, v3

    invoke-virtual {p0, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 297
    if-gez v4, :cond_12

    goto :goto_1e

    .line 298
    :cond_12
    if-eqz v4, :cond_16

    .line 299
    add-int/2addr v3, v4

    .line 300
    goto :goto_7

    .line 298
    :cond_16
    new-instance p0, Ljava/io/IOException;

    const-string v0, "zero-byte read"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 301
    :cond_1e
    :goto_1e
    if-nez v3, :cond_23

    const-string p0, "empty"

    return-object p0

    .line 302
    :cond_23
    new-instance p0, Ljava/lang/String;

    const/high16 v4, 0x40000

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    if-ge v3, v0, :cond_33

    const/4 v2, 0x1

    :cond_33
    invoke-static {p0, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->scan(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    .line 303
    if-ge v3, v0, :cond_3a

    return-object p0

    .line 304
    :cond_3a
    const-string v0, "no_signature"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    const-string p0, "truncated"

    goto :goto_58

    :cond_45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ",truncated"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_58
    return-object p0
.end method

.method static varargs reason([Ljava/lang/String;)Ljava/lang/String;
    .registers 17

    .line 36
    move-object/from16 v0, p0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    const-string v4, "unknown"

    if-ge v3, v1, :cond_1d5

    aget-object v5, v0, v3

    .line 37
    if-eqz v5, :cond_1ce

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x100

    if-le v6, v7, :cond_17

    goto/16 :goto_1ce

    .line 38
    :cond_17
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x20

    const/16 v7, 0x5f

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x2d

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    .line 39
    nop

    .line 40
    const-string v6, ","

    const/16 v7, 0xc

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    move v8, v2

    move-object v9, v4

    :goto_37
    if-ge v8, v6, :cond_1c7

    aget-object v10, v5, v8

    .line 41
    const-string v11, "pon_uncleared"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    const/16 v12, 0xa

    if-eqz v11, :cond_4e

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    sub-int/2addr v11, v12

    invoke-virtual {v10, v2, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 42
    :cond_4e
    const-string v11, "((rescueparty|rescuehardy)_by_)?(bootchecker|coldchecker)(_r[0-9]{1,2})?"

    invoke-virtual {v10, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_59

    .line 43
    const-string v0, "bootchecker"

    return-object v0

    .line 44
    :cond_59
    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    const-string v13, "kernel_panic"

    const-string v14, "rescueparty"

    const-string v15, "watchdog"

    const-string v2, "user"

    const-string v7, "battery"

    const-string v12, "update"

    const-string v0, "thermal"

    sparse-switch v11, :sswitch_data_1d6

    :cond_6e
    goto/16 :goto_1ac

    :sswitch_70
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x3

    goto/16 :goto_1ad

    :sswitch_79
    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x0

    goto/16 :goto_1ad

    :sswitch_82
    const-string v11, "hw_watchdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xa

    goto/16 :goto_1ad

    :sswitch_8e
    const-string v11, "watchdog_bite"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x7

    goto/16 :goto_1ad

    :sswitch_99
    const-string v11, "userrequested"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x1b

    goto/16 :goto_1ad

    :sswitch_a5
    const-string v11, "wdog_bite"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xb

    goto/16 :goto_1ad

    :sswitch_b1
    const-string v11, "kernel_watchdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x9

    goto/16 :goto_1ad

    :sswitch_bd
    const-string v11, "low_battery"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x16

    goto/16 :goto_1ad

    :sswitch_c9
    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x6

    goto/16 :goto_1ad

    :sswitch_d2
    const-string v11, "rescueparty_warm_reboot"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x1

    goto/16 :goto_1ad

    :sswitch_dd
    const-string v11, "wpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xd

    goto/16 :goto_1ad

    :sswitch_e9
    const-string v11, "wdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x5

    goto/16 :goto_1ad

    :sswitch_f4
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x1c

    goto/16 :goto_1ad

    :sswitch_fe
    const-string v11, "tpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x14

    goto/16 :goto_1ad

    :sswitch_10a
    const-string v11, "spon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xe

    goto/16 :goto_1ad

    :sswitch_116
    const-string v11, "ppon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x10

    goto/16 :goto_1ad

    :sswitch_122
    const-string v11, "mpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xf

    goto/16 :goto_1ad

    :sswitch_12e
    const-string v11, "kpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x4

    goto/16 :goto_1ad

    :sswitch_139
    const-string v11, "dpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xc

    goto/16 :goto_1ad

    :sswitch_145
    const-string v11, "cpon"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x11

    goto :goto_1ad

    :sswitch_150
    const-string v11, "ota"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x17

    goto :goto_1ad

    :sswitch_15b
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x15

    goto :goto_1ad

    :sswitch_164
    const-string v11, "ota_update"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x19

    goto :goto_1ad

    :sswitch_16f
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x18

    goto :goto_1ad

    :sswitch_178
    const-string v11, "thermal_shutdown"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x13

    goto :goto_1ad

    :sswitch_183
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x12

    goto :goto_1ad

    :sswitch_18c
    const-string v11, "rescueparty_hard_reboot"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x2

    goto :goto_1ad

    :sswitch_196
    const-string v11, "watchdog_reset"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x8

    goto :goto_1ad

    :sswitch_1a1
    const-string v11, "system_update"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x1a

    goto :goto_1ad

    :goto_1ac
    const/4 v10, -0x1

    :goto_1ad
    packed-switch v10, :pswitch_data_24c

    goto :goto_1be

    .line 56
    :pswitch_1b1
    move-object v9, v2

    goto :goto_1be

    .line 55
    :pswitch_1b3
    move-object v9, v12

    goto :goto_1be

    .line 54
    :pswitch_1b5
    move-object v9, v7

    goto :goto_1be

    .line 53
    :pswitch_1b7
    return-object v0

    .line 52
    :pswitch_1b8
    const-string v0, "hardware_reset"

    return-object v0

    .line 49
    :pswitch_1bb
    return-object v15

    .line 47
    :pswitch_1bc
    return-object v13

    .line 46
    :pswitch_1bd
    return-object v14

    .line 40
    :goto_1be
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    const/4 v2, 0x0

    const/16 v7, 0xc

    goto/16 :goto_37

    .line 59
    :cond_1c7
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ce

    return-object v9

    .line 36
    :cond_1ce
    :goto_1ce
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    const/4 v2, 0x0

    goto/16 :goto_5

    .line 61
    :cond_1d5
    return-object v4

    :sswitch_data_1d6
    .sparse-switch
        -0x7ad93f27 -> :sswitch_1a1
        -0x6ce9a363 -> :sswitch_196
        -0x53e75793 -> :sswitch_18c
        -0x50706869 -> :sswitch_183
        -0x3a56c602 -> :sswitch_178
        -0x31ffc737 -> :sswitch_16f
        -0x196370b4 -> :sswitch_164
        -0x13be51f3 -> :sswitch_15b
        0x1af1c -> :sswitch_150
        0x2eb30c -> :sswitch_145
        0x2f276b -> :sswitch_139
        0x325604 -> :sswitch_12e
        0x333ec2 -> :sswitch_122
        0x349bdf -> :sswitch_116
        0x35f8fc -> :sswitch_10a
        0x366d5b -> :sswitch_fe
        0x36ebcb -> :sswitch_f4
        0x379d65 -> :sswitch_e9
        0x37ca78 -> :sswitch_dd
        0xc69b593 -> :sswitch_d2
        0x207e5a0d -> :sswitch_c9
        0x20f46422 -> :sswitch_bd
        0x22fdb3cf -> :sswitch_b1
        0x24c4d792 -> :sswitch_a5
        0x26fac003 -> :sswitch_99
        0x2e01c3ea -> :sswitch_8e
        0x30efbf3d -> :sswitch_82
        0x558e1933 -> :sswitch_79
        0x6902d7f5 -> :sswitch_70
    .end sparse-switch

    :pswitch_data_24c
    .packed-switch 0x0
        :pswitch_1bd
        :pswitch_1bd
        :pswitch_1bd
        :pswitch_1bc
        :pswitch_1bc
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1bb
        :pswitch_1b8
        :pswitch_1b8
        :pswitch_1b8
        :pswitch_1b8
        :pswitch_1b8
        :pswitch_1b7
        :pswitch_1b7
        :pswitch_1b7
        :pswitch_1b5
        :pswitch_1b5
        :pswitch_1b3
        :pswitch_1b3
        :pswitch_1b3
        :pswitch_1b3
        :pswitch_1b1
        :pswitch_1b1
    .end packed-switch
.end method

.method private static register(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 206
    const-string v0, "ffffff"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "000000000000"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const-string p0, "-"

    :cond_13
    :goto_13
    return-object p0
.end method

.method static release(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 30
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->RELEASE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_f

    :cond_d
    const-string p0, "unknown"

    :goto_f
    return-object p0
.end method

.method static resetHistory(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 73
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1d

    .line 74
    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x5b

    if-gt v0, v1, :cond_1a

    const-string v0, "[0-9]{1,10}:[A-Za-z_-]+(,[0-9]{1,10}:[A-Za-z_-]+){0,9}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_1c

    :cond_1a
    const-string p0, "unreadable"

    :goto_1c
    return-object p0

    .line 73
    :cond_1d
    :goto_1d
    const-string p0, "unknown"

    return-object p0
.end method

.method private static rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;
    .registers 4

    .line 113
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method static scan(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 317
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->scan(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static scan(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5

    .line 370
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 372
    const-string v1, "boot_status: !@ infinite reset happened"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 373
    const-string v1, "restarting system with command \'rescueparty_by_bootchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 374
    const-string v1, "restarting system with command \'rescuehardy_by_coldchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 375
    const-string v1, "restarting system with command \'rescueparty_by_coldchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_30

    :cond_2b
    const-string v1, ",bootchecker"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 376
    :cond_30
    const-string v1, "restarting system with command \'rescueparty warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 377
    const-string v1, "rescueparty: !@ attempting rescue level warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 378
    const-string v1, "restarting system with command \'rescueparty_warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 379
    const-string v1, "rescueparty: attempting rescue level warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_55

    :cond_50
    const-string v1, ",rescueparty"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 380
    :cond_55
    const-string v1, "kernel panic - not syncing"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_62

    const-string v1, ",kernel_panic"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 381
    :cond_62
    const-string v1, "watchdog: *** watchdog killing"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7a

    const-string v1, "watchdog bite"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7a

    .line 382
    const-string v1, "watchdog: bug: soft lockup"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7f

    :cond_7a
    const-string v1, ",watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 383
    :cond_7f
    const-string v1, "fatal exception:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8f

    const-string v1, "fatal signal "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_94

    :cond_8f
    const-string v1, ",crash"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 384
    :cond_94
    const-string v1, "activitymanager: anr in "

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_a4

    const-string v1, "am_anr:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a9

    :cond_a4
    const-string v1, ",anr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 385
    :cond_a9
    const-string v1, "shutdown,thermal"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b6

    const-string v1, ",thermal"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 386
    :cond_b6
    const-string v1, "shutdown,battery"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c3

    const-string v1, ",battery"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 389
    :cond_c3
    if-eqz p1, :cond_d6

    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->END_SUSPEND:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_d6

    const-string p1, ",suspend_unpaired"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 390
    :cond_d6
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->SCREEN_ON:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 391
    :cond_dc
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_f5

    .line 392
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x7d0

    if-le v1, v2, :cond_dc

    .line 393
    const-string p1, ",display_timeout"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 394
    nop

    .line 397
    :cond_f5
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->INPUT_TIMEOUT:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_106

    const-string p0, ",input_timeout"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 398
    :cond_106
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-nez p0, :cond_10f

    const-string p0, "no_signature"

    goto :goto_114

    :cond_10f
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_114
    return-object p0
.end method

.method static unexpected(Ljava/lang/String;)Z
    .registers 2

    .line 286
    const-string v0, "bootchecker"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "rescueparty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 287
    const-string v0, "watchdog"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "kernel_panic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 288
    const-string v0, "thermal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "battery"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 289
    const-string v0, "hardware_reset"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_39

    goto :goto_3b

    :cond_39
    const/4 p0, 0x0

    goto :goto_3c

    :cond_3b
    :goto_3b
    const/4 p0, 0x1

    .line 286
    :goto_3c
    return p0
.end method

.method static wlan(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    const v0, 0x200001

    new-array v1, v0, [B

    .line 342
    const/4 v2, 0x0

    move v3, v2

    .line 343
    :goto_7
    if-ge v3, v0, :cond_1e

    .line 344
    sub-int v4, v0, v3

    invoke-virtual {p0, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 345
    if-gez v4, :cond_12

    goto :goto_1e

    .line 346
    :cond_12
    if-eqz v4, :cond_16

    .line 347
    add-int/2addr v3, v4

    .line 348
    goto :goto_7

    .line 346
    :cond_16
    new-instance p0, Ljava/io/IOException;

    const-string v0, "zero-byte read"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 349
    :cond_1e
    :goto_1e
    if-nez v3, :cond_23

    const-string p0, "empty"

    return-object p0

    .line 350
    :cond_23
    new-instance p0, Ljava/lang/String;

    const/high16 v4, 0x200000

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->wlan(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 351
    if-ge v3, v0, :cond_37

    goto :goto_4a

    :cond_37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ",truncated"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4a
    return-object p0
.end method

.method static wlan(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    .line 355
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 356
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 357
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WLAN:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_10
    if-ge v4, v2, :cond_40

    aget-object v5, v1, v4

    .line 358
    move v6, v3

    move v7, v6

    .line 359
    :goto_16
    const/4 v8, 0x1

    aget-object v9, v5, v8

    invoke-virtual {p0, v9, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v6

    if-ltz v6, :cond_2d

    const/16 v9, 0x270f

    if-ge v7, v9, :cond_2d

    add-int/lit8 v7, v7, 0x1

    aget-object v8, v5, v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    add-int/2addr v6, v8

    goto :goto_16

    .line 360
    :cond_2d
    if-lez v7, :cond_3d

    aget-object v5, v5, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;

    invoke-direct {v7}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v5, v6, v7}, Ljava/util/LinkedHashMap;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 357
    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 362
    :cond_40
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_49

    const-string p0, "no_signature"

    return-object p0

    .line 363
    :cond_49
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 364
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_56
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_89

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 365
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_6b

    const-string v2, ""

    goto :goto_6d

    :cond_6b
    const-string v2, ","

    :goto_6d
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_56

    .line 366
    :cond_89
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
