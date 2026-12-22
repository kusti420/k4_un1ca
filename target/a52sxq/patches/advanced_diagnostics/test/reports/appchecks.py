"""Host predicates for the 'no rule' rows 24–36 in misses.tsv.

check(row, bad, control) returns True for an observed symptom against a
working matched control, False for a valid observation without that symptom.
ValueError means incomplete or incomparable. Never substitute zeros for an
unobserved metric. No credit toward historical replay: these predicates do
not collect evidence or establish causality. Rows 27 and 32 have other rules.

Use plain dictionaries with exactly the keys in SCHEMA. Each has fixture,
a local positive integer indexing a recorded comparison protocol (same input,
device configuration, app version, route, language, region and observation
window except for the one investigated change). The caller must attest this
pairing and preserve the original measurements separately. No image, content,
package name, account, identifier or raw log belongs in a metric.

24 Compare restored UN1CA with clean on identical synthetic lossless attachment.
   Record byte counts for input, saved, reopened and recipient read, plus
   scoped read grant. Compare reopened and recipient bytes with the original
   locally. Record equality only. An observed empty read counts 0 and False.
25/26 For Gallery AI / Remaster use the same fixed nonblack color chart.
   Decode the reopened output. Record full-range 8-bit luma p95 and maximum
   and input p95. Only an effectively black frame (peak <=4) is flagged.
28 Same known load and sampling period. For Booster and monitor count idle
   samples with a populated counter, loaded samples with one, and changed
   loaded readings relative to the preceding reading, starting at idle.
29 Repeat the same DeX gesture from a centered cursor. Count motion and
   click deliveries on the intended external display for each trial.
30 Fixed signal and route. Record applied mode flags plus RMS differences
   in parts per million of full scale after alignment, A vs bypass, B vs
   bypass and A vs B. noise is the measured bypass-repeat uncertainty.
31 Detection callback check on the synthetic lab activity only (#10056).
   Compare existing setups with the detection switch confirmed on and off.
   Require one confirmed saved result per physical request, fresh callback
   counts and a working off-state control. Never collect pixels or content.
   Capture refusal, missing controls and duplicate callbacks are inconclusive.
33 Record previous, staged and active numeric update versions and observed
   activation success and rollback after a verified restart.
34 Record mode codes and widget binding before dark screen and after recovery.
   Exclude explicit changes to the corresponding setting or widget.
35 Same Spanish layout and transitions. Supply maximum settled displacement
   from the initial rectangle and maximum one-frame jump for card and Now bar,
   over repeated equal-rate transitions, in dp. tolerance is the protocol's
   premeasured repeatability margin. Large motion in a control is allowed.
36 Matched region and build with working connectivity. Record usable catalog
   and unsupported-device warning, distinguishing generic access failures.

Run python3 -B appchecks.py --self-test. The checks use synthetic controls.
"""
import argparse

COUNT = (0, 1000)
SIZE = (0, 100_000_000)
LUMA = (0, 255)
LEVEL = (0, 2_000_000)
VERSION = (1, 2**63 - 1)
DP = (0, 8192)
IMAGE = dict(input_p95=LUMA, output_p95=LUMA, output_peak=LUMA)
SCHEMA = {
    24: dict(restored=bool, source=SIZE, saved=SIZE, reopened=SIZE,
             recipient=SIZE, scoped_read=bool, reopened_exact=bool, recipient_exact=bool),
    25: IMAGE, 26: IMAGE,
    28: dict(samples=(2, 1000), booster_idle=COUNT, booster_load=COUNT,
             booster_changed=COUNT, monitor_idle=COUNT, monitor_load=COUNT,
             monitor_changed=COUNT),
    29: dict(trials=(2, 100), moved=COUNT, clicked=COUNT),
    30: dict(applied_a=bool, applied_b=bool, a_bypass=LEVEL, b_bypass=LEVEL,
             a_b=LEVEL, noise=LEVEL),
    31: dict(setting_on=bool, setting_off=bool, saved_on=bool, saved_off=bool,
             callbacks_on=(0, 1), callbacks_off=(0, 1)),
    33: dict(previous=VERSION, staged=VERSION, active=VERSION, restarted=bool,
             activated=bool, rolled_back=bool),
    34: dict(before_mode=(0, 16), after_mode=(0, 16), before_bound=bool,
             after_bound=bool, recovered=bool, user_mode_change=bool, user_removed=bool),
    35: dict(spanish=bool, cycles=(2, 100), tolerance=(0, 64),
             card_delta=DP, bar_delta=DP, card_jump=DP, bar_jump=DP),
    36: dict(online=bool, usable=bool, unsupported=bool),
}
SCHEMA = {k: dict(fixture=(1, 2**31 - 1), **v) for k, v in SCHEMA.items()}
ROWS = frozenset(SCHEMA)


def require(ok, detail):
    if not ok:
        raise ValueError(detail)


def validate(schema, metrics):
    require(type(metrics) is dict and len(metrics) == len(schema)
            and metrics.keys() == schema.keys(), 'missing or unexpected fields')
    for key, bound in schema.items():
        value = metrics[key]
        require(type(value) is bool if bound is bool else
                type(value) is int and bound[0] <= value <= bound[1], 'invalid '+key)


def check(row, bad, control):
    require(type(row) is int and row in ROWS, 'unsupported row')
    b, c = bad, control
    for metrics in (b, c):
        validate(SCHEMA[row], metrics)
    require(b['fixture'] == c['fixture'], 'unmatched fixture')
    if row == 24:
        require(b['restored'] and not c['restored'] and b['source'] == c['source'] > 0,
                'need restored and clean runs of same attachment')

        def readable(m):
            for stage in ('reopened', 'recipient'):
                require(not m[stage + '_exact'] or m[stage] == m['source'],
                        'byte equality conflicts with length')
            return (m['scoped_read'] and m['saved'] == m['source']
                    and m['reopened_exact'] and m['recipient_exact'])
        require(readable(c), 'clean transfer failed')
        return not readable(b)
    if row in (25, 26):
        require(b['input_p95'] == c['input_p95'] > 4 and c['output_p95'] > 4,
                'missing nonblack reference')
        for m in (b, c):
            require(m['output_p95'] <= m['output_peak'], 'inconsistent luminance')
        return b['output_peak'] <= 4
    if row == 28:
        require(b['samples'] == c['samples'], 'unequal sampling')
        for m in (b, c):
            for app in ('booster', 'monitor'):
                require(m[app+'_idle'] <= m['samples'] and
                        m[app+'_changed'] <= m[app+'_load'] <= m['samples'],
                        'inconsistent counters')
        fields = ('booster_load', 'booster_changed', 'monitor_load', 'monitor_changed')
        require(all(c[k] for k in fields), 'no working load reference')
        return any(b[k] == 0 for k in fields)
    if row == 29:
        require(b['trials'] == c['trials'] == c['moved'] == c['clicked']
                and max(b['moved'], b['clicked']) <= b['trials'], 'invalid gesture trial')
        return not b['moved'] or not b['clicked']
    if row == 30:
        require(c['applied_a'] and c['applied_b'] and
                min(c['a_bypass'], c['b_bypass'], c['a_b']) > max(b['noise'], c['noise']),
                'reference modes indistinguishable from noise')
        return (not b['applied_a'] or not b['applied_b'] or
                min(b['a_bypass'], b['b_bypass'], b['a_b']) <= b['noise'])
    if row == 31:
        for m in (b, c):
            require(m['setting_on'] and not m['setting_off'], 'switch states unconfirmed')
            require(m['saved_on'] and m['saved_off'], 'capture outcome unconfirmed')
            require(m['callbacks_off'] == 1, 'positive callback control required')
        require(c['callbacks_on'] == 0, 'reference detection result mismatch')
        return b['callbacks_on'] == 1
    if row == 33:
        require(b['restarted'] and c['restarted'] and b['previous'] == c['previous']
                and b['staged'] == c['staged'] > c['previous'], 'unmatched update attempt')
        require(c['activated'] and not c['rolled_back'] and c['active'] == c['staged'],
                'reference activation failed')
        return b['rolled_back'] or not b['activated'] or b['active'] != b['staged']
    if row == 34:
        require(b['recovered'] and c['recovered'] and b['before_bound'] and c['before_bound']
                and b['before_mode'] == c['before_mode'] == c['after_mode']
                and c['after_bound'] and not c['user_removed'] and not c['user_mode_change'],
                'missing recovery baseline')
        return ((not b['after_bound'] and not b['user_removed']) or
                (b['after_mode'] != b['before_mode'] and not b['user_mode_change']))
    if row == 35:
        require(b['spanish'] and c['spanish'] and b['cycles'] == c['cycles']
                and b['tolerance'] == c['tolerance'], 'unmatched layout protocol')
        return any(b[k] > c[k]+c['tolerance'] for k in
                   ('card_delta', 'bar_delta', 'card_jump', 'bar_jump'))
    require(b['online'] and c['online'] and c['usable'] and not c['unsupported'],
            'missing online catalog reference')
    require(b['usable'] != b['unsupported'], 'missing or conflicting catalog outcome')
    return b['unsupported']


def self_test():
    # Working control, legitimate candidate differences, independent failures.
    image = (dict(input_p95=120, output_p95=118, output_peak=245), {},
             [dict(output_p95=0, output_peak=4)])
    cases = {
        24: (dict(restored=False, source=99, saved=99, reopened=99, recipient=99,
                  scoped_read=True, reopened_exact=True, recipient_exact=True),
             dict(restored=True),
             [dict(saved=0), dict(reopened=0, reopened_exact=False),
              dict(recipient=0, recipient_exact=False), dict(scoped_read=False),
              dict(reopened_exact=False), dict(recipient_exact=False)]),
        25: image, 26: image,
        28: (dict(samples=3, booster_idle=2, booster_load=3, booster_changed=1,
                  monitor_idle=1, monitor_load=2, monitor_changed=1), {},
             [dict(booster_changed=0), dict(monitor_load=0, monitor_changed=0)]),
        29: (dict(trials=3, moved=3, clicked=3), {}, [dict(moved=0), dict(clicked=0)]),
        30: (dict(applied_a=True, applied_b=True, a_bypass=25, b_bypass=30, a_b=20,
                  noise=2), {}, [dict(applied_a=False), dict(a_b=2)]),
        31: (dict(setting_on=True, setting_off=False, saved_on=True, saved_off=True,
                  callbacks_on=0, callbacks_off=1), {}, [dict(callbacks_on=1)]),
        33: (dict(previous=2, staged=3, active=3, restarted=True, activated=True,
                  rolled_back=False), {}, [dict(active=2), dict(rolled_back=True),
                                           dict(activated=False)]),
        34: (dict(before_mode=2, after_mode=2, before_bound=True, after_bound=True,
                  recovered=True, user_removed=False, user_mode_change=False), {},
             [dict(after_bound=False), dict(after_mode=0)]),
        35: (dict(spanish=True, cycles=3, tolerance=2, card_delta=2, bar_delta=1,
                  card_jump=45, bar_jump=33), dict(card_delta=4),
             [dict(card_delta=5), dict(bar_jump=36)]),
        36: (dict(online=True, usable=True, unsupported=False), {},
             [dict(usable=False, unsupported=True)]),
    }

    def invalid(row, b, c):
        try:
            check(row, b, c)
        except ValueError:
            return
        raise AssertionError(('accepted invalid input', row))

    if cases.keys() != ROWS:
        raise AssertionError('missing row')
    for row, (fields, delta, failures) in cases.items():
        c = dict(fields, fixture=row)
        b = dict(c, **delta)
        if check(row, b, c) is not False:
            raise AssertionError(('control', row))
        for failure in failures:
            if check(row, dict(b, **failure), c) is not True:
                raise AssertionError(('missed', row))
        for key, bound in SCHEMA[row].items():
            missing = b.copy()
            del missing[key]
            invalid(row, missing, c)
            invalid(row, b, dict(c, **{key: 1 if bound is bool else True}))
            if bound is not bool:
                for value in (bound[0]-1, bound[1]+1, 0.0):
                    invalid(row, dict(b, **{key:value}), c)
        invalid(row, dict(b, extra=0), c)
        invalid(row, b, dict(c, fixture=100))
    c = dict(cases[34][0], fixture=34)
    if check(34, dict(c, user_removed=True, after_bound=False), c):
        raise AssertionError('intentional removal')
    for row, change in [(25,dict(output_p95=255)), (29,dict(clicked=4)),
                        (33,dict(restarted=False)), (36,dict(usable=False))]:
        c = dict(cases[row][0], fixture=row)
        invalid(row, dict(c, **change), c)
    c = dict(cases[24][0], fixture=24)
    for k in ('recipient', 'reopened'):
        invalid(24, dict(c, restored=True, **{k:0}), c)
    c = dict(cases[31][0], fixture=31)
    for key in ('saved_on', 'saved_off', 'setting_on', 'callbacks_off'):
        invalid(31, dict(c, **{key:0 if key == 'callbacks_off' else False}), c)
    invalid(31, c, dict(c, callbacks_on=1))
    c = dict(cases[36][0], fixture=36)
    invalid(36, dict(c, unsupported=True), c)
    invalid(27, {}, {})
    invalid(32, {}, {})


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description='Synthetic app predicate checks only')
    parser.add_argument('--self-test', action='store_true', required=True)
    parser.parse_args()
    self_test()
    print('Synthetic app controls verified for', len(ROWS), 'rows. No historical replay.')
