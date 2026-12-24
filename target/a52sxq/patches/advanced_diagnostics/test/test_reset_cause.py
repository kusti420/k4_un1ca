#!/usr/bin/env python3
"""What k4_reset_reason writes must pass the ROM filter and the PC reader, and the reader names it in words."""
import os, subprocess, sys, tempfile
from pathlib import Path
import limits

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parent/'reset_reason/test'))
sys.path.insert(0, os.environ.get('K4_HUB', str(Path.home()/'agents/hub')))
import cases
import k4_diagnostics as reader

def facts(temp, props, release):
    trial = Path(temp)/'Trial.java'
    trial.write_text('package com.samsung.android.settings.extended.ui;\npublic class Trial{public static void main(String[] a){'
        'java.util.Map<String,String> m=new java.util.HashMap<>();'
        'for(int i=1;i<a.length;i++){String[] p=a[i].split("=",2);m.put(p[0],p[1]);}'
        'System.out.print(K4BootEvidence.resetFacts(m::get,a[0]));}}')
    limits.run(['javac', '--release', '11', '-d', temp, trial, ROOT/'src/settings/K4BootEvidence.java'], check=True)
    out = limits.run(['java', '-cp', temp, 'com.samsung.android.settings.extended.ui.Trial', release,
                      *[f'{k}={v}' for k, v in props.items()]], check=True, capture_output=True, text=True).stdout
    return dict(line.split('=', 1) for line in out.splitlines())

def main():
    with tempfile.TemporaryDirectory() as temp:
        p = cases.Phone(temp)
        p.image(20, {20: cases.entry(20)})
        p.cmdline('a52round.id=r21-a8cb6c3b')
        p.run(); p.shutdown(); p.reboot(2, start=2000); p.image(21, {20: cases.entry(20), 21: cases.entry(21)})
        del p.props['persist.sys.bootreset_down']
        p.props['persist.sys.bootreset_state'] = (cases.ID % 1) + ' 20 1490'
        p.run()
        shown = facts(temp, p.props, p.release)
        empty = facts(temp, {}, '')
        bad = facts(temp, {'sys.k4.reset_verdict': 'reset_proven SECRET', 'sys.k4.reset_entry_0': 'n=1 c=SECRET'}, 'a b')
    assert shown['reset_verdict'] == 'reset_proven,aop_arc_timeout', shown
    assert shown['reset_round'] == 'r21-a8cb6c3b' and shown['uname_release'] == p.release, shown
    assert 'unreadable' not in shown.values() and {'reset_entry_1', 'reset_past_1_verdict'} <= set(shown), shown
    assert {empty[k] for k in ('reset_verdict', 'reset_raw', 'reset_counter', 'reset_round', 'uname_release')} == {'unknown'}, empty
    assert bad['reset_verdict'] == bad['reset_entry_0'] == 'unreadable' and bad['uname_release'] == 'unknown', bad
    assert set(shown) <= reader.KNOWN_KEYS['boot'], sorted(set(shown) - reader.KNOWN_KEYS['boot'])
    gaps = set()
    rows = '\n'.join(reader.restart_evidence(shown, gaps))
    for words in ('reset proven', 'power controller', 'kernel round r21-a8cb6c3b', p.release):
        assert words in rows, (words, rows)
    assert not gaps, gaps
    gaps = set()
    rows = '\n'.join(reader.restart_evidence(empty, gaps))
    assert 'unknown' in rows and 'no reset' not in rows and gaps, (rows, gaps)
    state = {'wake_1_span': '1:100:3600:1800:12:u:5', 'wake_1_read': '40:2', 'wake_1_count': 'a:5000:7', 'wake_1_time': 'b:90000:2',
             'wake_2_span': '1:100:1799:0:0:0:5', 'wake_2_read': '40:0', 'wake_2_count': 'none', 'wake_2_time': 'none'}
    assert reader.wake_evidence(state) == ['Screen off 1  1 h 0 min  asleep 50 %  suspends 12  failures unknown  most often a 7x'
                                           '  longest b 90 s  sources not read 2'], reader.wake_evidence(state)
    print('reset facts: script output passes the ROM filter and the reader names it')

if __name__ == '__main__':
    main()
