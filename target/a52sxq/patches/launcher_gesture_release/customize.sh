# One UI Home: release the exclusive key gestures when SystemUI unbinds the launcher (see module.prop).
# The classes are found by the interfaces they implement (their names are obfuscated).
DECODE_APK "system" "system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk"
python3 - "$APKTOOL_DIR/system/priv-app/TouchWizHome_2017/TouchWizHome_2017.apk" << 'PYEOF' || ABORT "Failed to release the launcher key gestures on unbind"
import glob, re, sys

A = sys.argv[1]
RELEASE = "secExtReleaseKeyGestures"
HOLDER = "secExtGestureHolder"
REGISTER = "secExtRegisterKeyGestures"
CREATED = "secExtServiceCreated"
UNBOUND = "secExtUnbound"
files = {f: open(f).read() for f in glob.glob(A + "/smali*/**/*.smali", recursive=True)}


def only(what, hits):
    assert len(hits) == 1, "%s: %d classes" % (what, len(hits))
    return hits[0]


def implements(iface):
    return [f for f, s in files.items() if re.search(r"^\.implements %s$" % re.escape(iface), s, re.M)]


def method(s, head):
    m = re.findall(r"^\.method %s\n(?:.*\n)*?\.end method\n" % re.escape(head), s, re.M)
    assert len(m) == 1, "%s: %d" % (head, len(m))
    return m[0]


mgr = only("KeyGestureEventsManager", implements("Lcom/honeyspace/common/input/KeyGestureEventsManager;"))
tis = only("TISBinder", implements("Lcom/honeyspace/common/interfaces/touch/TISBinder;"))
svc = only("TouchInteractionService", [f for f in files if f.endswith("/globalgesture/TouchInteractionService.smali")])
s, t, v = files[mgr], files[tis], files[svc]
if RELEASE in s or RELEASE in t or CREATED in v:
    assert RELEASE in s and RELEASE in t and CREATED in v, "half applied"
    print("  - launcher key gesture release already applied")
    sys.exit(0)

M = re.search(r"^\.class .*?(L\S+;)$", s, re.M).group(1)
reg = method(s, "public final registerKeyGestureEvent()V")
unreg = method(s, "public final unregisterKeyGestureEvent()V")
assert "->registerKeyGestureEventHandler(" in reg and "->unregisterKeyGestureEventHandler(" in unreg, \
    "manager methods changed"
# every registration in the launcher goes through this class, or one of them would not be released
others = [f for f, x in files.items() if f != mgr and not f.endswith("/InputManagerCompat.smali")
          and re.search(r"invoke-\S+ \{[^}]*\}, \S+;->registerKeyGestureEventHandler\(", x)]
assert not others, "unexpected key gesture registrations: %s" % others

# One lock and one state: an unbound service must not register any more. Its registration waits for the user to
# unlock and then runs on the main thread, so it can come after onUnbind or be halfway through the gestures.
# onCreate of the next service allows it again (the manager is a singleton of the process).
GUARDED = """.method public %(kind)s %(name)s()V
    .locals 2

    const-class v0, %(m)s

    monitor-enter v0

    :try_start_0
%(body)s
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

"""
names = {"m": M, "h": HOLDER, "u": UNBOUND, "g": REGISTER}
register = GUARDED % dict(names, kind="final", name="registerKeyGestureEvent", body="""    sget-boolean v1, %(m)s->%(u)s:Z

    if-nez v1, :cond_0

    sput-object p0, %(m)s->%(h)s:%(m)s

    invoke-virtual {p0}, %(m)s->%(g)s()V
""" % names)
release = GUARDED % dict(names, kind="static", name=RELEASE, body="""    const/4 v1, 0x1

    sput-boolean v1, %(m)s->%(u)s:Z

    sget-object v1, %(m)s->%(h)s:%(m)s

    if-eqz v1, :cond_0

    invoke-virtual {v1}, %(m)s->unregisterKeyGestureEvent()V
""" % names)
created = """.method public static %s()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, %s->%s:Z

    return-void
.end method

""" % (CREATED, M, UNBOUND)
s = s.replace(reg, register + reg.replace(" registerKeyGestureEvent()V", " %s()V" % REGISTER, 1))
assert s.count("# direct methods\n") == 1
s = s.replace("# direct methods\n", ".field private static volatile %s:%s\n\n.field private static volatile %s:Z\n\n\n"
              "# direct methods\n" % (HOLDER, M, UNBOUND) + release + created)

create = method(v, "public final onCreate()V")
head = re.search(r"^\.method [^\n]*\n    \.locals \d+\n", create)
assert head, "onCreate head"
v = v.replace(create, create[:head.end()] + "\n    invoke-static {}, %s->%s()V\n" % (M, CREATED) + create[head.end():])

unbind = method(t, "public final onUnbind(Landroid/os/IRemoteCallback;)V")
assert "->sendResult(" not in unbind and "BuildersKt;->launch$default(" in unbind, "onUnbind changed"
head = re.search(r"^\.method [^\n]*\n    \.locals \d+\n", unbind)
assert head, "onUnbind head"
t = t.replace(unbind, unbind[:head.end()] + "\n    invoke-static {}, %s->%s()V\n" % (M, RELEASE) + unbind[head.end():])

open(mgr, "w").write(s)
open(tis, "w").write(t)
open(svc, "w").write(v)
print("  - launcher releases its key gestures in onUnbind")
PYEOF
