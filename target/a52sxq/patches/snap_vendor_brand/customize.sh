# Samsung's SNAP stack opens a session only when __system_property_get("ro.product.manufacturer") is exactly "samsung":
# libsnap_aidl.snap.samsung.so (system, client) and libsnap_vndk.so / libsnaplite_native.so (vendor, snap-service).
# Attestation modules that spoof the manufacturer (owner's daily 2026-12-12: rkp_mfr_auto -> Xiaomi) made both report
# "Unsupported Device"; front Portrait then crashed in libsrib_CNNInterface (SIGSEGV on unallocated CNN buffers).
# Point that string at ro.product.vendor.brand (same length, set by the vendor image, readable by the vendor service,
# not spoofed by attestation modules).
python3 - "$WORK_DIR" << 'PYEOF' || ABORT "Failed to patch the SNAP device check"
import glob, os, struct, sys
W = sys.argv[1]
old, new = b"\0ro.product.manufacturer\0", b"\0ro.product.vendor.brand\0"
def require(condition, message):
    if not condition:
        raise SystemExit(message)

require(len(old) == len(new), "SNAP property length mismatch")
files = []
for pat in ("system/system/lib*/libsnap_aidl*.so", "vendor/lib*/libsnap_vndk.so", "vendor/lib*/libsnaplite_native.so"):
    files += sorted(glob.glob(os.path.join(W, pat)))
require(any(f.endswith("lib64/libsnap_aidl.snap.samsung.so") for f in files), "libsnap_aidl missing")
require(any(f.endswith("lib64/libsnap_vndk.so") for f in files), "libsnap_vndk missing")
# Require the matching ABI only when the staged consumer references it.
for directory in ("vendor/lib", "vendor/lib64"):
    for consumer, dependency in (
        ("libPersonal_core.camera.samsung.so", "libsnap_vndk.so"),
        ("libsnaplite_wrapper.so", "libsnaplite_native.so"),
    ):
        path = os.path.join(W, directory, consumer)
        if os.path.isfile(path):
            with open(path, "rb") as stream:
                if b"\0" + dependency.encode() + b"\0" in stream.read():
                    require(os.path.isfile(os.path.join(W, directory, dependency)),
                            f"{directory}/{consumer} needs {dependency}")

# Check every donor before touching the shared build inputs.
pending = []
for p in files:
    b = open(p, "rb").read()
    rel = os.path.relpath(p, W)
    # The 32-bit and 64-bit vendor files share a basename and property key.
    # Require little-endian ET_DYN with the ABI expected by the loader.
    directory = os.path.basename(os.path.dirname(p))
    expected = {"lib": (1, 40), "lib64": (2, 183)}  # EM_ARM, EM_AARCH64
    require(len(b) >= 64 and b[:4] == b"\x7fELF" and b[5] == 1,
            rel + ": expected a little-endian ELF library")
    kind, machine = struct.unpack_from("<HH", b, 16)
    require(kind == 3 and (b[4], machine) == expected.get(directory),
            rel + ": incompatible SNAP library type or architecture")
    if b.count(old) == 0:
        require(b.count(new) >= 1, rel + ": no manufacturer check found")
        print("  - " + rel + " already reads ro.product.vendor.brand")
        continue
    require(b.count(old) == 1, "%s: ro.product.manufacturer string count %d" % (rel, b.count(old)))
    pending.append((p, rel, b.replace(old, new, 1)))

for p, rel, patched in pending:
    with open(p + ".tmp", "wb") as stream:
        stream.write(patched)
    os.chmod(p + ".tmp", os.stat(p).st_mode)
    os.replace(p + ".tmp", p)
    print("  - " + rel + ": SNAP device check reads ro.product.vendor.brand")
PYEOF
