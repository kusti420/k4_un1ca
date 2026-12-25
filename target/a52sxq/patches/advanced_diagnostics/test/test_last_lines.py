#!/usr/bin/env python3
"""The last driver lines before a silent reset reach the report, nothing personal does, and the power controller's
registers of the newest bootloader entry pass from k4_reset_reason through the report filter."""
import sys, tempfile
from pathlib import Path
import limits

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT.parent/'reset_reason/test'))
import cases

SECRETS = ['MyHomeNet', 'Jane', 'jane.doe@gmail.com', '02:00:00:aa:bb:cc', 'a4-b1-c2-d3-e4-f5', '358240051111110',
           '+358 40 123 4567', '040-123-4567', '192.168.1.23', 'fe80:0:0:0:1c2d', 'R5CR30ABCDE', '244051234567890']
DRIVERS = ['PM: suspend entry', 'wlan: [0:E:PMO] pmo_core_enable_wow_in_fw:', 'ipa-wan ipa3_wwan_xmit:', 'Freezing user space',
           'icnss2:', 'kgsl', 'rmnet_ctl', 'remoteproc: modem', 'dwc3', 'alarmtimer', 'watchdog:', 'CPU3:']
KEPT = {
    'PM phase: dpm_suspend_noirq': 'PM:_phase_dpm_suspend_noirq',
    'PM phase: machine_suspend end': 'PM:_phase_machine_suspend_end',
    'wlan: [4242:E:PMO] pmo_core_enable_wow_in_fw: FW not ready to WOW reason code: 7':
        'wlan:_pmo_core_enable_wow_in_fw_FW_not_ready_to_WOW_reason_code_7',
    'PM: Some devices failed to suspend, or early wake event detected':
        'PM:_Some_devices_failed_to_suspend_or_early_wake_event_detected',
    'PM: Last active Wakeup Source: vdev_stop': 'PM:_Last_active_Wakeup_Source_vdev_stop',
    'ipa_pm ipa_pm_handle_suspend:1280 Client IPA_CLIENT_TEST4_CONS woke up the system':
        'ipa_pm:_ipa_pm_handle_suspend_-_Client_IPA_CLIENT_TEST4_CONS_woke_up_the_system',
}
MAIN = '''package com.samsung.android.settings.extended.ui;
public class Last{public static void main(String[] a)throws Exception{
 String text=new String(System.in.readAllBytes(),"UTF-8");
 System.out.print(a.length>0 ? K4BootEvidence.resetFacts(k->k.equals("sys.k4.reset_cause")?a[0]:"","") : K4BootEvidence.console(text,12000));}}'''

def main():
    with tempfile.TemporaryDirectory() as temp:
        trial = Path(temp)/'Last.java'
        trial.write_text(MAIN)
        limits.run(['javac', '--release', '11', '-d', temp, trial, ROOT/'src/settings/K4BootEvidence.java'], check=True)
        def java(text='', *args):
            return limits.run(['java', '-cp', temp, 'com.samsung.android.settings.extended.ui.Last', *args], check=True,
                              input=text, capture_output=True, text=True).stdout
        log = ''.join(f'[ {n}.000000][  T{n}] {line}\n' for n, line in enumerate(KEPT, 100))
        shown = java(log).split('\n')
        assert shown[0] == '0', shown
        for n, words in enumerate(KEPT.values(), 100):
            assert f'{n}.000000_{words}' in shown, (words, shown)

        lines = [f'{d} {pad}{s}{end}' for d in DRIVERS for s in SECRETS for pad in ('', 'to ', 'error ', 'SSID=', '"')
                 for end in ('', ' failed', '" up')]
        out = java(''.join(f'[ {n}.000001][ T1] {line}\n' for n, line in enumerate(lines)))
        # each piece of a secret that names or numbers someone; single digits and hex pairs say nothing alone
        for piece in ('MyHomeNet', 'Jane', 'jane', 'doe', 'gmail', '358', '4567', '040', '192', '168', 'fe80', '1c2d',
                      'R5CR30ABCDE', '244051', 'aa:bb', 'b1', '02:00', '02_00'):
            text = '\n'.join(l.split('_', 1)[1] for l in out.split('\n')[1:] if '_' in l)
            assert piece not in text, (piece, [l for l in out.split('\n') if piece in l][:3])
        assert java('[ 1.0] MyHomeNet: suspend failed\n').strip() == '1', 'a line of an unlisted driver stays out'

        crash = '[ 900.000001] pc : kgsl_free+0x1c/0x40\n[ 900.000002] Kernel panic - not syncing: Oops\n'
        noisy = crash + ''.join(f'[ {n}.000000] ipa_pm ipa_pm_handle_suspend: Client woke up\n' for n in range(901, 3000))
        out = java(noisy)
        assert out.count('Client_woke_up') == 3 and '2999.000000' in out and 'kgsl_free' in out and 'Oops' in out, out[:300]

        p = cases.Phone(temp)
        p.image(22, {22: cases.entry(22, extra='500.1: ARC_STATUS_AT_TIMEOUT 0x1112114e 0x221201b8 0x6606003e 0x1113104e\n'
                                       '500.2: DDRAUX_SEQUENCER_STATUS 0x27a 0x2e2 0x78127811 0x17800\n')})
        p.props.update(p.run('--boot'))
        cause = p.props.get('sys.k4.reset_cause', '')
        assert cause.startswith('n=22 arc=0x') and cause.count(':') == 6, cause
        assert 'reset_cause=' + cause.replace(' ', ',') + '\n' in java('', cause)
        assert 'reset_cause=unreadable\n' in java('', cause + ' Jane')
    print('PASS: last driver lines kept, personal data withheld, registers of the newest reset in the report')

if __name__ == '__main__': main()
