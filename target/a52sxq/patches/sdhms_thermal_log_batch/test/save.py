#!/usr/bin/env python3
"""Runs the app's real saveLog against a real SQLite database in WAL mode, as shipped and patched: the same rows in one
commit, and Samsung's behaviour when a row or the commit fails. save.py DECODED_SDHMS_DIR"""
import glob, operator, os, re, shutil, sqlite3, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
THERMAL = "Lcom/sec/android/sdhms/thermal/api/database/ThermalDatabase;"
EXC = {"Ljava/lang/Exception;"}


class Thrown(Exception):
    pass


class Obj:
    def __init__(self, cls, **kw):
        self.cls = cls
        self.__dict__.update(kw)


class App:
    def __init__(self, tree, folder):
        self.files = {}
        for f in glob.glob(tree + "/smali*/**/*.smali", recursive=True):
            s = open(f, encoding="utf-8").read()
            self.files[re.search(r"^\.class [^\n]*?(L[^\s;]+;)$", s, re.M)[1]] = s
        self.main = next(c for c, s in self.files.items() if '"/data/log/thermal_log"' in s)
        self.event = next(c for c, s in self.files.items() if "Periodic event \\'saveLog\\'" in s)
        self.sql = {}
        schema = self.files[THERMAL.replace("ThermalDatabase", "c")]
        self.path = os.path.join(folder, "thermal_log")
        self.db = sqlite3.connect(self.path, isolation_level=None)
        self.db.execute("PRAGMA page_size=4096")
        self.db.execute("PRAGMA journal_mode=WAL")
        self.db.execute("PRAGMA synchronous=NORMAL")
        self.db.execute("PRAGMA wal_autocheckpoint=0")
        for t in re.findall(r'"(CREATE TABLE IF NOT EXISTS `[^"]*)"', schema):
            self.db.execute(t)
        # DAO getters of ThermalDatabase and the INSERT each DAO uses
        for getter, dao in re.findall(r"^\.method public abstract (\w+)\(\)(Lx4/\S+;)$", self.files[THERMAL], re.M):
            impl = next(s for s in self.files.values() if "\n.implements %s\n" % dao in s)
            own = re.search(r"^\.class [^\n]*?(L\S+;)$", impl, re.M)[1][1:-1]
            ins = [x for s in ([impl] + [t for c, t in self.files.items() if "L%s;" % own in t])
                   for x in re.findall(r'"(INSERT [^"]*)"', s)]
            self.sql[dao] = ins[0].replace("`", "")
        self.static, self.commits, self.in_txn, self.fail_row, self.fail_commit, self.n = {}, 0, False, None, False, 0
        self.held = 0
        room = re.search(r"^\.super (\S+)", self.files[THERMAL], re.M)[1]
        self.supers = {THERMAL: room}
        self.lists = re.findall(r"^\.field private static (\w+):Ljava/util/concurrent/CopyOnWriteArrayList;", self.files[self.main], re.M)
        for l in self.lists:
            self.static[l] = []
        for f in re.findall(r"^\.field [^\n]*static [^\n]*?(\w+):L[^\n;]+;", self.files[self.main], re.M):
            self.static.setdefault(f, Obj("x"))  # the lock, the instance, the database
        for c in re.findall(r"^\.field private static (\w+):I$", self.files[self.main], re.M):
            self.static[c] = 0

    def wal(self):
        return os.path.getsize(self.path + "-wal")

    def rows(self):
        return {t: self.db.execute("SELECT * FROM %s ORDER BY 1, 2, 3" % t).fetchall()
                for t in ("TEMPERATURE", "CPUMAX", "CPUSTAT", "NETSTAT", "OVERHEAT")}

    # --- the framework and the libraries
    def ext(self, ref, a):
        cls, sig = ref.split("->")
        name = sig[:sig.index("(")]
        if cls.endswith("CopyOnWriteArrayList;"):
            if name == "clear":
                a[0].clear()
            return {"isEmpty": lambda: int(not a[0]), "iterator": lambda: Obj("it", i=iter(list(a[0])), n=None),
                    "clear": lambda: None}[name]()
        if cls == "Ljava/util/List;":
            return Obj("it", i=iter(a[0]), n=None)
        if cls == "Ljava/util/Iterator;":
            if name == "hasNext":
                a[0].n = next(a[0].i, None)
                return int(a[0].n is not None)
            return a[0].n
        if cls == "Ljava/lang/String;":
            return str(a[0]) if name == "valueOf" else len(a[0])
        if cls == THERMAL:  # a DAO, or the open helper
            return Obj(sig[sig.index(")") + 1:])
        if cls in self.sql:
            self.n += 1
            if self.n == self.fail_row:
                self.fail_row = None if self.once else 2 * self.n  # the same row of a second try
                raise Thrown("row")
            v = a[1:] if len(a) > 2 else [a[1].a, a[1].b, a[1].c, a[1].d]
            if self.in_txn:
                self.db.execute(self.sql[cls], v)
            else:
                self.db.execute("BEGIN IMMEDIATE")
                self.db.execute(self.sql[cls], v)
                self.db.execute("COMMIT")
                self.commits += 1
            return None
        call = self.framework(cls, sig)
        if call == "getWritableDatabase":
            return Obj(sig[sig.index(")") + 1:])
        if call == "beginTransactionNonExclusive":
            assert not self.in_txn, "nested begin"
            self.db.execute("BEGIN IMMEDIATE")
            self.in_txn, self.ok = True, False
            return None
        if call == "inTransaction":
            return int(self.in_txn)
        if call == "setTransactionSuccessful":
            assert self.in_txn
            self.ok = True
            return None
        if call == "endTransaction":
            assert self.in_txn
            self.in_txn = False
            if self.ok and not self.fail_commit:
                self.db.execute("COMMIT")
                self.commits += 1
                return None
            self.db.execute("ROLLBACK")
            if self.ok:
                raise Thrown("disk full")
            if self.lost:
                raise Thrown("cannot rollback - no transaction is active")  # SQLite did it by itself
            return None
        if name == "printStackTrace":
            return None
        if name.startswith("get") or name.startswith("is"):
            return getattr(a[0], name)
        raise NotImplementedError(ref)

    def framework(self, cls, sig):
        """What the framework class behind an obfuscated library interface does."""
        t = self.files.get(cls, "")
        if "setWriteAheadLoggingEnabled(Z)V" in t:
            return "getWritableDatabase"
        for s in self.files.values():
            if "\n.implements %s\n" % cls in s and "SQLiteDatabase;->beginTransactionNonExclusive" in s:
                body = re.search(r"^\.method public %s\n(.*?)^\.end method" % re.escape(sig), s, re.M | re.S)[1]
                return re.search(r"SQLiteDatabase;->(\w+)\(", body)[1]

    # --- the interpreter
    def run(self, cls, sig, args=()):
        text = re.search(r"^\.method [^\n]*?\b%s\n(.*?)^\.end method$" % re.escape(sig), self.files[cls], re.M | re.S)[1]
        code, labels, catches = [], {}, []
        for l in (x.strip() for x in text.split("\n")):
            if l.startswith(":"):
                labels[l] = len(code)
            elif l.startswith(".catch"):
                catches.append(re.match(r"\.catch(?:all)?(?: (\S+))? \{(:\w+) \.\. (:\w+)\} (:\w+)", l).groups())
            elif l and l[0] not in ".#":
                code.append(l)
        r, pc, res, exc = {}, 0, None, None
        while True:
            l = code[pc]
            op, _, rest = l.partition(" ")
            a = [x.strip() for x in rest.split(",")]
            nxt = pc + 1
            try:
                if op.startswith("invoke"):
                    regs = re.search(r"\{(.*?)\}", l)[1]
                    ref = l.split("}, ")[1]
                    if ".." in regs:
                        p, q = regs.split(" .. ")
                        regs = ["v%d" % i for i in range(int(p[1:]), int(q[1:]) + 1)]
                    else:
                        regs = [x for x in regs.split(", ") if x]
                    types = re.findall(r"\[*(?:L[^;]+;|[ZBSCIJFD])", ref[ref.index("(") + 1:ref.index(")")])
                    types = types if "static" in op else ["L"] + types
                    vals, i = [], 0
                    for t in types:
                        vals.append(r[regs[i]])
                        i += 2 if t in "JD" else 1
                    c, m = ref.split("->")
                    if c == self.main:
                        res = self.run(c, m)
                    elif m.startswith("<init>") and c.startswith("Lx4/"):
                        vals[0].a, vals[0].b, vals[0].c, vals[0].d = vals[1:]
                    else:
                        res = self.ext(ref, vals)
                elif op.startswith("move-result"):
                    r[a[0]] = res
                elif op == "move-exception":
                    r[a[0]] = exc
                elif op in ("move", "move-object", "move-wide", "move/from16", "move-wide/from16", "move-object/from16"):
                    r[a[0]] = r[a[1]]
                elif op.startswith("sget"):
                    r[a[0]] = self.static[a[1].split("->")[1].split(":")[0]]
                elif op.startswith("sput"):
                    self.static[a[1].split("->")[1].split(":")[0]] = r[a[0]]
                elif op.startswith("iget"):
                    r[a[0]] = getattr(r[a[1]], a[2].split("->")[1].split(":")[0])
                elif op.startswith("const"):
                    r[a[0]] = int(a[1].rstrip("L"), 16)
                elif op == "add-int/lit8":
                    r[a[0]] = r[a[1]] + int(a[2], 16)
                elif op == "new-instance":
                    r[a[0]] = Obj(a[1])
                elif op == "monitor-enter":
                    self.held += 1
                elif op == "monitor-exit":
                    self.held -= 1
                elif op.startswith("goto"):
                    nxt = labels[a[0]]
                elif op.startswith("if-"):
                    x = r[a[0]] or 0
                    y = 0 if op.endswith("z") else r[a[1]]
                    if getattr(operator, op[3:5])(x, y):
                        nxt = labels[a[-1]]
                elif op == "check-cast":
                    pass
                elif op.startswith("return"):
                    return None if op == "return-void" else r[a[0]]
                elif op == "throw":
                    raise r[a[0]]
                else:
                    raise NotImplementedError(l)
            except Thrown as e:
                hit = [h for t, s, z, h in catches if (t is None or t in EXC) and labels[s] <= pc < labels[z]]
                if not hit:
                    raise
                exc, nxt = e, labels[hit[0]]
            pc = nxt

    # --- the story
    def fill(self, minute):
        temp, cpumax, cpustat, net, heat = [self.static[x] for x in self.lists]
        t = 1700000000000 + minute * 60000
        for i in range(60):
            temp.append(Obj("t", a=t + i, b=350, c=400, d=330, e=300, f=310, g=320, h=340))
        cpumax.append(Obj("m", getUpdatedTimestamp=t, getCpuMaxFrequency=1804800))
        for i in range(5):
            cpustat.append(Obj("p", getStartTimestamp=t + i, getEndTimestamp=t + i + 9, getUptime=5, getCpuTime=4,
                               getProcessUsageHistoryList=[Obj("u", getProcessName="app%d" % j, getUid=10000 + j, getPid=j,
                                                               getUsage=j) for j in range(10)]))
        net += self.net(t)
        heat.append(Obj("o", **self.heat(t)))

    def net(self, t):
        flush = self.files[self.main]
        names = set(re.findall(r"SemNetworkUsageStats[\w$]*;->(get\w+)\(", flush))
        inner = [Obj("n", **{n: ("app" if n.endswith("Name") else 7) for n in names})]
        return [Obj("n", **{n: (inner if n.endswith("List") else t if n.endswith("stamp") else 7) for n in names})]

    def heat(self, t):
        refs = set(re.findall(r"OverheatReasonInternal;->((?:get|is)\w+)\(\)(\S+)", self.files[self.main]))
        return {n: (t if ty == "J" else "app" if "String" in ty else 1) for n, ty in refs}

    def save(self):
        assert not self.held
        self.n = 0
        self.run(self.event, "b()V")
        assert not self.held and not self.in_txn, "lock or transaction left open"

    def waiting(self):
        return sum(len(self.static[x]) for x in self.lists)


def story(tree):
    out = {}
    for case in ("normal", "one bad row", "always a bad row", "disk full", "rolled back by SQLite"):
        with tempfile.TemporaryDirectory() as d:
            p = App(tree, d)
            p.once = case in ("one bad row", "rolled back by SQLite")
            p.lost = case == "rolled back by SQLite"
            p.save()  # nothing to write
            assert p.commits == 0
            for minute in (0, 10):
                p.fill(minute)
                size = p.wal()
                p.commits, p.fail_row = 0, 40 if ("bad" in case or p.lost) and minute == 0 else None
                p.fail_commit = case == "disk full" and minute == 0
                p.save()
                if minute == 0:
                    out[case] = [p.commits, p.wal() - size, p.waiting(), p.rows()]
                p.fail_row = None
            out[case] += [p.waiting(), p.rows()]
            p.db.close()
    return out


def unpatch(tree):
    """A finished build holds our patch already: the exact reverse of patch.py, so that the comparison runs on it too."""
    files = {f: open(f, encoding="utf-8").read() for f in glob.glob(tree + "/smali*/**/*.smali", recursive=True)}
    ours = [f for f, s in files.items() if re.search(r"\bk4(Save|Commit|Db)\b", s)]
    if not ours:
        return
    path, = [f for f in ours if ".method public static k4Save()V" in files[f]]
    cls = re.search(r"^\.class [^\n]*?(L[^\s;]+;)$", files[path], re.M)[1]
    methods, = re.findall(r"\n\n\.method private static k4Db\(\).*?^\.method public static k4Save\(\)V\n.*?^\.end method$",
                          files[path], re.M | re.S)
    assert methods.count(".method ") == 3, "the build holds an unknown form of the patch"
    flush, = set(re.findall(re.escape(cls) + r"->(?!k4)\w+\(\)V", methods))
    commit, call = "    invoke-static {}, %s->k4Commit()V\n\n" % cls, "    invoke-static {}, %s->k4Save()V\n" % cls
    s = files[path].replace(methods, "")
    assert s.count(commit) == 1 and sum(s.count(call) for s in files.values()) == 2, "the build holds an unknown form of the patch"
    files[path] = s.replace(commit, "")
    for f in ours:
        s = files[f].replace(call, call.replace(cls + "->k4Save()V", flush))
        assert not re.search(r"\bk4(Save|Commit|Db)\b", s), "the build holds an unknown form of the patch: " + f
        open(f, "w", encoding="utf-8").write(s)


def main():
    app = sys.argv[1]
    with tempfile.TemporaryDirectory() as d:
        stock, tree = os.path.join(d, "stock"), os.path.join(d, "patched")
        shutil.copytree(app, stock, ignore=lambda p, n: [x for x in n if p == app and not x.startswith("smali")])
        unpatch(stock)
        shutil.copytree(stock, tree)
        if not os.environ.get("UNPATCHED"):
            subprocess.run([sys.executable, os.path.join(HERE, "..", "patch.py"), tree], check=True)
        a, b = story(stock), story(tree)
    n = sum(map(len, a["normal"][3].values()))
    print("one save of %d rows: Samsung %d commits, %d bytes; now %d, %d bytes" % (n, *a["normal"][:2], *b["normal"][:2]))
    assert a["normal"][0] == n and n > 110, "the shipped code no longer commits row by row"
    assert b["normal"][2:] == a["normal"][2:] and b["normal"][2] == 0, "other rows than Samsung's"
    assert b["normal"][0] == 1 and b["normal"][1] * 10 < a["normal"][1], "still one commit for each row"
    assert b["one bad row"][2] == 0 and list(map(len, b["one bad row"][3].values())) == \
        list(map(len, a["normal"][3].values())), "rows lost or doubled after a failed row"
    assert b["rolled back by SQLite"] == b["one bad row"], "a failed rollback: not as after a failed row"
    x, y = a["always a bad row"], b["always a bad row"]
    assert x[2] == y[2] and list(map(len, x[3].values())) == list(map(len, y[3].values())), "a bad row: not as Samsung's"
    y = b["disk full"]
    assert y[2] > 0 and not any(y[3].values()) and y[4] == 0 and len(y[5]["TEMPERATURE"]) == 120, "disk full: rows forgotten"
    print("PASS")


main()
