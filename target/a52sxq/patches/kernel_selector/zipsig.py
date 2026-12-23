#!/usr/bin/env python3
# zipsig.py <zip> <x509.pem>: is <zip> whole-file signed (signapk -w) with that certificate's key? Applies the checks a
# recovery applies (bootable/recovery otautil/verifier.cpp): the 6 byte footer, one end-of-central-directory record,
# and the signature over everything before the comment length. Exit 0 valid, 1 with the reason otherwise.
import subprocess
import sys
import tempfile


def check(path, cert):
    with open(path, "rb") as f:
        data = f.read()
    footer = data[-6:]
    if len(footer) != 6 or footer[2:4] != b"\xff\xff":
        return "no whole-file signature"
    start = int.from_bytes(footer[:2], "little")
    comment = int.from_bytes(footer[4:], "little")
    eocd = data[-(comment + 22):]
    if not 6 < start <= comment or len(eocd) != comment + 22 or eocd[:4] != b"PK\x05\x06":
        return "malformed signature footer"
    if int.from_bytes(eocd[20:22], "little") != comment or b"PK\x05\x06" in eocd[4:]:
        return "malformed end of central directory"
    with tempfile.NamedTemporaryFile() as sig, tempfile.NamedTemporaryFile() as body:
        sig.write(data[-start:-6])
        sig.flush()
        body.write(data[:-(comment + 2)])
        body.flush()
        # -nointern: only <cert> may be the signer; -noverify: no chain, the recovery pins the key itself
        run = subprocess.run(["openssl", "cms", "-verify", "-binary", "-inform", "DER", "-in", sig.name,
                              "-content", body.name, "-certfile", cert, "-nointern", "-noverify",
                              "-out", "/dev/null"], capture_output=True)
    return None if run.returncode == 0 else "signature does not verify with this certificate"


if __name__ == "__main__":
    reason = check(sys.argv[1], sys.argv[2])
    if reason:
        sys.exit(f"{sys.argv[1]}: {reason}")
