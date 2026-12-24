"""Small smali interpreter for the hfr tests: runs methods of the classes it was given; every call that leaves them
goes to `ext(cls, name, proto, args)`. Exceptions and monitors are not modelled; an unknown opcode raises."""
import re, struct


class Obj:
    def __init__(self, cls=None, **kw):
        self.cls = cls
        self.__dict__.update(kw)


def f32(x):  # a register used as a float: const instructions store the raw bits
    return x if isinstance(x, float) else struct.unpack("<f", struct.pack("<I", (x or 0) & 0xffffffff))[0]


def params(proto):
    return re.findall(r"\[*(?:L[^;]+;|[ZBSCIJFD])", proto[proto.index("(") + 1:proto.index(")")])


class VM:
    def __init__(self, ext, skip=lambda cls, sig: False):
        self.ext, self.skip = ext, skip
        self.methods, self.supers, self.static = {}, {}, {}

    def load(self, text):
        cls = re.search(r"^\.class [^\n]*?(L[^;\s]+;)", text, re.M).group(1)
        self.supers[cls] = re.search(r"^\.super (\S+)", text, re.M).group(1)
        for flags, sig, body in re.findall(r"^\.method ([^\n]*?)(\S+\([^)]*\)\S+)\n(.*?)^\.end method", text, re.M | re.S):
            code, switches, data, skip = [], {}, None, False
            for l in (x.split("    #")[0].strip() for x in body.splitlines()):
                if l.startswith(".annotation"):
                    skip = True
                if l.startswith(".end annotation"):
                    skip = False
                    continue
                if skip or not l:
                    continue
                if l.startswith(".packed-switch"):
                    data = switches[code[-1]] = [int(l.split()[1], 0)]
                elif l.startswith(".end packed-switch"):
                    data = None
                elif data is not None:
                    data.append(l)
                elif not l.startswith("."):
                    code.append(l)
            self.methods[cls + "->" + sig] = ("static" in flags.split(), code, switches)

    def resolve(self, cls, sig):
        while cls in self.supers:
            if cls + "->" + sig in self.methods and not self.skip(cls, sig):
                return cls + "->" + sig
            cls = self.supers[cls]
        return None

    def invoke(self, kind, ref, args):
        cls, sig = ref.split("->")
        if kind in ("virtual", "interface") and isinstance(args[0], Obj) and args[0].cls in self.supers:
            cls = args[0].cls
        full = self.resolve(cls, sig)
        if full is None:
            return self.ext(ref.split("->")[0], sig[:sig.index("(")], sig[sig.index("("):], args)
        return self.run(full, args)

    def call(self, full, args):
        kind = "static" if self.methods[full][0] else "virtual"
        return self.invoke(kind, full, list(args))

    def run(self, full, args):
        static, code, switches = self.methods[full]
        labels = {l: i for i, l in enumerate(code) if l.startswith(":")}
        reg, n, it = {}, 0, iter(args)
        for t in ([] if static else ["L"]) + params(full.split("->")[1]):
            reg["p%d" % n] = next(it)
            n += 2 if t in ("J", "D") else 1
        pc, res = 0, None
        try:
            return self.loop(full, code, switches, labels, reg)
        except Exception as e:
            if not getattr(e, "noted", False):
                e.noted = True
                e.add_note("in smali %s" % full)
            raise

    def loop(self, full, code, switches, labels, reg):
        pc, res = 0, None
        while True:
            line = code[pc]
            pc += 1
            if line.startswith(":") or line == "nop" or line.startswith(("monitor-", "check-cast")):
                continue
            op, _, rest = line.partition(" ")
            if op.startswith("const-string"):
                r, _, lit = rest.partition(", ")
                reg[r] = lit[1:-1]
                continue
            a = [x.strip() for x in re.split(r",\s*(?![^{]*})", rest)] if rest else []
            if op.startswith("const"):
                reg[a[0]] = a[1] if op == "const-class" else int(a[1].rstrip("LlSst"), 0)
            elif op.startswith("move-result"):
                reg[a[0]] = res
            elif op.startswith("move"):
                reg[a[0]] = reg[a[1]]
            elif op.startswith("return"):
                return reg[a[0]] if a else None
            elif op.startswith("goto"):
                pc = labels[a[0]]
            elif op.startswith("if-"):
                x = reg[a[0]]
                y = 0 if op.endswith("z") else reg[a[1]]
                k = op[3:5]
                if k in ("eq", "ne"):
                    if isinstance(x, (int, float)) or x is None:
                        x = x or 0
                    if isinstance(y, (int, float)) or y is None:
                        y = y or 0
                    same = x == y if isinstance(x, (int, float, str)) else x is y
                    hit = same if k == "eq" else not same
                else:
                    hit = {"lt": x < y, "ge": x >= y, "gt": x > y, "le": x <= y}[k]
                if hit:
                    pc = labels[a[-1]]
            elif op in ("packed-switch",):
                base, *targets = switches[a[1]]
                i = reg[a[0]] - base
                if 0 <= i < len(targets):
                    pc = labels[targets[i]]
            elif op.startswith("sget"):
                if a[1] not in self.static:
                    self.static[a[1]] = self.ext(a[1].split("->")[0], "<sget>", a[1].split("->")[1], [])
                reg[a[0]] = self.static[a[1]]
            elif op.startswith("sput"):
                self.static[a[1]] = reg[a[0]]
            elif op.startswith(("iget", "iput")):
                o, name = reg[a[1]], a[2].split("->")[1].split(":")[0]
                if op.startswith("iput"):
                    setattr(o, name, reg[a[0]])
                elif name in o.__dict__:
                    reg[a[0]] = o.__dict__[name]
                elif o.cls in self.supers:  # a field this object's own code never wrote
                    reg[a[0]] = None
                else:
                    raise KeyError("field %s not set up: %s" % (a[2], line))
            elif op == "instance-of":
                c = getattr(reg[a[1]], "cls", None)
                while c and c != a[2]:
                    c = self.supers.get(c)
                reg[a[0]] = int(c == a[2])
            elif op.startswith("new-instance"):
                reg[a[0]] = Obj(a[1])
            elif op.startswith(("invoke-", "filled-new-array")):
                names = re.findall(r"[vp]\d+", a[0])
                if ".." in a[0]:
                    lo, hi = names
                    names = ["%s%d" % (lo[0], i) for i in range(int(lo[1:]), int(hi[1:]) + 1)]
                if op.startswith("filled"):
                    res = [reg[x] for x in names]
                    continue
                kind = op.split("-")[1].split("/")[0]
                vals, i = [], 0
                for t in ([] if kind == "static" else ["L"]) + params(a[1].split("->")[1]):
                    vals.append(reg[names[i]])
                    i += 2 if t in ("J", "D") else 1
                res = self.invoke(kind, a[1], vals)
            elif op.startswith("cmp"):
                x, y = f32(reg[a[1]]), f32(reg[a[2]])
                reg[a[0]] = (x > y) - (x < y)
            elif op == "int-to-float":
                reg[a[0]] = float(reg[a[1]])
            elif op in ("float-to-double", "double-to-float", "int-to-double"):
                reg[a[0]] = float(reg[a[1]]) if op == "int-to-double" else f32(reg[a[1]])
            elif op.startswith("cmp-long"):
                reg[a[0]] = (reg[a[1]] > reg[a[2]]) - (reg[a[1]] < reg[a[2]])
            elif op in ("neg-float", "neg-int"):
                reg[a[0]] = -(f32(reg[a[1]]) if "float" in op else reg[a[1]])
            elif op == "throw":
                raise RuntimeError("smali threw at %s" % full)
            elif op in ("int-to-long", "float-to-int", "long-to-int", "double-to-int"):
                reg[a[0]] = int(reg[a[1]])
            elif op.startswith(("add-", "sub-", "mul-", "div-", "rem-")):
                if "/2addr" in op:
                    a = [a[0], a[0], a[1]]
                x, y = reg[a[1]], int(a[2], 0) if "/lit" in op else reg[a[2]]
                if "float" in op or "double" in op:
                    x, y = f32(x), f32(y)
                k = op[:3]
                reg[a[0]] = (x + y if k == "add" else x - y if k == "sub" else x * y if k == "mul" else
                             (int(x / y) if not ("float" in op or "double" in op) else x / y if y else  # Java: x/0.0f
                             x * float("inf") if x else float("nan")) if k == "div" else x % y)
            elif op == "new-array":
                reg[a[0]] = [0] * reg[a[1]]
            elif op == "array-length":
                reg[a[0]] = len(reg[a[1]])
            elif op.startswith("aget"):
                reg[a[0]] = reg[a[1]][reg[a[2]]]
            else:
                raise NotImplementedError(line)
