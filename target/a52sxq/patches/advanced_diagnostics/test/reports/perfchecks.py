"""Offline paired assertions for misses.tsv 'no rule' rows 37, 41–47 and 49.

check(row,bad,control) returns True for a relative regression signal, False for
no such signal. Missing, invalid or incomparable inputs raise ValueError.
The caller supplies actual matched observations. Running this file tests only
synthetic controls. No replay, causal attribution or healthy-device claim.

Schema: exact plain dictionaries, no strings, labels or identifiers. All pairs
share a positive local integer 'setup' key naming an experiment configuration
(device, foreground workload or app, user profile, instrumentation, power and
thermal environment, refresh policy, all relevant settings except the variable
under test). Do not use a device ID. SCHEMA gives inclusive integer ranges,
strict booleans and lists of exactly five integer repetitions in matching order.
The fields in MATCH must agree across runs. Times are elapsed milliseconds.
37: requested switch. 6121 denotes 6.12 SUSFS, 54 denotes 5.4. Recovery,
    next running kernel and Settings must all confirm the requested switch.
41: each five-second idle and loaded window has separate time at measured
    450 MHz and time with a requested 450 MHz ceiling. Exclude thermal caps.
42: matched state of charge (%), temperature (tenths °C), charger profile and
    switch. Compare net current into battery (mA) and negotiated power (mW)
    with display on versus off. Positive current means charging.
43: notification to first frame, force-stop request to completion, and count
    of late frames per 100 frames under the same deadline.
44: shade gesture to first drawn frame, late frames per 100 expansion frames.
45: continuous active scrolling. fallback_ms is longest contiguous time with
    observed display at 60 Hz while the higher requested rate remains active.
46: builds straddle 212. Cold and warm launch times and steady-state p95
    frame times are independent series.
47: same app, same cold/warm state, prior build control. Request to first
    interactive App info frame (not just process start).
49: five trials each for four and five fingers. Report peak delivered pointer
    counts, cancellation bits and successful game response bits. No coordinates.

Screening thresholds are host heuristics only. Timing series require a median
increase of 50% and an absolute margin, plus three paired increases. GPU
requires >=80% residency and cap time under load and >=40 percentage point
increases. Charging requires >=25% relative on/off ratio loss and an absolute
drop. Scrolling requires >=1 second of fallback. Touch requires a repeated
failure against a successful control. No phone-side alarms are enabled.
"""
from statistics import median

MAX = (1, 2147483647)
TIME = [(1, 120000)]
LATE = [(0, 100)]
BIT = [(0, 1)]
SCHEMA = {
    37: dict(source=(6121,6121), requested=(54,54), recovery_ok=bool,
             running={54,612,6121}, settings_ok=bool),
    41: dict(idle_450_ms=(0,5000), idle_cap_ms=(0,5000), load_450_ms=(0,5000),
             load_cap_ms=(0,5000), thermal_limited=bool),
    42: dict(soc=(1,99), temp_dc=(-400,850), charger=MAX, switch=bool,
             on_ma=(-10000,10000), off_ma=(1,10000), on_mw=(1,100000), off_mw=(1,100000)),
    43: dict(deadline_us=(1000,100000), notify_ms=TIME, force_stop_ms=TIME, late=LATE),
    44: dict(notifications=(0,1000), hz=(30,240), shade_ms=TIME, late=LATE),
    45: dict(scroll_ms=(1000,120000), requested_hz=(61,240), fallback_ms=(0,120000),
             power_limit=bool, thermal_limit=bool, app_limit=bool),
    46: dict(build=(1,9999), cold_ms=TIME, warm_ms=TIME, frame_p95_ms=TIME),
    47: dict(build=(1,9999), cold=bool, interactive_ms=TIME),
    49: {f'{name}{n}': spec for n in (4,5)
         for name,spec in [('peak',[(0,n)]),('cancel',BIT),('response',BIT)]},
}
MATCH = {
    37: ('source','requested'), 41: ('thermal_limited',),
    42: ('soc','temp_dc','charger','switch'), 43: ('deadline_us',),
    44: ('notifications','hz'), 45: ('scroll_ms','requested_hz','power_limit','thermal_limit','app_limit'),
    46: (), 47: ('cold',), 49: (),
}


def valid(spec, value):
    if spec is bool:
        return type(value) is bool
    if isinstance(spec,list):
        return type(value) is list and len(value)==5 and all(valid(spec[0],x) for x in value)
    if type(value) is not int:
        return False
    if isinstance(spec,set):
        return value in spec
    return spec[0] <= value <= spec[1]


def check(row, bad, control):
    if type(row) is not int or row not in SCHEMA:
        raise ValueError('unsupported row')
    schema = dict(SCHEMA[row],setup=MAX)
    for metrics in (bad, control):
        if type(metrics) is not dict or len(metrics)!=len(schema) or metrics.keys()!=schema.keys():
            raise ValueError('missing or unexpected fields')
        for field,spec in schema.items():
            if not valid(spec,metrics[field]):
                raise ValueError('invalid '+field)
    for field in ('setup',*MATCH[row]):
        if bad[field]!=control[field]:
            raise ValueError('unmatched '+field)

    def slower(field,margin):
        b,c=bad[field],control[field]
        return (median(b)-median(c)>=margin and 2*median(b)>=3*median(c)
                and sum(x-y>=margin and 2*x>=3*y for x,y in zip(b,c))>=3)

    if row==37:
        def done(m):
            return m['recovery_ok'] and m['running']==m['requested'] and m['settings_ok']
        return done(control) and not done(bad)
    if row==41:
        return not bad['thermal_limited'] and all(
            bad[k]>=4000 and bad[k]-control[k]>=2000 for k in ('load_450_ms','load_cap_ms'))
    if row==42:
        def drop(unit,margin):
            on,off='on_'+unit,'off_'+unit
            if control[on]<=0:
                raise ValueError('control did not charge')
            return (bad[on]+margin<=control[on] and bad[on]<bad[off]
                    and 4*bad[on]*control[off]<=3*control[on]*bad[off])
        return drop('ma',250) or drop('mw',2000)
    if row==43:
        return slower('notify_ms',50) or slower('force_stop_ms',100) or slower('late',10)
    if row==44:
        return slower('shade_ms',30) or slower('late',10)
    if row==45:
        if any(m['fallback_ms']>m['scroll_ms'] for m in (bad,control)):
            raise ValueError('fallback exceeds scroll')
        return (not any(bad[k] for k in ('power_limit','thermal_limit','app_limit'))
                and bad['fallback_ms']>=1000 and control['fallback_ms']<250)
    if row==46:
        if not control['build']<212<=bad['build']:
            raise ValueError('builds do not straddle 212')
        return slower('cold_ms',100) or slower('warm_ms',50) or slower('frame_p95_ms',5)
    if row==47:
        if control['build']>=bad['build']:
            raise ValueError('prior build required')
        return median(bad['interactive_ms'])>=2000 and slower('interactive_ms',500)

    def failed(m,n):
        return sum(p<n or c or not r for p,c,r in zip(
            m[f'peak{n}'],m[f'cancel{n}'],m[f'response{n}']))
    return any(failed(control,n)==0 and failed(bad,n)>=3 for n in (4,5))


def selftest():
    cases = {
        37: (dict(source=6121,requested=54,recovery_ok=True,running=54,settings_ok=True),
             dict(running=6121)),
        41: (dict(idle_450_ms=5000,idle_cap_ms=5000,load_450_ms=500,load_cap_ms=500,
                  thermal_limited=False),dict(load_450_ms=4000,load_cap_ms=4500)),
        42: (dict(soc=45,temp_dc=270,charger=1,switch=True,on_ma=1800,off_ma=2000,
                  on_mw=15000,off_mw=15000),dict(on_ma=500)),
        43: (dict(deadline_us=8333,notify_ms=[35]*5,force_stop_ms=[75]*5,late=[2]*5),
             dict(force_stop_ms=[250]*5)),
        44: (dict(notifications=12,hz=120,shade_ms=[25]*5,late=[3]*5),dict(late=[15]*5)),
        45: (dict(scroll_ms=3000,requested_hz=120,fallback_ms=100,power_limit=False,
                  thermal_limit=False,app_limit=False),dict(fallback_ms=1000)),
        46: (dict(build=211,cold_ms=[600]*5,warm_ms=[250]*5,frame_p95_ms=[12]*5),
             dict(frame_p95_ms=[25]*5)),
        47: (dict(build=221,cold=False,interactive_ms=[400]*5),dict(interactive_ms=[2200]*5)),
        49: (dict(peak4=[4]*5,peak5=[5]*5,response4=[1]*5,response5=[1]*5,
                  cancel4=[0]*5,cancel5=[0]*5),dict(peak5=[4,5,4,5,4])),
    }
    extra = {
        37: [dict(recovery_ok=False),dict(settings_ok=False)],
        42: [dict(on_mw=9000)],
        43: [dict(notify_ms=[200]*5),dict(late=[15]*5)],
        44: [dict(shade_ms=[100]*5)],
        46: [dict(cold_ms=[1200]*5),dict(warm_ms=[500]*5)],
        49: [dict(cancel4=[1]*5),dict(response5=[0]*5)],
    }
    for row,(values,delta) in cases.items():
        control=dict(values,setup=1)
        good=dict(control)
        if row in (46,47):
            good['build']+=1
        bad=dict(good,**delta)
        if check(row,good,control) is not False or check(row,bad,control) is not True:
            raise AssertionError(row)
        for alternate in extra.get(row,[]):
            if check(row,dict(good,**alternate),control) is not True:
                raise AssertionError((row,'alternate'))
        for field in ('thermal_limited','power_limit','thermal_limit','app_limit'):
            if field in bad and check(row,dict(bad,**{field:True}),dict(control,**{field:True})):
                raise AssertionError((row,field))
        for field,values in delta.items():
            if type(values) is list:
                once=dict(good,**{field:values[:1]+good[field][1:]})
                if check(row,once,control):
                    raise AssertionError((row,'transient'))
        for missing in bad:
            partial=dict(bad)
            del partial[missing]
            for invalid in (partial,dict(bad,**{missing:None}),dict(bad,setup=2),
                            dict(bad,setup=True),dict(bad,setup=2**31),dict(bad,extra=1)):
                try:
                    check(row,invalid,control)
                except ValueError:
                    continue
                raise AssertionError((row,missing))
    print('Synthetic paired controls only. Rows',*cases)


if __name__=='__main__':
    selftest()
