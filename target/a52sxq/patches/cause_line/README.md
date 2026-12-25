# cause_line: K4CAUSE version 1

## Grammar (exact, a parser may rely on it)
- One line. It starts with `K4CAUSE ` and has all eight fields, in this order, one space between them.
- A value has no space, no `=`, no quote. Allowed: `A-Z a-z 0-9 . _ : / @ + , ( ) # > $ -`. Any other character becomes `_`.
  At most 120 characters; a longer one is cut and ends in `...`.
- Not known is the word `unknown`, never empty, never a guess. Does not apply (nobody is waited for) is `none`.
- Regex: `K4CAUSE action=(\S+) step=(\S+) expected=(\S+) got=(\S+) waiting_on=(\S+) since=(\d+|unknown) last_good=(\S+) src=(\S+)$`

## Fields
| Field | Meaning | Example |
|---|---|---|
| action | what the user or system wanted, a fixed name in the code | `service_restart`, `anr`, `watchdog`, `kernel_switch` |
| step | the step that failed: component first, then the step | `rild/exit`, `com.android.systemui/main` |
| expected | the value or event that should have come | `running`, `sha256:ab12cd34` |
| got | what came instead: exit code, signal, exception class, value | `exit:1`, `signal:11`, `timeout` |
| waiting_on | end of the wait chain; hops joined with `>` | `Binder:1234_5>android.display` |
| since | how long it had been wrong or waiting, in ms | `10012` |
| last_good | build or UTC time (`2026-12-25T09:14:03Z`) of the last success, only if it was recorded | `9.3.246` |
| src | module of ours that printed the line = folder in target/a52sxq/patches | `cause_line` |

## Where it is written
- logcat: tag `K4CAUSE`, level W. The text itself also starts with `K4CAUSE`, so one grep works for logcat, kernel log and files.
- Before logd runs (early init, installer, recovery): the kernel log (`/dev/kmsg`, `<4>`), or the log that part already has.
- It is an addition: the original message, stack or tombstone stays as it is.

## Rules for a writer
1. Only the code that KNOWS writes it. No scanning of logs to make one up, no second line from a caller up the stack.
2. Once per event. The helper also drops the same action+step+src within 10 minutes and stops at 20 lines an hour per process.
3. No new lock, no blocking call, no binder call, no file read on the caller's path. The helper never throws.
4. No personal data. The helper masks, but do not hand it any: numbers, names, accounts, network names, MAC and IP
   addresses, locations, file names of the user, notification or message text.
5. A healthy phone prints none. An expected end (a oneshot service with exit 0, a stop that was asked for, a user's swipe) is no cause.

Java helper: only for code in services.jar. Never add its classes to framework.jar or another boot class path jar: every app could find them
by name. RilMonitor (telephony-common.jar) therefore gets one private method and two fields, taken from src/org/ichthys/cause/RilCause.java.
Limits: 6 MB and 0.5 s per thread dump, then the chain is `unknown`; a tombstone older than 2 minutes is an old one that Android hands over at boot.

Java: src/org/ichthys/cause (rebuild with src/build.sh), shell: k4cause.sh, tests: test/run.sh.
