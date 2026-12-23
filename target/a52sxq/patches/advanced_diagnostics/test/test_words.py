#!/usr/bin/env python3
"""Every word a report writer can emit passes both filters: Settings (K4Report) and the PC reader.

The words come from the writers' source, so a new one cannot be forgotten: each string literal there
must be a key, a value, or be named in OTHER below. Then K4Report's own filter code runs on every
call's key with its values, and the PC reader reads the same lines. K4_SRC runs an older tree.
"""
import os
import re
import sys
import tempfile
from pathlib import Path

import limits

ROOT = Path(__file__).resolve().parents[1]
SRC = Path(os.environ.get('K4_SRC', ROOT/'src'))
UI, SETTINGS = SRC/'ui', SRC/'settings'
sys.path.insert(0, os.environ.get('K4_HUB', str(Path.home()/'agents/hub')))
import k4_diagnostics as reader  # noqa: E402

# No timeline writers: views and traces, the rule engine, the on-disk ring.
NOT_WRITERS = {'History', 'Geometry', 'K4Catalog', 'K4Rules', 'K4Trace', 'K4Diagnostics', 'K4Persist'}
# Literals that are no timeline word: Android names, provider calls, bundle keys, pieces of a key.
OTHER = set('''
    android package clear enabled events events_lost events_previous events_previous_start rules
    rules_lost snapshot start stop tick previous k4_diagnostics k4events export_wifi_fw export_wifi_dp
    auto_adjust_touch peak_refresh_rate plugged state wifi_state entering leaving lab_boot lab_radios
    completed started restarted
    _loss cause_ off_ radio svc ps rej pdn rat vrat
    slot_used slot_boot slot_done phone _on wifi_on
    off_elapsed_ms off_uptime_ms off_suspend_ms off_watch
    since reason reason_ mo_ mo_more_ modem_restart radio_held radio_power_off sim_card_error sim_card_state
    sim_slot_count sim_count_unreadable ril_unsol_modem_restart
    sig data_network available level_ _rat_ mo_more_ mo_sig
    _ago_ card_swap cause count_ cp_ k4radio log_card log_held log_radio log_sim_error modem_
'''.split())
# Kept in memory by K4Moments, never a timeline line of their own (test_network checks).
MOMENT_ONLY = {'sig0', 'sig1'}
# Values that reach a call through a variable: where the code that makes them is.
MADE = {
    'wifi_fw': [('K4Network', 'fwState')], 'wifi_dp': [('K4Network', 'dpState')],
    'wifi_valid': [('K4Network', 'validity')], 'default_net': [('K4Network', 'transport')],
    'standby_why': [('K4Watch', r'reasons = \{[^}]*\}'), ('K4Watch', r'String why = [^;]*;')],
    'standby': [('K4Watch', r'String verdict = [^;]*;'), ('K4Watch', r'verdict = "none"[^;]*;')],
    'data_flow': [('K4Flow', r'String value = [^;]*;')],
    'sim_boot': [('K4SimBoot', r'return missing != 0 [^;]*;')],
    'drain': [('K4Discharge', r'verdict = \(startCharge[^;]*;'), ('K4Discharge', r'verdict = UNKNOWN;')],
    'wifi_off': [('K4Network', r'return "bad";')],
}


def strip(text):
    return re.sub(r'(?m)//.*$', '', re.sub(r'/\*.*?\*/', '', text, flags=re.S))


def block(text, at):
    """From `at` to the brace that closes its first opening brace."""
    depth, i = 0, text.index('{', at)
    while True:
        depth += {'{': 1, '}': -1}.get(text[i], 0)
        if not depth:
            return text[at:i+1]
        i += 1


def literals(text):
    return re.findall(r'"([a-z0-9_]{1,24})"', text)


def made(sources, name, where):
    text = sources[name]
    if where.isidentifier():
        body = block(text, re.search(r'static String '+where+r'\(', text).start())
        found = []
        for line in body.splitlines():
            if 'return' in line:
                found += literals(line[line.index('return'):])
            if 'return raw;' in line:
                found += literals(line)
        return found
    match = re.search(where, text)
    assert match, (name, where)
    # A literal compared with is not a value.
    return literals(re.sub(r'"[^"]*"\.equals\(', '', match[0]))


def calls(text):
    for match in re.finditer(r'\b(?:send|change|emit|event|accept)\(\s*(?=")', text):
        depth, i, quoted, cut = 1, match.end(), False, None
        while depth:
            char = text[i]
            if quoted:
                i += char == '\\'
                quoted = char != '"'
            elif char == '"':
                quoted = True
            elif char in '([{':
                depth += 1
            elif char in ')]}':
                depth -= 1
            elif char == ',' and depth == 1 and cut is None:
                cut = i
            i += 1
        if cut is not None:
            yield text[match.end():cut].strip(), text[cut+1:i-1]


def writers():
    sources = {p.stem: strip(p.read_text()) for p in sorted(UI.glob('*.java')) if p.stem not in NOT_WRITERS}
    pairs, words = {}, {}
    for name, text in sources.items():
        for word in literals(text):
            words.setdefault(word, name)
        for first, rest in calls(text):
            exact = re.fullmatch(r'"([a-z0-9_]+)"', first)
            slotted = re.fullmatch(r'"([a-z]+)"\s*\+\s*(?:index|slot)', first)
            if not exact and not slotted:
                continue   # "off_"+key: counts of keys already here
            rest = re.sub(r'"[^"]*"\.equals\(|\b(?:get|getOrDefault|hasExtra|getBooleanExtra|getIntExtra|'
                          r'getStringExtra|get\w*Property)\(\s*"[^"]*"', '', rest)
            for key in ([exact[1]] if exact else [slotted[1]+s for s in '01']):
                if key in MOMENT_ONLY:
                    continue
                if key.startswith('off_'):
                    pairs.setdefault(key, {'1'})   # a count or a duration
                    continue
                values = literals(rest)+(['unknown'] if 'UNKNOWN' in rest else [])
                pairs.setdefault(key, set()).update(values)
    # A number, not a word: the recorder and the export take digits for these keys.
    for key in ('drain_s', 'drain_q0', 'drain_q1', 'drain_c0', 'drain_c1'):
        if key in pairs:
            pairs[key].add('600')
    for key, places in MADE.items():
        if key in pairs:
            for name, where in places:
                pairs[key].update(made(sources, name, where))
    return sources, pairs, words


def export_filter(lines):
    """K4Report's own timeline code on these lines; the lines it keeps."""
    report = (SETTINGS/'K4Report.java').read_text()
    patterns = ''.join(re.findall(r'    private static final Pattern EVENT_(?:KEY|VALUE) = .*?;\n', report, re.S))
    methods = ''
    for head in ('private static String timeline(', 'private static boolean known(',
                 'private static boolean plain('):
        if head in report:
            methods += block(report, report.index(head))+'\n'
    old = 'boolean rules, StringBuilder kept' not in methods
    test = ('timeline(line+"\\n",false).equals("received")' if old else 'known(line,false)')
    constant = 'private static final String UNKNOWN="unavailable";'
    with tempfile.TemporaryDirectory() as temp:
        trial = Path(temp)/'Trial.java'
        imports = 'import com.android.systemui.k4.K4Words;\n' if (SRC/'shared').is_dir() else ''
        boot = ('static boolean boot(String l){return plain(l,true);}' if 'plain(String line' in methods else
                'static boolean boot(String line){return line.startsWith("reset_cause=")'
                '?line.matches("reset_cause=[a-zA-Z0-9_,:.=()-]+"):line.matches("[a-z0-9_]+=[a-zA-Z0-9._,:@=-]+");}')
        trial.write_text('import java.util.regex.Pattern;\nimport java.nio.file.*;\n'+imports+
                         'public class Trial{\nstatic class K4RuleIds{static boolean valid(String s){return true;}}\n'+constant+patterns+methods+boot+
                         'public static void main(String[] a)throws Exception{'
                         'for(String line:Files.readAllLines(Paths.get(a[0]))){'
                         'boolean ok=line.startsWith("B")?boot(line.substring(1)):'+test+';'
                         'if(ok)System.out.println(line);}}}')
        data = Path(temp)/'lines'
        data.write_text(''.join(line+'\n' for line in lines))
        extra = ['-sourcepath', SRC/'shared', '-implicit:none'] if imports else []
        limits.run(['javac', '--release', '11', *extra, '-d', temp, trial], check=True)
        return limits.run(['java', '-cp', temp, 'Trial', data], check=True,
                          capture_output=True, text=True).stdout.splitlines()


def cooked_cause(raw):
    """K4BootEvidence's reset_cause for what k4_reset_reason leaves in the property."""
    with tempfile.TemporaryDirectory() as temp:
        trial = Path(temp)/'Cause.java'
        trial.write_text('package com.samsung.android.settings.extended.ui;\npublic class Cause{'
                         'public static void main(String[] a){System.out.println(K4BootEvidence.cause(a[0]));}}')
        limits.run(['javac', '--release', '11', '-d', temp, trial, SETTINGS/'K4BootEvidence.java'], check=True)
        return limits.run(['java', '-cp', temp, 'com.samsung.android.settings.extended.ui.Cause', raw],
                          check=True, capture_output=True, text=True).stdout.strip()


def reader_refuses(key, value):
    gaps, unknown, detail = set(), {'events': set(), 'members': set()}, {}
    from collections import Counter, defaultdict
    detail = defaultdict(set)
    reader.timeline({'events.txt': [f'1\t{key}\t{value}\tunknown']}, Counter(), Counter(),
                    gaps, {}, [], unknown, detail)
    return 'unsupported event' in gaps or key in unknown['events']


def moments(sources):
    """K4Moments writes through record() with built keys and values; every form is listed here."""
    ages = ('_ago_0', '_ago_9999999')

    def aged(*words):
        return {word+age for word in words for age in ages}

    text = sources['K4Moments']
    radio = strip((SETTINGS/'K4Radio.java').read_text())
    # K4Moments forwards every cp_* and modem_* label.
    modem = set(re.findall(r'"((?:cp_|modem_)[a-z_]*)"\}', radio))
    assert {'cp_reset_by_network', 'modem_crash'} <= modem, 'the label table moved'
    pairs = {'log_read': {'ok', 'unavailable', 'cut', 'skipped'}, 'log_rild': {'changed', 'same'},
             'log_sim_slots': aged('count_0', 'count_2'), 'log_radio_off': aged('reason_3', 'reason_999999'),
             'log_modem': aged('modem_restart', 'card_swap', 'sim_count_unreadable', *modem)}
    for slot in '01':
        pairs.update({'mo_sim'+slot: {'present', 'absent'}, 'mo_svc'+slot: {'in', 'out', 'emergency', 'off'},
                      'mo_radio'+slot: {'on', 'off', 'unavailable'},
                      'mo_rej'+slot: {'none', 'denied', 'cause_15', 'cause_999999'},
                      'log_sim_error'+slot: aged('cause_6', 'cause_999999'),
                      'log_card'+slot: aged('present', 'absent', 'error'),
                      'log_radio_off'+slot: aged('reason_3'), 'log_held'+slot: aged('reason_13'),
                      'log_radio'+slot: aged('on', 'off', 'unavailable')})
    levels = {f'level_{level}{age}_rat_{rat}' for level in '04' for age in ages for rat in ('2g', '5g', 'unknown')}
    for slot in ('0', '1'):
        pairs.update({'mo_sig'+slot: levels | {'level_unknown_rat_4g'}})
    for slot in ('', '0', '1'):
        pairs.update({'mo_data'+slot: {'disconnected', 'connected', 'wifi', 'call', 'after_call'}, 'mo_cause'+slot: {'cause_999999'}})
    for name in ['data', 'data0', 'data1'] + [kind+slot for kind in ('sim', 'svc', 'radio', 'rej') for slot in '01']:
        pairs['mo_more_'+name] = {'count_1', 'count_999999_ago_9999999'}
    for prefix in re.findall(r'host\.record\("([a-z_]+)"', text):
        assert any(key.startswith(prefix) for key in pairs), f'K4Moments writes an unlisted key {prefix}'
    return pairs


def main():
    sources, pairs, words = writers()
    bad = []
    if 'K4Moments' in sources:
        pairs.update(moments(sources))
    lines = [f'1\t{key}\t{value}\tunknown' for key, values in sorted(pairs.items()) for value in sorted(values)]
    kept = set(export_filter(lines))
    for line in lines:
        _, key, value, _ = line.split('\t')
        if line not in kept:
            bad.append(f'Settings export drops {key}={value}')
        if reader_refuses(key, value):
            bad.append(f'PC reader refuses {key}={value}')
    # The recorder's own lists, and every literal nobody has classified.
    shared = SRC/'shared/com/android/systemui/k4/K4Words.java'
    events = (UI/'K4Events.java').read_text()
    if shared.is_file():
        for name in ('KEY', 'VALUE'):
            assert f'Pattern.compile(K4Words.{name})' in events, 'the recorder must use the shared list'
        text = shared.read_text()
        lists = {name: re.compile(''.join(re.findall(r'"([^"]*)"', body)))
                 for name, body in re.findall(r'String (\w+) = (.*?);', text, re.S)}
        for word, name in sorted(words.items()):
            if word not in OTHER and not any(p.fullmatch(word) for p in lists.values()):
                bad.append(f'{name}.java: "{word}" is in no word list')
        for key in pairs:
            if not lists['KEY'].fullmatch(key.removeprefix('off_')) and not lists['SCOPE_KEYS'].fullmatch(key) \
                    and not lists['COUNT_KEYS'].fullmatch(key):
                bad.append(f'recorder drops the key {key}')
    # Fields of boot.txt and state.txt, and the reset cause as the phone rewrites it.
    for stem, source in (('K4State', 'state'), ('K4Wifi', 'state'), ('K4BootEvidence', 'boot'), ('K4Boot', 'boot')):
        if not (SETTINGS/(stem+'.java')).is_file():
            continue
        text = strip((SETTINGS/(stem+'.java')).read_text())
        fields = re.findall(r'(?:put\(out,\s*|append\()"([a-z0-9_]+)=?"(?=,|\)\.append)|append\("([a-z0-9_]+)=', text)
        for key in sorted({a or b for a, b in fields}):
            if key.endswith('_') or key in ('capture', 'releases'):
                continue
            if key not in reader.KNOWN_KEYS[source]:
                bad.append(f'PC reader does not know {source}.txt {key} ({stem})')
    value = cooked_cause('rwc=20 new=1 Watchdog Reset (AOP ARC TIMEOUT)|SECURE_WATCHDOG|none')
    line = 'Breset_cause='+value
    gaps = set()
    shown = reader.restart_evidence({'reset_cause': value}, gaps)
    if line not in export_filter([line]) or gaps or not any('AOP_ARC' in row for row in shown):
        bad.append(f'a reset cause with parentheses is lost: reset_cause={value}')
    if bad:
        sys.exit('\n'.join(bad))
    print(f'words: {len(pairs)} keys, {len(lines)} key=value lines, {len(words)} literals; all pass')


if __name__ == '__main__':
    main()
