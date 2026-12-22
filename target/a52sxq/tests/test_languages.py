#!/usr/bin/env python3
"""No language of the port is left half done. usage: test_languages.py [repo root]

(a) Every choice by language code in our Java sources covers every language: a switch, or two or more
    "xx".equals(...) comparisons in one file.
(b) Every resource folder of ours with two or more of the languages has all of them, each with every English
    key and the English placeholders. The languages are LANGS of settings_locales/test/keys.py, the only list;
    values-es-rES counts as es. SecSettings is one folder here: the shared res, the settings_locales res and the
    strings the scripts add (read by keys.py) end up in one APK.
"""
import re
import sys
import xml.etree.ElementTree as ET
from pathlib import Path

repo = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parents[3]).resolve()
sys.dont_write_bytecode = True
sys.path.insert(0, str(repo / 'target/a52sxq/patches/settings_locales/test'))
import keys

LANGS = keys.LANGS
TOPS = ('target/a52sxq/patches', 'unica')
SKIP = {'test', 'tests', 'stubs'}
SECSETTINGS_OWN = 'target/a52sxq/patches/settings_locales/res'

# Exceptions, each by name with its reason. An entry that no longer matches anything fails the check.
JAVA_EXEMPT = {}  # file: reason
RES_EXEMPT = {}   # (res folder, language, key): reason

problems, used = [], set()


def ours(path):
    return not SKIP & set(path.relative_to(repo).parts[:-1])


# ---- (a) Java ----------------------------------------------------------------------------------------------------------
TOKEN = re.compile(r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])*\'', re.S)


def clean(source):
    """Drop comments; keep strings, with their braces and brackets blanked so that blocks can be matched."""
    def one(m):
        token = m.group()
        if token.startswith('/'):
            return '\n' * token.count('\n') or ' '
        return token[0] + re.sub(r'[{}()]', '_', token[1:-1]) + token[-1]
    return TOKEN.sub(one, source)


def closing(text, start):
    pair = {'(': ')', '{': '}'}[text[start]]
    depth = 0
    for i in range(start, len(text)):
        depth += (text[i] == text[start]) - (text[i] == pair)
        if not depth:
            return i
    raise ValueError('unbalanced ' + text[start])


def switches(code):
    for m in re.finditer(r'\bswitch\s*\(', code):
        end = closing(code, m.end() - 1)
        brace = code.index('{', end)
        body = code[brace + 1:closing(code, brace)]
        while True:  # the labels of a nested switch are its own
            inner = re.search(r'\bswitch\s*\(', body)
            if not inner:
                break
            open_ = body.index('{', closing(body, inner.end() - 1))
            body = body[:inner.start()] + body[closing(body, open_) + 1:]
        labels = set()
        for case in re.finditer(r'\bcase\s+((?:"[^"\n]*"\s*,?\s*)+)(?::|->)', body):
            labels.update(re.findall(r'"([^"]*)"', case.group(1)))
        yield code.count('\n', 0, m.start()) + 1, code[m.end():end], labels


java_hits = 0
for top in TOPS:
    for path in sorted((repo / top).rglob('*.java')):
        if not ours(path):
            continue
        rel = path.relative_to(repo).as_posix()
        code = clean(path.read_text())
        found = []
        for line, expression, labels in switches(code):
            named = re.search(r'getLanguage|(?i:\blang|\blocale)', expression)
            if len(labels & set(LANGS)) >= 2 or (named and (labels & set(LANGS) or 'getLanguage' in expression)):
                java_hits += 1
                found.append(('%s:%d: switch (%s)' % (rel, line, expression.strip()), set(LANGS) - labels))
        compared = set(re.findall(r'"(\w\w)"\s*\.equals(?:IgnoreCase)?\s*\(', code))
        compared |= set(re.findall(r'\.(?:equals(?:IgnoreCase)?|startsWith)\s*\(\s*"(\w\w)"', code))
        if len(compared & set(LANGS)) >= 2:
            java_hits += 1
            found.append(('%s: language comparisons' % rel, set(LANGS) - compared))
        for where, missing in found:
            if not missing:
                continue
            if rel in JAVA_EXEMPT:
                used.add(rel)
            else:
                problems.append('%s lacks %s' % (where, ' '.join(sorted(missing))))


# ---- (b) resources -----------------------------------------------------------------------------------------------------
FOLDER = re.compile(r'values(?:-([a-z]{2,3})(-r[A-Z]{2})?)?$')
PLACEHOLDER = re.compile(r'%(?:%|(?:\d+\$)?[-#+,(]*\d*(?:\.\d+)?[a-zA-Z])')


def signature(texts):
    return sorted(p for t in texts for p in PLACEHOLDER.findall(t))


def read(folder):
    """{key: (kind, [texts])} of one values folder."""
    out = {}
    for path in sorted(folder.glob('*.xml')):
        for node in ET.parse(path).getroot():
            if node.tag not in ('string', 'string-array', 'plurals') or node.get('translatable') == 'false':
                continue
            if node.tag == 'string':
                texts = [''.join(node.itertext())]
            elif node.tag == 'plurals':  # quantities differ by language: compare the "other" form
                texts = [''.join(i.itertext()) for i in node if i.get('quantity') == 'other']
            else:
                texts = [''.join(i.itertext()) for i in node]
            out[node.get('name')] = (node.tag, texts)
    return out


folders = {}  # res folder -> {language or '': {region or '': values folder}}
for top in TOPS:
    for path in sorted((repo / top).rglob('values*')):
        m = FOLDER.match(path.name)
        if m and path.is_dir() and ours(path):
            res = path.parent.relative_to(repo).as_posix()
            folders.setdefault(res, {}).setdefault(m[1] or '', {})[m[2] or ''] = path

# SecSettings: one group. keys.py supplies the English texts and what is never translated.
defaults, arrays, translated, unknown = keys.collect(repo)
SHARED = keys.SHARED.rstrip('/')
own = folders.pop(SECSETTINGS_OWN)
shared = folders.pop(SHARED)
merged = {lang: {r: [p] for r, p in shared.get(lang, {}).items()} for lang in LANGS}
for lang in LANGS:
    for region, path in own.get(lang, {}).items():
        merged[lang].setdefault(region, []).append(path)
elsewhere = set()  # keys of SecSettings that another res folder defines and is checked on its own
for res, installed in keys.XML_DIRS.items():
    if installed and res != SHARED and res in folders:
        elsewhere |= set(read(folders[res][''].get('')))


def check(res, english, available, never=(), supplied={}):
    """english: {key: (kind, texts)}; available: {language: {region: [values folders]}};
    supplied: {language: keys a script writes into that language}."""
    english = {k: v for k, v in english.items()
               if k not in never and not (v[1] and all(t.startswith('@') for t in v[1]))}
    for lang in LANGS:
        regions = available.get(lang)
        if not regions:
            problems.append('%s: no %s (%d English keys)' % (res, lang, len(english)))
            continue
        read_ = {r: {k: v for p in paths for k, v in read(p).items()} for r, paths in regions.items()}
        # With a base folder, a region folder only overrides it. Without one, each region must be complete.
        base = read_.get('')
        for region, strings in sorted(read_.items()):
            name = lang + region
            if base is not None and region:
                strings = {**base, **strings}

            def report(key, what):
                if (res, name, key) in RES_EXEMPT:
                    used.add((res, name, key))
                else:
                    problems.append('%s: %s %s: %s' % (res, name, key, what))

            for key, (kind, texts) in sorted(english.items()):
                if key not in strings:
                    if key not in supplied.get(lang, ()):
                        report(key, 'missing')
                elif strings[key][0] != kind or (kind == 'string-array' and len(strings[key][1]) != len(texts)):
                    report(key, 'other kind or length than English')
                elif signature(strings[key][1]) != signature(texts):
                    report(key, 'placeholders %s, English %s' % (signature(strings[key][1]), signature(texts)))
            for key in sorted(set(strings) - set(english) - set(never)):
                report(key, 'no English text')


res_checked = []
for res, available in sorted(folders.items()):
    if len(set(available) & set(LANGS)) < 2:
        continue
    res_checked.append(res)
    if '' not in available:
        problems.append('%s: no English values folder' % res)
        continue
    check(res, read(available['']['']), {l: {r: [p] for r, p in v.items()} for l, v in available.items()})

english = {k: ('string', [v]) for k, v in defaults.items()}
english.update({k: ('string-array', list(v)) for k, v in arrays.items()})
# What a script translates itself (keys.py) is in that language without a folder here.
group = 'SecSettings (shared res, settings_locales, script strings)'
res_checked.append(group)
check(group, english, merged, never=set(keys.EXEMPT) | elsewhere, supplied=translated)

stale = (set(JAVA_EXEMPT) | set(RES_EXEMPT)) - used
problems += ['stale exception: %s' % (s,) for s in sorted(stale, key=str)]
for p in problems:
    print(p)
print('languages %s: %d Java choices, %d resource folders, %d problems'
      % (' '.join(LANGS), java_hits, len(res_checked), len(problems)))
for res in res_checked:
    print('  checked %s' % res)
sys.exit(1 if problems else 0)
