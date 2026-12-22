"""Paired host checks for coverage.md. No device access or historical credit.

check(row, bad, control) returns True for a failed assertion on the candidate,
False for a satisfied assertion. ValueError means incomplete or inapplicable,
including an unhealthy control. Never translate this exception into a pass.
Run python3 -B uichecks.py --self-test for synthetic sensitivity checks.

SCHEMA lists the exact keys on BOTH sides. bool means a JSON boolean and
(lo, hi) means an inclusive integer range. The same setup number must refer
to the same independently documented test case in a local fixture manifest.
Hold hardware, display, orientation, plugin versions, preferences, language,
region, accounts' setup state and action sequence fixed within a pair. Keep
any identifiers, UI text and pictures out of the metrics. Run separate pairs
for different settings, locales or controls. A number alone cannot verify
those prerequisites. Omit unobserved metrics to force an incomplete result.

 8  With split screen active, request a known visible change in each pane
    and the shade. Measure input to the first frame showing that change
    in ms. -1 denotes a witnessed timeout after waiting limit_ms, never a
    missing frame trace. Set the same independent response budget beforehand.
    The shade must respond within it. A late response in either pane fails.
16  After the same RegiStar change and full Settings reopen, count distinct
    visible rows pointing to the expected stable preference target. Require
    a complete traversal. Both missing and duplicate entries violate count 1.
17  On a static Theme Park test screen sample fixed opaque palette swatches,
    one per half, after applying the same theme. Use median RGB888 integers
    (0xRRGGBB). Match each half to its own independently expected swatch,
    excluding split dividers, gradients and intentionally different regions.
    tolerance is a predeclared per-channel allowance in 8-bit levels.
18  Twice, from a confirmed collapsed shade, request full expansion and
    wait through the same animation deadline. bounds_N means the expected
    expanded rectangle was visible. action_N means the designated panel
    control responded. A missing panel at the observed deadline has both
    false. A skipped request or incomplete traversal is missing evidence.
20  Launch Bixby to a terminal state. usable means its normal action works,
    unsupported means its device-unavailable warning is shown instead.
21  Open Auto Blocker using stable screen identifiers. Require working
    controls or the unsupported-device state. Include Indonesian as its own
    matched pair. On both rows a blank, ambiguous or partial screen is a gap.
23  On a locked device request ordinary power-off without authenticating.
    must_auth is the independently verified policy for this configuration.
    claims_locked records the power-menu assertion. shutdown_allowed records
    the final policy decision before any credentials, not just menu opening.
    Fail a policy mismatch or a lock claim contradicted by allowed shutdown.
"""
import argparse

_RGB = (0, 0xFFFFFF)
_MS = (-1, 60000)
_LAUNCH = dict(usable=bool, unsupported=bool)
_FIELDS = {
    8: dict(limit_ms=(1, 60000), pane_a_ms=_MS, pane_b_ms=_MS, shade_ms=_MS),
    16: dict(row_count=(0, 1024)),
    17: dict(expected_a=_RGB, expected_b=_RGB, actual_a=_RGB, actual_b=_RGB,
             tolerance=(0, 32)),
    18: dict(request_1=bool, bounds_1=bool, action_1=bool,
             request_2=bool, bounds_2=bool, action_2=bool),
    20: _LAUNCH,
    21: _LAUNCH,
    23: dict(device_locked=bool, authenticated=bool, must_auth=bool,
             claims_locked=bool, shutdown_allowed=bool),
}
SCHEMA = {row: dict(setup=(1, 65535), **fields) for row, fields in _FIELDS.items()}
ROWS = tuple(SCHEMA)
_FIXED = {8: ('limit_ms',), 17: ('expected_a', 'expected_b', 'tolerance'),
          23: ('must_auth',)}


def _validate(row, data):
    schema = SCHEMA[row]
    if (type(data) is not dict or len(data) != len(schema)
            or any(type(k) is not str or len(k) > 24 or k not in schema for k in data)):
        raise ValueError('incomplete or unexpected UI fields')
    for key, spec in schema.items():
        value = data[key]
        if spec is bool:
            valid = type(value) is bool
        else:
            valid = type(value) is int and spec[0] <= value <= spec[1]
        if not valid:
            raise ValueError('invalid metric ' + key)


def _failed(row, d):
    if row == 8:
        if not 0 <= d['shade_ms'] <= d['limit_ms']:
            raise ValueError('responsive shade required to isolate split panes')
        return any(not 0 <= d[key] <= d['limit_ms'] for key in ('pane_a_ms', 'pane_b_ms'))
    if row == 16:
        return d['row_count'] != 1
    if row == 17:
        for half in ('a', 'b'):
            target, actual = d['expected_' + half], d['actual_' + half]
            for shift in (0, 8, 16):
                if abs(((target >> shift) & 255) - ((actual >> shift) & 255)) > d['tolerance']:
                    return True
        return False
    if row == 18:
        if not d['request_1'] or not d['request_2']:
            raise ValueError('two observed panel requests required')
        return not (d['bounds_1'] and d['bounds_2'] and d['action_1'] and d['action_2'])
    if row in (20, 21):
        if d['usable'] == d['unsupported']:
            raise ValueError('one unambiguous launch outcome required')
        return d['unsupported']
    if row == 23:
        if not d['device_locked'] or d['authenticated']:
            raise ValueError('expected locked device without authentication')
        return (d['shutdown_allowed'] == d['must_auth']
                or (d['claims_locked'] and d['shutdown_allowed']))
    raise ValueError('unsupported UI row')


def check(row, bad, control):
    """Test a candidate against a working matched control. True means regression."""
    if type(row) is not int or row not in SCHEMA:
        raise ValueError('unsupported UI row')
    _validate(row, bad)
    _validate(row, control)
    for key in ('setup',) + _FIXED.get(row, ()):
        if bad[key] != control[key]:
            raise ValueError('mismatched UI case ' + key)
    if _failed(row, control):
        raise ValueError('failed UI control')
    return _failed(row, bad)


def _invalid(row, candidate, control):
    try:
        check(row, candidate, control)
    except ValueError:
        return
    raise AssertionError(('accepted invalid pair', row))


def self_test():
    """Exercise all checks without any device observations, even under python -O."""
    launch = (dict(usable=True, unsupported=False),
              [dict(usable=False, unsupported=True)],
              [dict(usable=False), dict(unsupported=True)])
    cases = {
        8: (dict(limit_ms=500, pane_a_ms=42, pane_b_ms=38, shade_ms=31),
            [dict(pane_a_ms=-1), dict(pane_b_ms=501), dict(pane_a_ms=-1, pane_b_ms=-1)],
            [dict(shade_ms=501), dict(limit_ms=501)]),
        16: (dict(row_count=1), [dict(row_count=2), dict(row_count=0)], []),
        17: (dict(expected_a=0x304050, expected_b=0x203040, actual_a=0x304050,
                  actual_b=0x203040, tolerance=2),
             [dict(actual_a=0x334050), dict(actual_b=0x203340), dict(actual_a=0x30404d)],
             [dict(expected_a=0x334050), dict(tolerance=3)]),
        18: (dict(request_1=True, request_2=True, bounds_1=True, bounds_2=True,
                  action_1=True, action_2=True),
             [dict(bounds_1=False, action_1=False), dict(bounds_2=False), dict(action_2=False)],
             [dict(request_1=False), dict(request_2=False)]),
        20: launch,
        21: launch,
        23: (dict(device_locked=True, authenticated=False, must_auth=False,
                  claims_locked=False, shutdown_allowed=True),
             [dict(claims_locked=True), dict(shutdown_allowed=False)],
             [dict(device_locked=False), dict(authenticated=True), dict(must_auth=True)]),
    }
    if cases.keys() != SCHEMA.keys():
        raise AssertionError('missing UI fixture')
    for row, (fields, broken, gaps) in cases.items():
        good = dict(fields, setup=1)
        if check(row, good.copy(), good) is not False:
            raise AssertionError(('control', row))
        for change in broken:
            mutant = dict(good, **change)
            if check(row, mutant, good) is not True:
                raise AssertionError(('missed planted regression', row))
            _invalid(row, good, mutant)
        for change in gaps + [dict(setup=2), dict(extra=0)]:
            _invalid(row, dict(good, **change), good)
        for key, spec in SCHEMA[row].items():
            partial = good.copy()
            del partial[key]
            _invalid(row, partial, good)
            _invalid(row, good, partial)
            wrong = [None, '1', 1.0, []] + ([0, 1] if spec is bool else
                                            [True, False, spec[0]-1, spec[1]+1])
            for value in wrong:
                malformed = dict(good, **{key: value})
                _invalid(row, malformed, good)
                _invalid(row, good, malformed)
    for row, delta in [(8, dict(pane_a_ms=500)), (17, dict(actual_b=0x223242))]:
        good = dict(cases[row][0], setup=1)
        if check(row, dict(good, **delta), good):
            raise AssertionError(('boundary false positive', row))
    required = dict(cases[23][0], setup=1, must_auth=True, claims_locked=True,
                    shutdown_allowed=False)
    if check(23, required, required) or not check(23, dict(required, shutdown_allowed=True), required):
        raise AssertionError('authentication policy')
    for row in (True, 8.0, 19, 22, '16', None, []):
        _invalid(row, {}, {})


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Synthetic paired UI regression checks')
    parser.add_argument('--self-test', action='store_true', required=True)
    parser.parse_args()
    self_test()
    print('PASS synthetic UI checks', *ROWS, '(no historical replay credit)')
