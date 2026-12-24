# init stops a service with killProcessGroupOnce(SIGTERM). In the Android 16 QPR libprocessgroup the "once" loop sends
# the signal again before it looks at the once flag, so every service gets two SIGTERMs microseconds apart (the A52s
# stock Android 14 library sends one). The vendor handlers run twice on two threads then: the fingerprint HAL's second
# copy lands on its "POSIX timer 0" thread, puts a 1 MiB frame on that stack and dies with SIGSEGV; cnss-daemon
# destroys a mutex the other copy still uses.
# AArch64, KillProcessGroup loop body: "mov w0; mov w1; mov w2; bl send; tbnz once, out" becomes
# "tbnz once, out; mov w0; mov w1; mov w2; bl send". The first send before the loop is unchanged, and so is every
# caller that did not ask for "once" (SIGKILL, waiting for the group to empty).
HEX_PATCH_ONCE "$WORK_DIR/system/system/lib64/libprocessgroup.so" \
    "e003182ae103132ae203172afaa50094f5100037" "75110037e003182ae103132ae203172af9a50094" || \
    { ABORT "sigterm_once: review the changed libprocessgroup.so"; return 1; }
