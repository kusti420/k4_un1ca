# Advanced diagnostics

In the owner profile open **K4 Settings → System → Advanced diagnostics**. Turn on **Record diagnostics**, reproduce the problem, then turn it off. Use **Share diagnostic report**, confirm and select a recipient. Nothing uploads automatically. If a quiet restart reminder appears, open it and export before another restart. No report is sent by the reminder.

Capture starts disabled on a normal installation and enabled on owner products (see below). The switch persists across restarts until stopped. Stop retains recent evidence for sharing. The filtered events timeline is also kept on disk in SystemUI's device-protected storage: about 1 MiB per boot in two 512 KiB segments, for the current and the last recorded boot only. Writes are batched and synced at most every 30 seconds, at screen off and on stop, with no timer of their own while nothing is pending. A SystemUI restart resumes this boot's timeline with a `recorder begin` marker. A crash can still lose up to 30 seconds of lines. A new session started from Settings and layout samples still start empty. **Stop and clear recording and cached reports** also clears captured boot history, the on-disk timeline and local report files. It cannot revoke exported copies or delete Android's own exit history. A manual export can still read current system details when capture is off. Check the screen for partial results if Settings and SystemUI disagree.

## Inside the ZIP

Read `summary.txt` first. The writer rejects empty files and ZIPs of 20,000,000 bytes or more. A valid ZIP can still have missing sections. A missing, empty, truncated or unavailable source leaves a coverage gap.

| Entry | Evidence and limits |
| --- | --- |
| `summary.txt` | Build and commit, boot count, font, language, display and current power and memory. Up to eight exit reasons per Settings and SystemUI host with coarse ages. |
| `boot.txt` | Up to 12 captured boots and ROM versions, newest first, with estimated Unix seconds. Reasons include user, update, battery, thermal, RescueParty, Samsung bootchecker or coldchecker, panic, watchdog and unknown. Recognized unexpected reasons can trigger a quiet reminder if notifications are allowed. |
| `state.txt` | Export-time kernel and ROM, Settings install and update times, kernel selection and retention markers, battery and thermal state, elapsed and asleep seconds, suspend counters and active wakeup categories where readable. Also Good Lock service observations and up to 32 exit records searched per Settings, SystemUI, launcher and camera host for crashes, native crashes, ANRs and low memory. UTC times have minute precision. |
| `events.txt` | Recent changes in elapsed milliseconds since boot. Includes screen, Wi-Fi, cellular transport, SIM slots, calls, charging, battery and thermal observations plus selected settings, the Touch sensitivity switch (`touch_sensitivity`, the user setting, not what the touch controller is doing), packages and modes. `wifi_fw` is the Wi-Fi firmware recovery state from `sys.wifi_fw_recovery` (written by wifi_watchdog), read on wake and on Wi-Fi state changes: `ok`, `recovering` or `stuck` (a recovery that did not complete within 90 s, rule `wifi_fw_stuck`). Per SIM slot (0 and 1): `svc` voice service (`in`, `emergency` for camped with emergency calls only, `out`, `off`), `ps` data registration, `rej` last registration reject (`none` or `cause_` with the 3GPP number), `pdn` Internet data connection, `rat` and `vrat` radio generation of data and voice (both falling to `2g` or `3g` in a call is circuit-switched fallback), `radio` (`unavailable` means the phone process lost the modem, `on` with `svc=emergency` means a live modem without service). `data_slot` is the slot carrying data. `data_on` is the user's mobile data switch. A slot without an active SIM reads `absent`. No subscription, operator, cell or number is recorded, and IMS is not. Screen-off counts can arrive on wake with no individual timestamps. |
| `events_previous.txt` | The newest 60 KiB of the last recorded boot's persisted timeline, in that boot's elapsed milliseconds. `summary.txt` gives its start as `events_previous_boot_utc_minute`. Recording may have skipped intervening boots. The summary identifies this with `events_previous_scope=last_recorded_boot`. Absent after Clear, on a first boot, while opening the timeline or with capture off. |
| `radio.txt` | Export-time telephony state per SIM slot: whether data is allowed by the user, a policy, the carrier and heat, allowed and current radio generations, data state and IMS. Then the radio log buffer of this boot as fixed labels: data call setup and teardown with reason, data stall recovery steps, radio power, modem restart requests and refusals (`cp_reset_sent`, `cp_reset_refused`). Times are elapsed milliseconds. `radio_first_ms` shows how far back the buffer reaches: a failure before it left no trace. Lines are matched against a list and never copied, so no number, IMSI, ICCID, operator, APN, address or cell can appear. |
| `rules.txt` | Lab findings when present. Columns give elapsed milliseconds, rule ID, severity and observed writer category. |
| `systemui.txt`, `incident.txt` | Current status icon history and an optional preserved incident. Trace milliseconds are relative to recording start. The two snapshots may overlap. |

Boot history covers only captured boots. At each captured boot Settings also reads up to 2 MiB of the previous boot's pstore console once and keeps only fixed Wi-Fi labels with counts (`wlan_forced_stop`, `wow_refused`, `wmi_tlv_error`, `rxdma_ring_error`, `wlan_recovering`, `icnss_shutdown`, `wlan_fw_ready`, `wpss_crash`, `remoteproc_crash` (any subsystem, including the modem), `remoteproc_fatal`, `remoteproc_watchdog`; one `wlan_fw_ready` per boot is normal) plus the bootloader reset record, shown as `previous_boot_wlan` and `previous_boot_reset_raw` in `boot.txt`. A console that does not reach back to the failure shows `no_signature`. `boot.txt` also carries `reset_cause` (the bootloader's summary of the last abnormal reset, `sys.k4.reset_cause`) and `previous_console_N`: the crash and reset lines of the kernel log of the boot before this one, from system_server's `SYSTEM_LAST_KMSG_*` DropBox entry (Settings may not read pstore itself). Only the entry written right after this boot's `SYSTEM_BOOT` counts; otherwise it is `unknown`. Only lines matching the crash and reset patterns in `K4BootEvidence` are used, and only the fields a pattern defines are written (no comm names, paths or firmware text; registers only when they are kernel pointers or small numbers); `console_lines_omitted` counts the rest. At most 12000 characters. Export reads it even if restart capture was never turned on; after Stop only the boot already captured is read, after Clear nothing. A second reboot before the first unlock loses the older console. On explicit export for a matching boot, Settings looks for fixed signatures in the first 256 KiB per accessible pstore console and pmsg source, with a SYSTEM_LAST_KMSG fallback. Access can be denied and evidence can be overwritten or stale. Install markers are partial. Exit records can predate capture. An active wakeup source during export cannot establish why the phone previously stayed awake. A running Good Lock service is positive evidence of service activity only. A module can run inside another host without a visible service. Package or service invisibility cannot establish that a module is disabled.

The report excludes raw logs, arbitrary package lists, screenshots, account and message text, phone numbers, IMEIs, network names and location. Treat even the filtered output as private. Android grants the chosen recipient read access to a single file. Later exports prune the private Settings cache to four reports and remove reports older than one day. Recipient copies persist independently.

## Observation boundaries

The recorder uses callbacks, with no recurring layout poll. While interactive it samples the status icon row on relevant changes, coalesces setter scans and schedules a one-shot confirmation around 750 ms for a new suspect. A matching suspect at least 700 ms later can preserve one incident. The rolling buffer retains up to 512 records or 108 KiB, with up to 16 setter stacks per second. Events and findings have separate 32 KiB rolling buffers. Check loss and gap counters. Silence can mean an unchanged row, missing callbacks or lost history.

Layout checks include measured versus laid-out dimensions, clipping, bounds, scale, centers, translations, visibility and overlap. Battery and icon screen rectangles must intersect by at least two pixels on both axes to flag overlap. Padding, dots, hidden parents, animations and Good Lock overrides can be intentional. The recorder never changes the layout to enforce a rule. The last observed setter can be unrelated. Stacks only include Android and SystemUI frames. A QuickStar clock outside the observed row, actual painted pixels and touch targets need independent evidence.

Network callbacks observe transport availability. They cannot establish Internet reachability. Settings comparisons cover selected values such as font scale, rotation, peak refresh rate, Abyss state, default home and dialer, SystemUI phone permission and its battery exemption. Package checks cover selected camera, Device Care and Photo Remaster installations. On lab builds, the last awake Wi-Fi, SIM, data and airplane states can be compared after one reboot. Explicit stop erases this baseline. A callback can show that something changed while leaving the writer unknown. Never infer the writer from timing alone.

### User changes during recording

Only the owner can control the recorder. Settings samples always use the owner's resolver. The recorder samples `owner_foreground` at interactive startup, at wake and on a delivered user switch. Values are `on`, `off` or `unknown`. Each delivered interactive switch emits `user_switch changed`. One or more switches while the screen is off produce one marker on wake. The timestamp is delivery or wake time. A missing broadcast may leave a gap between samples.

`camera` combines observed camera callbacks. Registration does not supply an initial snapshot. A matched stop of the last observed pair produces `observed_end`, never a device idle claim. The restoration rule compares settings across that observed interval. Losing the interval discards its starting values. An unmatched stop with no active observations leaves the state unknown. `camera_other` indicates whether any observed active camera UID belongs to another Android user, including a managed profile. Active UID and package pairs stay in memory only until inactive, screen off or stop. The state starts unknown and resets on wake. Neither key establishes which app was visible. Calls and network events are device observations. A foreground sample cannot identify who made a call. No account, UID, package or user number is added to the timeline.

## Rules and replay

`rules.tsv` is the source for both APK helpers and per-patch `diagnostics.rules` declarations. Each row specifies an ID, kind, key, expected value or fields, applicability, grace in milliseconds, exceptions, severity and related patch. Rules check invariants, unexplained changes or restoration after a transition. A declaration requires matching inputs. Boot, crash, server, wake, suspend, IMS, sharing and cross-reboot checks can require separate evidence or normalized host observations. Replay cannot reconstruct a missing baseline, unobserved writer or lost process history.

For isolated lab products set `K4_DIAGNOSTICS_LAB=1` **at patch apply time**. For the owner's own phone set `K4_DIAGNOSTICS_OWNER=1`: capture and the boot receiver default on, without the lab rule engine. LAB implies OWNER. Leave both unset for user products, which stay opt-in. Stop and Clear still turn an owner product off. Lab enables the SystemUI rule engine and defaults capture on in the absence of a saved preference. Verify the switch and boot capture separately. User builds retain opt-in observations. Keep candidate rules in the lab until several short sessions covering hundreds of transitions and the owner's normal use show no false alarms. Correct noisy rules and repeat the trials.

Run from this directory with a JDK supporting Java 11. Use a normalized, headerless TSV with four tab-separated fields per line, in nondecreasing elapsed milliseconds. Supply a key, categorical value and writer after the timestamp. Accepted writers are `user`, `settings`, `samsung`, `patch`, `system` and `unknown`. Each file starts a new engine. Keep a complete transition in one file. Use a tick only at a time actually observed. Raw logcat, findings and ZIP files are different inputs.

```sh
python3 -B rules.py --check
fair-run 1 1 python3 -B rules.py replay "$EVENTS"
```

Replay returns 0 for no finding on supplied observations, 1 for findings and 2 for incomplete or invalid input. Retain stderr even on 1. A pending grace period needs more evidence. For a synthetic sensitivity check, this example expects `wifi_loss` at 30000 ms and exit 1. Changing `disconnected` to `connected` gives the control.

```sh
FIXTURE=$(mktemp) || exit 2
printf '0\twifi\ton\tunknown\n0\twifi_network\tdisconnected\tunknown\n30000\ttick\tok\tunknown\n' > "$FIXTURE"
fair-run 1 1 python3 -B rules.py replay "$FIXTURE"
```

Remove the scratch file after recording the result. In the local audit environment, `hub diagnostics "$REPORT"` summarizes a ZIP and `setups assert --tree "$TREE" "$EVENTS"` replays observations offline. The ZIP reader returns 4 for evidence requiring review, 2 for incomplete input and 0 for no reported finding or gap. Use `fair-run 1 1 hub diagnostics "$REPORT" --replay --tree "$TREE"` to replay validated events directly from a ZIP against a trusted checkout. Replay candidates and hints require separate review even on exit 0.

## Verification

After editing the catalog run `python3 -B rules.py generate` and review the generated files. After changing Java or generated sources run `APKTOOL_JAR="$OUT/tools/bin/apktool.jar" src/build.sh` with Android SDK 36. Never ship compile-time stubs. Use matching decoded APK trees and tools under `OUT`. The following host checks do not build a ROM.

```sh
fair-run 2 4 test/run.sh "$OUT"
fair-run 2 6 python3 -B test/check_patch.py "$OUT" --full
```

Check malformed inputs, planted personal data, denied sources, control and broken transitions, off/on cost and two successive shares. Host fakes and disposable DEX assembly cannot verify Binder, ART, rendering, plugin behavior or the recipient. Never install synthetic APKs. During authorized lab work, open both ZIPs in the receiving app and validate their contents. Exercise cancellation, Clear, SystemUI restart and reboot. Compare baseline and candidate with recording off, on and off again. Include no-plugin controls, QuickStar hidden slots and clock placement, RTL, font scaling, rotation, lock and wake with LockStar and ClockFace, NavStar navigation and Home Up transitions. Preserve intentional customizations.

## Standby and historical coverage

On wake, compare the elapsed, uptime and inferred suspend milliseconds in the three consecutive off counters. A minute with zero inferred suspend prompts investigation. Calls, charging and hotspot use can explain it. Shorter windows do not test sustained sleep. No wake lock or recurring timer is needed. A Wi-Fi loss still present at wake is separate from failure to sleep. The off counters cannot date a disconnect. A SIM loss is a confirmed net change at wake. A data loss needs enabled user data. Missing callbacks leave gaps.

An interactive phone whose default display still reports OFF after a two-second recheck can produce display_stuck_off. This needs a wake callback and a working SystemUI. It cannot see a frozen panel reporting ON. A slow screen-on, input timeout or final unmatched suspend entry in an available previous log is context only. None establishes a reboot cause.

On the private evidence host run these from this directory. The first command checks the 49 original reports and separates shared-engine findings from attachment observations. The latter use pinned evidence and case-specific windows. Exit 2 means incomplete. The second runs synthetic controls. The third compares an experiment against a matched control. Exit 1 for a pair indicates a regression signal. Each checks module documents its input fields and bounds. These host-only experiments are independent of the recorder and never count as historical findings.

    fair-run 2 2 python3 -B test/reports/score.py --score
    python3 -B test/reports/score.py --self-test
    python3 -B test/reports/score.py --pair ROW PAIR.json

### Call observations

While recording, the default telephony callback distinguishes ringing, off-hook and idle. Off-hook also covers dialing and held calls. Observation starts on the first interactive sample. During ringing and off-hook the recorder keeps changes to the framework audio mode, reported microphone mute and selected communication device category. The elapsed timestamps are callback times, including during proximity blanking. No polling, audio samples, addresses or numbers are used.

A null device is recorded as `none`. Missing observations, incomplete subscriptions and delivery failures can yield `unknown` or `audio_gap`. Read the earlier events and lost counters even after a recovery. Rapid changes can coalesce. A selected communication device does not establish a cellular input or output path. A mute observation cannot identify the requester or prove hardware state. Audibility requires independent evidence from both ends.

On wake, `call_window` records the Wi-Fi switch observed when a call started with the display off. An ambiguous interval is marked unknown. The recorder delivers the final call state after refreshing the network sample. A `call_restore` warning means that an observed field differed for 30 seconds after the idle sample. The recorder cannot identify who toggled Wi-Fi. Intentional changes may look identical. Explicit user and settings writes are excluded in replay. Changes in airplane mode, SIM context or user can invalidate the comparison. A fully dark call has only a Wi-Fi baseline. No cellular audio quality is inferred.

## Device comparison

Each explicit export includes 42 allowlisted `device.` fields in summary.txt.
While recording, Settings keeps one snapshot per captured boot alongside the last
12 history entries. boot.txt includes the last two validated snapshots and labels
a stale capture separately. Clearing history removes these snapshots too.

Run `python3 triage.py REPORT.zip --lab broken=BROKEN.zip --lab d6a3t=D6A3T.zip`
from this directory. The lab inputs are separately exported reports. The reader
prints device facts first, then differences for known pairs, including prior boots.
It exits 2 on rejected or incomplete evidence. No upload or device connection occurs.

The SIM fields describe configuration, not subscription identity or registration.
Manager means an allowlisted visible package. Module count includes disabled modules.
The data state describes credential storage. Kernel version excludes the build host.
A firmware mount is evidence of a selection, not proof of successful initialization.
A missing expectation, recovery receipt, inaccessible node or unproven clean install
stays unknown. The bootloader alone cannot establish the expected baseband.

After changing device.tsv run `python3 schema.py` and `bash src/build.sh`.
