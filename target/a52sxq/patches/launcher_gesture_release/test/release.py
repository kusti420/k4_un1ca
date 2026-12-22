#!/usr/bin/env python3
"""The launcher must give up its exclusive key gestures when SystemUI unbinds it, not only in onDestroy.

release.py [DECODED_LAUNCHER_DIR [APKTOOL_JAR]]
With a decoded launcher the patch also runs on a copy of its real classes; with apktool.jar they are assembled.
"""
import glob
import os
import re
import shutil
import subprocess
import sys
import tempfile

PATCH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "customize.sh")
MGR = "Lcom/honeyspace/common/input/KeyGestureEventsManager;"
TIS = "Lcom/honeyspace/common/interfaces/touch/TISBinder;"
M = "Lx/i;"
FIXTURE = {
    "smali_classes3/x/i.smali": """.class public final Lx/i;
.super Ljava/lang/Object;

.implements %s


# instance fields
.field public m:Ljava/lang/Object;

.field public n:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    return-void
.end method


# virtual methods
.method public final registerKeyGestureEvent()V
    .locals 1

    invoke-static {v0, v0, v0}, La;->registerKeyGestureEventHandler(Ljava/lang/Object;)V

    move-result-object v0

    iput-object v0, p0, Lx/i;->n:Ljava/lang/Object;

    invoke-static {v0, v0, v0}, La;->registerKeyGestureEventHandler(Ljava/lang/Object;)V

    move-result-object v0

    iput-object v0, p0, Lx/i;->m:Ljava/lang/Object;

    return-void
.end method

.method public final unregisterKeyGestureEvent()V
    .locals 1

    iget-object v0, p0, Lx/i;->n:Ljava/lang/Object;

    invoke-static {v0, v0}, La;->unregisterKeyGestureEventHandler(Ljava/lang/Object;)V

    iget-object v0, p0, Lx/i;->m:Ljava/lang/Object;

    invoke-static {v0, v0}, La;->unregisterKeyGestureEventHandler(Ljava/lang/Object;)V

    return-void
.end method
""" % MGR,
    "smali_classes3/y/u.smali": """.class public final Ly/u;
.super Ljava/lang/Object;

.implements %s


# virtual methods
.method public final onUnbind(Landroid/os/IRemoteCallback;)V
    .locals 7

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Ljava/lang/Object;)V

    return-void
.end method
""" % TIS,
    "smali_classes5/g/globalgesture/TouchInteractionService.smali": """.class public final Lg/globalgesture/TouchInteractionService;
.super Ljava/lang/Object;


# virtual methods
.method public final onCreate()V
    .locals 0

    return-void
.end method
""",
}


def patch(root):
    code = re.search(r"<< 'PYEOF'[^\n]*\n(.*?)\nPYEOF\n", open(PATCH).read(), re.S).group(1)
    return subprocess.run([sys.executable, "-I", "-", root], input=code, text=True, capture_output=True)


def write(root, files):
    for rel, text in files.items():
        path = os.path.join(root, rel)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w") as f:
            f.write(text)


def body(text, name):
    return re.search(r"^\.method [^\n]* %s\(.*?^\.end method" % name, text, re.M | re.S).group(0)


def implementer(root, iface):
    hits = [f for f in glob.glob(root + "/smali*/**/*.smali", recursive=True)
            if "\n.implements %s\n" % iface in open(f).read()]
    assert len(hits) == 1, (iface, hits)
    return hits[0]


class Phone:
    """Runs the patched smali. Gesture calls go to a model of InputManager, unknown calls return a token."""

    def __init__(self, root):
        mgr, tis, svc = (open(f).read() for f in (implementer(root, MGR), implementer(root, TIS), service(root)))
        self.cls = re.search(r"^\.class .*?(L\S+;)$", mgr, re.M).group(1)
        self.mgr, self.tis, self.svc = mgr, tis, svc
        self.static, self.manager = {}, {"me": "manager"}
        self.held, self.at_reply, self.calls = set(), None, 0
        self.lock, self.waiting, self.on_register, self.fail = 0, [], None, False

    def register(self):
        self.run(self.mgr, "registerKeyGestureEvent", self.manager)

    def destroy(self):
        self.run(self.mgr, "unregisterKeyGestureEvent", self.manager)

    def unbind(self):
        """SystemUI's call on a binder thread: it waits while the main thread is inside the lock."""
        if self.lock:
            self.waiting.append(self.unbind)
        else:
            self.run(self.tis, "onUnbind", {})

    def create(self):
        self.run(self.svc, "onCreate", {})

    def invoke(self, target, args):
        name = re.search(r"->([^(]+)\(", target).group(1)
        if name == "registerKeyGestureEventHandler":
            self.calls += 1
            if self.fail:
                raise ValueError("already registered")
            token = "handler%d" % self.calls
            self.held.add(token)
            if self.on_register and self.calls == 1:
                self.on_register()
            return token
        if name == "unregisterKeyGestureEventHandler":
            self.held.discard(args[-1])
        elif target.startswith(self.cls + "->") and re.search(r"^\.method [^\n]* %s\(\)V$" % re.escape(name), self.mgr, re.M):
            self.run(self.mgr, name, args[0] if args else None)
        elif name == "launch$default":
            self.at_reply = set(self.held)
        return "token"

    def run(self, text, name, this):
        lines = [x.strip() for x in body(text, name).split("\n")[1:]]
        lines = [x for x in lines if x and not x.startswith("#")]
        labels = {x: i for i, x in enumerate(lines) if x.startswith(":")}
        catch = re.findall(r"^\.catchall \{(\S+) \.\. (\S+)\} (\S+)$", "\n".join(lines), re.M)
        r, i, result, error = {"p0": this, "p1": "reply"}, 0, None, None
        while True:
            op, _, rest = lines[i].partition(" ")
            a = [x.strip() for x in rest.split(",")]
            at, i = i, i + 1
            try:
                if op.startswith((".", ":")):
                    continue
                if op.startswith("invoke"):
                    regs, target = re.match(r"\{(.*?)\}, (.*)", rest).groups()
                    args = [] if ".." in regs else [r.get(x.strip()) for x in regs.split(",") if x.strip()]
                    result = self.invoke(target, args)
                elif op.startswith("move-result"):
                    r[a[0]] = result
                elif op == "move-exception":
                    r[a[0]] = error
                elif op.startswith("sget"):
                    r[a[0]] = self.static.get(a[1])
                elif op.startswith("sput"):
                    self.static[a[1]] = r[a[0]]
                elif op.startswith("iget"):
                    r[a[0]] = r[a[1]].get(a[2], None if this is self.manager else "token") if isinstance(r[a[1]], dict) else "token"
                    if r[a[0]] is None and not a[2].endswith("Ljava/lang/Object;"):
                        r[a[0]] = "token"
                elif op.startswith("iput"):
                    if isinstance(r[a[1]], dict):
                        r[a[1]][a[2]] = r[a[0]]
                elif op == "monitor-enter":
                    self.lock += 1
                elif op == "monitor-exit":
                    self.lock -= 1
                    while not self.lock and self.waiting:
                        self.waiting.pop(0)()
                elif op in ("if-eqz", "if-nez"):
                    if bool(r[a[0]]) == (op == "if-nez"):
                        i = labels[a[1]]
                elif op.startswith("goto"):
                    i = labels[a[0]]
                elif op.startswith("const/"):
                    r[a[0]] = int(a[1], 16)
                elif op.startswith("return"):
                    return
                elif op == "throw":
                    raise r[a[0]]
                elif op.startswith("move"):
                    r[a[0]] = r[a[1]]
                elif op.startswith(("const", "new-", "instance-of")):
                    r[a[0]] = "token"
                elif op not in ("check-cast", "filled-new-array"):
                    raise AssertionError("unknown instruction " + op)
            except ValueError as e:
                for start, end, handler in catch:
                    if labels[start] <= at < labels[end]:
                        i, error = labels[handler], e
                        break
                else:
                    raise


def service(root):
    hits = glob.glob(root + "/smali*/**/globalgesture/TouchInteractionService.smali", recursive=True)
    assert len(hits) == 1, hits
    return hits[0]


def check(root):
    """What the patched classes must do, whatever their names are."""
    p = Phone(root)
    p.create()
    p.register()
    everything = len(p.held)
    assert everything == p.calls > 1, "not registered: %s" % p.held
    p.unbind()
    assert p.at_reply == set(), "still held when SystemUI gets its reply: %s" % p.at_reply
    p.destroy()

    # the user unlocked late: the registration of the unbound service comes after onUnbind
    p.register()
    assert not p.held, "registered after the unbind"

    # the next service of the same process
    p.create()
    p.register()
    assert len(p.held) == everything, "the next service has no key gestures"

    # onUnbind while the main thread is between two gestures
    p = Phone(root)
    p.create()
    p.on_register = p.unbind
    p.register()
    assert p.at_reply is not None and not p.held, "registered during the unbind: %s" % p.held

    # onUnbind of a service that never registered
    p = Phone(root)
    p.create()
    p.unbind()
    p.destroy()
    p.register()
    assert not p.held, "registered after an early unbind"

    # a refused registration must not keep the lock
    p = Phone(root)
    p.create()
    p.fail = True
    try:
        p.register()
        raise AssertionError("the refusal was hidden")
    except ValueError:
        assert p.lock == 0, "lock kept after a failure"


with tempfile.TemporaryDirectory() as tmp:
    write(tmp, FIXTURE)
    r = patch(tmp)
    assert r.returncode == 0, r.stderr
    check(tmp)
    again = patch(tmp)
    assert again.returncode == 0 and "already applied" in again.stdout, again.stderr
    check(tmp)

# a second registrant would keep its gestures: the patch must refuse
with tempfile.TemporaryDirectory() as tmp:
    write(tmp, FIXTURE)
    write(tmp, {"smali_classes3/z/z.smali": ".class Lz/z;\n    invoke-static {v0}, La;->registerKeyGestureEventHandler(Ljava/lang/Object;)V\n"})
    r = patch(tmp)
    assert r.returncode != 0 and "unexpected key gesture registrations" in r.stderr, r.stderr

if len(sys.argv) > 1:
    src = sys.argv[1]
    with tempfile.TemporaryDirectory() as tmp:
        for path in glob.glob(src + "/smali*/**/*.smali", recursive=True):
            text = open(path).read()
            if MGR in text or TIS in text or path.endswith("/TouchInteractionService.smali") or "->registerKeyGestureEventHandler(" in text:
                write(tmp, {os.path.relpath(path, src): text})
        r = patch(tmp)
        assert r.returncode == 0, r.stderr
        check(tmp)
        print("real launcher: patched")
        if len(sys.argv) > 2:
            # assemble the changed classes
            proj = os.path.join(tmp, "proj")
            os.makedirs(os.path.join(proj, "smali"))
            for path in (implementer(tmp, MGR), implementer(tmp, TIS), service(tmp)):
                shutil.copy(path, os.path.join(proj, "smali"))
            with open(os.path.join(proj, "apktool.yml"), "w") as f:
                f.write("version: 2.9.3\napkFileName: c.jar\n")
            subprocess.run(["java", "-jar", sys.argv[2], "b", "-f", proj, "-o", os.path.join(tmp, "c.jar")],
                           check=True, capture_output=True)
            print("real launcher: assembled")
print("PASS")
