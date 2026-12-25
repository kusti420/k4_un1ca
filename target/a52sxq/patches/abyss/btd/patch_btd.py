#!/usr/bin/env python3
"""abyss-btd: the AVRCP service must outlive every call into it.

shutdown() ran shim_avrcp_cleanup() while abyss-bt-events (or the client reader) was inside
shim_avrcp_set_playstate(): that copied g_media_callbacks, dropped g_avrcp_mutex and then called
SendMediaUpdate() on a service whose connection handler the stack was deleting. The walk over the deleted
device map read null + 0x28 (SIGSEGV on 2026-12-22 when leaving Abyss).

One owner: g_avrcp_mutex now covers the whole call, and shim_avrcp_cleanup() takes the pointer away under that
mutex BEFORE it asks the service to go. A call is therefore finished before the teardown starts, or never made.
SendMediaUpdate() only posts to the stack's main thread, and the stack calls our callbacks on its JNI thread
without holding its device map lock, so the longer hold cannot deadlock.

The AOSP tree this binary was built from no longer exists on the build PC, so the two functions are rewritten in
place, instruction for instruction (no new code, same size). The same change as source: btd/teardown.patch.
usage: patch_btd.py IN OUT
"""
import hashlib, struct, sys

OLD = "16741501199ca00559d6a520629cb41860e54606a35cc7b3f4045e67790878b8"
# the bytes patch() replaces (test/btd_teardown.sh rebuilds the old file from them)
ORIGINAL = {
    0x38f79c: (
        "60f643f9080040f9081940f900013fd6b34f00f073221d91e00313aa33f1fd97b54f00f0b5e21e91f60315aac08e40f8"
        "99350094a84f00f0e00313aab60200f9bf0a00f9df0200f91ff903f932f1fd97"
    ),
    0x38fbc0: (
        "a04f00f000201d91e002803de90a00f95bb503b937f0fd97df021a6ba8020052e813881ae802003728e5ffb008e91891"
        "bf020071c9e9ffb02919199141e8fff021dc24912411889a02eaff904290049180008052e303132a72e72694340100b4"
        "880240f9df021a6be00314aae2079f1ae103152ae3031f2a080140f900013fd6"
    ),
}
MUTEX_LOCK, MUTEX_UNLOCK = 0x30BC84, 0x30BCB0


def words(d, a, b):
    return [struct.unpack_from("<I", d, x)[0] for x in range(a, b, 4)]


def bl(at, to):
    return 0x94000000 | ((to - at) >> 2 & 0x3FFFFFF)


def bl_target(w, at):
    assert w >> 26 == 0x25, f"no bl at {at:#x}"
    o = w & 0x3FFFFFF
    return at + ((o - (1 << 26) if o >> 25 else o) << 2)


def patch(d):
    out = bytearray(d)

    def put(at, ws):
        for i, w in enumerate(ws):
            struct.pack_into("<I", out, at + 4 * i, w)

    # shim_avrcp_cleanup: [Cleanup call: 4 words][lock .. g_media_callbacks = nullptr .. unlock: 16 words]
    call, body = 0x38F79C, 0x38F7AC
    c, b = words(d, call, body), words(d, body, 0x38F7EC)
    assert c == [0xF943F660, 0xF9400008, 0xF9401908, 0xD63F0100], "cleanup call"
    assert bl_target(b[3], body + 12) == MUTEX_LOCK and bl_target(b[15], body + 60) == MUTEX_UNLOCK
    tree = bl_target(b[8], body + 32)
    b[3], b[8], b[15] = bl(call + 12, MUTEX_LOCK), bl(call + 32, tree), bl(call + 60, MUTEX_UNLOCK)
    c[0] = 0xF9405260  # ldr x0, [x19, #0xa0]: x19 is &g_avrcp_mutex now, g_avrcp is 0xa0 behind it
    put(call, b + c)

    # shim_avrcp_set_playstate: move the unlock (adrp, add, bl) from 0x38fbc0 behind the call at 0x38fc3c
    s, e = 0x38FBC0, 0x38FC40
    w = words(d, s, e)
    at = lambda a: (a - s) // 4
    assert bl_target(w[at(0x38FBD4)], 0x38FBD4) == MUTEX_UNLOCK
    assert w[at(0x38FC3C)] == 0xD63F0100, "SendMediaUpdate call"
    log = bl_target(w[at(0x38FC18)], 0x38FC18)
    new = w[2:5] + w[6:]
    end = s + 4 * len(new)          # the unlock starts here; both skips must land on it
    p = 0x38FBE4 - 12
    assert w[at(0x38FBE4)] & 0x7F00001F == 0x37000008, "tbnz w8"
    new[at(p)] = (w[at(0x38FBE4)] & ~(0x3FFF << 5)) | (end - p) >> 2 << 5
    p = 0x38FC1C - 12
    assert w[at(0x38FC1C)] & 0xFF00001F == 0xB4000014, "cbz x20"
    new[at(p)] = (w[at(0x38FC1C)] & ~(0x7FFFF << 5)) | (end - p) >> 2 << 5
    new[at(0x38FC18 - 12)] = bl(0x38FC18 - 12, log)
    put(s, new + w[0:2] + [bl(e - 4, MUTEX_UNLOCK)])
    return bytes(out)


if __name__ == "__main__":
    data = open(sys.argv[1], "rb").read()
    assert hashlib.sha256(data).hexdigest() == OLD, "not the abyss-btd of 2026-11-22"
    open(sys.argv[2], "wb").write(patch(data))
