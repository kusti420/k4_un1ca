#!/usr/bin/env python3
"""nfc_slsi_config: the real customize.sh on the real firmware files, or on a small fixture without them; bad input stops the build.

--before: judge the ROM's file without the patch (must fail).
"""
import io, os, pathlib, subprocess, sys, tempfile, zipfile
M = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(M)); sys.dont_write_bytecode = True
import nfc_conf as c
FW = next((p for p in (pathlib.Path(os.environ.get("FW_DIR") or "/none"), M.parents[3] / "out/fw",
           pathlib.Path.home() / "agents/claude-handoff/oneui9-205-private/out/fw") if (p / "SM-A528B_BTU/system").is_dir()), None)
VALUE = dict(NFA_STORAGE='"/data/nfc"', NFA_DM_DISC_DURATION_POLL="500", AID_MATCHING_MODE="0x01", NCI_RESET_TYPE="0x00", PARTIAL_AID="{02:01:05}")
stock = "# stock\n" + "".join(f"{k}={VALUE.get(k, '1')}\n" for k in c.STOCK)
s26 = "NFA_DM_DISC_DURATION_POLL=1050\nAID_MATCHING_MODE=0x03\nNCI_RESET_TYPE=0x02\n" + "".join(f"{k}=1\n" for k in c.DROP) + "".join(f"{k}={v}\n" for k, (v, _) in c.KEEP.items())
lib = b"\0NFC\0" + b"\0".join(k.encode() for k in ["libnfc-nci.conf", *c.KEEP, *(k for k, r in c.STOCK.items() if r), "END"])
def capex(image):
    inner, outer = io.BytesIO(), io.BytesIO()
    with zipfile.ZipFile(inner, "w") as z: z.writestr("apex_payload.img", image)
    with zipfile.ZipFile(outer, "w") as z: z.writestr("original_apex", inner.getvalue())
    return outer.getvalue()
vendor = "DEFAULT_ROUTE=0x83\nISO_DEP_MAX_TRANSCEIVE=0xFEFF\n"; apex = capex(lib)
if FW:
    A, B = FW / "SM-A528B_BTU", FW / "SM-S948B_EUX/system/system"
    stock, s26 = ((p / "etc/libnfc-nci.conf").read_text() for p in (A / "system/system", B))
    vendor, apex = (A / "vendor/etc/libnfc-sec-vendor.conf").read_text(), (B / "apex/com.android.nfcservices.capex").read_bytes()


def build(stock=stock, rom=s26, apex=apex, vendor=vendor, hal=True):
    with tempfile.TemporaryDirectory() as d:
        w, f = pathlib.Path(d) / "w", pathlib.Path(d) / "fw/SM-A528B_BTU/system/system/etc"
        for p in (w / "system/system/etc", w / "system/system/apex", w / "vendor/etc", w / "vendor/lib64", f): p.mkdir(parents=True)
        (f / "libnfc-nci.conf").write_text(stock); (w / "vendor/etc/libnfc-sec-vendor.conf").write_text(vendor)
        out = w / "system/system/etc/libnfc-nci.conf"; out.write_text(rom)
        (w / "system/system/apex/com.android.nfcservices.capex").write_bytes(apex)
        if hal: (w / "vendor/lib64/nfc_nci_sec.so").touch()
        r = subprocess.run(["bash", "-c", 'ABORT() { echo "$1" >&2; exit 9; }; SET_METADATA() { :; }; . "%s"' % (M / "customize.sh")], capture_output=True, text=True,
                           env=dict(PATH="/usr/bin:/bin", WORK_DIR=str(w), FW_DIR=d + "/fw", SRC_DIR=str(M.parents[3]), TARGET_FIRMWARE="SM-A528B/BTU/1"))
        return r.returncode, out.read_text(), r.stderr


def right(text):
    k = c.keys(text, "result"); want = c.keys(stock, "stock"); bad = [f"{n}={k.get(n)} instead of {v}" for n, v in want.items() if k.get(n) != v]
    return bad + [f"{n}={k.get(n)} instead of {v}" for n, (v, _) in c.KEEP.items() if k.get(n) != v] + [f"{n} is an S26 key" for n in c.DROP if n in k]


assert right(s26), "the S26 file must not pass"
assert right(stock) == [f"{n}=None instead of {v}" for n, (v, _) in c.KEEP.items()], "the plain stock file must lack the added keys"
if "--before" in sys.argv: sys.exit("FAIL without the patch:\n  " + "\n  ".join(right(s26)))
rc, text, err = build(); assert rc == 0 and not right(text), (err, right(text))
for name, change in dict(hal=dict(hal=False), new_s26_key=dict(rom=s26 + "\nNEW_KEY=1\n"), new_stock_key=dict(stock=stock + "\nNEW_KEY=1\n"),
                         value=dict(rom=s26.replace("PWR_STATE=0x3B", "PWR_STATE=0x01")), twice=dict(stock=stock + "\nNCI_RESET_TYPE=0x00\n"),
                         library=dict(apex=capex(lib.replace(b"OFFHOST_AID", b"XFFHOST_AID"))), overlap=dict(vendor=vendor + "\nNCI_RESET_TYPE=1\n")).items():
    got = build(**change); assert got[0] == 9 and got[1] == change.get("rom", s26), (name, got[0], got[2])
assert build(rom=text)[:2] == (0, text), "a second run must change nothing"
print("OK, 7 bad inputs stop the build,", "real firmware files" if FW else "fixture only, no firmware here")
