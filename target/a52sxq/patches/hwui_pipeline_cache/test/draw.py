"""Runs the save decision at the end of SkiaVulkanPipeline::draw (real machine code) against a small GrVkGpu and a model
of ShaderCache::store (0x908f60) and of its delayed write (0x7631f8), as read from the same library."""
import struct, sys

orig, lib = (open(p, 'rb').read() for p in sys.argv[1:3])
START, END, STORE, HASNEW, CANDETECT = 0x780690, 0x7806e4, 0x5030d0, 0xabaebc, 0xabaeac
DIRECT, CTX, GPU, CAPS, VTABLE = 0xe04448, 0x10000000, 0x20000000, 0x30000000, 0x40000000
word = lambda b, a: struct.unpack_from('<I', b, a)[0]
sx = lambda v, n: v - (1 << n) if v >> (n - 1) & 1 else v
bad = []


def check(what, got, want):
    if got != want:
        bad.append(f'{what}: got {got!r}, want {want!r}')


# the facts the patch relies on, from the library itself (file offset = address here)
check('canDetectNewVkPipelineCacheData reads gpu[0x90][0x621]',
      [word(orig, CANDETECT + i) for i in (4, 8, 12)], [0xf9404808, 0x39588500, 0xd65f03c0])
check('hasNewVkPipelineCacheData reads gpu[0x8c9]', [word(orig, HASNEW + i) for i in (4, 8)], [0x39632400, 0xd65f03c0])
check('storeVkPipelineCacheData clears gpu[0x8c9]', word(orig, 0x5030fc), 0x3923267f)
check('same size', len(lib), len(orig))
check('changed only inside the decision',
      lib[:0x7806b0] == orig[:0x7806b0] and lib[END:] == orig[END:], True)


class Phone:
    """One process: ShaderCache's fields, GrVkGpu's flags, the size of the driver's cache."""

    def __init__(self, disk, detect=True, init=True, gpu=True):
        self.disk, self.detect, self.init, self.gpu = disk, detect, init, gpu
        self.trying, self.instore, self.hasnew = True, False, False
        self.old = self.new = -1
        self.size, self.stored, self.reads, self.dirty = disk, disk, [], False

    def compile(self, size, new_shader):
        self.size += size
        self.hasnew = True
        if new_shader:  # ShaderCache::store of a shader
            self.dirty, self.new, self.trying = True, -1, True

    def store(self, limit):  # GrVkGpu::storeVkPipelineCacheData -> ShaderCache::store
        check('mInStoreVkPipelineInProgress during the save', self.instore, True)
        self.hasnew = False
        self.reads.append(limit)
        size = min(self.size, limit)
        if not 0 < size < 0x200000:
            return  # "ShaderCache::store: sizes %d %d not allowed"
        if self.old == -1:
            self.old = self.stored
        if self.new == size:
            self.trying = False
            return
        self.new = self.stored = size

    def write(self):  # the thread, 4 s later
        if self.dirty or self.new != self.old:
            self.disk, self.old, self.dirty = self.stored, self.new, False

    def frame(self):
        mem = {DIRECT: self.init, DIRECT + 0xe0: self.trying, DIRECT + 0xe1: self.instore,
               CTX + 0x80: GPU if self.gpu else 0, GPU: VTABLE, VTABLE + 0xf8: STORE,
               GPU + 0x90: CAPS, CAPS + 0x621: self.detect, GPU + 0x8c9: self.hasnew}
        r, pc, equal = [0] * 32, START, False
        r[23] = CTX
        for _ in range(200):
            if pc == END:
                return
            w = word(lib, pc)
            d, n, m, imm12, nxt = w & 31, w >> 5 & 31, w >> 16 & 31, w >> 10 & 0xfff, pc + 4
            if w & 0x7e000000 == 0x34000000:  # cbz, cbnz
                v = r[d] if w >> 31 else r[d] & 0xffffffff
                if (v != 0) == (w >> 24 & 1):
                    nxt = pc + 4 * sx(w >> 5 & 0x7ffff, 19)
            elif w & 0x7e000000 == 0x36000000:  # tbz, tbnz
                if (r[d] >> ((w >> 31) << 5 | w >> 19 & 31) & 1) == (w >> 24 & 1):
                    nxt = pc + 4 * sx(w >> 5 & 0x3fff, 14)
            elif w & 0x9f000000 == 0x90000000:  # adrp
                r[d] = (pc & ~0xfff) + (sx((w >> 5 & 0x7ffff) << 2 | w >> 29 & 3, 21) << 12)
            elif w & 0xffc00000 == 0x91000000:  # add x, x, imm
                r[d] = r[n] + imm12
            elif w & 0xffc0001f == 0x7100001f:  # cmp w, imm
                equal = (r[n] & 0xffffffff) == imm12
            elif w & 0xff00001f == 0x54000001:  # b.ne
                if not equal:
                    nxt = pc + 4 * sx(w >> 5 & 0x7ffff, 19)
            elif w & 0xffc00000 == 0xf9400000:  # ldr x
                r[d] = int(mem[r[n] + imm12 * 8])
            elif w & 0xffc00000 == 0x39400000:  # ldrb
                r[d] = int(mem[r[n] + imm12])
            elif w & 0xffc00000 == 0x39000000:  # strb
                check('writes only mInStoreVkPipelineInProgress', r[n] + imm12, DIRECT + 0xe1)
                self.instore = d != 31 and bool(r[d] & 0xff)
            elif w & 0xffe0fc00 == 0x0a000000:  # and w
                r[d] = r[n] & r[m] & 0xffffffff
            elif w & 0xffe0fc00 == 0x2a000000:  # orr w
                r[d] = (r[n] | r[m]) & 0xffffffff
            elif w & 0x7f800000 == 0x52800000:  # movz
                r[d] = (w >> 5 & 0xffff) << (w >> 21 & 3) * 16
            elif w & 0xff800000 == 0x92800000:  # movn x
                r[d] = ~((w >> 5 & 0xffff) << (w >> 21 & 3) * 16) & (1 << 64) - 1
            elif w >> 26 == 0x25 or w & 0xfffffc1f == 0xd63f0000:  # bl, blr
                target = pc + 4 * sx(w & 0x3ffffff, 26) if w >> 26 == 0x25 else r[n]
                if target == STORE:
                    check('this = GrVkGpu', r[0], GPU)
                    self.store(r[1])
                else:  # untouched code: lock_shared, unlock_shared
                    check(f'call at {pc:#x} is the lock', pc < 0x7806b0 and r[0], DIRECT + 0x54)
                r[:18] = [0xdead] * 18  # caller-saved
            else:
                sys.exit(f'{pc:#x}: instruction {w:08x} not modelled')
            pc = nxt
        sys.exit('endless loop')


def used(p, frames=5):
    for _ in range(frames):
        p.frame()
    p.write()
    return p


p = used(Phone(300000))
check('nothing new: the driver cache is read twice, then left alone', len(p.reads), 2)
p.compile(20000, new_shader=True)
check('new shader and pipeline are on disk', used(p).disk, 320000)
p.compile(15000, new_shader=False)
reads = len(p.reads)
check('new pipeline from known shaders is on disk', used(p).disk, 335000)
check('... after one read of the driver cache', len(p.reads) - reads, 1)
check('... and is still there after an app restart', used(Phone(p.disk)).disk, 335000)

p = used(Phone(1900000))
p.compile(400000, new_shader=True)
reads = len(p.reads)
used(p, 100)
check('cache over 2 MB: not read in every frame', len(p.reads) - reads < 4, True)
check('cache over 2 MB: what fits is saved', p.disk > 1900000, True)

p = used(Phone(300000, detect=False))
p.compile(0, new_shader=False)
reads = len(p.reads)
check("driver that cannot report a miss: the source's rule", len(used(p).reads) - reads, 0)
check('no context', used(Phone(300000, gpu=False)).reads, [])
check('no cache folder', used(Phone(300000, init=False)).reads, [])
if bad:
    sys.exit('pipeline cache:\n  ' + '\n  '.join(dict.fromkeys(bad)))
print('pipeline cache: every compiled pipeline is saved, once')
