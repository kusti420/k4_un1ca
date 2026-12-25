#!/usr/bin/env python3
"""silent.py [--root DIR] [--list] [--write]: places in our own patches that swallow an error or fail without a word.
  java   a catch block that neither logs, rethrows, passes the exception on nor explains itself in a comment
  shell  `exit N` / `return N` (N > 0) with no message on the line or the three lines above it (scripts that run on the phone)
Known places are in silent.tsv (kind, file, text, count, verdict, reason; no verdict = nobody judged it yet). A new one, or one more of the same text, is a failure: exit 1.
--list prints all, --write renews silent.tsv after a review: it keeps the verdicts of places that are still there. Build scripts (customize.sh) are not read: they stop through ABORT."""
import argparse, collections, pathlib, re, sys
HERE = pathlib.Path(__file__).resolve().parent
SPEAKS = re.compile(r'\b(?:Log|Slog|Rlog|EventLog|Cause|System\.(?:out|err))\s*\.|\bthrow\b|\b(?:log|loge|logw|warn|error|fail|failed|report|note|trouble|say|toast|printStackTrace|addSuppressed)\w*\s*\(', re.I)
WORDS = re.compile(r'\b(?:log|echo|printf|say|die|fail|abort|note|warn|err|msg|ui_print|k4cause|refuse|report|logi|loge|logw|LOG\w*)\b|/dev/kmsg|>&2')
CATCH = re.compile(r'catch\s*\(\s*(?:final\s+)?[\w.|\s]+?\s+(\w+)\s*\)\s*\{')
STOP = re.compile(r'(?:^|[;&|{]|\bthen\b|\belse\b|\bdo\b)\s*(?:exit|return)\s+[1-9]\d*\b')


def block(s, i):
    depth = 1; j = i
    while j < len(s) and depth: depth += {'{': 1, '}': -1}.get(s[j], 0); j += 1
    return s[i:j - 1]


def java(text):
    for m in CATCH.finditer(text):
        body = block(text, m.end()); line = text.count('\n', 0, m.start()) + 1
        if SPEAKS.search(body) or '//' in body or '/*' in body or re.search(r'\b%s\b' % re.escape(m[1]), body): continue
        end = text.find('\n', m.end()); after = text[m.end() + len(body):end if end > 0 else None]
        if '//' in after: continue
        yield line, re.sub(r'\s+', ' ', m[0] + body + '}')[:160]


def shell(text):
    lines = text.split('\n')
    for n, l in enumerate(lines):
        code = l.split(' #')[0]
        if l.lstrip().startswith('#') or not STOP.search(code): continue
        if ' #' in l or any(WORDS.search(x) for x in lines[max(0, n - 3):n + 1]): continue
        yield n + 1, re.sub(r'\s+', ' ', code.strip())[:160]


def scan(root):
    for f in sorted(root.rglob('*')):
        rel = f.relative_to(root).as_posix()
        if not f.is_file() or re.search(r'(?:^|/)(?:tests?|stubs|aroma|webroot)/', rel) or f.name in ('customize.sh', 'build.sh') or f.stat().st_size > 2_000_000: continue
        if f.suffix == '.java': kind, find = 'java', java
        elif f.suffix in ('.sh', '') and (f.suffix or f.open('rb').read(40).startswith((b'#!/system/bin/sh', b'#!/sbin/sh'))): kind, find = 'shell', shell
        else: continue
        for line, text in find(f.read_text(errors='replace')): yield kind, rel, line, text


def main():
    p = argparse.ArgumentParser(); p.add_argument('--root', type=pathlib.Path, default=HERE.parents[1]); p.add_argument('--known', type=pathlib.Path, default=HERE / 'silent.tsv')
    p.add_argument('--list', action='store_true'); p.add_argument('--write', action='store_true'); o = p.parse_args()
    found = list(scan(o.root.resolve())); have = collections.Counter((k, f, t) for k, f, _, t in found); where = {(k, f, t): n for k, f, n, t in found}
    if o.list:
        for k, f, n, t in found: print('%s\t%s:%d\t%s' % (k, f, n, t))
    known, verdict = {}, {}
    for l in o.known.read_text().splitlines() if o.known.exists() else []:
        c = l.split('\t'); known[tuple(c[:3])] = int(c[3])
        if len(c) > 4: verdict[tuple(c[:3])] = c[4:]
    if o.write:
        # one more of a judged text was not judged: the verdict stays only when the number did not grow
        keep = {k: verdict[k] for k in have if k in verdict and have[k] <= known[k]}
        o.known.write_text(''.join('\t'.join([*k, str(n), *keep.get(k, [])]) + '\n' for k, n in sorted(have.items())))
        print('written %d, unjudged %d' % (sum(have.values()), sum(n for k, n in have.items() if k not in keep))); return 0
    if not found: print('NOT TESTED: nothing was read below %s' % o.root); return 2
    new = [(k, n - known.get(k, 0)) for k, n in have.items() if n > known.get(k, 0)]
    for (k, f, t), n in new: print('PROBLEM new silent failure (%s) %s:%d x%d  %s' % (k, f, where[k, f, t], n, t))
    print('silent places: %d in %d files, unjudged: %d, new: %d' % (len(found), len({f for _, f, _, _ in found}), sum(n for k, n in have.items() if k not in verdict), len(new)))
    return 1 if new else 0


if __name__ == '__main__': sys.exit(main())
