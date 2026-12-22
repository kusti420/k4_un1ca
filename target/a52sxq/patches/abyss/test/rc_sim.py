#!/usr/bin/env python3
# Runs abyss.rc's actions the way init does and checks the "dormant by default" contract. Usage: rc_sim.py abyss.rc
#
# init's rules modelled here (system/core/init: action.cpp, action_manager.cpp, property_service.cpp, util.cpp):
#   - every property write queues an event, also when the value does not change;
#   - an event is matched against all actions when it is taken from the queue: the trigger naming the written property
#     is compared with the EVENT's value ("*" matches any, also empty), every other trigger with the CURRENT value
#     ("*" = not empty); an unset property reads as "";
#   - the matching actions run in file order, each to its end, before the next event is looked at;
#   - ${name} / ${name:-default} in an argument expand at execution time; an empty value takes the default.
# `start` / `stop` of a service set init.svc.<name> running / stopped (only on a change, as init does).
import re, sys

rc = open(sys.argv[1]).read()
actions, services, cur = [], set(), None
for raw in rc.split("\n"):
    line = raw.strip()
    if not line or line.startswith("#"):
        continue
    if not raw.startswith((" ", "\t")):
        cur = None
        if line.startswith("on "):
            trig = [t.strip() for t in line[3:].split("&&")]
            cur = (trig, [])
            actions.append(cur)
        elif line.startswith("service "):
            services.add(line.split()[1])
        else:
            sys.exit("unexpected top-level line: " + line)
    elif cur is not None:
        cur[1].append(line)

fails = []
def check(what, ok):
    if not ok:
        fails.append(what)
        print("FAIL " + what)

# ---- static: nothing runs from a boot stage -------------------------------------------------------------------------
for trig, cmds in actions:
    check("action '%s' has a trigger that is not a property" % " && ".join(trig),
          all(t.startswith("property:") for t in trig))
names = [" && ".join(t) for t, _ in actions]
check("ARM action", names.count("property:persist.abyss.enabled=1") == 1)
check("DISARM action", names.count("property:persist.abyss.enabled=0 && property:sys.abyss.state=off") == 1)
STATELESS = {"property:sys.abyss.bt=off", "property:sys.abyss.wifi=off",
             "property:sys.abyss.wifi=off && property:sys.abyss.mobile=off", "property:persist.abyss.enabled=1"}
# The staged LEAVE's later stages: they need sys.abyss.leave_stage, which only LEAVE sets.
STAGES = {"property:sys.abyss.leave_stage=display && property:init.svc.surfaceflinger=running",
          "property:sys.abyss.leave_stage=display && property:init.svc.surfaceflinger=restarting",
          "property:sys.abyss.leave_stage=framework && property:persist.abyss.leave.biometrics_early=1",
          "property:dev.bootcomplete=1 && property:sys.abyss.leave_stage=framework"}
START = "property:sys.abyss.leave_stage=framework && property:sys.abyss.state=leaving"
PLANNED = {START + " && property:sys.abyss.leave_why=" + why for why in ("user", "guard-hold")}
STATELESS.add("property:sys.abyss.modem=rild && property:sys.abyss.restore_cass=1 && property:sys.abyss.state=leaving")
STATELESS |= STAGES | PLANNED | {START}
COUNT = "crashrecovery.rescue_boot_count"
check("12 one shared start after both planned reset actions",
      names.count(START) == 1 and all(names.count(n) == 1 and names.index(n) < names.index(START) for n in PLANNED))
for trig, cmds in actions:
    name = " && ".join(trig)
    writes = [c for c in cmds if c.startswith("setprop crashrecovery.")]
    check("only planned returns reset: " + name,
          writes == ([f"setprop {COUNT} 0"] if name in PLANNED else [])
          and cmds.count("start zygote") == int(name == START))
for trig, cmds in actions:
    for c in cmds:
        if c.startswith("setprop sys.abyss.leave_stage "):
            n = " && ".join(trig)
            check("leave_stage set only by LEAVE and its stages (and cleared on enter): " + n,
                  n.startswith("property:sys.abyss.request=leave && property:sys.abyss.state=active") or n in STAGES
                  or n.startswith("property:sys.abyss.request=enter")
                  or (n == "property:init.svc.abyssd=stopped && property:sys.abyss.state=active"
                      and c == "setprop sys.abyss.leave_stage stopped-${sys.abyss.request:-enter}"))
for n in names:
    check("action '%s' neither needs sys.abyss.state=off|active nor is a known exception" % n,
          n in STATELESS or re.search(r"property:sys\.abyss\.state=(off|active)\b", n))
# only ARM and LEAVE may make the state "off"; only DISARM may empty it
for trig, cmds in actions:
    n = " && ".join(trig)
    for c in cmds:
        if c.startswith("setprop sys.abyss.state "):
            v = c.split(None, 2)[2]
            if n == "property:persist.abyss.enabled=1":
                check("ARM keeps a state that is there", v == "${sys.abyss.state:-off}")
            elif v == "off":
                check("state=off set by '%s'" % n, n.startswith("property:sys.abyss.request=leave && property:sys.abyss.state=active")
                      or n == START)
            elif v == '""':
                check("state emptied by '%s'" % n, n.startswith("property:persist.abyss.enabled=0"))


# Samsung bootchecker counts starts independently of CrashRecovery. Only the
# stock init.svc.zygote=restarting action owns its crash handling. Check all
# actions, including fallbacks and guard exits that do not use the normal UI.
for trig, cmds in actions:
    for cmd in cmds:
        words = cmd.split()
        if words[0] in ("start", "restart", "stop", "enable"):
            check("Abyss must not control the stock bootchecker: " + cmd, words[1] != "bootchecker")
        if words[0] == "setprop":
            check("Abyss must not simulate platform failure: " + cmd,
                  words[1] != "dev.platform_bootcomplete")
            if words[1] in ("ctl.restart", "ctl.start", "ctl.stop"):
                check("Abyss must not control the stock bootchecker: " + cmd,
                      words[2].strip('"') != "bootchecker")


class Init:
    def __init__(self):
        self.crash_display = False
        self.hold_ril = False
        self.props, self.queue, self.log, self.svc = {}, [], [], {}

    def get(self, k):
        return self.props.get(k, "")

    def set(self, k, v):
        self.props[k] = v
        self.queue.append((k, v))

    def expand(self, arg):
        if arg == '""':
            return ""
        def rep(m):
            name, _, default = m.group(1).partition(":-")
            val = self.get(name) or default
            assert val, "init would fail to expand %s" % m.group(0)
            return val
        assert ":+" not in arg, "init has no ${x:+y}"
        return re.sub(r"\$\{([^}]+)\}", rep, arg)

    def run(self):
        n = 0
        while self.queue:
            k, v = self.queue.pop(0)
            hit = []
            for trig, cmds in actions:
                want = dict(t[len("property:"):].split("=", 1) for t in trig)
                if k not in want or (want[k] != "*" and want[k] != v):
                    continue
                if all((self.get(o) != "" if w == "*" else self.get(o) == w) for o, w in want.items() if o != k):
                    hit.append((trig, cmds))
            for trig, cmds in hit:
                for c in cmds:
                    w = c.split(None, 2)
                    if w[0] == "setprop":
                        if w[1] == COUNT: self.log.append(c)
                        self.set(w[1], self.expand(w[2] if len(w) > 2 else ""))
                    elif w[:2] == ["exec", "u:r:abyss_wake:s0"]:
                        # Normal 0 baseline. wake_restore.py runs the real command and failure paths.
                        self.set("sys.abyss.volkey_saved", "0")
                        self.set("sys.abyss.volkey_active", "1")
                    elif w[0] in ("start", "stop", "restart"):
                        # Every service is tracked: abyss.rc's own start stopped, the stock ones running
                        # (the staged leave waits for init.svc.surfaceflinger).
                        if True:
                            new = "stopped" if w[0] == "stop" else "running"
                            if c == "stop ril-daemon" and self.hold_ril:
                                self.log.append(c)
                                continue
                            if c == "start surfaceflinger" and self.crash_display:
                                new = "restarting"
                            if self.svc.get(w[1], "stopped" if w[1] in services else "running") != new or w[0] == "restart":
                                self.svc[w[1]] = new
                                self.set("init.svc." + w[1], new)
                        self.log.append(c)
                    else:
                        self.log.append(" ".join(self.expand(x) if "$" in x else x for x in c.split()))
            n += 1
            assert n < 1000, "event loop"

    def did(self, pat):
        return [c for c in self.log if re.search(pat, c)]

    def abyss_props(self):
        return {k: v for k, v in self.props.items() if "abyss" in k and not k.startswith("init.svc.")}


def boot(enabled=None):
    i = Init()
    if enabled is not None:
        i.set("persist.abyss.enabled", enabled)      # load_persist_props
    i.run()
    i.set("sys.boot_completed", "1")
    i.run()
    return i

# ---- 1. never turned on: no trace, and nothing can start Abyss -------------------------------------------------------
i = boot()
check("1 disabled boot: no Abyss property", i.abyss_props() == {})
check("1 disabled boot: no command ran", i.log == [])
i.set("sys.abyss.request", "enter"); i.run()
check("1 a stray enter request does nothing while off", i.log == [] and i.abyss_props() == {"sys.abyss.request": "enter"})
# ... and turning Abyss on afterwards must not act on that stale request
i.set("persist.abyss.enabled", "1"); i.run()
check("1 arming drops a stale enter request", i.get("sys.abyss.state") == "off" and i.get("sys.abyss.request") == ""
      and not i.did(r"^start abyssd$"))

# ---- 2. turned on live: armed without a reboot, enter and leave work ---------------------------------------------------
i = boot()
i.set("persist.abyss.enabled", "1"); i.run()
check("2 armed: state off", i.get("sys.abyss.state") == "off" and i.get("sys.abyss.mobile") == "off" and i.get("sys.abyss.modem") == "rild")
check("2 armed: data directories", len(i.did(r"^mkdir /data/misc/abyss(/(conf|out|handoff|store))? 02770 system system$")) == 5)
check("2 armed: wakeup_count 0660", i.did(r"wakeup_count") == ["chmod 0660 /sys/power/wakeup_count"])
check("2 armed: nothing started", not i.did(r"^(start|stop) "))
i.set("sys.abyss.request", "enter"); i.run()
check("2 enter: active, abyssd started", i.get("sys.abyss.state") == "active" and i.svc.get("abyssd") == "running" and i.did(r"^stop zygote$"))
i.set("sys.abyss.request", "leave"); i.run()
check("2 leave: back to off, zygote started, request cleared",
      i.get("sys.abyss.state") == "off" and i.svc.get("abyssd") == "stopped" and i.did(r"^start zygote$") and i.get("sys.abyss.request") == "")
check("2 leave: the crash guard did not fire a second leave", len(i.did(r"^start zygote$")) == 1)

check("2 no modem takeover leaves Samsung radio client alone", not i.did("multiclient-daemon"))

# ---- 3. stored on: a boot ends armed, and does not enter by itself ---------------------------------------------------
i = boot("1")
check("3 boot with the switch on: armed", i.get("sys.abyss.state") == "off" and i.did(r"chmod 0660 /sys/power/wakeup_count"))
check("3 boot with the switch on: not entered", not i.did(r"^start abyssd$"))
i.set("sys.abyss.request", "enter"); i.run()
check("3 enter after boot", i.get("sys.abyss.state") == "active")

# ---- 4. stored off (the user turned it off earlier): a boot leaves no sys.abyss.* ----------------------------------------
i = boot("0")
check("4 boot with a stored 0: no sys.abyss.* and no command", i.abyss_props() == {"persist.abyss.enabled": "0"} and i.log == [])

# ---- 5. turned off while idle: disarmed, stock wakeup_count, cannot be entered ----------------------------------------
i = boot("1")
i.log.clear()
i.set("persist.abyss.enabled", "0"); i.run()
check("5 disarm: state emptied", i.get("sys.abyss.state") == "" and i.get("sys.abyss.mobile") == "" and i.get("sys.abyss.modem") == "")
check("5 disarm: wakeup_count back to 0644", i.did(r"wakeup_count") == ["chmod 0644 /sys/power/wakeup_count"])
check("5 disarm: the data directory is not removed", not i.did(r"^(rm|rmdir) "))
i.log.clear()
i.set("sys.abyss.request", "enter"); i.run()
check("5 enter refused after disarm", i.log == [] and i.get("sys.abyss.state") == "")
# on again, without a reboot
i.set("sys.abyss.request", ""); i.set("persist.abyss.enabled", "1"); i.run()
check("5 armed again", i.get("sys.abyss.state") == "off" and i.get("sys.abyss.modem") == "rild")
i.set("sys.abyss.request", "enter"); i.run()
check("5 enter after re-arming", i.get("sys.abyss.state") == "active")

# ---- 6. turned off while Abyss is active: never stranded --------------------------------------------------------------
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.log.clear()
i.set("persist.abyss.enabled", "0"); i.run()
check("6 off while active: still active, nothing touched", i.get("sys.abyss.state") == "active" and i.log == [])
i.set("sys.abyss.request", "leave"); i.run()
check("6 leave still works", bool(i.did(r"^start zygote$")))
check("6 ... and disarms afterwards", i.get("sys.abyss.state") == "" and i.did(r"chmod 0644 /sys/power/wakeup_count"))

# Samsung starts its disabled client on slot readiness. A refused RIL stop means
# start ril-daemon is a no-op on return, with no new readiness event to rely on.
def modem_session(hold):
    i = boot("1")
    i.hold_ril = hold
    for name in ("ril-daemon", "multiclient-daemon"):
        i.svc[name] = "running"
        i.set("init.svc." + name, "running")
    i.set("sys.abyss.request", "enter")
    i.run()
    i.set("sys.abyss.modem", "abyss")
    i.run()
    return i

# Dec 18 kmsg: CASS retries once a second after RIL disappears and exits 0
# after 15 failures. init respawns it in a loop despite the successful exit.
for initial in ("running", "restarting", "stopped"):
    for takeover, hold in ((False, False), (True, True), (True, False)):
        i = boot("1")
        i.hold_ril = hold
        for name, value in (("ril-daemon", "running"), ("cass", initial)):
            i.svc[name] = value
            i.set("init.svc." + name, value)
        i.set("sys.abyss.request", "enter")
        i.run()
        if takeover:
            i.set("sys.abyss.modem", "abyss")
            i.run()
        pause = takeover and not hold and initial != "stopped"
        case = f"CASS {initial} takeover={takeover} refused={hold}"
        check(case + " pause only while RIL is down",
              i.svc["cass"] == ("stopped" if pause else initial)
              and i.did(r"^(start|stop) cass$") == (["stop cass"] if pause else []))
        if pause:
            # Samsung suspend shim can restart cass during an active session.
            i.svc["cass"] = "running"
            i.set("init.svc.cass", "running")
            i.run()
            check(case + " quiet late restart", i.svc["cass"] == "stopped")
        i.set("sys.abyss.request", "leave")
        i.run()
        check(case + " restore only paused client",
              i.svc["cass"] == ("running" if pause else initial)
              and i.did("^start cass$") == (["start cass"] if pause else [])
              and not i.get("sys.abyss.restore_cass"))

i = modem_session(True)
check("failed RIL stop leaves client running", i.svc["multiclient-daemon"] == "running")
i.set("sys.abyss.request", "leave")
i.run()
check("no slot event needed after failed stop", i.svc["multiclient-daemon"] == "running"
      and not i.did("multiclient-daemon"))

i = modem_session(False)
check("confirmed RIL stop quiets the client", i.svc["multiclient-daemon"] == "stopped")
for state in ("active", "off"):
    # A late slot-ready event or automatic restart made the client live again.
    i.svc["multiclient-daemon"] = "running"
    i.set("init.svc.multiclient-daemon", "running")
    i.run()
    check("client restart while " + state,
          i.svc["multiclient-daemon"] == ("stopped" if state == "active" else "running"))
    if state == "active":
        i.set("sys.abyss.request", "leave")
        i.run()

# ---- 7. 1 written again while active: the state must stay "active" ----------------------------------------------------
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.set("sys.abyss.mobile", "on"); i.set("sys.abyss.modem", "abyss"); i.run()
i.log.clear()
i.set("persist.abyss.enabled", "1"); i.run()
check("7 re-arm while active keeps active / mobile / modem",
      (i.get("sys.abyss.state"), i.get("sys.abyss.mobile"), i.get("sys.abyss.modem")) == ("active", "on", "abyss"))
check("7 re-arm while active starts or stops nothing new", not [c for c in i.did(r"^(start|stop) ") if c not in ("start abyss-net", "stop multiclient-daemon", "stop ril-daemon")])
i.set("sys.abyss.request", "leave"); i.run()
check("7 leave after it", i.get("sys.abyss.state") == "off" and i.did(r"^start zygote$"))
# a leave written just before the re-arm is not lost
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.set("sys.abyss.request", "leave"); i.set("persist.abyss.enabled", "1"); i.run()
check("7 leave queued before a re-arm still leaves", i.get("sys.abyss.state") == "off" and i.did(r"^start zygote$"))
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.set("persist.abyss.enabled", "1"); i.set("sys.abyss.request", "leave"); i.run()
check("7 leave queued after a re-arm still leaves", i.get("sys.abyss.state") == "off" and i.did(r"^start zygote$"))

# ---- 8. crash guard --------------------------------------------------------------------------------------------------
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.svc["abyssd"] = "stopped"; i.set("init.svc.abyssd", "stopped"); i.run()
check("8 abyssd died while active: Android comes back", i.get("sys.abyss.state") == "off" and i.did(r"^start zygote$"))

# ---- 9. enter and turn-off in the same instant ----------------------------------------------------------------------
i = boot("1")
i.set("persist.abyss.enabled", "0"); i.set("sys.abyss.request", "enter"); i.run()
check("9 off first, then enter: not entered", i.get("sys.abyss.state") == "" and not i.did(r"^start abyssd$"))
i = boot("1")
i.set("sys.abyss.request", "enter"); i.set("persist.abyss.enabled", "0"); i.run()
check("9 enter first, then off: entered, and leave disarms", i.get("sys.abyss.state") == "active")
i.set("sys.abyss.request", "leave"); i.run()
check("9 ... leave", i.get("sys.abyss.state") == "" and i.did(r"^start zygote$"))

# ---- 10b. deep sleep is on by default; a stored choice stays ---------------------------------------------------------
enter_cmds = next(c for t, c in actions if " && ".join(t).startswith("property:sys.abyss.request=enter && property:sys.abyss.state=off"))
sus = [n for n, c in enumerate(enter_cmds) if c.startswith("setprop persist.abyss.suspend ")]
check("10 enter sets the deep sleep default once, before abyssd starts",
      len(sus) == 1 and sus[0] < enter_cmds.index("start abyssd")
      and enter_cmds[sus[0]] == "setprop persist.abyss.suspend ${persist.abyss.suspend:-1}")
check("10 no other action writes persist.abyss.suspend",
      sum(1 for _, c in actions for x in c if x.startswith("setprop persist.abyss.suspend ")) == 1)
i = boot("1")
check("10 armed only: deep sleep switch untouched", i.get("persist.abyss.suspend") == "")
i.set("sys.abyss.request", "enter"); i.run()
check("10 first enter: deep sleep on", i.get("persist.abyss.suspend") == "1" and i.get("sys.abyss.state") == "active")
i = boot("1")
i.set("persist.abyss.suspend", "0"); i.run()
i.set("sys.abyss.request", "enter"); i.run()
check("10 a stored 0 stays 0", i.get("persist.abyss.suspend") == "0")
check("10 never turned on: no deep sleep property", boot().get("persist.abyss.suspend") == "")
# ---- 10. abyss-guard: only while active; its leave brings Android back; stopped before abyssd ----------------------
i = boot()
check("10 dormant: the guard is never started", "abyss-guard" not in i.svc)
i = boot("1")
check("10 armed and idle: the guard is not running", i.svc.get("abyss-guard", "stopped") == "stopped")
i.set("sys.abyss.request", "enter"); i.run()
check("10 enter: guard started after abyssd", i.svc.get("abyss-guard") == "running"
      and i.log.index("start abyss-guard") > i.log.index("start abyssd"))
i.log.clear()
# The guard's 10 s hold: sys.abyss.request=leave (abyssd hung: it never exits by itself).
i.set("sys.abyss.request", "leave"); i.run()
check("10 guard leave: Android back, guard stopped first and its wakelock dropped",
      i.get("sys.abyss.state") == "off" and i.svc.get("abyss-guard") == "stopped"
      and i.log.index("stop abyss-guard") < i.log.index("stop abyssd")
      and "write /sys/power/wake_unlock abyss_guard" in i.log and len(i.did(r"^start zygote$")) == 1)
# Written again (the guard asks every 5 s while the key stays down) after the leave ran: dropped.
i.log.clear()
i.set("sys.abyss.request", "leave"); i.run()
check("10 a late repeat of the guard's leave does nothing", not i.did(r"^(start|stop) ") and i.get("sys.abyss.request") == "")
# A leave written while entering fires once the state is active (the hold started during the enter).
i = boot("1")
i.set("sys.abyss.state", "entering"); i.set("sys.abyss.request", "leave"); i.run()
check("10 leave during entering is not acted on yet", not i.did(r"^start zygote$"))

# ---- 11. staged leave: SurfaceFlinger before the zygote, biometric HALs after the framework's boot ---------------------
i = boot("1")
i.set("dev.bootcomplete", "1"); i.run()
i.set("sys.abyss.request", "enter"); i.run()
check("11 enter stops both biometric HALs", i.did(r"^stop vendor\.fps_hal$") and i.did(r"^stop vendor\.face_hal$"))
i.log.clear()
i.set("sys.abyss.request", "leave"); i.run()
L = i.log
check("11 surfaceflinger and the composer start before the zygote",
      L.index("start surfaceflinger") < L.index("start zygote") and L.index("start vendor.qti.hardware.display.composer") < L.index("start zygote"))
check("11 the zygote starts once", L.count("start zygote") == 1)
check("11 back to off after the zygote", i.get("sys.abyss.state") == "off" and i.get("sys.abyss.request") == "")
check("11 the biometric HALs wait for the framework's boot", "start vendor.fps_hal" not in L and "start vendor.face_hal" not in L
      and i.get("sys.abyss.leave_stage") == "framework" and i.get("dev.bootcomplete") == "0")
i.set("dev.bootcomplete", "1"); i.run()
check("11 dev.bootcomplete=1: fingerprint and face HALs started, stage cleared",
      i.did(r"^start vendor\.fps_hal$") and i.did(r"^start vendor\.face_hal$") and i.get("sys.abyss.leave_stage") == "")
i.log.clear()
i.set("dev.bootcomplete", "1"); i.run()
check("11 a later dev.bootcomplete write starts nothing", i.log == [])
# SurfaceFlinger crashed right away: the zygote still starts (init restarts SF).
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.svc["surfaceflinger"] = "restarting"
i.props["init.svc.surfaceflinger"] = "restarting"
i.log.clear()
# The leave's own `start surfaceflinger` is a no-op on a restarting service in this model? It is not: model the crash
# after the start instead, by holding the stage-2 event back: set the stage while SF is restarting.
i.set("sys.abyss.state", "leaving"); i.set("sys.abyss.leave_stage", "display"); i.run()
check("11 surfaceflinger restarting: the zygote is started anyway", i.did(r"^start zygote$") and i.get("sys.abyss.state") == "off")
# The escape hatch: biometric HALs with the zygote again.
i = boot("1")
i.set("persist.abyss.leave.biometrics_early", "1"); i.run()
i.set("sys.abyss.request", "enter"); i.run()
i.log.clear()
i.set("sys.abyss.request", "leave"); i.run()
check("11 biometrics_early=1: HALs right after the zygote", i.did(r"^start vendor\.fps_hal$") and
      i.log.index("start vendor.fps_hal") > i.log.index("start zygote"))
# The reason file (all paths): written in LEAVE, handed to system, the property emptied.
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.set("sys.abyss.leave_why", "guard-hold"); i.set("sys.abyss.request", "leave"); i.run()
check("11 last_leave gets the guard's reason", "write /data/misc/abyss/last_leave guard-hold" in i.log
      and "chmod 0640 /data/misc/abyss/last_leave" in i.log and i.get("sys.abyss.leave_why") == "")
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.svc["abyssd"] = "stopped"; i.set("init.svc.abyssd", "stopped"); i.run()
check("11 crash guard: last_leave says abyssd-stopped", "write /data/misc/abyss/last_leave abyssd-stopped" in i.log)
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.set("sys.abyss.leave_why", "panic"); i.svc["abyssd"] = "stopped"; i.set("init.svc.abyssd", "stopped"); i.run()
check("11 crash guard keeps abyssd's own reason", "write /data/misc/abyss/last_leave panic" in i.log)
i = boot("1")
i.set("sys.abyss.request", "enter"); i.run()
i.set("sys.abyss.request", "leave"); i.run()
check("11 no reason given: unknown", "write /data/misc/abyss/last_leave unknown" in i.log)

# The guard can write a reason but fail to request leave. Its marker alone
# must not turn a later unrelated daemon death into a planned return.
# m = marker, r = committed request, d = daemon death, | = drain init queue.
for display in (False, True):
    for rearm in (False, True):
        for events in ("m|d", "md", "mr", "mrd", "mdr", "mr|d", "m|rd", "m|dr", "dmr", "m|d|r"):
            i = boot("1")
            i.crash_display = display
            i.set(COUNT, "4")
            i.set("sys.abyss.request", "enter"); i.run()
            if rearm:
                i.set("persist.abyss.enabled", "1"); i.run()
            i.log.clear()
            for event in events:
                if event == "m":
                    i.set("sys.abyss.leave_why", "guard-hold")
                elif event == "r":
                    i.set("sys.abyss.request", "leave")
                elif event == "d":
                    i.svc["abyssd"] = "stopped"
                    i.set("init.svc.abyssd", "stopped")
                else:
                    i.run()
            i.run()
            planned = events not in ("m|d", "md", "m|d|r")
            last = "guard-hold" if planned else "abyssd-stopped"
            check(f"12 hold {events} rearm={rearm} restarting={display}",
                  i.get(COUNT) == ("0" if planned else "4")
                  and i.log.count("start zygote") == 1
                  and i.get("sys.abyss.state") == "off"
                  and i.get("sys.abyss.leave_why") == ""
                  and "write /data/misc/abyss/last_leave " + last in i.log)

# ---- 12. Repeated planned returns with real crash history in the current window.
i = boot("1")
i.set(COUNT, "4")
for state in ("stopped", "restarting", "running"):
    i.set("init.svc.zygote", state)
    i.run()
    check("12 ordinary framework transition preserves boot count", i.get(COUNT) == "4")

# All explicit requests (including a bare shell request and both independent guard reasons),
# plus the oneshot service dying before submitting a request. Repeat on the same simulated boot.
for i.crash_display in (False, True):
    for reason in ("", "user", "guard-hold", "guard-hangup", "panic", "error", "audio-hal", "unknown", "abyssd-stopped"):
        label = f"12 {reason or 'bare request'}, display restarting={i.crash_display}"
        i.set("sys.abyss.request", "enter")
        i.run()
        check(label + " enter", i.get("init.svc.zygote") == "stopped" and i.get(COUNT) == "4")
        i.svc["multiclient-daemon"] = "running"
        i.set("init.svc.multiclient-daemon", "running")
        i.svc["cass"] = "running"
        i.set("init.svc.cass", "running")
        i.run()
        i.log.clear()
        i.set("sys.abyss.modem", "abyss")
        i.run()
        check(label + " stop bridge client after RIL",
              i.did(r"^(start|stop) (multiclient-daemon|ril-daemon)$") ==
              ["stop ril-daemon", "stop multiclient-daemon"])
        i.log.clear()
        check(label + " pause CASS", i.svc["cass"] == "stopped")
        if reason == "abyssd-stopped":
            i.svc["abyssd"] = "stopped"
            i.set("init.svc.abyssd", "stopped")
        else:
            if reason:
                i.set("sys.abyss.leave_why", reason)
            i.set("sys.abyss.request", "leave")
        # A queued enter-stop notification may follow a fast leave request.
        i.set("init.svc.zygote", "stopped")
        i.run()
        check(label + " restore RIL before framework and leave client startup to multiclientd.rc",
              i.did(r"^(start|stop) (multiclient-daemon|ril-daemon|zygote)$") ==
              ["start ril-daemon", "start zygote"])
        check(label + " restore CASS after RIL", i.did(r"^start (ril-daemon|cass)$") ==
              ["start ril-daemon", "start cass"] and not i.get("sys.abyss.restore_cass"))
        planned = reason in ("", "user", "guard-hold")
        resets = [c for c in i.log if c.startswith("setprop " + COUNT)]
        check(label + " reset only before planned start",
              i.log.count("start zygote") == 1 and len(resets) == int(planned)
              and (not resets or i.log.index(resets[0]) < i.log.index("start zygote"))
              and i.get(COUNT) == ("0" if planned else "4"))
        check(label + " consume reason", i.get("sys.abyss.leave_why") == "")
        # Replay BootThreshold.incrementAndTest inside the ten-minute window.
        # Subsequent crashes go through stock init, without a new leave request.
        saved = i.get(COUNT)
        for prior in (False, True):
            i.set(COUNT, saved)
            events = []
            for n in range(5):
                if n:
                    for state in ("restarting", "running"):
                        i.set("init.svc.zygote", state)
                        i.run()
                count = int(i.get(COUNT)) + 1
                i.set(COUNT, str(count))
                events.append(count >= 5 or (prior and count > 1))
            expected = [False] + [True] * 4 if prior else [False] * 4 + [True]
            if not planned:  # Four earlier starts already count toward both thresholds.
                expected = [True] * 5
            check(label + f" mitigation history={prior}", events == expected)
        i.set(COUNT, "4")
        i.set("sys.abyss.request", "leave")  # late duplicate
        i.set("init.svc.zygote", "restarting")
        i.set("init.svc.zygote", "running")
        i.run()
        check(label + " no second reset", i.get(COUNT) == "4" and i.log.count("start zygote") == 1)
        i.set("dev.bootcomplete", "1")
        i.run()

for enabled in ("0", "1"):
    i = boot("1")
    i.set(COUNT, "4")
    i.set("sys.abyss.request", "enter")
    i.run()
    i.set("persist.abyss.leave.biometrics_early", "1")
    i.set("persist.abyss.enabled", enabled)
    i.set("sys.abyss.request", "leave")
    i.run()
    check("12 reset even with early biometrics or disarm", i.get(COUNT) == "0")

print("abyss.rc simulation: %s" % ("%d FAILED" % len(fails) if fails else "all checks passed"))
sys.exit(1 if fails else 0)
