#!/usr/bin/env python3
"""VaultKeeperService: nobody can switch on the download-mode block of Auto Blocker.

Usage: vault_guard.py DECODED_SERVICES_JAR

The vault "RAMPART" is read by the stock bootloader, not by Android: while its first byte is 1, download mode answers
"AUTO BLOCKER IS ON. CAN'T DOWNLOAD" to every Odin session, also after a ROM change or in a boot loop. On a custom ROM
that can leave a phone without a way back. Every Java client reaches the vault through these two binder methods, so
they refuse any RAMPART data whose first byte is not 0. Writing 0 stays possible: it clears a block the phone already has.
-0x6a is the service's own "permission denied".
"""
import glob
import re
import sys

NAME = "autoBlockerDataAllowed(Ljava/lang/String;[B)Z"
CLS = "Lcom/android/server/VaultKeeperService;"
CHECK = """
    invoke-static {p1, p3}, %s->%s

    move-result v0

    if-nez v0, :auto_blocker_allowed

    const/16 v0, -0x6a

    return v0

    :auto_blocker_allowed
""" % (CLS, NAME)
HELPER = """
.method public static %s
    .locals 2

    const/4 v0, 0x1

    if-eqz p0, :allowed

    const-string v1, "RAMPART"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :allowed

    const/4 v0, 0x0

    if-eqz p1, :refused

    array-length v1, p1

    if-eqz v1, :refused

    aget-byte v1, p1, v0

    if-nez v1, :refused

    const/4 v0, 0x1

    :allowed
    return v0

    :refused
    const-string v0, "VaultKeeperService"

    const-string v1, "Auto Blocker's download mode block refused: this ROM never locks download mode"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return v0
.end method
""" % NAME


def patch(text):
    if NAME in text:
        sys.exit("vault_guard: already patched")
    for sig in ("initialize(Ljava/lang/String;[B[B[B[B)I", "write(Ljava/lang/String;I[B[B[B)I"):
        # a non-range invoke reaches p3 only up to v15
        found = re.findall(r"^\.method [^\n]*\b" + re.escape(sig) + r"\n    \.locals (\d+)\n", text, re.M)
        if len(found) != 1 or not 1 <= int(found[0]) <= 12:
            sys.exit("vault_guard: %s has changed: %s" % (sig, found))
        text = re.sub(r"(^\.method [^\n]*\b" + re.escape(sig) + r"\n    \.locals \d+\n)", lambda m: m[1] + CHECK, text,
                      flags=re.M)
    # A native method this patch has not seen could be a new way into the vault: look before shipping it.
    natives = set(re.findall(r"^\.method [^\n]*\bnative (\w+)\(", text, re.M))
    known = {"nativeCheckDataWritable", "nativeDestroy", "nativeEncryptMessage", "nativeGenerateHotpCode",
             "nativeGetProcessName", "nativeGetSystemSolution", "nativeInitialize", "nativeIsInitialized",
             "nativeMigrationStorage", "nativeRead", "nativeSensitiveBox", "nativeVerifyCertificate", "nativeWrite"}
    if natives - known:
        sys.exit("vault_guard: unknown native methods %s" % sorted(natives - known))
    for call in ("nativeInitialize", "nativeWrite"):
        if natives and len(re.findall(r"^    invoke-[^\n]*;->%s\(" % call, text, re.M)) != 1:
            sys.exit("vault_guard: %s is not called exactly once" % call)
    return text.rstrip("\n") + "\n" + HELPER


if __name__ == "__main__":
    files = glob.glob(sys.argv[1] + "/smali*/com/android/server/VaultKeeperService.smali")
    if len(files) != 1:
        sys.exit("vault_guard: VaultKeeperService: %d files" % len(files))
    new = patch(open(files[0]).read())
    open(files[0], "w").write(new)
