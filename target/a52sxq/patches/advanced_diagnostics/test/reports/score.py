"""Run under fair-run 2 2. --score uses private pinned originals on this host.
--pair ROW JSON evaluates a separate experiment {"bad": {...}, "control": {...}}.
See each module's SCHEMA. Exit 1 signals regression, 2 incomplete evidence.
"""
import argparse
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import appchecks, perfchecks, uichecks, appproof, perfproof

HERE = Path(__file__).resolve().parent
ENGINE = HERE.parents[1] / 'rules.py'
CHECKS = {row: module for module in (appchecks, perfchecks, uichecks) for row in module.SCHEMA}


def unique(items):
    result = dict(items)
    if len(result) != len(items):
        raise ValueError('duplicate metric')
    return result


def score():
    sys.path.insert(0, str(Path.home() / 'agents/hub'))
    import diagnostic_replay as proof
    import diagnostic_wifi
    reasons = [line.split('\t') for line in (HERE/'misses.tsv').read_text().splitlines()]
    if ([int(r[0]) for r in reasons] != list(range(1,50)) or
        {int(n) for n,why,_ in reasons if why=='no rule'} != set(CHECKS) | {10}):
        raise ValueError('incomplete classification or missing predicate')
    titles = proof.index(proof.AGENTS,'coverage.md','efebd812f8e7b9ae29f6eee6ed3158c8bdc7f1988f9486ba5e5259b405face4a')
    gaps, hits, inputs = [], {}, {}
    with tempfile.TemporaryDirectory(dir=proof.AGENTS) as folder:
        for key in proof.CASES:
            try:
                trace = proof.normalize(key, proof.read_capture(proof.AGENTS,key))
                path = Path(folder)/(key+'.tsv')
                path.write_text(trace)
                inputs[key] = path
            except (OSError,ValueError,proof.zipfile.BadZipFile):
                gaps.append(key)
        witnessed = proof.replay(ENGINE,inputs,gaps)
        if witnessed != set(proof.CASES):
            gaps.append('missing verdicts')
        for n,key in proof.HISTORICAL.items():
            if key in witnessed:
                hits[n] = 'engine #'+key+' '+proof.CASES[key][0]
    try:
        diagnostic_wifi.check(ENGINE)
    except (OSError,ValueError,subprocess.SubprocessError):
        gaps.append('Wi-Fi controls')
    engine_count = len(hits)
    for module in (appproof,perfproof):
        for n,(msg,_,_,label) in module.CASES.items():
            try:
                if module.replay(n) != label:
                    raise ValueError('wrong verdict')
                hits[n] = 'host #'+msg+' '+label
            except (OSError,ValueError,subprocess.SubprocessError):
                gaps.append(msg)
    print('# 214 historical evidence\n')
    print(f'{engine_count}/49 shared engine. {len(hits)-engine_count} additional attachment signals. {49-len(hits)} without either signal.\n')
    if gaps:
        print('INCOMPLETE', *gaps)
    print('Original miss reason and evidence needed for a full check. Matched denotes the original two. The 27 paired host tests require separate measurements and earn no replay credit.\n')
    print('Wi-Fi loss through wake does not establish failed suspend. Preview, transfer label and GPU ceiling cannot establish saved pixels, recipient bytes or actual frequency. No cause or repair inferred.\n')
    print('|Row|Report|Original classification|Replay now|Evidence and follow-up|')
    print('|---|---|---|---|---|')
    for n,why,note in reasons:
        row=int(n)
        print('|',n,'|',titles[row-1],'|',why,'|',hits.get(row,'unverified'),'|',note,'|')
    return 2 if gaps else 0


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    modes=parser.add_mutually_exclusive_group(required=True)
    modes.add_argument('--score',action='store_true')
    modes.add_argument('--self-test',action='store_true')
    modes.add_argument('--pair',nargs=2,metavar=('ROW','JSON'))
    args=parser.parse_args()
    if args.score:
        return score()
    if args.self_test:
        if not __debug__ or len(CHECKS)!=27:
            raise ValueError('missing predicates or disabled assertions')
        # Exercise every imported test helper here. The ROM test inventory
        # groups dependencies by filename. Private originals stay opt-in.
        helpers = {'appchecks.py':appchecks, 'uichecks.py':uichecks,
                   'perfchecks.py':perfchecks, 'appproof.py':appproof,
                   'perfproof.py':perfproof}
        for filename,module in helpers.items():
            if Path(module.__file__).resolve()!=HERE/filename:
                raise ValueError('wrong helper')
        appproof.self_test()
        for row in perfproof.CASES:
            if perfproof.observe(row,'unrelated text'):
                raise ValueError('unrelated evidence accepted')
        switch = 'Kernel switch did not complete 5.4 (default) was not installed or did not start'
        if not perfproof.observe(37,switch) or perfproof.observe(37,switch.replace('5.4','6.12')):
            raise ValueError('wrong kernel control')
        appchecks.self_test()
        uichecks.self_test()
        perfchecks.selftest()
        print('27 host predicates exercised with synthetic pairs')
        return 0
    row,path=args.pair
    with open(path,'rb') as f:
        data=f.read(16385)
    if len(data)>16384 or int(row) not in CHECKS:
        raise ValueError('unsupported input')
    pair=json.loads(data,object_pairs_hook=unique)
    if type(pair) is not dict or set(pair)!={'bad','control'}:
        raise ValueError('expected a pair')
    result=CHECKS[int(row)].check(int(row),pair['bad'],pair['control'])
    if type(result) is not bool:
        raise ValueError('missing verdict')
    print(row,'regression' if result else 'no relative regression signal')
    return int(result)


if __name__=='__main__':
    try:
        sys.exit(main())
    except (ImportError,OSError,ValueError,RecursionError,subprocess.SubprocessError) as exc:
        print('INCOMPLETE',type(exc).__name__,file=sys.stderr)
        sys.exit(2)
