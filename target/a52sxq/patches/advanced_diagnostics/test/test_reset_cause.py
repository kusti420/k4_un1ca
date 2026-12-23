#!/usr/bin/env python3
"""The reset cause the script can write must pass the ROM filter and the PC reader."""
import os, re, sys, tempfile
from pathlib import Path
import limits

ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT.parent/'reset_reason'
sys.path.insert(0, os.environ.get('K4_HUB', str(Path.home()/'agents/hub')))
import k4_diagnostics as reader

def main():
    script = (SCRIPT/'k4_reset_reason').read_text()
    allowed = re.search(r"CAUSE=\"\$\(echo \"rwc=.*\| tr -cd '([^']+)'", script)[1]
    every = allowed.replace('A-Z', 'ABZ').replace('a-z', 'abz').replace('0-9', '09')
    fixtures = re.findall(r'"(rwc=[0-9]+ new=[01] [^"]+)"', (SCRIPT/'test/run.sh').read_text())
    assert any('(' in f for f in fixtures) and len(fixtures) >= 2, fixtures
    values = fixtures + ['rwc=20 new=1 Watchdog Reset (AOP ARC TIMEOUT)|SECURE_WATCHDOG|none', 'rwc=1 new=0 '+every]
    with tempfile.TemporaryDirectory() as temp:
        trial = Path(temp)/'Trial.java'
        trial.write_text('package com.samsung.android.settings.extended.ui;\npublic class Trial{public static void main(String[] a){'
            'for(String v:a)System.out.println(K4BootEvidence.cause(v));'
            'System.out.println(K4BootEvidence.cause(""));System.out.println(K4BootEvidence.cause("junk;x"));}}')
        limits.run(['javac', '--release', '11', '-d', temp, trial, ROOT/'src/settings/K4BootEvidence.java'], check=True)
        out = limits.run(['java', '-cp', temp, 'com.samsung.android.settings.extended.ui.Trial', *values],
                         check=True, capture_output=True, text=True).stdout.splitlines()
    assert out[-2:] == ['unknown', 'unreadable'], out[-2:]
    for raw, cooked in zip(values, out):
        assert cooked.startswith('rwc='), (raw, cooked)
        gaps = set()
        lines = reader.restart_evidence({'reset_cause': cooked}, gaps)
        assert lines and not gaps, (cooked, gaps)
    gaps = set()
    reader.restart_evidence({'reset_cause': 'unreadable'}, gaps)
    assert gaps, 'unreadable must be named as a gap'
    print('reset cause: script output passes the ROM filter and the reader')

if __name__ == '__main__':
    main()
