"""6.x boots get FUSE passthrough; a 5.4 boot and a stored choice are left alone."""
from pathlib import Path

PROP = "persist.sys.fuse.passthrough.enable"
rc = Path(__file__).resolve().parents[1] / "a52sxq_kernel_6x.rc"
actions, body = [], None
for line in rc.read_text().splitlines():
    text = line.strip()
    if not text or text.startswith("#"):
        continue
    if text.startswith("on "):
        body = []
        actions.append(([t.strip() for t in text[3:].split("&&")], body))
    elif line[0].isspace() and body is not None:
        body.append(text.split())
    else:
        body = None


def boot(props):
    """Value of PROP once init has loaded the persistent properties."""
    props = dict(props, **{"ro.persistent_properties.ready": "true"})
    for triggers, commands in actions:
        conditions = [t[len("property:"):].split("=", 1) for t in triggers if t.startswith("property:")]
        names = [name for name, _ in conditions]
        # only actions fired by the persistent-properties event: an earlier one would be overwritten by /data
        if "ro.persistent_properties.ready" not in names:
            continue
        if all(props.get(name, "") == value for name, value in conditions):
            for command in commands:
                if command[:1] == ["setprop"]:
                    props[command[1]] = command[2]
    return props.get(PROP, "")


K6 = {"ro.boot.a52sxq.k612vb": "1"}
assert boot(K6) == "true", "6.x boot does not enable FUSE passthrough"
assert boot(dict(K6, **{PROP: "false"})) == "false", "a stored false is overwritten"
assert boot({}) == "", "a 5.4 boot is changed"
print("fuse passthrough: OK")
