"""Offline K4 device comparison. python3 triage.py REPORT.zip [--lab broken=LAB.zip ...]

Each lab label is supplied by the operator. No serial lookup or inference from a ZIP.
Exit 0 for parsed device sections, 2 for incomplete or rejected input.
This reads only summary.txt and optional boot.txt, never other histories or traces.
"""
import io
import re
import stat
import struct
import sys
import zipfile
import zlib
from pathlib import Path

LABELS = {'broken', 'white', 'd6a3t'}
FILES = {'summary.txt', 'what_happened.txt', 'paths.txt', 'boot.txt', 'state.txt', 'events.txt', 'rules.txt',
         'systemui.txt', 'incident.txt', 'events_previous.txt', 'radio.txt', 'anr.txt'}
LIMIT = 20_000_000
# Fields of older builds, still in their reports. param_byte0 was always unknown: Settings may not read that partition.
RETIRED = {'param_byte0': re.compile('[0-9]{1,3}', re.ASCII)}


def schema():
    rules = {}
    for line in Path(__file__).with_name('device.tsv').read_text('ascii').splitlines():
        if not line or line.startswith('#'):
            continue
        key, pattern = line.split('\t')
        if not re.fullmatch('[a-z][a-z0-9_]*', key) or key in rules:
            raise ValueError
        rules[key] = re.compile(pattern, re.ASCII)
    if not rules:
        raise ValueError
    return rules


def section(lines, prefix, rules):
    result, current, rules = {}, rules, {**rules, **RETIRED}
    for line in lines:
        if not line.lstrip().startswith(prefix):
            continue
        key, _, value = line.removeprefix(prefix).partition('=')
        if key in result or key not in rules or not value or len(value) > 96:
            raise ValueError
        if value != 'unknown' and not rules[key].fullmatch(value):
            raise ValueError
        result[key] = value
    return {key: result.get(key, 'unknown') for key in current} if result else {}


def parse_summary(lines):
    if not lines or lines[0] != 'K4REPORT v1' or lines.count(lines[0]) != 1:
        raise ValueError
    return section(lines, 'device.', schema())


def boot_section(lines, prefix, rules, labels):
    marker = prefix + 'capture='
    states = [line[len(marker):] for line in lines if line.startswith(marker)]
    fields = section([line for line in lines if not line.startswith(marker)], prefix, rules)
    if not states and not fields:
        return {}
    if len(states) != 1:
        raise ValueError
    state = states[0]
    if state in ('unknown', 'not_captured') and not fields:
        return {'Previous boot' if prefix.startswith('previous') else 'Boot': {}}
    if not fields or state not in labels:
        raise ValueError
    return {labels[state]: fields}


def read(path):
    # Bound central directory allocation before ZipFile builds its index.
    if not path.is_file() or not 0 < path.stat().st_size < LIMIT:
        raise ValueError
    with path.open('rb') as f:
        data = f.read(LIMIT)
    if len(data) >= LIMIT or not data.startswith(b'PK\x03\x04'):
        raise ValueError
    sig, disk, start, n, total, size, offset, comment = struct.unpack('<4s4H2LH', data[-22:])
    if (sig != b'PK\x05\x06' or disk or start or comment or total != n
            or not 1 <= n <= len(FILES) or size > 65536 or offset + size + 22 != len(data)
            or data[-42:-38] == b'PK\x06\x07'):
        raise ValueError
    files = {}
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        names = archive.namelist()
        if len(names) != n or len(set(names)) != n or set(names) - FILES or 'summary.txt' not in names:
            raise ValueError
        for info in archive.infolist():
            if (info.orig_filename != info.filename or stat.S_ISLNK(info.external_attr >> 16)
                    or info.flag_bits & 1 or info.compress_type not in (0, 8)):
                raise ValueError
            if info.filename not in ('summary.txt', 'boot.txt'):
                continue
            if not 0 < info.file_size <= 2_000_000:
                raise ValueError
            text = archive.read(info).decode('ascii')
            if not text.endswith('\n') or re.search(r'[^\t\n -~]', text) or text.count('\n') > 20000:
                raise ValueError
            files[info.filename] = text.splitlines()
    facts = parse_summary(files['summary.txt'])
    boot = files.get('boot.txt', [])
    rules = schema()
    captures = boot_section(boot, 'boot_device_', rules,
                            {'current': 'Current boot', 'last_recorded': 'Last recorded boot'})
    captures.update(boot_section(boot, 'previous_boot_device_', rules,
                                 {'previous_recorded': 'Previous recorded boot'}))
    return facts, captures


def render(facts, labs):
    lines = ['Device facts']
    if not facts:
        lines.append('INCOMPLETE  No device section')
        return '\n'.join(lines)
    lines.extend(f'  {key}={value}' for key, value in facts.items())
    for label, other in labs.items():
        lines.append(label + ' compared with report')
        if not other:
            lines.append('  INCOMPLETE  No device section')
            continue
        compared = 0
        for key, value in facts.items():
            if 'unknown' in (value, other[key]):
                continue
            compared += 1
            if value != other[key]:
                lines.append(f'  {key}={other[key]}  (report {value})')
        lines.append(f'  Compared {compared}/{len(facts)} known fields')
    if any('unknown' in row.values() for row in (facts, *labs.values())):
        lines.append('INCOMPLETE  Unknown fields excluded from comparisons')
    return '\n'.join(lines)


def main(args):
    if not args or args[0].startswith('-') or len(args) % 2 != 1:
        print('Usage: triage.py REPORT.zip [--lab broken=ZIP] [--lab d6a3t=ZIP] [--lab white=ZIP]',
              file=sys.stderr)
        return 2
    try:
        labs = {}
        for flag, spec in zip(args[1::2], args[2::2]):
            label, _, filename = spec.partition('=')
            if flag != '--lab' or label not in LABELS or label in labs or not filename:
                raise ValueError
            labs[label] = read(Path(filename))[0]
        facts, captures = read(Path(args[0]))
        labs.update(captures)
        output = render(facts, labs)
    except (OSError, EOFError, ValueError, RuntimeError, zipfile.BadZipFile,
            struct.error, zlib.error, OverflowError, re.error):
        print('INCOMPLETE  Invalid device report, schema or lab input', file=sys.stderr)
        return 2
    print(output)
    return 2 if 'INCOMPLETE' in output else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
