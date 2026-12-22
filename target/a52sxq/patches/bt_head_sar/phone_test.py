#!/usr/bin/env python3
"""phone_test.py LOG [SNOOP]: check a phone run of the head SAR backoff.

Phone (this ROM installed, a headset or any BLE device near, Bluetooth on, HCI snoop log on: Developer options,
then Bluetooth off and on):
  adb -s SERIAL logcat -c; adb -s SERIAL logcat -v time > LOG       (leave running, do the steps, then stop it)
  1. Call, or a VoIP app in a call, sound from the earpiece, wait 2 s.          expected 26 01
  2. Speaker on, 2 s; speaker off, 2 s.                                         26 00, 26 01
  3. Connect a wired or Bluetooth headset, 2 s; disconnect, 2 s.                26 00, 26 01
  4. Bluetooth off, 5 s, on, 5 s, still at the earpiece.                        nothing, then 26 01 once
  5. Airplane mode on, 5 s, off, 5 s (VoIP over Wi-Fi keeps the call).          as 4 if Bluetooth went off
  6. Rooted lab phone: kill com.android.bluetooth. Sound must not stop.         26 01 once after the restart
  7. Bluetooth off, end the call, Bluetooth on.                                 26 00 once
  8. Repeat 1 and the end of a call on the second SIM and as a second user.     26 01, 26 00
Every line below is replayed: ear state from AudioDeviceBroker, Bluetooth state from BluetoothManagerService, and the
commands BtHeadSar sent must be exactly the ones those two demand. SNOOP (btsnoop_hci.log) shows what the controller got.
Exit 0 = matches and both modes were seen, 1 = wrong, 2 = the run does not show enough.
"""
import re
import sys

EAR = re.compile(r"Send receiver_sar state (true|false)")
BT = re.compile(r"broadcastIntentStateChange: action=STATE_CHANGED prevState=\S+ newState=(\S+)")
SENT = re.compile(r"BtHeadSar\b.*HCI FC2D 26 0([01]) (sent|not sent|failed)")


def check(lines, bt_on=True):
    """(error or None, modes sent). The log starts with Bluetooth on and nobody at the earpiece."""
    ear, want, sent = 0, [], []
    for n, line in enumerate(lines, 1):
        if m := EAR.search(line):
            now = int(m[1] == "true")
            if now != ear and bt_on:
                want.append((now, n))
            ear = now
        elif m := BT.search(line):
            now = m[1] == "ON"
            if now and not bt_on:
                want.append((ear, n))
            bt_on = now
        elif m := SENT.search(line):
            if not want:
                return "line %d: 26 0%s without a reason" % (n, m[1]), sent
            mode, _ = want.pop(0)
            if int(m[1]) != mode:
                return "line %d: 26 0%s, expected 26 0%d" % (n, m[1], mode), sent
            if m[2] == "failed":
                return "line %d: the Bluetooth app failed" % n, sent
            if m[2] == "sent":
                sent.append(mode)
    if want:
        return "line %d: 26 0%d never sent" % (want[0][1], want[0][0]), sent
    return None, sent


def snoop(data):
    """Modes of the HCI commands 0xFC2D {0x26, mode} in a btsnoop file (H4: 01 2D FC 02 26 mode)."""
    return [m[1][0] for m in re.finditer(rb"\x01\x2d\xfc\x02\x26(.)", data, re.S)]


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3):
        sys.exit(__doc__)
    error, sent = check(open(sys.argv[1], errors="replace"))
    print("sent by BtHeadSar:", " ".join("26 0%d" % m for m in sent) or "nothing")
    if error:
        print("FAIL", error)
        sys.exit(1)
    if len(sys.argv) == 3:
        got = snoop(open(sys.argv[2], "rb").read())
        print("seen by the controller:", " ".join("26 %02x" % m for m in got) or "nothing")
        if got[-len(sent):] != sent:
            print("FAIL the controller did not get the same commands")
            sys.exit(1)
    if {0, 1} - set(sent):
        print("INCOMPLETE: needs a run with 26 01 and 26 00")
        sys.exit(2)
    print("ok")
