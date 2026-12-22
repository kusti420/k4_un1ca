#!/usr/bin/env python3
"""The ROM zip's rendered updater-script under each kernel mode, run by a small edify interpreter.

target/a52sxq/installer/customize.sh puts the kernel selector lines (lib.sh KSEL_IDENT_EDIFY / KSEL_KEEP_EDIFY) into
the updater-script and gates the boot, vendor_boot and dtbo writes on /tmp/k4-kernel-mode.prop. This renders that
script (the customize.sh Python step itself, on a stand-in updater-script) with and without root-free support and runs
it with stand-in run_program answers:
  mode=own      no image is written, the install completes (the user's own kernel stays)
  mode=legacy   with our kernel picked: the ROM's images are written and the kernel's install step runs, as before
  no mode file  stops before any kernel write in both builds
  target/a52sxq/patches/kernel_selector/test/own-updater.py
"""
import os
import pathlib
import re
import subprocess
import sys
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
KSEL = HERE.parent
SRC = KSEL.parents[3]
CUSTOMIZE = SRC / "target/a52sxq/installer/customize.sh"
DEV = "/dev/block/bootdevice/by-name/"
BASE = "\n".join([
    "# --- Start patching dynamic partitions ---",
    "update_dynamic_partitions(\"x\");",
    'ui_print("Patching system image unconditionally...");',
    'package_extract_file("dtbo.img", "%sdtbo");' % DEV,
    'package_extract_file("vendor_boot.img", "%svendor_boot");' % DEV,
    'package_extract_file("boot.img", "%sboot");' % DEV,
    "show_progress(0.100000, 10);",
    "set_progress(1.000000);",
    'ui_print(" ");',
]) + "\n"


def render(tmp, rootfree):
    """Run customize.sh's kernel selector Python step on BASE."""
    text = CUSTOMIZE.read_text()
    start = text.index('python3 - "$TMP_DIR/META-INF/com/google/android/updater-script" "$KSEL_EDIFY"')
    body = text[text.index("<< 'PY'", start):]
    body = body[body.index("\n") + 1:]
    body = body[:body.index("\nPY\n")]
    conf = tmp / "kernels.conf"
    src = (KSEL / "kernels.conf").read_text()
    src = re.sub(r"^\[5\.4\]$", "[5.4]\ndefault=1", src, flags=re.M)
    src = re.sub(r"^\[(6\.12(?:-susfs)?)\]$", r"[\1]\npackage=kernel-\1.zip\nsha256=x", src, flags=re.M)
    conf.write_text(src)
    devs = [DEV + "boot", DEV + "vendor_boot", DEV + "dtbo"]
    lib = subprocess.run(
        ["bash", "-c", 'source "$1"; KSEL_KEEP_EDIFY "$2" 9.3.999 "$3" "$4" "$5" && echo "=====" && '
         'KSEL_IDENT_EDIFY "$3" "$4"', "x", str(KSEL / "lib.sh"), str(conf), *devs],
        check=True, capture_output=True, text=True).stdout
    block, ident = lib.split("=====\n")
    us = tmp / "updater-script"
    us.write_text(BASE)
    (tmp / "step.py").write_text(body)
    subprocess.run([sys.executable, "-I", str(tmp / "step.py"), str(us), block.rstrip("\n"), ident.rstrip("\n"),
                    rootfree, *devs], check=True)
    return us.read_text()


# ------------------------------------------------------------------ edify subset
TOK = re.compile(r'\s*(?:(#[^\n]*)|("(?:[^"\\]|\\.)*")|(\|\||&&|==|!=|[();,!+])|([A-Za-z0-9_.]+))', re.S)


def tokens(s):
    out, pos = [], 0
    while True:
        m = TOK.match(s, pos)
        if not m or m.end() == pos:
            if s[pos:].strip():
                raise SystemExit("edify: cannot parse at " + repr(s[pos:pos + 40]))
            return out
        pos = m.end()
        if m.group(1):
            continue
        if m.group(2):
            out.append(("s", bytes(m.group(2)[1:-1], "utf-8").decode("unicode_escape")))
        else:
            out.append(("o", m.group(3) or m.group(4)))


class Abort(Exception):
    pass


class Edify:
    KEYWORDS = {"if", "then", "else", "endif"}

    def __init__(self, toks, env):
        self.t, self.i, self.env = toks, 0, env

    def peek(self):
        return self.t[self.i] if self.i < len(self.t) else ("o", None)

    def take(self, want=None):
        tok = self.peek()
        if want is not None and tok != ("o", want):
            raise SystemExit("edify: expected %s, got %s" % (want, tok))
        self.i += 1
        return tok

    # each parse_* returns a thunk so that untaken branches are not run
    def seq(self, stop):
        parts = []
        while self.peek()[1] not in stop:
            parts.append(self.orx())
            if self.peek() == ("o", ";"):
                self.take(";")
        return lambda: [p() for p in parts][-1] if parts else ""

    def orx(self):
        a = self.andx()
        while self.peek() == ("o", "||"):
            self.take()
            b, l = self.andx(), a
            a = (lambda l, b: lambda: l() or b())(l, b)
        return a

    def andx(self):
        a = self.eqx()
        while self.peek() == ("o", "&&"):
            self.take()
            b, l = self.eqx(), a
            a = (lambda l, b: lambda: (b() if l() else ""))(l, b)
        return a

    def eqx(self):
        a = self.add()
        while self.peek() in (("o", "=="), ("o", "!=")):
            op = self.take()[1]
            b, l = self.add(), a
            a = (lambda l, b, op: lambda: "t" if (l() == b()) == (op == "==") else "")(l, b, op)
        return a

    def add(self):
        a = self.unary()
        while self.peek() == ("o", "+"):
            self.take()
            b, l = self.unary(), a
            a = (lambda l, b: lambda: l() + b())(l, b)
        return a

    def unary(self):
        if self.peek() == ("o", "!"):
            self.take()
            a = self.unary()
            return lambda: "" if a() else "t"
        return self.prim()

    def prim(self):
        kind, v = self.take()
        if kind == "s":
            return lambda: v
        if v == "(":
            e = self.seq({")"})
            self.take(")")
            return e
        if v == "if":
            c = self.seq({"then"})
            self.take("then")
            a = self.seq({"else", "endif"})
            b = lambda: ""
            if self.peek() == ("o", "else"):
                self.take()
                b = self.seq({"endif"})
            self.take("endif")
            return lambda: a() if c() else b()
        if self.peek() == ("o", "("):
            self.take("(")
            args = []
            while self.peek() != ("o", ")"):
                args.append(self.orx())
                if self.peek() == ("o", ","):
                    self.take(",")
            self.take(")")
            return lambda: self.call(v, args)
        return lambda: v

    def call(self, name, args):
        env = self.env
        if name == "abort":
            raise Abort(args[0]() if args else "")
        if name == "assert":
            for a in args:
                if not a():
                    raise Abort("assert failed")
            return "t"
        vals = [a() for a in args]
        if name == "ui_print":
            env["ui"].append("".join(vals))
            return "t"
        if name == "file_getprop":
            f = env["files"].get(vals[0])
            if f is None:
                return ""
            for line in f.splitlines():
                if line.startswith(vals[1] + "="):
                    return line.split("=", 1)[1]
            return ""
        if name == "package_extract_file":
            if vals[1].startswith("/dev/block/"):
                env["writes"].append(vals[1].rsplit("/", 1)[1])
            return "t"
        if name == "run_program":
            return env["run"](vals[1:])
        return "t"


def execute(script, mode, keep):
    env = {"ui": [], "writes": [], "files": {}, "installs": []}

    env["protected"] = []
    def run(argv):
        if argv and argv[0] == "/tmp/k4-rootfree-ota.sh":
            env["protected"].append(argv[1])
        if argv and argv[0] == "/tmp/k4-keep-kernel.sh":
            step = argv[1]
            if step == "preflight" and mode is not None:
                env["files"]["/tmp/k4-kernel-mode.prop"] = "mode=%s\n" % mode
            elif step == "probe":
                env["files"]["/tmp/k4-keep-kernel.prop"] = (
                    "keep=\nstate=own\nresult=\nfrom=installed\n" if mode == "own" else "keep=%s\nstate=%s\nresult=\n" % (keep, "selected" if keep else "none"))
            elif step == "install":
                env["installs"].append(argv[3])
                env["files"]["/tmp/k4-keep-kernel.prop"] = "keep=%s\nstate=selected\nresult=kept\n" % argv[3]
        return "0"

    env["run"] = run
    try:
        Edify(tokens(script), env).seq({None})()
        env["end"] = "completed"
    except Abort as e:
        env["end"] = "aborted: " + str(e)
    return env


def main():
    fails = 0

    def eq(name, got, want):
        nonlocal fails
        if got == want:
            print("PASS", name)
        else:
            fails += 1
            print("FAIL %s: expected %r, got %r" % (name, want, got))

    with tempfile.TemporaryDirectory() as d:
        for rootfree in ("0", "1"):
            tmp = pathlib.Path(d) / rootfree
            tmp.mkdir()
            script = render(tmp, rootfree)
            tag = "rootfree build" if rootfree == "1" else "build"
            gate = re.search(r"^OWN_GATE='(.*)'$", (KSEL / "twrp/keep-kernel.sh").read_text(), re.M).group(1)
            eq(tag + ": carries the guard keep-kernel.sh looks for", gate in script, True)
            r = execute(script, "board54", "6.12")
            eq(tag + " early board bypasses every default write",
               (r["end"], r["writes"], r["installs"], r["protected"]),
               ("completed", [], [], ["prepare54", "write54"]))
            r = execute(script, "own", "")
            eq(tag + ": own: completes", r["end"], "completed")
            eq(tag + ": own: no image written", r["writes"], [])
            eq(tag + ": own: no kernel installed", r["installs"], [])
            r = execute(script, "legacy", "6.12")
            eq(tag + ": ours picked: completes", r["end"], "completed")
            eq(tag + ": ours picked: images written", sorted(r["writes"]), ["boot", "dtbo", "vendor_boot"])
            eq(tag + ": ours picked: installed", r["installs"], ["6.12"])
            r = execute(script, "legacy", "")
            eq(tag + ": default: images written", sorted(r["writes"]), ["boot", "dtbo", "vendor_boot"])
            r = execute(script, None, "")
            eq(tag + " missing mode stops before any write",
               (r["end"].startswith("aborted"), r["writes"]), (True, []))
            if rootfree == "1":
                r = execute(script, "rootfree", "6.12")
                eq(tag + " protected 5.4 still uses its journal",
                   (r["end"], r["writes"], r["protected"]),
                   ("completed", [], ["prepare", "write"]))
    print("%s" % ("all passed" if not fails else "%d failed" % fails))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
