"""Runs decoded smali methods: exceptions, arrays and class initialisers included; monitors are ignored (one thread).
Classes for which `find(cls)` gives smali text run as smali, every other call goes to `ext(cls, name, sig, args)`."""
import re

LINE = re.compile(r",\s*(?![^{]*})")


class Obj:
    def __init__(self, cls): self.cls, self.f = cls, {}


class Thrown(Exception):
    def __init__(self, obj): super().__init__(getattr(obj, "cls", obj)); self.obj = obj


def s32(x): return ((int(x) + (1 << 31)) & 0xffffffff) - (1 << 31)


def params(sig): return re.findall(r"\[*(?:L[^;]+;|[ZBSCIJFD])", sig[sig.index("(") + 1:sig.index(")")])


class Method:
    def __init__(self, full, head, body):
        self.full, self.static, self.code, self.label, self.catch, self.table = full, " static " in " " + head, [], {}, [], {}
        note, table = False, None
        for l in (x.split("    #")[0].strip() for x in body.splitlines()):
            if l.startswith(".annotation"): note = True
            if l.startswith(".end annotation"): note = False; continue
            if note or not l or l.startswith((".line", ".locals", ".end ", ".param", "nop")): table = None if l.startswith(".end") else table; continue
            if l.startswith(":"): self.label[l] = len(self.code); last = l
            elif l.startswith(".catch"):
                m = re.match(r"\.catch(?:all)?\s*(\S*) ?\{(\S+) \.\. (\S+)\} (\S+)", l); self.catch.append(m.groups())
            elif l.startswith((".packed-switch", ".array-data")): table = self.table[last] = [l.split()[-1]]
            elif table is not None: table.append(l)
            else:
                op, _, rest = l.partition(" ")
                if op.startswith("const-string"):
                    r, _, v = rest.partition(", "); self.code.append((op, [r, v[1:-1]])); continue
                a = [x.strip() for x in LINE.split(rest)] if rest else []
                if op.startswith(("invoke", "filled")):
                    n = re.findall(r"[vp]\d+", a[0])
                    if ".." in a[0]: n = ["%s%d" % (n[0][0], i) for i in range(int(n[0][1:]), int(n[1][1:]) + 1)]
                    a[0] = n
                    if op.startswith("invoke"):
                        kinds, k = ([] if "static" in op else ["L"]) + params(a[1]), []
                        i = 0
                        for t in kinds: k.append(n[i]); i += 2 if t in "JD" else 1
                        a = [k] + a[1].split("->")
                self.code.append((op, a))
        n, self.args = 0, []
        for t in ([] if self.static else ["L"]) + params(full.split("->")[1]):
            self.args.append("p%d" % n); n += 2 if t in "JD" else 1
        self.nreg = int(re.search(r"\.locals (\d+)", body)[1]) if ".locals" in body else 0


class VM:
    def __init__(self, find, ext):
        self.find, self.ext, self.cls, self.static, self.count = find, ext, {}, {}, {}

    def load(self, c):
        if c not in self.cls:
            text = self.find(c)
            self.cls[c] = text and (re.search(r"^\.super (\S+)", text, re.M)[1], set(re.findall(r"^\.implements (\S+)", text, re.M)),
                {s: (h, b) for h, s, b in re.findall(r"^\.method ([^\n]*?)(\S+\([^)]*\)\S+)\n(.*?)^\.end method", text, re.M | re.S)}, {})
        return self.cls[c]

    def isa(self, c, want):
        while c:
            k = self.load(c)
            if c == want or k and want in k[1]: return True
            c = k and k[0]
        return False

    def invoke(self, op, c, sig, args):
        if not op.startswith(("invoke-static", "invoke-direct", "invoke-super")):
            if args[0] is None: raise Thrown(Obj("Ljava/lang/NullPointerException;"))
            if isinstance(args[0], Obj): c = args[0].cls if self.load(args[0].cls) else c
        at = c
        while at and self.load(at):
            k = self.cls[at]
            if sig in k[2]:
                full = at + "->" + sig
                if sig not in k[3]: k[3][sig] = Method(full, *k[2][sig])
                self.count[full] = self.count.get(full, 0) + 1
                return self.run(k[3][sig], args)
            at = k[0]
        return self.ext(self, c, sig[:sig.index("(")], sig, args)

    def field(self, ref):
        c, f = ref.split("->")
        if ref not in self.static:
            k = self.load(c)
            self.static[ref] = None if f[-1] == ";" or "[" in f else 0
            if k and "<clinit>()V" in k[2] and c not in self.count:
                self.count[c] = 1; self.invoke("invoke-static", c, "<clinit>()V", [])
            elif not k: self.static[ref] = self.ext(self, c, "<sget>", f, [])
        return self.static[ref]

    def run(self, m, args):
        r, pc, res, exc = dict(zip(m.args, args)), 0, None, None
        L = m.label
        # pN and v(locals+N) are one register
        alias = {"v%d" % (m.nreg + i): "p%d" % i for i in range(16)}
        def g(x): return r[alias.get(x, x)]
        def put(x, v): r[alias.get(x, x)] = v
        while True:
            op, a = m.code[pc]; here = pc; pc += 1
            try:
                if op.startswith("invoke"): res = self.invoke(op, a[1], a[2], [g(x) for x in a[0]])
                elif op.startswith("move-result"): put(a[0], res)
                elif op == "move-exception": put(a[0], exc)
                elif op.startswith("move"): put(a[0], g(a[1]))
                elif op.startswith("return"): return g(a[0]) if a else None
                elif op == "const-class" or op.startswith("const-string"): put(a[0], a[1])
                elif op.startswith("const"): put(a[0], int(a[1].rstrip("L"), 0))
                elif op.startswith("goto"): pc = L[a[0]]
                elif op.startswith("if-"):
                    x, y, k = g(a[0]), 0 if op.endswith("z") else g(a[1]), op[3:5]
                    if k in ("eq", "ne"):
                        x, y = (0 if v is None or v is False else v for v in (x, y))
                        same = x is y if isinstance(x, Obj) or isinstance(y, Obj) else x == y
                        hit = same == (k == "eq")
                    else: hit = {"lt": x < y, "ge": x >= y, "gt": x > y, "le": x <= y}[k]
                    if hit: pc = L[a[-1]]
                elif op.startswith("monitor") or op == "check-cast": pass
                elif op.startswith("sget"): put(a[0], self.field(a[1]))
                elif op.startswith("sput"): self.static[a[1]] = g(a[0])
                elif op.startswith("iget"):
                    o, n = g(a[1]), a[2].split("->")[1].split(":")
                    if n[0] not in o.f and not self.load(o.cls): raise KeyError(a[2])
                    put(a[0], o.f.get(n[0], None if n[1][0] in "L[" else 0))
                elif op.startswith("iput"): g(a[1]).f[a[2].split("->")[1].split(":")[0]] = g(a[0])
                elif op.startswith("aget"): put(a[0], g(a[1])[g(a[2])])
                elif op.startswith("aput"): g(a[1])[g(a[2])] = g(a[0])
                elif op == "array-length": put(a[0], len(g(a[1])))
                elif op == "new-array": put(a[0], [None if a[2][1] in "L[" else 0] * g(a[1]))
                elif op.startswith("filled"): res = [g(x) for x in a[0]]
                elif op == "fill-array-data": g(a[0])[:] = [int(x.rstrip("tsL"), 0) for x in m.table[a[1]][1:]]
                elif op == "new-instance": put(a[0], Obj(a[1]))
                elif op == "instance-of": o = g(a[1]); put(a[0], int(o is not None and self.isa(o.cls, a[2])))
                elif op == "packed-switch":
                    t = m.table[a[1]]; i = g(a[0]) - int(t[0], 0)
                    if 0 <= i < len(t) - 1: pc = L[t[i + 1]]
                elif op == "throw": raise Thrown(g(a[0]))
                elif op == "int-to-byte": put(a[0], ((g(a[1]) + 128) & 255) - 128)
                elif op.split("-")[0] in ("add", "sub", "mul", "div", "rem", "and", "or", "xor", "shl", "shr", "rsub", "not", "neg") and "int" in op:
                    k = op.split("-")[0]
                    if k in ("not", "neg"): put(a[0], s32(~g(a[1]) if k == "not" else -g(a[1]))); continue
                    b = [a[0], a[0], a[1]] if "2addr" in op else a
                    x, y = g(b[1]), int(b[2], 0) if "lit" in op or k == "rsub" else g(b[2])
                    if k == "rsub": x, y, k = y, x, "sub"
                    put(a[0], s32({"add": lambda: x + y, "sub": lambda: x - y, "mul": lambda: x * y, "and": lambda: x & y,
                                   "or": lambda: x | y, "xor": lambda: x ^ y, "shl": lambda: x << (y & 31), "shr": lambda: x >> (y & 31),
                                   "div": lambda: int(x / y), "rem": lambda: x - y * int(x / y)}[k]()))
                else: raise NotImplementedError(op)
            except Thrown as t:
                for kind, lo, hi, to in m.catch:
                    if L[lo] <= here < L[hi] and (not kind or self.isa(t.obj.cls, kind) or kind == t.obj.cls):
                        exc, pc = t.obj, L[to]; break
                else: raise
            except Exception as e:
                if not isinstance(e, Thrown): e.add_note("in %s: %s %s" % (m.full, op, a))
                raise
