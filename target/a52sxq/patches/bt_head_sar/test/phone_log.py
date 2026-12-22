"""The phone log checker on good and bad runs."""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from phone_test import check, snoop

E = {1: "D/AS.AudioDeviceBroker( 1): Send receiver_sar state true", 0: "D/AS.AudioDeviceBroker( 1): Send receiver_sar state false"}
def S(mode, how="sent"): return "I/BtHeadSar( 1): HCI FC2D 26 0%d %s" % (mode, how)
def B(state): return "D/BluetoothManagerService( 1): broadcastIntentStateChange: action=STATE_CHANGED prevState=X newState=" + state

good = {
    "call": ([E[1], S(1), E[0], S(0)], [1, 0]),
    "Bluetooth off and on at the ear": ([E[1], S(1), B("TURNING_OFF"), B("OFF"), B("ON"), B("ON"), S(1), E[0], S(0)], [1, 1, 0]),
    "process died": ([E[1], S(1), E[0], S(0, "not sent, Bluetooth is not on"), B("OFF"), B("ON"), S(0)], [1, 0]),
}
bad = {
    "no reaction": [E[1], E[0]],
    "sent twice": [E[1], S(1), S(1)],
    "wrong mode": [E[1], S(0)],
    "nothing after Bluetooth came on": [B("OFF"), B("ON")],
    "failed": [E[1], S(1, "failed")],
}
for name, (log, sent) in good.items():
    assert check(log) == (None, sent), (name, check(log))
for name, log in bad.items():
    assert check(log)[0], name
assert snoop(b"xx\x01\x2d\xfc\x02\x26\x01yy\x01\x2d\xfc\x02\x26\x00\x01\x2d\xfc\x0a\x27") == [1, 0]
print("ok   phone log checker: %d good, %d bad runs" % (len(good), len(bad)))
