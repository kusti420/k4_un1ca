# libnfc_vendor_extn.so, PlatformAbstractionLayer.cpp: the file's static objects are declared as
#   unique_ptr<PlatformAbstractionLayer> sPlatformAbstractionLayer;  ...  { sp<ISehNfc>, shared_ptr<aidl ISehNfc> } mNxpNfcHal;
# so exit() destroys mNxpNfcHal first. ~sp() drops the last reference but leaves the pointer, then
# ~PlatformAbstractionLayer() ("mNxpNfcHal = nullptr") releases the freed object again: SIGSEGV at 0 in RefBase::decStrong.
# ~PlatformAbstractionLayer() already releases and clears both references, on NFC off (vendor_nfc_de_init) and at exit.
# So the second, separate registration of mNxpNfcHal's destructor goes: one "bl __cxa_atexit" becomes a nop.
python3 - "$WORK_DIR/system/system/lib64/libnfc_vendor_extn.so" << 'PYEOF' || ABORT "Failed to patch the NFC extension's exit order"
import os, struct, sys
p = sys.argv[1]
b = open(p, "rb").read()
def words(*w): return struct.pack("<%dI" % len(w), *w)
BL, NOP = 0x94000000, 0xd503201f
# end of the file's initialiser: register(unique_ptr), register(string), register(mNxpNfcHal), WriterThread::getInstance()
START, CALL, PLT = 0x46444, 0x46484, 0x56998
if b[:4] != b"\x7fELF" or b[4:6] != b"\x02\x01" or struct.unpack_from("<H", b, 18)[0] != 183:
    sys.exit("not an arm64 library")
phoff, phnum = struct.unpack_from("<Q", b, 32)[0], struct.unpack_from("<H", b, 56)[0]
seg = [struct.unpack_from("<IIQQQQ", b, phoff + 56 * i) for i in range(phnum)]
off = [o + CALL - va for t, fl, o, va, _, size in seg if t == 1 and fl & 1 and va <= START and CALL + 4 <= va + size]
if len(off) != 1: sys.exit("code segment not found")
off = off[0]
def bl(at, to): return BL | ((to - at) >> 2 & 0x3ffffff)
def adr(rd, at, to): d = to - at; return 0x10000000 | (d & 3) << 29 | (d >> 2 & 0x7ffff) << 5 | rd
def adrp(rd, at, to): d = (to >> 12) - (at >> 12); return 0x90000000 | (d & 3) << 29 | (d >> 2 & 0x7ffff) << 5 | rd
def ldr(rt, rn, o): return 0xf9400000 | (o >> 3) << 10 | rn << 5 | rt
MOV_X2_X19, MOV_X0_X20 = 0xaa1303e2, 0xaa1403e0
want = words(adrp(1, 0x46444, 0x5d000), NOP, adr(0, 0x4644c, 0x446fc), ldr(1, 1, 0xf30), MOV_X2_X19, bl(0x46458, PLT),
             adrp(1, 0x4645c, 0x5e000), MOV_X0_X20, MOV_X2_X19, ldr(1, 1, 0xd8), bl(0x4646c, PLT),
             adrp(1, 0x46470, 0x5e000), NOP, adr(0, 0x46478, 0x44748), ldr(1, 1, 0xe0), MOV_X2_X19)
if b[off - (CALL - START):off] != want:
    sys.exit("another version of the library: check the order of its static objects again")
now = struct.unpack_from("<I", b, off)[0]
if now == NOP: print("  - already patched"); sys.exit(0)
if now != bl(CALL, PLT): sys.exit("unexpected instruction %08x" % now)
with open(p + ".tmp", "wb") as f: f.write(b[:off] + words(NOP) + b[off + 4:])
os.chmod(p + ".tmp", os.stat(p).st_mode)
os.replace(p + ".tmp", p)
print("  - libnfc_vendor_extn.so: the HAL reference is released once, by its owner")
PYEOF
