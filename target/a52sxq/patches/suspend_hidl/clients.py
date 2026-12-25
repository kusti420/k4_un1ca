#!/usr/bin/env python3
"""Which vendor services take wake locks through the suspend@1.0 shim? Derived from the built files.

    clients.py WORK_DIR SHIM.rc

Such a service keeps a dead connection after the shim restarts, so SHIM.rc has to restart it too. A client is an
executable that calls acquire_wake_lock of the VNDK libpower / libhardware_legacy, itself or through a library it names
(linked or opened by name). Fails when a client is neither in SHIM.rc nor below with a reason, when SHIM.rc restarts a
service that is no client (its users would lose it for nothing), and when a reason below fits no file any more.
"""
from collections import defaultdict
from pathlib import Path
import re
import sys

# Libraries opened by a name put together at run time: the service that does it, or why nobody does.
OPENED_BY = {
    "sound_trigger.primary.lahaina.so": "vendor.audio-hal",         # hw_get_module("sound_trigger")
    "com.qti.chi.override.so": "sec-camera-provider-4-0",           # camx opens every HAL override in lib*/hw
    "libwqe.so": "no file in the vendor names it (cnd, its user, is not in this firmware)",
    "libdsi_netctrl.so": "no 32-bit file names the 32-bit copy",
    "libnetmgr_common.so": "no 32-bit file names the 32-bit copy",
}
# Executables that need no restart.
NOT_RESTARTED = {
    "/vendor/bin/cass": "has its own acquire_wake_lock, which also serves its libraries: writes /sys/power/wake_lock",
    "/vendor/bin/mutualex": "no init service starts it",
    "/vendor/bin/netmgrd": "no init service starts it (commented out in netmgrd.rc, rild does its work)",
    "/vendor/bin/ssgtzd": "no init service starts it",
}
CALL = re.compile(rb"\0acquire_wake_lock\0|ISystemSuspend")
LIBRARY = re.compile(rb"[\w@.+-]+$")


def libraries(data):
    """Every NAME.so in a file: linked libraries and names it opens itself."""
    names, at = set(), data.find(b".so")
    while at >= 0:
        name = LIBRARY.search(data, max(0, at - 128), at)
        if name:
            names.add((name[0] + b".so").decode())
        at = data.find(b".so", at + 3)
    return names


def device_path(path):
    return path[len("/system"):] if path.startswith(("/system/vendor/", "/system/odm/")) else path


def callers(work):
    """Every vendor file that reaches the call -> the file it reaches it through (None: calls it itself)."""
    named, first = defaultdict(set), []
    for part in ("vendor", "odm"):
        for path in sorted((work / part).rglob("*")) if (work / part).is_dir() else ():
            if path.is_symlink() or not path.is_file():
                continue
            with path.open("rb") as f:
                if f.read(4) != b"\x7fELF":
                    continue
                f.seek(0)
                data = f.read()
            bits, name = data[4], "/" + str(path.relative_to(work))
            if CALL.search(data):
                first.append((name, bits))
            for lib in libraries(data) - {path.name}:
                named[lib, bits].add(name)
    found, queue = {name: None for name, _ in first}, list(first)
    for name, bits in queue:
        for user in sorted(named[Path(name).name, bits]):
            if user not in found:
                found[user] = name
                queue.append((user, bits))
    loaded = {name for name, bits in queue if named[Path(name).name, bits]}
    return found, loaded


def services(work):
    """Name -> command words, as init sees them: the first definition counts, unless a later one says override."""
    result, dummy = {}, {}
    for folder in ("system/system/etc/init", "vendor/etc/init", "odm/etc/init"):
        for rc in sorted((work / folder).rglob("*.rc")):
            block = dummy
            for line in rc.read_text(errors="replace").splitlines() + ["on end"]:
                words = line.split("#")[0].split()
                if not words:
                    continue
                if words[0] in ("service", "on", "import"):
                    if block and (block["name"] not in result or block["override"]):
                        result[block["name"]] = block["command"]
                    block = {"name": words[1], "command": [device_path(w) for w in words[2:]], "override": False} \
                        if words[0] == "service" else dummy
                elif words[0] == "override" and block:
                    block["override"] = True
    return result


def restarted(rc):
    names = set()
    for guard, body in re.findall(r"^on suspend-hidl-recover && property:init\.svc\.(\S+)=running\n((?:[ \t]+.*\n?)+)",
                                  rc.read_text(), re.M):
        if body.split() == ["restart", "--only-if-running", guard]:
            names.add(guard)
    return names


def check(work, rc):
    found, loaded = callers(work)
    if not found:
        return ["no vendor file calls acquire_wake_lock: the vendor files are missing"], set()
    commands, clients, faults, used = services(work), {}, [], set()
    for name in found:
        base = Path(name).name
        if base.endswith(".so"):
            if base in OPENED_BY and " " not in OPENED_BY[base]:
                used.add(base)
                clients[OPENED_BY[base]] = name
            elif base in OPENED_BY and name not in loaded:
                used.add(base)
            # Plug-ins of such a library (the camera's com.qti.feature2.*) live in the same process.
            elif name not in loaded and Path(found[name] or "").name not in OPENED_BY:
                faults.append(f"{name} takes wake locks and no file names it: say who opens it in OPENED_BY")
        elif name in NOT_RESTARTED:
            used.add(name)
        else:
            starts = [s for s, command in commands.items() if name in command]
            clients.update(dict.fromkeys(starts, name))
            if not starts:
                faults.append(f"{name} takes wake locks and no service starts it: name it in NOT_RESTARTED")
    listed = restarted(rc)
    faults += [f"{s} ({clients[s]}) takes wake locks through the shim: {rc.name} must restart it"
               for s in sorted(set(clients) - listed)]
    faults += [f"{s} takes no wake lock through the shim: {rc.name} must not restart it"
               for s in sorted(listed - set(clients))]
    faults += [f"{s} is in no init file" for s in sorted(set(clients) - set(commands))]
    faults += [f"{n}: a reason without such a client" for n in sorted((set(OPENED_BY) | set(NOT_RESTARTED)) - used)]
    # A reason that says "no service" has to stay true.
    for name, why in NOT_RESTARTED.items():
        if why.startswith("no init service"):
            faults += [f"{name}: started by {s}, the reason is wrong" for s, c in commands.items() if name in c]
    return faults, set(clients)


if __name__ == "__main__":
    problems, users = check(Path(sys.argv[1]), Path(sys.argv[2]))
    if problems:
        sys.exit("suspend_hidl: " + "\nsuspend_hidl: ".join(problems))
    print("wake lock clients of the shim, all restarted with it: " + ", ".join(sorted(users)))
