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
.field private static final BOOT:Ljava/lang/String; = "boot=[0-9a-f]{8} start=([0-9]{1,10}|unknown) round=(r[0-9]{1,3}-[0-9a-f]{8,12}|unknown) rr=([0-9]{1,10}|na) before=([0-9]{1,10}|first) now=([0-9]{1,10}|missing|unreadable)"

.field private static final BUILDS:Ljava/util/regex/Pattern;

.field private static final CAUSE_NAMES:Ljava/lang/String; = "aop_arc_timeout|reset_keys|tz_rpm_err|tz_noc_error|tz_non_secure_wdt|tz_bimc_error|tz_xpu_violation|tz_unlisted|cpu_watchdog|secure_watchdog|kernel_panic|unlisted"

.field private static final COUNT:Ljava/lang/String; = "([0-9]{1,10}|missing|unreadable)"

.field private static final DFC:Ljava/lang/String; = "(rmnet_dfc: (?:added|removed|dropped|stopped|resumed) mux=[0-9]{1,3} bearer=[0-9]{1,3} t=[0-9]{1,12} stopped=-?[0-9]{1,12} grant=[0-9]{1,10} tx_off=[0-9] rat=-?[0-9]{1,3} off=[0-9]{1,10} on=[0-9]{1,10} held=[0-9]{1,10} held_all=[0-9]{1,10} wd=[0-9]{1,10})$"

.field private static final DRIVER:Ljava/util/regex/Pattern;

.field private static final END_SUSPEND:Ljava/util/regex/Pattern;

.field private static final ENTRY:Ljava/lang/String; = "missing|n=[0-9]{1,10} c=(aop_arc_timeout|reset_keys|tz_rpm_err|tz_noc_error|tz_non_secure_wdt|tz_bimc_error|tz_xpu_violation|tz_unlisted|cpu_watchdog|secure_watchdog|kernel_panic|unlisted)( up=([0-9]{1,10}|-))?( f=(0x[0-9a-fA-F]{1,8}|-))?( q=([0-9]{1,9}[.][0-9]|-))?( s=([0-9]{1,10}:[0-9]{1,10}|-))?( cpu=([Rp]{1,8}|-))?( more=cut)?"

.field private static final EVENTS:Ljava/util/regex/Pattern;

.field private static final FILE:Ljava/lang/String; = "(?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6})"

.field private static final FUNCTION:Ljava/util/regex/Pattern;

.field private static final INPUT_TIMEOUT:Ljava/util/regex/Pattern;

.field private static final MOD:Ljava/lang/String; = "(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?"

.field private static final MODULE:Ljava/util/regex/Pattern;

.field private static final MODULES:Ljava/util/regex/Pattern;

.field private static final MODULE_TAG:Ljava/util/regex/Pattern;

.field private static final NUMBERED:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PANIC:Ljava/lang/String; = "(Oops(?:: Fatal exception(?: in interrupt)?| - BUG: Fatal exception)?|Fatal exception(?: in interrupt)?|hung_task: blocked tasks|softlockup: hung tasks|Hard LOCKUP|RCU Stall|Attempted to kill init|Attempted to kill the idle task|sysrq triggered crash|Asynchronous SError Interrupt|panic_on_warn set|Out of memory)"

.field private static final PAST:Ljava/lang/String; = "boot=[0-9a-f]{8} verdict=(reset_proven|power_key_held|orderly_restart_proven|unknown) why=[a-z_]{1,40}( up=[0-9]{1,10})?"

.field private static final PREFIX:Ljava/util/regex/Pattern;

.field private static final REGISTER:Ljava/util/regex/Pattern;

.field private static final REGISTERS:Ljava/util/regex/Pattern;

.field private static final REGISTERS_RAW:Ljava/lang/String; = "n=[0-9]{1,10} arc=(-|0x[0-9a-f]{1,8}(:0x[0-9a-f]{1,8}){3}) ddr=(-|0x[0-9a-f]{1,8}(:0x[0-9a-f]{1,8}){3})"

.field private static final RELEASE:Ljava/util/regex/Pattern;

.field private static final ROUND:Ljava/lang/String; = "r[0-9]{1,3}-[0-9a-f]{8,12}|unknown"

.field private static final RULES:[Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

.field private static final SCREEN_ON:Ljava/util/regex/Pattern;

.field private static final SUB:Ljava/lang/String; = "(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws)"

.field private static final SYM:Ljava/lang/String; = "([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})"

.field private static final VERDICT:Ljava/lang/String; = "reset_proven (aop_arc_timeout|reset_keys|tz_rpm_err|tz_noc_error|tz_non_secure_wdt|tz_bimc_error|tz_xpu_violation|tz_unlisted|cpu_watchdog|secure_watchdog|kernel_panic|unlisted)|power_key_held keys|orderly_restart_proven no_new_entry_and_shutdown_record|unknown (counter_missing|counter_unreadable|boot_id_missing|first_reading|counter_went_back|no_new_entry_no_shutdown_record|entry_missing|entry_is_not_the_newest|new_entry_and_shutdown_record|entry_incomplete|uptime_missing|uptime_does_not_match|cause_and_flags_disagree)"

.field private static final VERSION:Ljava/lang/String; = "[0-9]{1,4}\\.[0-9]{1,4}\\.[0-9]{1,6}(-degoogled)?"

.field private static final WLAN:[[Ljava/lang/String;

.field private static final WORD:Ljava/util/regex/Pattern;

.field private static final WORDS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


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
    const-string v0, "[0-9]{10,11}:(unknown|user|update|battery|thermal|rescueparty|bootchecker|kernel_panic|watchdog|hardware_reset)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->EVENTS:Ljava/util/regex/Pattern;

    .line 172
    const/16 v0, 0x2c

    new-array v0, v0, [Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    .line 173
    const-string v1, "^Kernel panic - not syncing: (Oops(?:: Fatal exception(?: in interrupt)?| - BUG: Fatal exception)?|Fatal exception(?: in interrupt)?|hung_task: blocked tasks|softlockup: hung tasks|Hard LOCKUP|RCU Stall|Attempted to kill init|Attempted to kill the idle task|sysrq triggered crash|Asynchronous SError Interrupt|panic_on_warn set|Out of memory)"

    const-string v2, "Kernel panic - not syncing: $1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 174
    const-string v1, "^Kernel panic - not syncing: subsys-restart: Resetting the SoC - (wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws) crashed"

    const-string v2, "Kernel panic - not syncing: subsys-restart $1 crashed"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 176
    const-string v1, "^Kernel panic - not syncing"

    const-string v2, "Kernel panic - not syncing: -"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 177
    const-string v1, "^Unable to handle kernel (NULL pointer dereference|paging request|read from unreadable memory|write to read-only memory|execute from non-executable memory|access to user memory outside uaccess routines) at virtual address ([0-9a-f]{16})"

    const-string v2, "Unable to handle kernel $1 at virtual address $2"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 180
    const-string v1, "^Internal error: (Oops(?: - [A-Za-z]{1,20})?|synchronous external abort|SP/PC alignment exception): ([0-9a-f]{1,16}) \\[#([0-9]{1,3})\\]"

    const-string v2, "Internal error: $1: $2 [#$3]"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 182
    const-string v1, "^kernel BUG at (?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6})"

    const-string v2, "kernel BUG at $1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 183
    const-string v1, "^BUG: (KASAN|KFENCE): ([a-z]+(?:[ -][a-z]+){0,4}) in ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})"

    const-string v2, "BUG: $1: $2 in $3"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 184
    const-string v1, "^BUG: (scheduling while atomic|spinlock lockup suspected|spinlock recursion|sleeping function called from invalid context|workqueue lockup|Bad page state|Bad page map|list corruption)"

    const-string v2, "BUG: $1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 186
    const-string v1, "^(?:watchdog: )?BUG: (soft|hard) lockup - CPU#([0-9]{1,2}) stuck for ([0-9]{1,5})s"

    const-string v2, "BUG: $1 lockup - CPU#$2 stuck for $3s"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 188
    const-string v1, "^WARNING: CPU: ([0-9]{1,2}) PID: [0-9]{1,7} at (?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6}) ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?"

    const-string v2, "WARNING: CPU: $1 at $2 $3 [$4]"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 190
    const-string v1, "^(Watchdog (?:bark|bite))"

    const-string v2, "$1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xa

    aput-object v1, v0, v3

    .line 191
    const-string v1, "^INFO: task .*:[0-9]{1,7} blocked for more than ([0-9]{1,6}) seconds"

    const-string v3, "INFO: task - blocked for more than $1 seconds"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xb

    aput-object v1, v0, v3

    .line 193
    const-string v1, "^rcu: INFO: (rcu_[a-z]+) (self-detected stall|detected stalls|detected expedited stalls)"

    const-string v3, "rcu: $1 $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xc

    aput-object v1, v0, v3

    .line 194
    const-string v1, "^SError Interrupt on CPU([0-9]{1,2}), code 0x([0-9a-f]{1,16})"

    const-string v3, "SError Interrupt on CPU$1, code 0x$2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xd

    aput-object v1, v0, v3

    .line 195
    const-string v1, "^UBSAN: (array-index-out-of-bounds|shift-out-of-bounds|signed-integer-overflow|misaligned-access|null-ptr-deref|object-size-mismatch|load of invalid value|Undefined behaviour)(?: in (?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6}))?"

    const-string v3, "UBSAN: $1 $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xe

    aput-object v1, v0, v3

    .line 198
    const-string v1, "^UBSAN: "

    const-string v3, "UBSAN: -"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0xf

    aput-object v1, v0, v3

    .line 199
    const-string v1, "^CFI failure at ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6}) \\(target: ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})"

    const-string v3, "CFI failure at $1 target $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x10

    aput-object v1, v0, v3

    .line 200
    const-string v1, "^remoteproc remoteproc[0-9]{1,2}: (crash detected|handling crash #[0-9]{1,3}) in [a-z0-9:]{0,12}(?:remoteproc-)?(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws)(?:@[0-9a-f]{1,8})?(?:: type (fatal error|watchdog|mmufault))?"

    const-string v3, "remoteproc: $1 in $2 $3"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x11

    aput-object v1, v0, v3

    .line 203
    const-string v1, "^(?:qcom_q6v5_pas|qcom_q6v5|subsys-pil-tz) [a-z0-9:,._-]{0,30}?(?:remoteproc-)?(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws)(?:@[0-9a-f]{1,8})?: (fatal error received|watchdog received|rproc crash)(?:: (?:[^ ]*/)?([a-z0-9_-]{1,40}\\.[ch]:[0-9]{1,6}))?"

    const-string v3, "remoteproc: $1 $2 $3"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x12

    aput-object v1, v0, v3

    .line 206
    const-string v1, "^subsys-restart: (?:subsystem_restart_dev\\(\\): )?.{0,20}?(wpss|mss|modem|adsp|cdsp|slpi|venus|ipa_fws) crash"

    const-string v3, "subsys-restart: $1 crash"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x13

    aput-object v1, v0, v3

    .line 207
    const-string v1, "^(Mem abort info:|Data abort info:|Call trace:|---\\[ end trace)"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x14

    aput-object v1, v0, v3

    .line 208
    const-string v1, "^ESR = 0x([0-9a-f]{1,16})$"

    const-string v3, "ESR = 0x$1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x15

    aput-object v1, v0, v3

    .line 209
    const-string v1, "^EC = 0x([0-9a-f]{1,2}): (DABT|IABT) \\((current|lower) EL\\)"

    const-string v3, "EC = 0x$1: $2 $3 EL"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x16

    aput-object v1, v0, v3

    .line 210
    const-string v1, "^FSC = 0x([0-9a-f]{1,2}): (level [0-3] (?:translation|permission|access flag) fault)"

    const-string v3, "FSC = 0x$1: $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x17

    aput-object v1, v0, v3

    .line 211
    const-string v1, "^(pc|lr) : ([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?"

    const-string v3, "$1 : $2 [$3]"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x18

    aput-object v1, v0, v3

    .line 212
    const-string v1, "^([A-Za-z_][A-Za-z0-9_.]{0,79}\\+0x[0-9a-f]{1,6}/0x[0-9a-f]{1,6})(?: \\[([a-z0-9_]{1,40})(?: [0-9a-f]{40})?\\])?$"

    const-string v3, "$1 [$2]"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x19

    aput-object v1, v0, v3

    .line 213
    const-string v1, "^CPU: ([0-9]{1,2}) (?:UID: [0-9]{1,7} )?PID: ([0-9]{1,7}) Comm: .*?(?: ([0-9]\\.[0-9]{1,3}\\.[0-9]{1,3}-[0-9a-z]{1,8}(?:-g[0-9a-f]{7,16})?)(?: #[0-9]+.*)?)?$"

    const-string v3, "CPU: $1 PID: $2 Comm: - $3"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1a

    aput-object v1, v0, v3

    .line 216
    const-string v1, "^Workqueue: .* ([a-z_][a-z0-9_]{2,60})(?: \\[([a-z0-9_]{1,40})\\])?$"

    const-string v3, "Workqueue: - $1 [$2]"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1b

    aput-object v1, v0, v3

    .line 217
    const-string v1, "(?:^|: )(Watchdog (?:bark|bite))"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1c

    aput-object v1, v0, v3

    .line 218
    const-string v1, "^(POFF|OFF|ON|PON|FAULT[0-9]?|WARM RESET|S3 RESET) ?: ?([A-Z][A-Z0-9_]{1,30})(?:\\[[A-Z]\\])?"

    const-string v3, "$1 : $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1d

    aput-object v1, v0, v3

    .line 219
    const-string v1, "^PM: PON by ([A-Z0-9_]{2,20})$"

    const-string v3, "PM: PON by $1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1e

    aput-object v1, v0, v3

    .line 220
    const-string v1, "^\\(sec_debug_update_restart_reason\\) .{0,20}?pon reason = 0x([0-9a-f]{1,4})"

    const-string v3, "pon reason = 0x$1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x1f

    aput-object v1, v0, v3

    .line 221
    const-string v1, "^\\(sec_debug_update_restart_reason\\) reboot cmd : (shell|recovery|bootloader|download|userrequested)\\b"

    const-string v3, "reboot cmd : $1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x20

    aput-object v1, v0, v3

    .line 223
    const-string v1, "^reboot: (Restarting system|Power down|System halted)"

    const-string v3, "reboot: $1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x21

    aput-object v1, v0, v3

    .line 224
    const-string v1, "(?i)^thermal thermal_zone([0-9]{1,3}): .{0,30}?critical temperature reached ?\\(?([0-9]{1,7})"

    const-string v3, "thermal zone $1 critical temperature $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x22

    aput-object v1, v0, v3

    .line 226
    const-string v1, "(?i)^(?:[a-z_-]{1,20}: )?thermal shutdown"

    const-string v3, "thermal shutdown"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x23

    aput-object v1, v0, v3

    .line 227
    const-string v1, "^(UVLO) on (PM[0-9A-Z]{3,8})$"

    const-string v3, "$1 on $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x24

    aput-object v1, v0, v3

    .line 228
    const-string v1, "(?i)^(?:[a-z0-9_-]{1,30}: )?(under-?voltage)"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x25

    aput-object v1, v0, v3

    .line 229
    const-string v1, "^ufshcd-qcom [0-9a-f]{1,8}\\.ufsh?c: (saved_err=0x[0-9a-f]{1,8}, saved_uic_err=0x[0-9a-f]{1,8})"

    const-string v3, "ufs $1"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x26

    aput-object v1, v0, v3

    .line 230
    const-string v1, "^ufshcd-qcom [0-9a-f]{1,8}\\.ufsh?c: (ufshcd_[a-z_]{3,50}): .{0,60}?(?:err|failed)[a-z =]{0,12}(-[0-9]{1,5})"

    const-string v3, "ufs $1 error $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x27

    aput-object v1, v0, v3

    .line 232
    const-string v1, "^(mmc[0-9]): (?:error (-[0-9]{1,5})|(Timeout waiting for hardware (?:cmd )?interrupt))"

    const-string v3, "$1: error $2$3"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x28

    aput-object v1, v0, v3

    .line 233
    const-string v1, "I/O error, dev (sd[a-z][0-9]{0,3}|mmcblk[0-9]{1,2}(?:p[0-9]{1,3})?), sector ([0-9]{1,12})"

    const-string v3, "I/O error, dev $1, sector $2"

    invoke-static {v1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v3, 0x29

    aput-object v1, v0, v3

    .line 235
    const-string v1, "^(rmnet_dfc: (?:added|removed|dropped|stopped|resumed) mux=[0-9]{1,3} bearer=[0-9]{1,3} t=[0-9]{1,12} stopped=-?[0-9]{1,12} grant=[0-9]{1,10} tx_off=[0-9] rat=-?[0-9]{1,3} off=[0-9]{1,10} on=[0-9]{1,10} held=[0-9]{1,10} held_all=[0-9]{1,10} wd=[0-9]{1,10})$"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v2, 0x2a

    aput-object v1, v0, v2

    .line 236
    const-string v1, "^rmnet_dfc: (flow add failed mux=[0-9]{1,3} bearer=[0-9]{1,3} rc=-?[0-9]{1,5})$"

    const-string v2, "rmnet_dfc: $1"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    move-result-object v1

    const/16 v2, 0x2b

    aput-object v1, v0, v2

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->RULES:[Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    .line 239
    const-string v0, "^(?:<[0-9]{1,3}>)?\\s*(?:\\[\\s*([0-9]{1,8}\\.[0-9]{6})\\])?\\s*(?:\\[[^\\]]{0,60}\\]\\s*)?(?:\\{[0-9]{1,12}\\}\\s*|[A-Z] -\\s+[0-9]{1,10} - )?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->PREFIX:Ljava/util/regex/Pattern;

    .line 241
    const-string v0, "^(?:(?:x[0-9]{1,2} ?|sp ): [0-9a-f]{16} ?){1,4}$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->REGISTERS:Ljava/util/regex/Pattern;

    .line 243
    const-string v0, "(x[0-9]{1,2}|sp) ?: ([0-9a-f]{16})"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->REGISTER:Ljava/util/regex/Pattern;

    .line 244
    const-string v0, "^(?:Modules linked in:)?(?: ?[a-z0-9_]{1,40}\\([A-Z]{1,6}\\))+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULES:Ljava/util/regex/Pattern;

    .line 245
    const-string v0, "[a-z0-9_]{1,40}\\([A-Z]{1,6}\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULE:Ljava/util/regex/Pattern;

    .line 256
    const-string v0, "^(?:\\[[^\\]]{0,40}\\] ?){0,4}(PM|wlan|icnss2?|cnss2?|ipa-wan|ipa_pm|ipa|rmnet_[a-z]{2,8}|qcom_rpmh|rpmh|rpmh-regulator|gdsc|kgsl|adreno|gmu|arm-smmu|smp2p|smp2p_sleepstate|qcom_smp2p|remoteproc|qcom_q6v5(?:_pas)?|qmp_aoss|aoss_qmp|sde_[a-z_]{2,20}|dsi[a-z_-]{0,16}|dwc3|msm-dwc3|sdhci_msm|ufshcd-qcom|alarmtimer|psci|cpuidle|smcinvoke|gh-watchdog|qcom_wdt|watchdog|workqueue|rcu|Freezing|Restarting|OOM|CPU[0-7])\\b[ :]*(.*)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->DRIVER:Ljava/util/regex/Pattern;

    .line 261
    const-string v0, "^\\[[0-9]{1,7}:[A-Z]{1,2}:([A-Z_]{2,12})\\] ?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULE_TAG:Ljava/util/regex/Pattern;

    .line 262
    const-string v0, "^((?:pmo|hdd|wlan_hdd|wma|wmi|hif|htc|cds|qdf|sme|lim|pld|csr|mlme|target_if|ucfg|icnss2?|cnss|ipa[23]?|rmnet|kgsl|gmu|a6xx|reg|process_accept|rpmh|smp2p|dsi|sde|dwc3|qcom|pm|dpm)_[a-z0-9_]{3,60})(?=[:( ])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->FUNCTION:Ljava/util/regex/Pattern;

    .line 265
    const-string v0, "-?[A-Za-z0-9_]+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WORD:Ljava/util/regex/Pattern;

    .line 266
    new-instance v0, Ljava/util/HashSet;

    .line 287
    const-string v1, "pm suspend resume suspended resumed suspending resuming sleep wake wakeup wakelock entry exit enter abort aborted aborting early late noirq prepare freeze freezing frozen thaw thawing tasks task processes user space kernel remaining refusing some devices device failed fail failure error errors detected event last active source sources pending returns returned return after before seconds msecs ms us usecs times timeout timedout timed out waiting wait waits for more than not no ready to is in on off up down done complete completed start started stop stopped starting stopping reset recovery recovering reason code fw firmware target wow wowl wmi htc hif ce bus power collapse state status enabled disabled enable disable client woke the system modem query sent received receive data mode clock clocks clk rail vote votes slot tcs busy idle cluster cpu cpus cx mx gx gmu gpu smmu fault irq interrupt interrupts wdt watchdog bark bite pet stall stalls stalled lockup blocked thermal vdev peer credit credits command cmd response request ack nack drain draining queue full empty retry unable cannot could missing invalid register read write by of at from with and or a an was were be been had has it this controller driver link port usb sdhci ufshc remoteproc mss wpss adsp cdsp modem wlan ipa icnss s2idle deep disallowed allowed crash crashed fatal subsystem restart restarting shutdown online offline probe process syncing filesystems filesystem took marked nonboot screen display panel vsync tx rx dma ring infinite so abort vdev_stop vdev_start wow_wl pmo_wow qcom_rx_wakelock hal_bluetooth_lock alarmtimer eventpoll netlink powermanagerservice sensor_ind ipa_ws ipc rtc callbacks callback phase end suspend_enter sync_filesystems freeze_processes thaw_processes dpm_prepare dpm_suspend dpm_suspend_late dpm_suspend_noirq dpm_resume_noirq dpm_resume_early dpm_resume dpm_complete cpu_off cpu_on syscore_suspend syscore_resume machine_suspend timekeeping_freeze resume_console"

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 266
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WORDS:Ljava/util/Set;

    .line 289
    new-instance v0, Ljava/util/HashSet;

    const-string v7, "fault"

    const-string v8, "irq"

    const-string v1, "code"

    const-string v2, "error"

    const-string v3, "cpu"

    const-string v4, "slot"

    const-string v5, "tcs"

    const-string v6, "vdev"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v1

    .line 290
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->NUMBERED:Ljava/util/Set;

    .line 429
    const-string v0, "powermanagerservice(: |\\x00)screen on took ([0-9]{1,9}) ms(?=[\\r\\n\\x00]|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->SCREEN_ON:Ljava/util/regex/Pattern;

    .line 431
    const-string v0, "activitymanager(: |\\x00)(reason: )?input dispatching timed out[ .(]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->INPUT_TIMEOUT:Ljava/util/regex/Pattern;

    .line 433
    const-string v0, "android\\.system\\.suspend-service(: |\\x00)!@systemsuspend: write mem\\+[\\r\\n\\x00]*\\z"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->END_SUSPEND:Ljava/util/regex/Pattern;

    .line 445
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

    .line 326
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->REGISTERS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    const-string v1, ""

    const/4 v2, 0x1

    if-eqz v0, :cond_4e

    .line 327
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 328
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->REGISTER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 329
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

    .line 330
    :cond_49
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 332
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

    .line 338
    :cond_64
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->RULES:[Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_69
    if-ge v5, v3, :cond_d5

    aget-object v6, v0, v5

    .line 339
    iget-object v7, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v7, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 340
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-nez v8, :cond_7c

    .line 338
    add-int/lit8 v5, v5, 0x1

    goto :goto_69

    .line 341
    :cond_7c
    iget-boolean p0, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->headline:Z

    aput-boolean p0, p1, v4

    .line 342
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 343
    nop

    :goto_86
    iget-object p1, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v4, p1, :cond_c6

    .line 344
    iget-object p1, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result p1

    .line 345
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

    .line 346
    iget-object p1, v6, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;->out:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    add-int/lit8 p1, p1, -0x30

    invoke-virtual {v7, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    .line 347
    if-eqz p1, :cond_bf

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 348
    :cond_bf
    move v4, v0

    goto :goto_c4

    .line 349
    :cond_c1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 343
    :goto_c4
    add-int/2addr v4, v2

    goto :goto_86

    .line 352
    :cond_c6
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, " []"

    invoke-virtual {p0, p1, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 354
    :cond_d5
    const/4 p0, 0x0

    return-object p0

    .line 333
    :cond_d7
    :goto_d7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "modules:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 334
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 335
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

    .line 336
    :cond_100
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static console(Ljava/lang/String;I)Ljava/lang/String;
    .registers 18

    .line 362
    move-object/from16 v0, p0

    const-string v1, "\nBoot info:\nLast boot reason:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 363
    const/4 v2, 0x0

    if-gez v1, :cond_c

    goto :goto_10

    :cond_c
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :goto_10
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 364
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    .line 365
    array-length v3, v0

    new-array v3, v3, [I

    .line 366
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 367
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 368
    nop

    .line 369
    array-length v6, v0

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    move v8, v2

    :goto_2b
    const/4 v9, 0x3

    if-ltz v6, :cond_f6

    .line 370
    aget-object v10, v0, v6

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 371
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_3c

    goto/16 :goto_f2

    .line 372
    :cond_3c
    add-int/lit8 v8, v8, 0x1

    .line 373
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v12, 0x7d0

    if-le v11, v12, :cond_4a

    invoke-virtual {v10, v2, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 374
    :cond_4a
    sget-object v11, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->PREFIX:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 375
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    if-eqz v12, :cond_5b

    invoke-virtual {v11, v7}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_5c

    :cond_5b
    const/4 v12, 0x0

    .line 376
    :goto_5c
    new-array v13, v7, [Z

    aput-boolean v2, v13, v2

    .line 377
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->end()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 378
    invoke-static {v10, v13}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->allowed(Ljava/lang/String;[Z)Ljava/lang/String;

    move-result-object v11

    .line 380
    if-nez v11, :cond_7a

    invoke-static {v10}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->driver(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_7a

    move v10, v7

    goto :goto_7b

    :cond_7a
    move v10, v2

    .line 381
    :goto_7b
    if-eqz v10, :cond_93

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v15, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;

    invoke-direct {v15}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v4, v11, v14, v15}, Ljava/util/HashMap;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    if-le v14, v9, :cond_93

    goto :goto_f2

    .line 382
    :cond_93
    if-eqz v11, :cond_f2

    if-nez v12, :cond_9e

    invoke-virtual {v5, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9e

    goto :goto_f2

    .line 383
    :cond_9e
    if-eqz v12, :cond_b7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, " "

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 384
    :cond_b7
    const/16 v9, 0x20

    const/16 v12, 0x5f

    invoke-virtual {v11, v9, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0x2f

    const/16 v12, 0x3a

    invoke-virtual {v9, v11, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0x2b

    const/16 v12, 0x40

    invoke-virtual {v9, v11, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    const-string v11, "[^a-zA-Z0-9._,:@=-]"

    const-string v12, "-"

    invoke-virtual {v9, v11, v12}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 385
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v12, 0xdc

    if-le v11, v12, :cond_e3

    invoke-virtual {v9, v2, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    :cond_e3
    aput-object v9, v1, v6

    .line 386
    if-eqz v10, :cond_e9

    const/4 v9, 0x2

    goto :goto_f0

    :cond_e9
    aget-boolean v9, v13, v2

    if-eqz v9, :cond_ef

    move v9, v2

    goto :goto_f0

    :cond_ef
    move v9, v7

    :goto_f0
    aput v9, v3, v6

    .line 369
    :cond_f2
    :goto_f2
    add-int/lit8 v6, v6, -0x1

    goto/16 :goto_2b

    .line 388
    :cond_f6
    array-length v4, v0

    new-array v4, v4, [Z

    .line 389
    nop

    .line 390
    move v5, v2

    move v6, v5

    move v10, v6

    :goto_fd
    if-ge v5, v9, :cond_138

    .line 391
    array-length v11, v0

    sub-int/2addr v11, v7

    :goto_101
    if-ltz v11, :cond_133

    const/16 v12, 0xa0

    if-ge v6, v12, :cond_133

    .line 392
    aget-object v12, v1, v11

    if-eqz v12, :cond_12e

    aget v12, v3, v11

    if-eq v12, v5, :cond_112

    move/from16 v13, p1

    goto :goto_130

    .line 394
    :cond_112
    aget-object v12, v1, v11

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v12, v10

    add-int/lit8 v12, v12, 0x16

    move/from16 v13, p1

    if-le v12, v13, :cond_120

    goto :goto_130

    .line 395
    :cond_120
    aget-object v12, v1, v11

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    add-int/lit8 v12, v12, 0x16

    add-int/2addr v10, v12

    .line 396
    aput-boolean v7, v4, v11

    .line 397
    add-int/lit8 v6, v6, 0x1

    goto :goto_130

    .line 392
    :cond_12e
    move/from16 v13, p1

    .line 391
    :goto_130
    add-int/lit8 v11, v11, -0x1

    goto :goto_101

    :cond_133
    move/from16 v13, p1

    .line 390
    add-int/lit8 v5, v5, 0x1

    goto :goto_fd

    .line 400
    :cond_138
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sub-int/2addr v8, v6

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 401
    nop

    :goto_143
    array-length v5, v0

    if-ge v2, v5, :cond_158

    aget-boolean v5, v4, v2

    if-eqz v5, :cond_155

    const/16 v5, 0xa

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-object v6, v1, v2

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_155
    add-int/lit8 v2, v2, 0x1

    goto :goto_143

    .line 402
    :cond_158
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static driver(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 293
    sget-object v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->DRIVER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 294
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    return-object v1

    .line 295
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x3a

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 296
    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    .line 297
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->MODULE_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 298
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_37

    invoke-virtual {v3}, Ljava/util/regex/Matcher;->end()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 299
    :cond_37
    nop

    .line 300
    sget-object v3, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->FUNCTION:Ljava/util/regex/Pattern;

    invoke-virtual {v3, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 301
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    const/16 v5, 0x20

    const/4 v6, 0x0

    if-eqz v4, :cond_5c

    .line 302
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 303
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->end()I

    move-result v3

    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 304
    move v3, v2

    goto :goto_5d

    .line 301
    :cond_5c
    move v3, v6

    .line 306
    :goto_5d
    nop

    .line 307
    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WORD:Ljava/util/regex/Pattern;

    invoke-virtual {v4, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    move v4, v6

    move v7, v4

    :goto_66
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_b4

    .line 308
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v8

    .line 309
    sget-object v9, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WORDS:Ljava/util/Set;

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    .line 311
    if-nez v9, :cond_9a

    const-string v10, "IPA_CLIENT_[A-Z0-9_]{3,40}"

    invoke-virtual {v8, v10}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_9a

    if-eqz v4, :cond_91

    .line 312
    const-string v4, "[0-9]{1,2}|-[0-9]{1,3}"

    invoke-virtual {v8, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_91

    goto :goto_9a

    .line 316
    :cond_91
    if-nez v7, :cond_a7

    .line 317
    const-string v4, " -"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    move v7, v2

    goto :goto_a7

    .line 313
    :cond_9a
    :goto_9a
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    nop

    .line 315
    if-eqz v9, :cond_a6

    add-int/lit8 v3, v3, 0x1

    :cond_a6
    move v7, v6

    .line 320
    :cond_a7
    :goto_a7
    sget-object v4, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->NUMBERED:Ljava/util/Set;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    .line 321
    goto :goto_66

    .line 322
    :cond_b4
    if-nez v3, :cond_b7

    goto :goto_bb

    :cond_b7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_bb
    return-object v1
.end method

.method private static fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 89
    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1b

    .line 90
    :cond_9
    invoke-virtual {p0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_18

    const/16 p1, 0x20

    const/16 v0, 0x2c

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    goto :goto_1a

    :cond_18
    const-string p0, "unreadable"

    :goto_1a
    return-object p0

    .line 89
    :cond_1b
    :goto_1b
    const-string p0, "unknown"

    return-object p0
.end method

.method private static head(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;
    .registers 4

    .line 152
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

    .line 480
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

.method private static line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 124
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3d

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 125
    return-void
.end method

.method static raw(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 63
    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1d

    .line 64
    :cond_9
    const-string v0, "src=(proc|ap_health|none) rr=([0-9]{1,10}|na) pon=([0-9a-f]{16}|na) fault=([0-9a-f]{16}|na)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 65
    const/16 v0, 0x20

    const/16 v1, 0x2c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    goto :goto_1c

    :cond_1a
    const-string p0, "invalid"

    .line 64
    :goto_1c
    return-object p0

    .line 63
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

    .line 413
    const v0, 0x40001

    new-array v1, v0, [B

    .line 414
    const/4 v2, 0x0

    move v3, v2

    .line 415
    :goto_7
    if-ge v3, v0, :cond_1e

    .line 416
    sub-int v4, v0, v3

    invoke-virtual {p0, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 417
    if-gez v4, :cond_12

    goto :goto_1e

    .line 418
    :cond_12
    if-eqz v4, :cond_16

    .line 419
    add-int/2addr v3, v4

    .line 420
    goto :goto_7

    .line 418
    :cond_16
    new-instance p0, Ljava/io/IOException;

    const-string v0, "zero-byte read"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 421
    :cond_1e
    :goto_1e
    if-nez v3, :cond_23

    const-string p0, "empty"

    return-object p0

    .line 422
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

    .line 423
    if-ge v3, v0, :cond_3a

    return-object p0

    .line 424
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

    if-ge v3, v1, :cond_172

    aget-object v5, v0, v3

    .line 37
    if-eqz v5, :cond_16b

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x100

    if-le v6, v7, :cond_17

    goto/16 :goto_16b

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
    if-ge v8, v6, :cond_164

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

    sparse-switch v11, :sswitch_data_174

    :cond_6e
    goto/16 :goto_14c

    :sswitch_70
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x3

    goto/16 :goto_14d

    :sswitch_79
    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x0

    goto/16 :goto_14d

    :sswitch_82
    const-string v11, "hw_watchdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x9

    goto/16 :goto_14d

    :sswitch_8e
    const-string v11, "watchdog_bite"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x6

    goto/16 :goto_14d

    :sswitch_99
    const-string v11, "userrequested"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x13

    goto/16 :goto_14d

    :sswitch_a5
    const-string v11, "wdog_bite"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xa

    goto/16 :goto_14d

    :sswitch_b1
    const-string v11, "kernel_watchdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x8

    goto/16 :goto_14d

    :sswitch_bd
    const-string v11, "low_battery"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xe

    goto/16 :goto_14d

    :sswitch_c9
    invoke-virtual {v10, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x5

    goto/16 :goto_14d

    :sswitch_d2
    const-string v11, "rescueparty_warm_reboot"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x1

    goto/16 :goto_14d

    :sswitch_dd
    const-string v11, "wdog"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x4

    goto/16 :goto_14d

    :sswitch_e8
    invoke-virtual {v10, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x14

    goto :goto_14d

    :sswitch_f1
    const-string v11, "ota"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xf

    goto :goto_14d

    :sswitch_fc
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xd

    goto :goto_14d

    :sswitch_105
    const-string v11, "ota_update"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x11

    goto :goto_14d

    :sswitch_110
    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x10

    goto :goto_14d

    :sswitch_119
    const-string v11, "thermal_shutdown"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xc

    goto :goto_14d

    :sswitch_124
    invoke-virtual {v10, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0xb

    goto :goto_14d

    :sswitch_12d
    const-string v11, "rescueparty_hard_reboot"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x2

    goto :goto_14d

    :sswitch_137
    const-string v11, "watchdog_reset"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/4 v10, 0x7

    goto :goto_14d

    :sswitch_141
    const-string v11, "system_update"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6e

    const/16 v10, 0x12

    goto :goto_14d

    :goto_14c
    const/4 v10, -0x1

    :goto_14d
    packed-switch v10, :pswitch_data_1ca

    goto :goto_15b

    .line 53
    :pswitch_151
    move-object v9, v2

    goto :goto_15b

    .line 52
    :pswitch_153
    move-object v9, v12

    goto :goto_15b

    .line 51
    :pswitch_155
    move-object v9, v7

    goto :goto_15b

    .line 50
    :pswitch_157
    return-object v0

    .line 49
    :pswitch_158
    return-object v15

    .line 47
    :pswitch_159
    return-object v13

    .line 46
    :pswitch_15a
    return-object v14

    .line 40
    :goto_15b
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v0, p0

    const/4 v2, 0x0

    const/16 v7, 0xc

    goto/16 :goto_37

    .line 56
    :cond_164
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16b

    return-object v9

    .line 36
    :cond_16b
    :goto_16b
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p0

    const/4 v2, 0x0

    goto/16 :goto_5

    .line 58
    :cond_172
    return-object v4

    nop

    :sswitch_data_174
    .sparse-switch
        -0x7ad93f27 -> :sswitch_141
        -0x6ce9a363 -> :sswitch_137
        -0x53e75793 -> :sswitch_12d
        -0x50706869 -> :sswitch_124
        -0x3a56c602 -> :sswitch_119
        -0x31ffc737 -> :sswitch_110
        -0x196370b4 -> :sswitch_105
        -0x13be51f3 -> :sswitch_fc
        0x1af1c -> :sswitch_f1
        0x36ebcb -> :sswitch_e8
        0x379d65 -> :sswitch_dd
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

    :pswitch_data_1ca
    .packed-switch 0x0
        :pswitch_15a
        :pswitch_15a
        :pswitch_15a
        :pswitch_159
        :pswitch_158
        :pswitch_158
        :pswitch_158
        :pswitch_158
        :pswitch_158
        :pswitch_158
        :pswitch_158
        :pswitch_157
        :pswitch_157
        :pswitch_155
        :pswitch_155
        :pswitch_153
        :pswitch_153
        :pswitch_153
        :pswitch_153
        :pswitch_151
        :pswitch_151
    .end packed-switch
.end method

.method private static register(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 249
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

.method static resetFacts(Ljava/util/function/Function;Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 95
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 96
    const-string v1, "sys.k4.reset_verdict"

    invoke-interface {p0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "reset_proven (aop_arc_timeout|reset_keys|tz_rpm_err|tz_noc_error|tz_non_secure_wdt|tz_bimc_error|tz_xpu_violation|tz_unlisted|cpu_watchdog|secure_watchdog|kernel_panic|unlisted)|power_key_held keys|orderly_restart_proven no_new_entry_and_shutdown_record|unknown (counter_missing|counter_unreadable|boot_id_missing|first_reading|counter_went_back|no_new_entry_no_shutdown_record|entry_missing|entry_is_not_the_newest|new_entry_and_shutdown_record|entry_incomplete|uptime_missing|uptime_does_not_match|cause_and_flags_disagree)"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "reset_verdict"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    const-string v1, "sys.k4.reset_unexpected"

    invoke-interface {p0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "1|0|unknown"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "reset_unexpected"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    const-string v1, "sys.k4.reset_uptime"

    invoke-interface {p0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "[0-9]{1,10}"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "reset_uptime"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    const-string v1, "sys.k4.reset_counter"

    invoke-interface {p0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "now=([0-9]{1,10}|missing|unreadable) before=([0-9]{1,10}|first) new=(1|0|unknown)( rose=[0-9]{1,10})?"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "reset_counter"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    const-string v1, "sys.k4.reset_raw"

    invoke-interface {p0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->raw(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 102
    const-string v2, "unavailable"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "unknown"

    if-eqz v2, :cond_68

    move-object v1, v3

    :cond_68
    const-string v2, "reset_raw"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    const-string v1, "sys.k4.reset_cause"

    invoke-interface {p0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "n=[0-9]{1,10} arc=(-|0x[0-9a-f]{1,8}(:0x[0-9a-f]{1,8}){3}) ddr=(-|0x[0-9a-f]{1,8}(:0x[0-9a-f]{1,8}){3})"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "reset_cause"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    const-string v1, "sys.k4.reset_round"

    invoke-interface {p0, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "r[0-9]{1,3}-[0-9a-f]{8,12}|unknown"

    invoke-static {v1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "reset_round"

    invoke-static {v0, v2, v1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    if-eqz p1, :cond_9e

    const-string v1, "[A-Za-z0-9._+-]{1,80}"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9e

    goto :goto_9f

    :cond_9e
    move-object p1, v3

    :goto_9f
    const-string v1, "uname_release"

    invoke-static {v0, v1, p1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    const-string p1, "sys.k4.reset_boot_id"

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 107
    const/4 v1, 0x0

    if-eqz p1, :cond_be

    const-string v2, "[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_be

    .line 108
    const/16 v2, 0x8

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_bf

    :cond_be
    nop

    .line 107
    :goto_bf
    const-string p1, "reset_boot_id"

    invoke-static {v0, p1, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    const-string p1, "sys.k4.reset_start"

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v2, "[0-9]{1,10}|unknown"

    invoke-static {p1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "reset_start"

    invoke-static {v0, v2, p1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    move p1, v1

    :goto_d8
    const/16 v2, 0xa

    if-ge p1, v2, :cond_11c

    .line 111
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "sys.k4.reset_entry_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 112
    if-eqz v2, :cond_119

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_119

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "reset_entry_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "missing|n=[0-9]{1,10} c=(aop_arc_timeout|reset_keys|tz_rpm_err|tz_noc_error|tz_non_secure_wdt|tz_bimc_error|tz_xpu_violation|tz_unlisted|cpu_watchdog|secure_watchdog|kernel_panic|unlisted)( up=([0-9]{1,10}|-))?( f=(0x[0-9a-fA-F]{1,8}|-))?( q=([0-9]{1,9}[.][0-9]|-))?( s=([0-9]{1,10}:[0-9]{1,10}|-))?( cpu=([Rp]{1,8}|-))?( more=cut)?"

    invoke-static {v2, v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v3, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    :cond_119
    add-int/lit8 p1, p1, 0x1

    goto :goto_d8

    .line 114
    :cond_11c
    nop

    :goto_11d
    const/4 p1, 0x6

    if-ge v1, p1, :cond_19a

    .line 115
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "persist.sys.bootreset_boot_"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 116
    if-eqz p1, :cond_197

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_142

    goto :goto_197

    .line 117
    :cond_142
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reset_past_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "boot=[0-9a-f]{8} start=([0-9]{1,10}|unknown) round=(r[0-9]{1,3}-[0-9a-f]{8,12}|unknown) rr=([0-9]{1,10}|na) before=([0-9]{1,10}|first) now=([0-9]{1,10}|missing|unreadable)"

    invoke-static {p1, v4}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v2, p1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "_verdict"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "persist.sys.bootreset_verdict_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v3, "boot=[0-9a-f]{8} verdict=(reset_proven|power_key_held|orderly_restart_proven|unknown) why=[a-z_]{1,40}( up=[0-9]{1,10})?"

    invoke-static {v2, v3}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->fixed(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, p1, v2}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->line(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    :cond_197
    :goto_197
    add-int/lit8 v1, v1, 0x1

    goto :goto_11d

    .line 120
    :cond_19a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static rule(Ljava/lang/String;Ljava/lang/String;)Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;
    .registers 4

    .line 156
    new-instance v0, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$Rule;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method static scan(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 437
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->scan(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static scan(Ljava/lang/String;Z)Ljava/lang/String;
    .registers 5

    .line 490
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 491
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 492
    const-string v1, "boot_status: !@ infinite reset happened"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 493
    const-string v1, "restarting system with command \'rescueparty_by_bootchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 494
    const-string v1, "restarting system with command \'rescuehardy_by_coldchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 495
    const-string v1, "restarting system with command \'rescueparty_by_coldchecker"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_30

    :cond_2b
    const-string v1, ",bootchecker"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 496
    :cond_30
    const-string v1, "restarting system with command \'rescueparty warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 497
    const-string v1, "rescueparty: !@ attempting rescue level warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 498
    const-string v1, "restarting system with command \'rescueparty_warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_50

    .line 499
    const-string v1, "rescueparty: attempting rescue level warm_reboot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_55

    :cond_50
    const-string v1, ",rescueparty"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 500
    :cond_55
    const-string v1, "kernel panic - not syncing"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_62

    const-string v1, ",kernel_panic"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 501
    :cond_62
    const-string v1, "watchdog: *** watchdog killing"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7a

    const-string v1, "watchdog bite"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7a

    .line 502
    const-string v1, "watchdog: bug: soft lockup"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7f

    :cond_7a
    const-string v1, ",watchdog"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 503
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

    .line 504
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

    .line 505
    :cond_a9
    const-string v1, "shutdown,thermal"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b6

    const-string v1, ",thermal"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 506
    :cond_b6
    const-string v1, "shutdown,battery"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c3

    const-string v1, ",battery"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 509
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

    .line 510
    :cond_d6
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->SCREEN_ON:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 511
    :cond_dc
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_f5

    .line 512
    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x7d0

    if-le v1, v2, :cond_dc

    .line 513
    const-string p1, ",display_timeout"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    nop

    .line 517
    :cond_f5
    sget-object p1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->INPUT_TIMEOUT:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_106

    const-string p0, ",input_timeout"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 518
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

    .line 406
    const-string v0, "bootchecker"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "rescueparty"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 407
    const-string v0, "watchdog"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "kernel_panic"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 408
    const-string v0, "thermal"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    const-string v0, "battery"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3b

    .line 409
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

    .line 406
    :goto_3c
    return p0
.end method

.method static why(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 129
    if-eqz p0, :cond_3d

    const-string v0, "reset_proven (aop_arc_timeout|reset_keys|tz_rpm_err|tz_noc_error|tz_non_secure_wdt|tz_bimc_error|tz_xpu_violation|tz_unlisted|cpu_watchdog|secure_watchdog|kernel_panic|unlisted)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_3d

    .line 130
    :cond_b
    const-string p1, "reset_proven "

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 131
    const-string p1, "kernel_panic"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    return-object p1

    .line 132
    :cond_1e
    const-string p1, "aop_arc_timeout"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3a

    const-string p1, "_watchdog"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3a

    const-string p1, "_wdt"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_37

    goto :goto_3a

    .line 133
    :cond_37
    const-string p0, "hardware_reset"

    goto :goto_3c

    :cond_3a
    :goto_3a
    const-string p0, "watchdog"

    .line 132
    :goto_3c
    return-object p0

    .line 129
    :cond_3d
    :goto_3d
    return-object p1
.end method

.method static wlan(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 461
    const v0, 0x200001

    new-array v1, v0, [B

    .line 462
    const/4 v2, 0x0

    move v3, v2

    .line 463
    :goto_7
    if-ge v3, v0, :cond_1e

    .line 464
    sub-int v4, v0, v3

    invoke-virtual {p0, v1, v3, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    .line 465
    if-gez v4, :cond_12

    goto :goto_1e

    .line 466
    :cond_12
    if-eqz v4, :cond_16

    .line 467
    add-int/2addr v3, v4

    .line 468
    goto :goto_7

    .line 466
    :cond_16
    new-instance p0, Ljava/io/IOException;

    const-string v0, "zero-byte read"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 469
    :cond_1e
    :goto_1e
    if-nez v3, :cond_23

    const-string p0, "empty"

    return-object p0

    .line 470
    :cond_23
    new-instance p0, Ljava/lang/String;

    const/high16 v4, 0x200000

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v1, v2, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {p0}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->wlan(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 471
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

    .line 475
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 476
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 477
    sget-object v1, Lcom/samsung/android/settings/extended/ui/K4BootEvidence;->WLAN:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_10
    if-ge v4, v2, :cond_40

    aget-object v5, v1, v4

    .line 478
    move v6, v3

    move v7, v6

    .line 479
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

    .line 480
    :cond_2d
    if-lez v7, :cond_3d

    aget-object v5, v5, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-instance v7, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda1;

    invoke-direct {v7}, Lcom/samsung/android/settings/extended/ui/K4BootEvidence$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v5, v6, v7}, Ljava/util/LinkedHashMap;->merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    .line 477
    :cond_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 482
    :cond_40
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_49

    const-string p0, "no_signature"

    return-object p0

    .line 483
    :cond_49
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 484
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

    .line 485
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

    .line 486
    :cond_89
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
