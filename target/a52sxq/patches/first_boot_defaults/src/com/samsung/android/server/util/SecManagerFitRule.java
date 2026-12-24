package com.samsung.android.server.util;

import java.io.IOException;
import java.io.InputStream;

/**
 * Does the installed KernelSU manager fit the running kernel? Pure logic, no Android dependencies (host test:
 * ../../../../../../test/run.sh). The manager works only when its own UAPI number equals the kernel's (Natives.kt,
 * isFullFeatured: isManager && kernelUAPIVersion == managerUAPIVersion): with BakaSU 1.0.0 (UAPI 7) on a UAPI 5 kernel
 * it hides the root and module pages, although the kernel still accepts it (same signature) and keeps every grant.
 */
final class SecManagerFitRule {
    /** Fits, or not enough is known to say otherwise: leave the manager alone. */
    static final int LEAVE = 0;
    /** Does not fit and the ROM's own manager does: put that one back. */
    static final int RESTORE = 1;
    /** Does not fit, but the user has installed it again after a restore, or the ROM has none that fits: only say so. */
    static final int TELL = 2;

    private static final byte[] MARK = {'(', 'u', 'a', 'p', 'i', ':', ' '};

    private SecManagerFitRule() {}

    /** UAPI a ksud binary was built for: its version string holds "(uapi: N)" (ksud defs.rs); 0 when there is none. */
    static int uapiOf(InputStream ksud) throws IOException {
        byte[] buf = new byte[65536];
        int matched = 0;    // bytes of MARK seen; MARK.length = in the number
        int value = 0;
        for (int n = ksud.read(buf); n != -1; n = ksud.read(buf)) {
            for (int i = 0; i < n; i++) {
                byte b = buf[i];
                if (matched == MARK.length) {
                    if (b >= '0' && b <= '9' && value < 100000) {
                        value = value * 10 + (b - '0');
                        continue;
                    }
                    if (b == ')' && value > 0) return value;
                    matched = 0;
                    value = 0;
                }
                // '(' occurs only at the start of MARK, so a mismatch can only restart there
                matched = b == MARK[matched] ? matched + 1 : b == MARK[0] ? 1 : 0;
            }
        }
        return 0;
    }

    /** All UAPI numbers: 0 = unknown. {@code restored}: the ROM build has already replaced this very version once. */
    static int decide(int kernel, int installed, int rom, boolean restored) {
        if (kernel <= 0 || installed <= 0 || installed == kernel) return LEAVE;
        return rom == kernel && !restored ? RESTORE : TELL;
    }
}
