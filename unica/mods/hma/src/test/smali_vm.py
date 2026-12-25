"""Runs the smali that a .patch adds, on the host. Android calls are mocks; an unknown opcode or call fails."""
import re


class JavaError(Exception):
    pass


class Label(Exception):
    """A fragment jumped to a label outside of it."""


class Obj:
    def __init__(self, cls, **kw):
        self.cls = cls
        self.__dict__.update(kw)


def patch_text(patch, smali):
    """The new-side lines (context and additions) of one file of a patch."""
    out, on, hunk = [], False, False
    for line in patch.split("\n"):
        if line.startswith(("diff --git ", "--- ")):  # not every patch here has "diff --git" lines
            on, hunk = False, False
        elif line.startswith("+++ "):
            on, hunk = line.endswith("/" + smali), False
        elif line.startswith("@@"):
            hunk = True
        elif on and hunk and line[:1] in ("+", " ") and line != "-- ":
            out.append(line[1:])
    assert out, "no lines for " + smali
    return "\n".join(out)


def methods(text, cls):
    found = {}
    for m in re.finditer(r"^\.method ([^\n]*?)([\w<>$]+\([^\n]*)\n(.*?)^\.end method", text, re.S | re.M):
        found[cls + "->" + m[2]] = (" static " in " " + m[1], m[2], m[3])
    return found


def lines_of(body):
    out, skip = [], False
    for line in (x.strip() for x in body.split("\n")):
        if line.startswith((".annotation", ".packed-switch", ".array-data")):
            skip = True
        elif line.startswith((".end annotation", ".end packed-switch", ".end array-data")):
            skip = False
        elif not skip and line and not line.startswith(("#", ".line", ".locals", ".registers", ".param", ".end param")):
            out.append(line)
    return out


def falsy(v):
    return v is None or (isinstance(v, (bool, int)) and v == 0)


class VM:
    def __init__(self, methods, mocks, statics=None):
        self.methods, self.mocks, self.statics = methods, mocks, statics if statics is not None else {}

    def call(self, key, *args):
        static, sig, body = self.methods[key]
        return self.run(lines_of(body), {"p%d" % i: a for i, a in enumerate(args)})

    def invoke(self, target, args):
        if target in self.methods:
            return self.call(target, *args)
        name = target.split("(")[0]
        if name not in self.mocks:
            raise AssertionError("no mock for " + name)
        return self.mocks[name](*args)

    def run(self, code, regs):
        labels, catches, ins = {}, [], []
        for line in code:
            if line.startswith(":"):
                labels[line] = len(ins)
            elif line.startswith(".catch"):
                catches.append(line)
            else:
                ins.append(line)
        pc, result, error = 0, None, None

        def jump(label):
            if label not in labels:
                raise Label(label)
            return labels[label]

        while pc < len(ins):
            op, _, rest = ins[pc].partition(" ")
            a = [x.strip() for x in rest.split(",")]
            nxt = pc + 1
            try:
                if op.startswith("invoke-"):
                    m = re.match(r"\{(.*?)\}, (\S+)$", rest)
                    names = [x.strip() for x in m[1].split(",") if x.strip()]
                    if ".." in m[1]:
                        first, last = m[1].split("..")
                        first, last = first.strip(), last.strip()
                        names = [first[0] + str(i) for i in range(int(first[1:]), int(last[1:]) + 1)]
                    result = self.invoke(m[2], [regs[n] for n in names])
                elif op.startswith("move-result"):
                    regs[a[0]] = result
                elif op == "move-exception":
                    regs[a[0]] = error
                elif op.startswith("move"):
                    regs[a[0]] = regs[a[1]]
                elif op.startswith("const-string"):
                    regs[a[0]] = rest.split(", ", 1)[1][1:-1]
                elif op.startswith("const"):
                    regs[a[0]] = int(a[1].rstrip("L"), 16)
                    if op.startswith("const-wide"):  # the pair's second register is only ever passed along
                        regs[a[0][0] + str(int(a[0][1:]) + 1)] = None
                elif op.startswith("goto"):
                    nxt = jump(a[0])
                elif op in ("if-eqz", "if-nez"):
                    if falsy(regs[a[0]]) == (op == "if-eqz"):
                        nxt = jump(a[1])
                elif op == "if-gez":
                    if regs[a[0]] >= 0:
                        nxt = jump(a[1])
                elif op == "if-ltz":
                    if regs[a[0]] < 0:
                        nxt = jump(a[1])
                elif op in ("if-eq", "if-ne"):
                    if (regs[a[0]] == regs[a[1]]) == (op == "if-eq"):
                        nxt = jump(a[2])
                elif op.startswith("iget"):
                    if regs[a[1]] is None:
                        raise JavaError("Ljava/lang/NullPointerException;")
                    regs[a[0]] = getattr(regs[a[1]], a[2].split("->")[1].split(":")[0])
                elif op.startswith("iput"):
                    setattr(regs[a[1]], a[2].split("->")[1].split(":")[0], regs[a[0]])
                elif op.startswith("sget"):
                    regs[a[0]] = self.statics[a[1]]
                elif op.startswith("sput"):
                    self.statics[a[1]] = regs[a[0]]
                elif op.startswith("and-int/lit"):
                    regs[a[0]] = regs[a[1]] & int(a[2], 16)
                elif op == "and-int/2addr":
                    regs[a[0]] &= regs[a[1]]
                elif op == "add-int/2addr":
                    regs[a[0]] += regs[a[1]]
                elif op in ("if-lt", "if-ge", "if-gt", "if-le"):
                    x, y = regs[a[0]], regs[a[1]]
                    if {"if-lt": x < y, "if-ge": x >= y, "if-gt": x > y, "if-le": x <= y}[op]:
                        nxt = jump(a[2])
                elif op == "array-length":
                    regs[a[0]] = len(regs[a[1]])
                elif op == "new-array":
                    regs[a[0]] = [0] * regs[a[1]]
                elif op == "aget-byte":
                    regs[a[0]] = regs[a[1]][regs[a[2]]]
                elif op == "aput-byte":
                    regs[a[1]][regs[a[2]]] = regs[a[0]]
                elif op == "int-to-byte":
                    regs[a[0]] = (regs[a[1]] + 128) % 256 - 128
                elif op == "xor-int/lit8":
                    regs[a[0]] = regs[a[1]] ^ int(a[2], 16)
                elif op == "add-int/lit8":
                    regs[a[0]] = regs[a[1]] + int(a[2], 16)
                elif op == "new-instance":
                    kind = {"Ljava/util/HashSet;": set, "Ljava/util/ArrayList;": list, "Ljava/lang/StringBuilder;": list}
                    regs[a[0]] = kind[a[1]]() if a[1] in kind else Obj(a[1])
                elif op == "instance-of":
                    regs[a[0]] = int(self.invoke("instance-of " + a[2], [regs[a[1]]]))
                elif op == "check-cast":
                    pass
                elif op == "return-void":
                    return None
                elif op.startswith("return"):
                    return regs[a[0]]
                else:
                    raise AssertionError("unknown opcode " + ins[pc])
            except JavaError as e:
                for c in catches:
                    m = re.match(r"\.catch (\S+) \{(\S+) \.\. (\S+)\} (\S+)", c)
                    if labels[m[2]] <= pc < labels[m[3]] and m[1] in (e.args[0], "Ljava/lang/Exception;"):
                        error, nxt = e, labels[m[4]]
                        break
                else:
                    raise
            pc = nxt
        return "fell-through"
