// Code added to com.qti.chi.override.so (BuildId 6be28fc1...), SecUsecaseSingleAuto. Linked at 0x535d00.
// Entered from CommonProcessResult in place of its first pthread_mutex_lock(m_resultLock):
//   x0 = the lock, x22 = ChiCaptureResult*, x27 = session id, x28 = this. Ends in that pthread_mutex_lock.
// Waits, WITHOUT that lock, until the ring slot this result will overwrite is no longer read by a photo.
    .equ BASE, 0x535d00
    .macro callto insn, addr
    \insn cave - BASE + \addr
    .endm
    .equ LOCK, 0x5324e0            // pthread_mutex_lock
    .equ UNLOCK, 0x532500          // pthread_mutex_unlock
    .equ TIMEDWAIT, 0x5335b0       // Condition::TimedWait(pthread_mutex_t*, unsigned ms): 0 = signalled
cave:
    stp x29, x30, [sp, #-0x50]!
    mov x29, sp
    stp x19, x20, [sp, #0x10]
    stp x21, x22, [sp, #0x20]
    stp x23, x24, [sp, #0x30]
    stp x25, x26, [sp, #0x40]
    mov x19, x0
    ldr w20, [x22]                 // result frame number
    add x9, x28, #0x7d, lsl #12
    ldr w10, [x9, #0x5f4]          // ring size
    cbz w10, done
    udiv w11, w20, w10
    msub w21, w11, w10, w20        // slot
    cmp w21, #12
    b.hs done
    // which of the two rings does this result write to?
    mov w23, wzr                   // RDI ring (raw frame or its metadata)
    mov w24, wzr                   // FD ring
    ldr w12, [x22, #0x10]          // number of output buffers
    ldr x13, [x22, #0x18]          // output buffers, 0x70 bytes each, stream at +8
    add x14, x28, #0xaf, lsl #12
    add x14, x14, #0x888
    ldp x15, x16, [x14, #0x10]     // the two RDI streams
    ldr x17, [x14, #0x38]          // FD stream
1:  cbz w12, 2f
    ldr x11, [x13, #8]
    cmp x11, x15
    ccmp x11, x16, #4, ne
    csinc w23, w23, wzr, ne
    cmp x11, x17
    csinc w24, w24, wzr, ne
    add x13, x13, #0x70
    sub w12, w12, #1
    b 1b
2:  // realtime metadata goes into the RDI slot too, under the conditions CopyResultMetadata tests
    cbnz w27, 3f
    ldr x11, [x22, #0x50]
    cbz x11, 3f
    and w12, w20, #0xff
    add x13, x28, #0xbf, lsl #12
    add x13, x13, #0xe88
    ldr w14, [x13, w12, uxtw #2]
    cmp w14, #1
    b.eq 5f
    add x13, x28, #0xc0, lsl #12
    add x13, x13, #0xed4
    add x13, x13, w12, uxtw #3
    ldp w14, w15, [x13]            // internal RDI / FD request
    cmp w14, #1
    ccmp w15, #1, #4, ne
    b.eq 5f
    mov w14, #0x30
    umaddl x13, w21, w14, x9
    ldr x14, [x13, #0x2e0]         // slot has no metadata yet
    cbnz x14, 3f
5:  mov w23, #1
3:  cbz w23, 4f
    mov w14, #0x30
    umaddl x25, w21, w14, x9
    add x25, x25, #0x2d8           // RDI slot: frame +0, state +0x20
    add x26, x25, #0x20
    add x23, x28, #0x80, lsl #12
    add x23, x23, #0x600           // its lock +0, wait lock +0x10, condition +0x18, waited frame +0x20
    add x21, x9, w21, uxtw #4      // keep the FD slot address for later
    bl wait
    b 6f
4:  add x21, x9, w21, uxtw #4
6:  cbz w24, done
    add x25, x21, #0x528           // FD slot: frame +0, state +4
    add x26, x25, #4
    add x23, x28, #0x80, lsl #12
    add x23, x23, #0x628
    bl wait
done:
    mov x0, x19
    ldp x19, x20, [sp, #0x10]
    ldp x21, x22, [sp, #0x20]
    ldp x23, x24, [sp, #0x30]
    ldp x25, x26, [sp, #0x40]
    ldp x29, x30, [sp], #0x50
    callto b, LOCK

// x23 = lock block, x25 = &slot frame, x26 = &slot state
wait:
    stp x29, x30, [sp, #-0x20]!
    mov x29, sp
    str x20, [sp, #0x10]
    ldr x0, [x23]
    callto bl, LOCK
    ldr w20, [x26]
    ldr w9, [x25]
    cmp w20, #2
    b.ne 7f
    str x9, [x23, #0x20]           // the releasing thread signals only for this frame
7:  ldr x0, [x23]
    and w20, w9, #0xff
    callto bl, UNLOCK
    ldr w9, [x26]
    cmp w9, #2
    b.ne 9f
    // high resolution shots release the ring themselves: Samsung does not wait for them
    add x9, x28, #0x18c, lsl #12
    add x9, x9, #0xa84
    ldr w9, [x9, w20, uxtw #2]
    cbnz w9, 9f
    ldr x0, [x23, #0x10]
    callto bl, LOCK
8:  ldr w9, [x26]                  // tested under the lock the signal is sent under: it cannot be missed
    cmp w9, #2
    b.ne 10f
    ldp x1, x0, [x23, #0x10]
    mov w2, #3000
    callto bl, TIMEDWAIT
    cbz w0, 8b
10: ldr x0, [x23, #0x10]
    callto bl, UNLOCK
9:  ldr x20, [sp, #0x10]
    ldp x29, x30, [sp], #0x20
    ret
