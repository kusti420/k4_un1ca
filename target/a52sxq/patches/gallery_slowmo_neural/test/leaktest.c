// Host test: a pipe and a diagnostic proxy give back everything they hold. Includes the real source (SRC).
#include SRC
#undef main
#include <fcntl.h>
struct AIBinder_Class { AIBinder_Class_onCreate c; AIBinder_Class_onDestroy d; AIBinder_Class_onTransact t; };
struct AIBinder { int refs; void* ud; const AIBinder_Class* k; };
static int live, sessions, failed; static AIBinder *kept, *given;
#define CHECK(c, what) do { int ok_ = (c); printf("%s: %s\n", ok_ ? "ok  " : "FAIL", what); if (!ok_) failed = 1; } while (0)
AIBinder_Class* AIBinder_Class_define(const char* n, AIBinder_Class_onCreate c, AIBinder_Class_onDestroy d, AIBinder_Class_onTransact t) { (void) n; AIBinder_Class* k = malloc(sizeof *k); k->c = c; k->d = d; k->t = t; return k; }
AIBinder* AIBinder_new(const AIBinder_Class* k, void* a) { AIBinder* b = calloc(1, sizeof *b); b->refs = 1; b->k = k; b->ud = k && k->c ? k->c(a) : a; __atomic_add_fetch(&live, 1, __ATOMIC_SEQ_CST); return b; }
void* AIBinder_getUserData(AIBinder* b) { return b->ud; }
bool AIBinder_associateClass(AIBinder* b, const AIBinder_Class* k) { (void) b; (void) k; return true; }
void AIBinder_incStrong(AIBinder* b) { __atomic_add_fetch(&b->refs, 1, __ATOMIC_SEQ_CST); }
void AIBinder_decStrong(AIBinder* b) { if (__atomic_sub_fetch(&b->refs, 1, __ATOMIC_SEQ_CST)) return; if (b->k && b->k->d) b->k->d(b->ud); free(b); __atomic_sub_fetch(&live, 1, __ATOMIC_SEQ_CST); }
binder_status_t AIBinder_prepareTransaction(AIBinder* b, AParcel** p) { (void) b; *p = (AParcel*) 1; return STATUS_OK; }
binder_status_t AIBinder_transact(AIBinder* b, transaction_code_t c, AParcel** i, AParcel** o, binder_flags_t f) { (void) b; (void) c; (void) f; *i = NULL; *o = NULL; return STATUS_OK; }
void AParcel_delete(AParcel* p) { (void) p; }
int32_t AParcel_getDataPosition(const AParcel* p) { (void) p; return 0; }
binder_status_t AParcel_setDataPosition(const AParcel* p, int32_t v) { (void) p; (void) v; return 0; }
binder_status_t AParcel_readInt32(const AParcel* p, int32_t* v) { (void) p; *v = 0; return 0; }
binder_status_t AParcel_readStrongBinder(const AParcel* p, AIBinder** b) { (void) p; *b = given; return 0; }
binder_status_t AParcel_writeStrongBinder(AParcel* p, AIBinder* b) { (void) p; AIBinder_incStrong(b); kept = b; return 0; }    // the classic pipe keeps it
double mfrc_now_ms(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec * 1e3 + t.tv_nsec / 1e6; }
void mfrc_session_destroy(MfrcSession* s) { if (s) __atomic_sub_fetch(&sessions, 1, __ATOMIC_SEQ_CST); }
int __android_log_print(int a, const char* b, const char* c, ...) { (void) a; (void) b; (void) c; return 0; }
static void vintf(AIBinder* b) { (void) b; }
static binder_status_t append(const AParcel* f, AParcel* t, int32_t s, int32_t n) { (void) f; (void) t; (void) s; (void) n; return 0; }
static int32_t psize(const AParcel* p) { (void) p; return 0; }

static sem_t dsp;    // the call that hangs
static void* stuck(void* p) { (void) p; sem_wait(&dsp); return NULL; }
static void wedged_pipe(void) {
    Pipe* p = calloc(1, sizeof *p); pthread_mutex_init(&p->mu, NULL); pthread_cond_init(&p->cv, NULL);
    for (int i = 0; i < MAXBUF; i++) p->in[i].fd = p->out[i].fd = -1;
    int fd = memfd_create("b", 0); if (ftruncate(fd, 4096)) exit(2);
    p->in[0] = (Buf) { .fd = fd, .size = 4096, .valid = 1, .p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0) };
    p->fr[0] = malloc(4096); p->cb = AIBinder_new(NULL, NULL); p->ses = (MfrcSession*) 1; sessions = 1;
    AIBinder* b = AIBinder_new(cMpp, p); engine_touch(1);
    pthread_create(&p->th, NULL, stuck, p); p->th_started = 1; p->busy = 1; p->wedged = 1;
    AIBinder_decStrong(b);    // must come back although the thread is still stuck
    CHECK(sessions == 1 && fcntl(fd, F_GETFD) >= 0, "a stuck thread keeps its memory");
    sem_post(&dsp);
    for (int i = 0; i < 200 && (__atomic_load_n(&live, __ATOMIC_SEQ_CST) || sessions); i++) usleep(10000);
    CHECK(sessions == 0 && live == 0 && fcntl(fd, F_GETFD) < 0, "session, callback and buffer fd are freed once the thread has ended");
    CHECK(g_live_pipes == 0, "the pipe is no longer counted");
}
static void spy(void) {
    given = AIBinder_new(NULL, NULL);
    Spy* s = calloc(1, sizeof *s); s->target = AIBinder_new(NULL, NULL);
#ifdef SPY_REFS
    s->refs = 1;
#endif
    AIBinder* b = AIBinder_new(cSpy, s);
    spy_tx(b, 1, (const AParcel*) 1, (AParcel*) 1);
    AIBinder_decStrong(b);
#ifdef SPY_REFS
    spycb_tx(kept, 3, (const AParcel*) 1, NULL);    // a late callback after the proxy is gone (ASan)
#endif
    AIBinder_decStrong(kept);    // the classic pipe lets its callback go
    CHECK(live == 0, "diagnostic proxy: no binder object is left");
}
int main(int c, char** v) {
    markVintf = vintf; parcel_appendFrom = append; parcel_getDataSize = psize; sem_init(&dsp, 0, 0);
    cMpp = AIBinder_Class_define(MPP, cls_create, pipe_destroy, NULL); cSpy = AIBinder_Class_define(MPP, cls_create, spy_destroy, spy_tx);
#ifdef SPY_REFS
    cSpyCb = AIBinder_Class_define(CB, cls_create, spy_unref, spycb_tx);
#else
    cSpyCb = AIBinder_Class_define(CB, cls_create, cls_destroy_none, spycb_tx);
#endif
    if (c > 1 && !strcmp(v[1], "spy")) spy(); else wedged_pipe();
    return failed;
}
