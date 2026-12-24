"""Every string resource that our modules add to SecSettings, read from the sources of target/a52sxq and unica.

defaults: {name: English text}; arrays: {name: [English items]}; translated: {lang: names another module translates}.
A new writer of string resources, or a new resource file, stops the check until it is listed below.
"""
import ast, re
import xml.etree.ElementTree as ET
from pathlib import Path

LANGS = ('tr', 'ja', 'ar', 'de', 'ru', 'es', 'fr')
# Also translated here, but a text added later may stay English until someone translates it (run.sh counts them).
PARTIAL = ('in', 'it', 'pl', 'pt-rBR', 'ro', 'hu', 'cs', 'zh-rCN', 'uk', 'vi', 'hi', 'zh-rTW', 'zh-rHK', 'pt-rPT', 'bg', 'el', 'sr', 'b+sr+Latn', 'th', 'fa', 'bs', 'mk-rMK', 'sq-rAL', 'az-rAZ', 'be-rBY', 'uz-rUZ', 'mr-rIN', 'et-rEE', 'nl', 'sv', 'da', 'fi', 'nb', 'ko', 'hr', 'sk', 'sl', 'lt', 'lv')
ME = 'target/a52sxq/patches/settings_locales/'
P = 'target/a52sxq/patches/'
SHARED = 'unica/mods/settings/SecSettings.apk/res/'

# Never translated, one reason per key.
EXEMPT = {
    'menu_key_sec_ext_top_settings': 'preference key that the code compares, not a text',
    'keywords_sec_ext_settings': 'search keywords made of product names only',
    'sec_ext_gpu_driver_values': 'driver ids written to a property',
    'sec_ext_screen_resolution_hd': 'the name HD+ is the same in every language',
    'sec_ext_screen_resolution_low': 'the name 540p is the same in every language',
    'sec_ext_screen_resolution_entry': 'only a number format: name (width x height)',
    'sec_ext_home_depth_clock_position_values': 'stored values of the list, not shown',
    'sec_ext_home_depth_clock_color_values': 'stored values of the list, not shown',
}

# Translations that read like the English text on purpose: names, loanwords, pure formats.
SAME_AS_ENGLISH = {
    'sec_ext_abyss_enabled_title': LANGS + PARTIAL,
    'sec_ext_pif_title': LANGS + PARTIAL,
    'sec_ext_kernel_running': LANGS + PARTIAL,
    'sec_ext_category_experimental': ('es', 'pt-rBR', 'ro', 'pt-rPT'),
    'sec_ext_category_kernel': ('de', 'es', 'in', 'it', 'pt-rBR', 'hu', 'vi', 'pt-rPT', 'el', 'et-rEE', 'nl', 'sv', 'da', 'hr'),
    'sec_ext_gpu_driver_failed_button': ('de', 'fr', 'in', 'ja', 'it', 'pl', 'pt-rBR', 'ro', 'hu', 'cs', 'vi', 'pt-rPT', 'bg', 'el', 'sr', 'b+sr+Latn', 'az-rAZ', 'uz-rUZ', 'et-rEE', 'nl', 'sv', 'da', 'fi', 'nb', 'sk'),
    'sec_ext_gpu_driver_label_vendor': ('de', 'it', 'nl'),
    'sec_ext_gpu_driver_module_name': ('fr', 'nl'),
    'sec_ext_kbhealth_warning_title': ('fr',),
    'sec_ext_kernel_list_title': ('de', 'in', 'it', 'pt-rBR', 'hu', 'vi', 'pt-rPT', 'el', 'et-rEE', 'nl', 'sv', 'da', 'hr'),
    'sec_ext_kernel_ok': ('de', 'fr', 'in', 'ja', 'it', 'pl', 'pt-rBR', 'ro', 'hu', 'cs', 'vi', 'pt-rPT', 'bg', 'el', 'sr', 'b+sr+Latn', 'az-rAZ', 'uz-rUZ', 'et-rEE', 'nl', 'sv', 'da', 'fi', 'nb', 'sk'),
    'sec_ext_slim_recents_panel_category': ('es', 'in', 'tr', 'pl', 'hu', 'cs', 'b+sr+Latn', 'bs', 'az-rAZ', 'uz-rUZ', 'sv', 'da', 'nb', 'sk'),
    'sec_ext_slim_recents_tips_title': ('in', 'nl', 'sv', 'da', 'nb'),
    'sec_ext_gpu_driver_add_later': ('nl',),
}

# Scripts that write SecSettings strings: the variables that hold them.
WRITERS = {
    P + 'abyss/settings_entry.sh': ('STRINGS',),
    P + 'advanced_diagnostics/apply.py': ('ENTRY_STRINGS',),
    P + 'aod_brightness_slider/customize.sh': ('STRINGS', 'ARRAYS'),
    P + 'hdr_brightness_toggle/customize.sh': ('STRINGS',),
    P + 'hfr/customize.sh': ('STRINGS', 'ARRAYS'),
    P + 'home_depth_clock/settings.sh': ('STRINGS', 'ARRAYS'),
    P + 'launch_tuning/settings.sh': ('STRINGS',),
    P + 'pure_black_theme/customize.sh': ('STRINGS',),
    P + 'qs_ichthys_style/settings.sh': ('STRINGS',),
    P + 'lockscreen_shortcut_corners/settings.sh': ('STRINGS',),
    P + 'recents_style/settings.sh': ('STRINGS',),
    P + 'volume_ichthys/settings.sh': ('STRINGS',),
}
# Scripts that mention SecSettings and string resources but add none to it.
NOT_WRITERS = {
    P + 'a52s_hw_features/customize.sh': 'edits SystemUI strings and SecSettings bools',
    P + 'settings_search_reindex/customize.sh': 'only extends the stock English keywords_sec_high_refresh_rate',
    P + 'wireless_dex/customize.sh': 'edits a SystemUI tile list',
    P + 'volume_ichthys/customize.sh': 'checks SystemUI strings',
    P + 'qs_ichthys_style/customize.sh': 'checks SystemUI strings',
    P + 'quick_panel_page/settings.sh': 'checks strings of the panel and of Samsung, adds none',
}
# Resource files with strings, per module: True = installed into SecSettings.
XML_DIRS = {
    SHARED[:-1]: True,
    P + 'factory_reset/res': True,
    P + 'abyss/app/res': False,       # the Abyss app's own APK
    P + 'ota_updater/res': False,     # the updater's own APK
    'unica/mods/setupwizard/SecSetupWizard_Global.apk/res': False,
    P + 'bixby_training_et/res': False,  # the Bixby voice training app's own resources
}
WRITES = re.compile(r'<string(-array)?[ >]|<plurals|(strings|arrays)\.xml')


def heredocs(path, text):
    if path.suffix == '.py':
        return [text]
    return [m.group(2) for m in re.finditer(r"<<-?\s*\\?['\"]?(\w*PY\w*)['\"]?[^\n]*\n(.*?)\n\1$", text, re.M | re.S)]


def variables(codes, wanted, context):
    """Run only the assignments that build the wanted tables."""
    found = {}
    for code in codes:
        env = {}
        for node in ast.parse(code).body:
            if isinstance(node, ast.Assign) and all(isinstance(t, ast.Name) for t in node.targets):
                names = [t.id for t in node.targets]
                try:
                    exec(compile(ast.Module([node], []), context, 'exec'), env)
                except Exception as error:
                    assert not set(names) & set(wanted), (context, names, error)
                    continue
                for name in set(names) & set(wanted):
                    found[name] = env[name]
    assert set(found) == set(wanted), (context, 'string table missing', set(wanted) - set(found))
    return found


def add(table, name, value):
    assert table.setdefault(name, value) == value, ('one key, two English texts', name, table[name], value)


def hfr_labels(text):
    # The delay list is computed from the choices at build time.
    choices = re.search(r'^ADAPTIVE_IDLE_CHOICES_MS="([0-9 ]+)"', text, re.M).group(1).split()
    return [('%g second' % (int(c) / 1000)) + ('' if c == '1000' else 's') for c in choices]


def collect(repo):
    repo = Path(repo)
    defaults, arrays = {}, {}
    translated = {lang: set() for lang in LANGS + PARTIAL}
    seen_writers, seen_dirs, references = set(), set(), {}
    for top in ('target/a52sxq', 'unica'):
        for path in sorted((repo / top).rglob('*')):
            rel = path.relative_to(repo).as_posix()
            if not path.is_file() or '/test/' in rel or rel.startswith(ME) or path.suffix not in ('.sh', '.py', '.xml', '.patch'):
                continue
            text = path.read_text(errors='replace')
            for name in re.findall(r'@(?:string|array)/((?:sec_ext_|k4_|settings_aod_)\w+)', text):
                if '/abyss/app/' not in rel and '/ota_updater/' not in rel:
                    references.setdefault(name, rel)
            if path.suffix == '.patch':
                assert not re.search(r'^\+.*<string(-array)? name=', text, re.M), (rel, 'patch adds strings: extend keys.py')
            elif path.suffix == '.xml':
                match = re.match(r'(.*/res)/values(-[^/]+)?/[^/]+$', rel)
                if not match or not re.search(r'<string(-array)? ', text):
                    continue
                base, suffix = match.group(1), (match.group(2) or '')[1:]
                assert base in XML_DIRS, (rel, 'new string resource file: list it in keys.py')
                seen_dirs.add(base)
                if not XML_DIRS[base]:
                    continue
                for node in ET.fromstring(re.sub(r'<\?xml[^>]*\?>', '', text)):
                    if node.tag not in ('string', 'string-array'):
                        continue
                    name = node.attrib['name']
                    if suffix:
                        if suffix in translated:
                            translated[suffix].add(name)
                    elif node.tag == 'string':
                        add(defaults, name, ''.join(node.itertext()))
                    else:
                        add(arrays, name, [''.join(item.itertext()) for item in node])
            elif rel in WRITERS:
                seen_writers.add(rel)
                tables = variables(heredocs(path, text), [w for w in WRITERS[rel] if not (rel.startswith(P + 'hfr/') and w == 'ARRAYS')], rel)
                for name, value in tables.get('STRINGS', ()):
                    add(defaults, name, value)
                for suffix, (title, summary) in tables.get('ENTRY_STRINGS', {}).items():
                    for name, value in (('k4_diagnostics_title', title), ('k4_diagnostics_summary', summary)):
                        if suffix:
                            if suffix[1:] in translated:
                                translated[suffix[1:]].add(name)
                        else:
                            add(defaults, name, value)
                for item in tables.get('ARRAYS', ()):
                    if len(item) == 2 or item[0] == 'string-array':
                        add(arrays, item[-2], list(item[-1]))
                if rel.startswith(P + 'hfr/'):
                    assert '("string-array", "sec_ext_adaptive_delay_entries"' in text, 'hfr delay list moved'
                    add(arrays, 'sec_ext_adaptive_delay_entries', hfr_labels(text))
                # A literal element outside the tables would be missed: none is allowed.
                for name in re.findall(r'<string(?:-array)? name="(\w+)"', text):
                    assert name in defaults or name in arrays or name in ('summary_placeholder',), (rel, name, 'literal outside the tables')
            elif 'SecSettings' in text and WRITES.search(text):
                assert rel in NOT_WRITERS, (rel, 'new script with string resources: list it in keys.py')
    assert seen_writers == set(WRITERS), ('writer gone', set(WRITERS) - seen_writers)
    assert seen_dirs == set(XML_DIRS), ('resource dir gone', set(XML_DIRS) - seen_dirs)
    missing = {n: f for n, f in references.items()
               if not n.endswith('_') and n not in defaults and n not in arrays}
    for name, text in list(defaults.items()):
        if text.startswith('@string/'):
            del defaults[name]      # a reference: translated wherever its target is
    return defaults, arrays, translated, missing


def copies(repo, defaults):
    """Translations that are the English text although no list above says they may be."""
    found = []
    for top in ('target/a52sxq', 'unica'):
        for path in sorted((Path(repo) / top).rglob('res/values-*/*.xml')):
            lang = path.parent.name[7:]
            if lang not in LANGS + PARTIAL or '/abyss/' in path.as_posix():
                continue
            for node in ET.parse(path).getroot().findall('string'):
                name = node.get('name')
                if ''.join(node.itertext()) == defaults.get(name) and lang not in SAME_AS_ENGLISH.get(name, ()):
                    found.append((lang, name, 'same as English'))
    return found


# Java that puts text on a screen itself, not through string resources.
JAVA_UI = ('unica/mods/settings/src/com', P + 'quick_panel_page/src/com', P + 'advanced_diagnostics/src/settings')
QUOTED = r'"(?:\\.|[^"\\])*"'


def java_gaps(repo):
    """Hard-coded texts of our Java screens that stay English in one of LANGS."""
    repo, found = Path(repo), []
    for top in JAVA_UI:
        sources = sorted((repo / top).rglob('*.java'))
        assert sources, (top, 'Java moved')
        for path in sources:
            for line in path.read_text().splitlines():
                if re.search(r'\b(setTitle|setSummary|setText|setMessage|set\w+Button|makeText)\(', line):
                    if any(re.search(r'[A-Za-z]{2}', q.replace('\\n', '')) and not re.fullmatch(r'"[a-z0-9_]+"', q)
                           for q in re.findall(QUOTED, line)):
                        found.append((path.name, 'literal on screen', line.strip()))
    k4 = repo / P / 'advanced_diagnostics/src/settings'
    page, boot, report = [(k4 / ('K4%s.java' % n)).read_text() for n in ('DiagnosticsActivity', 'Boot', 'Report')]
    for name, text, method in (('K4DiagnosticsActivity', page, 'wording'), ('K4Boot', boot, 'reminderText')):
        body = re.search(r'String(?:\[\])? %s\(.*?\n    }' % method, text, re.S).group()
        cases = re.findall(r'case "([a-z]+)"', body)
        if sorted(cases) != sorted(LANGS):
            found.append((name, method, 'languages', cases))
    calls = re.findall(r'return wording\(\s*((?:%s[\s,+]*)+)\)' % QUOTED, page)
    assert len(calls) > 30, 'wording() calls moved'
    for call in calls:
        texts = [''.join(re.findall(QUOTED, t)) for t in re.findall(r'(?:%s(?:\s*\+\s*)?)+' % QUOTED, call)]
        assert len(texts) == len(LANGS) + 1, texts[0]
        found += [('K4DiagnosticsActivity', 'same as English', texts[0])] * texts[1:].count(texts[0])
    reminders = boot.split('reminderText(Context', 1)[1]
    english = set(re.findall(QUOTED, re.search(r'default: return new String\[\]{(.*?)};', reminders).group(1)))
    for lang, row in re.findall(r'case "([a-z]+)": return new String\[\]{(.*?)};', reminders):
        found += [('K4Boot', lang, 'same as English', t) for t in re.findall(QUOTED, row) if t in english]
    # The report's warnings are English; the page replaces each one it knows.
    notices = re.findall(r'notice\.append\((%s)\)' % QUOTED, report)
    assert notices, 'report notices moved'
    found += [('K4Report', 'notice without translation', n) for n in notices if '.replace(%s,' % n.replace('" ', '"') not in page]
    entry = (repo / P / 'advanced_diagnostics/apply.py').read_text()
    table = ast.literal_eval(re.search(r'^ENTRY_STRINGS=({.*?^})', entry, re.M | re.S).group(1))
    if sorted(table) != sorted([''] + ['-' + l for l in LANGS]):
        found.append(('apply.py', 'ENTRY_STRINGS', sorted(table)))
    return found


def required(defaults, arrays, translated):
    return {lang: (set(defaults) | set(arrays)) - set(EXEMPT) - translated[lang] for lang in LANGS + PARTIAL}


if __name__ == '__main__':
    d, a, t, missing = collect(Path(__file__).resolve().parents[5])
    assert not missing, missing
    print('settings keys collected: %d strings, %d arrays, %d languages, no undefined reference' % (len(d), len(a), len(t)))
