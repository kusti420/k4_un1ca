"""Replay both shipped display HAL policies through the actual installer block."""
from pathlib import Path
import subprocess
import sys
import tempfile

root = Path(__file__).resolve().parents[1]
body = (root / "customize.sh").read_text()
body = body.split("# BEGIN display recovery\n")[1].split("# END display recovery")[0] if "# BEGIN display recovery" in body else ":"
surface = """service surfaceflinger /system/bin/surfaceflinger
    class core animation
    user system
    group graphics drmrpc readproc
    capabilities SYS_NICE SYS_RESOURCE
    onrestart restart --only-if-running zygote
    task_profiles HighPerformance GpisSfCpusetJoin

# SEC_GC_CMN_LAYER_DUMP
on boot
    mkdir /data/log/SF_Dump 0771 system graphics"""
prefix = "vendor.qti.hardware.display."
hook = "    onrestart restart surfaceflinger"
donors = {
    "allocator": """service vendor.qti.hardware.display.allocator /vendor/bin/hw/vendor.qti.hardware.display.allocator-service
    class hal animation
    user system
    group graphics drmrpc
    capabilities SYS_NICE
    onrestart restart surfaceflinger
""",
    "composer": """service vendor.qti.hardware.display.composer /vendor/bin/hw/vendor.qti.hardware.display.composer-service
    class hal animation
    user system
    group graphics drmrpc
    capabilities SYS_NICE
    onrestart restart surfaceflinger
    socket pps stream 0660 system system
    writepid /dev/cpuset/system-background/tasks
""",
}

def install(drift=None):
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp) / "vendor/etc/init"
        folder.mkdir(parents=True)
        system = Path(tmp) / "system/system/etc/init/surfaceflinger.rc"
        system.parent.mkdir(parents=True)
        system.write_text(surface + ("\n" if drift == "surface" else ""))
        paths = {name: folder / (prefix + name + "-service.rc") for name in donors}
        for name, path in paths.items():
            path.write_text(donors[name] + ("\n" if drift == name else ""))
        result = subprocess.run(["bash", "-eu", "-c",
                                 'WORK_DIR=$1; ABORT(){ exit 17; };\n' + body, "test", tmp])
        assert result.returncode == (17 if drift else 0)
        if drift:
            return
        assert system.read_text().startswith(surface)
        hooks = system.read_text()[len(surface):].strip()
        assert hooks and all("sys.abyss." not in path.read_text() for path in paths.values())
        if len(sys.argv) > 1:
            for path in paths.values():
                subprocess.run([sys.argv[1], str(path)], check=True)
            system.write_text(hooks + "\n")
            subprocess.run([sys.argv[1], str(system)], check=True)
        return {name: (path.read_text().strip(), hooks.split("\n\n")) for name, path in paths.items()}


for name, (service, actions) in install().items():
    for state in ("entering", "active", "leaving", "off", ""):
        count = service.splitlines().count(hook)
        for action in actions:
            header, cmd = action.splitlines()
            _, event, op, prop = header.split()
            assert op == "&&" and cmd.strip() == "restart surfaceflinger"
            if "    onrestart trigger " + event not in service.splitlines():
                continue
            count += prop == "property:sys.abyss.state=" + state
        assert count == int(state in ("", "off", "leaving")), (name, state, count)
    assert service == donors[name].rstrip().replace(hook, "    onrestart trigger abyss-" + name + "-recover")
    install(name)

install("surface")
rc = (root / "abyss.rc").read_text()
enter = rc.split("    setprop sys.abyss.state entering\n")[1].split("    setprop sys.abyss.state active\n")[0]
leave = rc.split("    setprop sys.abyss.state leaving\n")[1].split("    setprop sys.abyss.state off\n")[0]
assert "    stop surfaceflinger\n" in enter and "    stop " + prefix + "allocator\n" not in enter
assert leave.index("    start " + prefix + "composer\n") < leave.index("    start surfaceflinger\n")
print("display HAL recovery passed for both services across five states and policy drift")
