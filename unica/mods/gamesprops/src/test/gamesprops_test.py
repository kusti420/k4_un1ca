"""GamesPropsUtils run from the smali of the framework.jar patch: what each process gets, and what it costs.

usage: gamesprops_test.py PATCH GOLDEN [--record]
The golden file holds the Build fields set per package, recorded from the code that built the maps in <clinit>.
An instruction or call the interpreter does not know is an error, never skipped.
"""
import json
import re
import sys

CLASS = "Lcom/samsung/android/core/compat/GamesPropsUtils;"


def load(patch):
    lines = [l[1:].strip() for l in open(patch) if l.startswith("+") and not l.startswith("+++")]
    methods, name, body = {}, None, []
    for l in lines:
        if l.startswith(".method"):
            name, body = l.split()[-1], [l]
        elif l == ".end method":
            methods[name], name = body, None
        elif name and l and not l.startswith("#"):
            body.append(l)
    return methods


class Run:
    """One app process."""

    def __init__(self, methods, package, feature):
        self.methods, self.package, self.feature = methods, package, feature
        self.static, self.initialised = {}, False
        self.props, self.allocated, self.prop_reads = {}, [], 0

    def start(self):
        if "<clinit>()V" in self.methods:
            self.call("<clinit>()V", [])
        self.call("setProps(Landroid/content/Context;)V", ["context"])

    def call(self, sig, args):
        if sig.startswith("setPropValue("):
            # reflection into android.os.Build, unchanged by this work: record what it is asked to set
            self.props[args[0]] = args[1]
            return None
        if sig.startswith("dlog("):
            return None
        body = self.methods[sig]
        regs = {"p%d" % i: a for i, a in enumerate(args)}
        labels = {l: i for i, l in enumerate(body) if l.startswith(":")}
        pc, result, skip = 1, None, False
        while True:
            line = body[pc]
            pc += 1
            if line.startswith((".annotation", ".packed-switch", ".sparse-switch", ".array-data")):
                skip = True
            if skip:
                skip = not line.startswith(".end ")
                continue
            if line.startswith((":", ".")):
                continue
            op, _, rest = line.partition(" ")
            if op.startswith("invoke-"):
                m = re.match(r"\{(.*)\}, (\S+?)->(.+)$", rest)
                a = [regs[r.strip()] for r in m.group(1).split(",") if r.strip()]
                result = self.invoke(m.group(2), m.group(3), a)
                continue
            f = [x.strip() for x in rest.split(",", 1)]
            if op.startswith("move-result"):
                regs[f[0]] = result
            elif op.startswith("move-object"):
                regs[f[0]] = regs[f[1]]
            elif op == "const-string":
                regs[f[0]] = json.loads(f[1])
            elif op.startswith("const/"):
                regs[f[0]] = int(f[1], 16)
            elif op == "new-instance":
                kind = {"Ljava/util/HashMap;": dict, "Ljava/lang/StringBuilder;": list}[f[1]]
                regs[f[0]] = kind()
                if kind is dict:
                    self.allocated.append("HashMap")
            elif op == "new-array":
                dst, size, _ = [x.strip() for x in rest.split(",")]
                regs[dst] = [None] * regs[size]
                self.allocated.append("array")
            elif op == "aput-object":
                src, arr, i = [x.strip() for x in rest.split(",")]
                regs[arr][regs[i]] = regs[src]
            elif op == "check-cast":
                pass
            elif op == "sput-object":
                self.static[f[1]] = regs[f[0]]
            elif op == "sget-object":
                regs[f[0]] = self.static[f[1]]
            elif op in ("if-eqz", "if-nez"):
                v = regs[f[0]]
                zero = v is None or v is False or (type(v) is int and v == 0)
                if zero == (op == "if-eqz"):
                    pc = labels[f[1]]
            elif op.startswith("goto"):
                pc = labels[rest]
            elif op == "sparse-switch":
                start = labels[f[1]]
                for case in body[start + 2:]:
                    if case.startswith(".end"):
                        break
                    key, target = [x.strip() for x in case.split("->")]
                    if int(key, 16) == regs[f[0]]:
                        pc = labels[target]
                        break
            elif op == "return-void":
                return None
            elif op.startswith("return"):
                return regs[f[0]]
            else:
                raise AssertionError("unknown instruction: " + line)

    def invoke(self, cls, sig, a):
        if cls == CLASS:
            return self.call(sig, a)
        name = sig.split("(")[0]
        if cls == "Landroid/content/Context;" and name == "getPackageName":
            return self.package
        if cls == "Landroid/text/TextUtils;" and name == "isEmpty":
            return not a[0]
        if cls == "Landroid/os/SemSystemProperties;" and name == "getBoolean":
            assert a[0] == "persist.sys.game_props" and a[1] == 1, a
            self.prop_reads += 1
            return a[1] == 1 if self.feature is None else self.feature
        if cls == "Ljava/lang/String;" and name == "hashCode":
            h = 0
            for c in a[0]:
                h = (31 * h + ord(c)) & 0xffffffff
            return h - (h >> 31 << 32)
        if cls in ("Ljava/lang/String;", "Ljava/lang/Object;") and name == "equals":
            return a[0] == a[1]
        if cls == "Ljava/lang/StringBuilder;":
            if name == "<init>":
                a[0][:] = a[1:]
            elif name == "append":
                a[0].append(a[1])
                return a[0]
            else:
                assert name == "toString", sig
                return "".join(a[0])
            return None
        if cls == "Ljava/util/HashMap;" and name == "<init>":
            return None
        if cls == "Ljava/util/Map;":
            if name == "put":
                a[0][a[1]] = a[2]
                return None
            if name == "get":
                return a[0].get(a[1])
            if name == "keySet":
                return list(a[0])
            if name == "entrySet":
                return list(a[0].items())
        if cls == "Ljava/util/Set;" and name == "iterator":
            return list(a[0])
        if cls == "Ljava/util/Iterator;":
            return bool(a[0]) if name == "hasNext" else a[0].pop(0)
        if cls == "Ljava/util/Map$Entry;":
            return a[0][0 if name == "getKey" else 1]
        if cls == "Ljava/util/Arrays;" and name == "asList":
            return a[0]
        if cls == "Ljava/util/List;" and name == "contains":
            return a[1] in a[0]
        if cls == "Ljava/lang/Integer;" and name == "valueOf":
            return a[0]
        raise AssertionError("unknown call: %s->%s" % (cls, sig))


def lists(methods):
    """Every package name the patch mentions."""
    return sorted({m for body in methods.values() for l in body
                   for m in re.findall(r'"((?:com|jp|net|org)\.[A-Za-z0-9_.]+)"', l)})


def main():
    methods = load(sys.argv[1])
    record = "--record" in sys.argv
    golden = None if record else json.load(open(sys.argv[2]))
    listed = lists(methods) if record else sorted(golden["listed"])
    # near misses, other games, ordinary apps, the empty and a missing name
    unlisted = ["com.android.systemui", "com.google.android.gms", "com.android.chrome", "com.example.game",
                "system", "", None] + [p + "x" for p in listed] + [p[:-1] for p in listed
                                                                  if p[:-1] not in listed] + [p.upper() for p in listed]
    if not record:
        extra = sorted(set(lists(methods)) - set(listed))
        assert not extra, "packages the golden file does not know: %s" % extra
    wrong, cost, cases, recorded = [], [], 0, {}
    for package in listed + unlisted:
        for feature in (None, True, False):  # None: property unset, the default counts
            run = Run(methods, package, feature)
            run.start()
            cases += 1
            on = feature is not False and package in listed
            if record:
                if feature is None and package in listed:
                    recorded[package] = run.props
                    assert run.props, package
                assert on or not run.props, package
                continue
            want = golden["listed"][package] if on else {}
            if run.props != want:
                wrong.append((package, feature, run.props, want))
            if not on and run.allocated:
                cost.append((package, feature, len(run.allocated)))
            # nothing to decide for a nameless context
            assert run.prop_reads <= 1
    if record:
        json.dump({"listed": recorded}, open(sys.argv[2], "w"), indent=1, sort_keys=True)
        print("recorded %d listed packages" % len(recorded))
        return 0
    print("gamesprops: %d listed packages, %d cases, %d wrong results" % (len(listed), cases, len(wrong)))
    print("gamesprops: %d processes that get nothing built maps or arrays (most in one: %d)"
          % (len(cost), max([c[2] for c in cost], default=0)))
    for f in wrong[:5] + cost[:3]:
        print("  ", f)
    return 1 if wrong or cost else 0


sys.exit(main())
