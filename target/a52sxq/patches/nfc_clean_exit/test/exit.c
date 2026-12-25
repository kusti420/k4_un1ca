// Loads the real libnfc_vendor_extn.so in the ROM's bionic (qemu-aarch64), starts it like the NFC service and calls exit(0).
// Only the HAL lookup is replaced: PlatformAbstractionLayer::getNxpNfcHal() puts a reference counted object into mNxpNfcHal.
// argv: LIB MODE   crash = exit with the extension running, off = vendor_nfc_de_init first, none = loaded only
typedef unsigned long u64;
extern void *dlopen(const char *, int);
extern void *dlsym(void *, const char *);
extern char *dlerror(void);
extern int dprintf(int, const char *, ...);
extern void exit(int);
extern void *malloc(u64);
extern int strcmp(const char *, const char *);
extern void _ZN7android7RefBaseC2Ev(void *);
extern void _ZN7android7RefBaseD2Ev(void *);
extern void _ZNK7android7RefBase9incStrongEPKv(const void *, const void *);
extern void _ZdlPv(void *);
extern void *_Znwm(u64);

static void *g_lib;
static int g_deleted;

static void del(void *o) { dprintf(1, "HAL proxy released\n"); g_deleted++; _ZN7android7RefBaseD2Ev(o); _ZdlPv(o); }
static void nop0(void *o) { }
static int yes(void *o, u64 f, const void *id) { return 1; }

// Itanium vtable of a class with a virtual base at offset 0: [vbase offset][offset to top][rtti] functions
static void *vt[] = { 0, 0, 0, (void *)nop0, (void *)del, (void *)nop0, (void *)nop0, (void *)yes, (void *)nop0, (void *)nop0 };
struct obj { void **vptr; void *refs; u64 pad[6]; };

__attribute__((visibility("default"))) void _ZN24PlatformAbstractionLayer12getNxpNfcHalEv(void *self)
{
    void **hal = dlsym(g_lib, "mNxpNfcHal");
    if (!hal || *hal) return;
    struct obj *o = _Znwm(sizeof *o);
    _ZN7android7RefBaseC2Ev(o);
    // keep RefBase's own table order: D1, D0, onFirstRef, onLastStrongRef, onIncStrongAttempted, onLastWeakRef
    o->vptr = &vt[3];
    _ZNK7android7RefBase9incStrongEPKv(o, hal);
    *hal = o;
    dprintf(1, "HAL proxy held\n");
}

int main(int c, char **v)
{
    g_lib = dlopen(v[1], 2);
    if (!g_lib) { dprintf(1, "dlopen: %s\n", dlerror()); return 3; }
    static u64 cb[64];
    if (strcmp(v[2], "none")) {
        int (*init)(void *) = dlsym(g_lib, "vendor_nfc_init");
        dprintf(1, "init %d\n", init(cb));
        void *(*get)(void) = dlsym(g_lib, "_ZN24PlatformAbstractionLayer11getInstanceEv");
        dprintf(1, "instance %d\n", get() != 0);
    }
    if (!strcmp(v[2], "off")) dprintf(1, "de_init %d\n", ((int (*)(void))dlsym(g_lib, "vendor_nfc_de_init"))());
    dprintf(1, "exit(0)\n");
    exit(0);
}
