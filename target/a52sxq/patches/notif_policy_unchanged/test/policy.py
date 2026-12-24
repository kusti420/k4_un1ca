#!/usr/bin/env python3
"""notification_policy.xml: equal state is not written, every real change is.

policy.py [DECODED_SERVICES_DIR [APKTOOL]]
Runs the decoded SaveFileRunnable.run() and Stub.createNotificationChannelsImpl() (fixtures next to this file, or the
classes of a decoded services.jar) in a small smali interpreter; with apktool the patched classes are also assembled.
UNPATCHED=1 runs the same checks on the untouched code and must fail.
"""
import glob, os, re, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
PATCH = os.path.join(HERE, "..", "customize.sh")
REL = "smali_classes2/com/android/server/notification/NotificationManagerService"
FIX = {"$SaveFileRunnable": "SaveFileRunnable.smali", "$Stub": "Stub_createNotificationChannelsImpl.smali"}
SUPER = {"Ljava/io/FileNotFoundException;": "Ljava/io/IOException;"}


class Thrown(Exception):
    def __init__(self, cls):
        super().__init__(cls)
        self.cls = cls


class Obj:
    def __init__(self, cls, **kw):
        self.cls = cls
        self.f = kw


def parse(text, name):
    m = re.search(r"^\.method [^\n]*\b%s\(([^)]*)\)[^\n]*\n(.*?)^\.end method$" % name, text, re.M | re.S)
    code, labels, catches = [], {}, []
    for l in (x.strip() for x in m[2].split("\n")):
        if l.startswith(":"):
            labels[l] = len(code)
        elif l.startswith(".catch"):
            c = re.match(r"\.catch(all)?(?: (\S+))? \{(:\w+) \.\. (:\w+)\} (:\w+)", l)
            catches.append((c[2], c[3], c[4], c[5]))
        elif l.startswith(".locals"):
            nloc = int(l.split()[1])
        elif l and not l.startswith((".", "#")):
            code.append(l)
    return code, labels, catches, nloc


def execute(text, name, args, call, sget):
    """args: list of values for p0, p1, ... ; call(signature, argument list) is the outside world."""
    code, labels, catches, nloc = parse(text, name)
    r = {"p%d" % i: a for i, a in enumerate(args)}
    held, pc, res, exc, steps = [], 0, None, None, 0
    val = lambda x: 0 if x is None else x
    while True:
        steps += 1
        assert steps < 100000, "endless loop"
        l = code[pc]
        op, _, a = l.partition(" ")
        a = [x.strip() for x in a.split(",")]
        nxt = pc + 1
        try:
            if op.startswith("invoke"):
                regs = re.search(r"\{(.*?)\}", l)[1]
                if ".." in regs:
                    p, q = regs.split(" .. ")
                    regs = [p[0] + str(i) for i in range(int(p[1:]), int(q[1:]) + 1)]
                else:
                    regs = [x for x in regs.split(", ") if x]
                res = call(l.split("}, ")[1], [r[x] for x in regs])
            elif op.startswith("move-result"):
                r[a[0]] = res
            elif op == "move-exception":
                r[a[0]] = exc
            elif op.startswith("move"):
                r[a[0]] = r[a[1]]
            elif op in ("iget-object", "iget-boolean", "iget"):
                o = r[a[1]]
                if o is None or o == 0:
                    raise Thrown("Ljava/lang/NullPointerException;")
                r[a[0]] = o.f[a[2].split("->")[1].split(":")[0]]
            elif op.startswith("iput"):
                r[a[1]].f[a[2].split("->")[1].split(":")[0]] = r[a[0]]
            elif op.startswith("sget"):
                r[a[0]] = sget(a[1])
            elif op.startswith("const-string"):
                r[a[0]] = l.split(", ", 1)[1].strip('"')
            elif op == "const-class":
                r[a[0]] = a[1]
            elif op.startswith("const"):
                r[a[0]] = int(a[1], 16)
            elif op == "new-instance":
                r[a[0]] = Obj(a[1])
            elif op == "check-cast":
                pass
            elif op == "add-int/lit8":
                r[a[0]] = r[a[1]] + int(a[2], 16)
            elif op == "monitor-enter":
                held.append(r[a[0]])
            elif op == "monitor-exit":
                held.remove(r[a[0]])
            elif op.startswith("goto"):
                nxt = labels[a[0]]
            elif op in ("if-eqz", "if-nez"):
                zero = r[a[0]] is None or r[a[0]] is False or (isinstance(r[a[0]], int) and r[a[0]] == 0)
                if zero == (op == "if-eqz"):
                    nxt = labels[a[1]]
            elif op in ("if-ge", "if-eq", "if-ne", "if-lt"):
                x, y = val(r[a[0]]), val(r[a[1]])
                if {"if-ge": x >= y, "if-eq": x == y, "if-ne": x != y, "if-lt": x < y}[op]:
                    nxt = labels[a[2]]
            elif op.startswith("return"):
                assert not held, "returns with a lock held"
                return
            elif op == "throw":
                raise Thrown(r[a[0]].cls)
            else:
                raise AssertionError("not modelled: " + l)
        except Thrown as t:
            for cls, s, e, h in catches:
                if labels[s] <= pc < labels[e] and (cls is None or cls in (t.cls, SUPER.get(t.cls))):
                    exc, nxt = Obj(t.cls), labels[h]
                    break
            else:
                assert not held, "throws with a lock held"
                raise
        pc = nxt


class World:
    """One notification_policy.xml and the calls the writer makes on it."""
    def __init__(self, disk):
        self.disk, self.state, self.fail = disk, b"", ""
        self.writes = self.failed = self.backup = 0
        self.nms = Obj("NMS")
        self.file = Obj("AtomicFile")

    def call(self, sig, a):
        m = sig.split("(")[0].split("/")[-1]
        if m == "AtomicFile;->startWrite":
            if self.fail == "open":
                raise Thrown("Ljava/io/IOException;")
            self.writes += 1
            return Obj("FileOutputStream", b=b"")
        if m == "AtomicFile;->readFully":
            if self.disk is None:
                raise Thrown("Ljava/io/FileNotFoundException;")
            return self.disk
        if m == "Xml;->resolveSerializer":
            return Obj("Serializer", out=a[0])
        if m in ("ByteArrayOutputStream;-><init>",):
            a[0].f["b"] = b""
            return None
        if m == "NotificationManagerService;->writePolicyXml":
            assert (a[2], a[3], a[4]) == (0, -1, 0), a
            if self.fail == "runtime":
                raise Thrown("Ljava/lang/IllegalStateException;")
            a[1].f["doc"] = self.state
            return None
        if m == "TypedXmlSerializer;->endDocument":
            a[0].f["out"].f["b"] += a[0].f["doc"]
            if self.fail == "write" and a[0].f["out"].cls == "FileOutputStream":
                raise Thrown("Ljava/io/IOException;")
            return None
        if m == "ByteArrayOutputStream;->toByteArray":
            return a[0].f["b"]
        if m == "FileOutputStream;->write":
            if self.fail == "write":
                raise Thrown("Ljava/io/IOException;")
            a[0].f["b"] += a[1]
            return None
        if m == "Arrays;->equals":
            return int(a[0] == a[1])
        if m == "AtomicFile;->finishWrite":
            self.disk = a[1].f["b"]
            return None
        if m == "AtomicFile;->failWrite":
            self.failed += 1
            return None
        if m == "BackupManager;->dataChanged":
            self.backup += 1
            return None
        if m in ("TypedXmlSerializer;->startDocument", "Slog;->w", "SystemService;->getContext", "Context;->getPackageName"):
            return Obj(m)
        raise AssertionError("not modelled: " + sig)

    def save(self, text):
        execute(text, "run", [Obj("Runnable", mAtomicFile=self.file, **{"this$0": self.nms})], self.call, lambda f: 1)


def check_writer(text):
    w = World(None)
    w.state = b"A"
    w.save(text)
    assert (w.disk, w.writes, w.backup) == (b"A", 1, 1), "first save, no file yet"
    for _ in range(100):
        w.save(text)
    print("100 saves of unchanged state: %d writes" % (w.writes - 1))
    assert (w.writes, w.backup) == (1, 1), "unchanged state is written"
    for i, st in enumerate((b"B", b"BC", b"", b"B")):
        w.state = st
        w.save(text)
        assert (w.disk, w.writes, w.backup) == (st, 2 + i, 2 + i), "a change is lost"
    w.disk = b"other"  # changed behind our back: the truth is the disk, not a remembered copy
    w.save(text)
    assert w.disk == b"B"
    w.state, w.fail = b"D", "write"
    w.save(text)
    assert (w.disk, w.failed) == (b"B", 1), "a failed write keeps the old file"
    w.fail = "open"
    w.save(text)
    assert w.disk == b"B"
    w.fail = ""
    w.save(text)
    assert w.disk == b"D", "the save after a failure must write"
    w.fail = "runtime"
    try:
        w.save(text)
        raise AssertionError("exception swallowed")
    except Thrown as t:
        assert t.cls == "Ljava/lang/IllegalStateException;" and w.disk == b"D"


def check_channels(text):
    def saves(changed):
        n = [0]
        ph, li, perm = Obj("PreferencesHelper"), Obj("NotificationListeners"), Obj("PermissionPolicy")
        nms = Obj("NMS", mPreferencesHelper=ph, mConditionProviders=Obj("CP"), mListeners=li,
                  mPermissionPolicyInternal=perm, mHandler=Obj("Handler"))

        def call(sig, a):
            m = sig.split("(")[0].split("/")[-1]
            if m == "PreferencesHelper;->createNotificationChannel":
                return int(changed[a[3].f["i"]])
            if m == "NotificationManagerService;->handleSavePolicyFile":
                assert a[0] is nms
                n[0] += 1
                return None
            if m == "ParceledListSlice;->getList":
                return a[0].f["l"]
            if m == "List;->size":
                return len(a[0])
            if m == "List;->get":
                return a[0][a[1]]
            if m == "List;->isEmpty":
                return int(not a[0])
            if m == "PreferencesHelper;->getNotificationChannels":
                return Obj("Slice", l=[1])
            if m == "NotificationChannel;->getId":
                return a[0].f["i"]
            if m == "PreferencesHelper;->getNotificationChannel":
                return Obj("NC", i=a[3])
            if m in ("Objects;->requireNonNull", "UserHandle;->getUserId", "ManagedServices;->isPackageOrComponentAllowed",
                     "Binder;->getCallingUid", "NotificationManagerService;->isCallerSystemOrSystemUi",
                     "UserHandle;->getUserHandleForUid", "NotificationManagerService$NotificationListeners;->notifyNotificationChannelChanged"):
                return 0
            raise AssertionError("not modelled: " + sig)
        ch = Obj("Slice", l=[Obj("NC", i=i) for i in range(len(changed))])
        execute(text, "createNotificationChannelsImpl", [Obj("Stub", **{"this$0": nms}), "pkg", 10001, ch, -1], call, lambda f: 0)
        return n[0]
    for c in ((), (0,), (0, 0, 0), (1,), (0, 1), (1, 0), (1, 0, 0), (0, 1, 0), (1, 1)):
        assert (saves(c) > 0) == any(c), "channels changed %s: %d saves" % (c, saves(c))
    print("channel lists: saved exactly when a channel changed")


def patch(root):
    if os.environ.get("UNPATCHED") == "1":
        return 0
    code = re.search(r"<< 'PYEOF'[^\n]*\n(.*?)\nPYEOF\n", open(PATCH).read(), re.S)[1]
    p = subprocess.run([sys.executable, "-I", "-", root], input=code, text=True, capture_output=True)
    sys.stderr.write(p.stderr if p.returncode and "expect" not in root else "")
    return p.returncode


def tree(root, files):
    os.makedirs(os.path.dirname(os.path.join(root, REL)))
    for k, f in files.items():
        shutil.copy(f, os.path.join(root, REL + k + ".smali"))
    return root


def check(root, what):
    texts = None
    for _ in (1, 2):
        assert patch(root) == 0
        now = [open(os.path.join(root, REL + k + ".smali")).read() for k in FIX]
        assert texts in (None, now), "second run changes the code again"
        texts = now
    bad = []
    for f, t in ((check_writer, texts[0]), (check_channels, texts[1])):
        try:
            f(t)
        except AssertionError as e:
            bad.append("%s: %s" % (f.__name__, e))
    assert not bad, what + ": " + "; ".join(bad)
    print(what + ": ok")


with tempfile.TemporaryDirectory() as tmp:
    fix = {k: os.path.join(HERE, f) for k, f in FIX.items()}
    check(tree(os.path.join(tmp, "fixture"), fix), "fixture")
    other = tree(os.path.join(tmp, "expect_refusal"), fix)
    p = os.path.join(other, REL + "$SaveFileRunnable.smali")
    s = open(p).read()
    open(p, "w").write(s.replace("const/4 v6, -0x1", "const/4 v6, 0x0"))
    assert patch(other) != 0, "a changed writer must stop the build"
    if len(sys.argv) > 1:
        real = {k: glob.glob(glob.escape(sys.argv[1]) + "/smali*/" + REL.split("/", 1)[1] + k + ".smali")[0] for k in FIX}
        root = tree(os.path.join(tmp, "real"), real)
        check(root, "decoded services.jar")
        if len(sys.argv) > 2:
            open(os.path.join(root, "apktool.yml"), "w").write("version: 2.9.3\napkFileName: c.jar\n")
            os.makedirs(os.path.join(root, "smali"))
            os.rename(os.path.join(root, "smali_classes2", "com"), os.path.join(root, "smali", "com"))
            os.rmdir(os.path.join(root, "smali_classes2"))
            subprocess.run([sys.argv[2], "b", "-f", root, "-o", os.path.join(tmp, "c.jar")], check=True, capture_output=True)
            assert os.path.getsize(os.path.join(tmp, "c.jar")) > 1000
            print("patched classes: assembled")
print("PASS")
