// mppfrcserver: MPP store (AIDL V1 ISehMppStore, raw NDK binder) whose FRC pipe interpolates with the recovered
// AIFRC v3 network (mfrc_engine.c). Everything else is forwarded to the classic store it is pointed at.
//
//   mppfrcserver --serve <service name to register> --stock <service name of the classic store> [options]
//
// It never touches another process's registration: it registers exactly the name given with --serve.
// Protocol = server side of probe/mppprobe.c:
//   store: create=1 getAvailableTypes=2 getCapabilityByType=3
//   mpp:   init=1 setBuffer=2 setParameter=3 emptyBuffer=4 fillBuffer=5 flush=6 reset=7 getBufferCount=8
//          getBufferFormat=9 getBufferSize=10;  callback (oneway): onEmptyBufferDone=1 onFillBufferDone=2 onFlushDone=3 onError=4
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <stdbool.h>
#include <unistd.h>
#include <errno.h>
#include <dlfcn.h>
#include <pthread.h>
#include <signal.h>
#include <sys/mman.h>
#include <sys/ioctl.h>
#include <sys/stat.h>
#include <linux/dma-buf.h>
#include <sys/system_properties.h>
#include <android/binder_ibinder.h>
#include <android/binder_parcel.h>
#include <android/binder_status.h>
#include "mfrc.h"

int mfrc_verbose;
#define STORE "vendor.samsung.hardware.media.mpp.ISehMppStore"
#define MPP   "vendor.samsung.hardware.media.mpp.ISehMpp"
#define CB    "vendor.samsung.hardware.media.mpp.ISehMppCallback"
#define TX_VERSION 16777215
#define TX_HASH    16777214
#define TX_MFRC_WARMUP 0x10001   // mppfrcserver only (oneway, no arguments): build the network now
#define TX_MFRC_SAVE   0x10002   // mppfrcserver only (no arguments): the next FRC pipe (within 20 s) records a clip, no real-time limit
#define TX_MFRC_RENDER 0x10003   // mppfrcserver only: (1, w, h, slots, ashmem fd) -> offline render session (config A, below)
#define TX_MFRC_STATUS 0x10004   // mppfrcserver only (no arguments): -> engine health (1 ready, 0 not built, -1 not usable), mode, building
// Binder calls never build the network themselves (that holds the engine lock for a second or more, longer when the DSP
// misbehaves): a build thread does it and a call waits for it at most this long, then takes the classic pipe.
#define MFRC_BUILD_WAIT_MS 8000.0
#define MFRC_BUILD_STUCK_MS 10000.0  // a build running longer than this counts as "not usable" in TX_MFRC_STATUS
#define MFRC_SLOT_WAIT_MS 500.0     // setBuffer: how long a slot replacement waits for the pipe to go idle
#define MFRC_FLUSH_WAIT_MS 3000.0    // flush/reset: how long the pipe may take to go idle before it is failed
#define RENDER "vendor.samsung.hardware.media.mpp.ISehMppFrcRender"
#define TYPE_FRC 3
#define CF_NV12 2
#define FMT_NV12 0x109
#define N_IN 2
#define N_OUT 16
#define MAXBUF 64
// SehBufferFlag: MppClient::onFillBufferDone only announces outputs with bit 0 (frame) or bit 1 (end of stream)
#define FLAG_FRAME 1
#define FLAG_EOS 2
#define GRALLOC_MAGIC 0x676D736D   /* 'gmsm' */
#define GRALLOC_SIZE_INT 13

// platform symbols of libbinder_ndk that the API 30 NDK stub does not declare
static AIBinder* (*sm_waitForService)(const char*);
static binder_exception_t (*sm_addService)(AIBinder*, const char*);
static void (*markVintf)(AIBinder*);
static binder_status_t (*parcel_appendFrom)(const AParcel* from, AParcel* to, int32_t start, int32_t size);
static int32_t (*parcel_getDataSize)(const AParcel*);
static bool (*pool_setMax)(uint32_t);
static void (*pool_start)(void);
static void (*pool_join)(void);

static AIBinder_Class *cStore, *cMpp, *cCb, *cRender;
static AIBinder* g_stock; static const char* g_stock_name; static pthread_mutex_t g_stock_mu = PTHREAD_MUTEX_INITIALIZER;
static AIBinder* stock_get(void);
static AIBinder* classic_pipe(int32_t type);
static binder_status_t forward_to(AIBinder* target, transaction_code_t code, const AParcel* in, AParcel* out);
static MfrcConfig g_cfg = { "/vendor/lib64/mppfrc", "/vendor/etc/mppfrc", 2 };
static int g_vintf = 1;
// engine life time: built on warm-up/create, released after MFRC_IDLE_S seconds without a pipe
static pthread_mutex_t g_use_mu = PTHREAD_MUTEX_INITIALIZER; static pthread_cond_t g_use_cv = PTHREAD_COND_INITIALIZER;
static int g_live_pipes; static double g_last_use; static int g_used;    // g_used: something touched the engine since the idle thread last ran
static double g_save_until;      // TX_MFRC_SAVE: the next FRC pipe created before this time (mfrc_now_ms) is a recording
static void engine_touch(int dpipes) { pthread_mutex_lock(&g_use_mu); g_live_pipes += dpipes; g_last_use = mfrc_now_ms(); g_used = 1; pthread_cond_broadcast(&g_use_cv); pthread_mutex_unlock(&g_use_mu); }
static char g_hash[128]; static int g_version = 1;

// pthread_cond_wait with a deadline on the monotonic clock (mfrc_now_ms). Returns ETIMEDOUT once the deadline has passed.
static int cv_wait_until(pthread_cond_t* cv, pthread_mutex_t* mu, double deadline_ms) {
    double now = mfrc_now_ms(); if (now >= deadline_ms) return ETIMEDOUT;
    struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t);
    double ns = t.tv_nsec + (deadline_ms - now) * 1e6;
    t.tv_sec += (time_t) (ns / 1e9); t.tv_nsec = (long) (ns - (double) (time_t) (ns / 1e9) * 1e9);
    return pthread_cond_clockwait(cv, mu, CLOCK_MONOTONIC, &t);
}

// Size of the memory behind a client's fd, -1 when it cannot be told: memfd / regular file and dma-buf (st_size; lseek
// SEEK_END for a dma-buf without one), ashmem (ASHMEM_GET_SIZE). A client claiming a larger size than its fd has would
// make the first access past the end SIGBUS the daemon (and every client with it).
#define MFRC_ASHMEM_GET_SIZE _IO(0x77, 4)
static long long fd_mem_size(int fd) {
    struct stat st;
    if (fstat(fd, &st) != 0) return -1;
    if (S_ISCHR(st.st_mode)) { int r = ioctl(fd, MFRC_ASHMEM_GET_SIZE, NULL); return r > 0 ? r : -1; }
    if (st.st_size > 0) return st.st_size;
    if (S_ISREG(st.st_mode)) return 0;
    off_t e = lseek(fd, 0, SEEK_END);       // dma-buf (not a regular file: no client reads through its offset)
    if (e < 0) return -1;
    lseek(fd, 0, SEEK_SET); return e;
}
// 0 when fd has at least need bytes or its size cannot be told (logged), -1 when it is known to be smaller
static int fd_size_ok(int fd, size_t need, const char* what) {
    long long have = fd_mem_size(fd);
    if (have < 0) { if (mfrc_verbose > 1) MFRC_LOG("%s: size of fd unknown, mapping %zu bytes unchecked", what, need); return 0; }
    if ((unsigned long long) have >= need) return 0;
    MFRC_LOG("%s: fd has %lld bytes, %zu claimed", what, have, need); return -1;
}

// The network is only ever built on its own thread (engine_build_async). Binder calls wait for it with a deadline
// (engine_wait), so a slow or stuck build never holds a binder thread longer than MFRC_BUILD_WAIT_MS and calls that do
// not need the network (forwarded traffic, status) never wait for it at all.
static pthread_mutex_t g_build_mu = PTHREAD_MUTEX_INITIALIZER; static pthread_cond_t g_build_cv = PTHREAD_COND_INITIALIZER;
static int g_building; static double g_build_t0; static char g_build_err[256];
static void* build_main(void* a) {
    (void) a; char err[256] = "";
    engine_touch(0);
    int r = mfrc_engine_init(&g_cfg, err, sizeof err);
    engine_touch(0);
    pthread_mutex_lock(&g_build_mu); g_building = 0; snprintf(g_build_err, sizeof g_build_err, "%s", r ? err : ""); pthread_cond_broadcast(&g_build_cv); pthread_mutex_unlock(&g_build_mu);
    return NULL;
}
static void engine_build_async(void) {
    pthread_mutex_lock(&g_build_mu);
    if (!g_building && !mfrc_engine_ready()) {
        pthread_t t; pthread_attr_t at; pthread_attr_init(&at); pthread_attr_setdetachstate(&at, PTHREAD_CREATE_DETACHED);
        g_building = 1; g_build_t0 = mfrc_now_ms();
        if (pthread_create(&t, &at, build_main, NULL)) { g_building = 0; MFRC_LOG("engine build thread not started"); }
        pthread_attr_destroy(&at);
    }
    pthread_mutex_unlock(&g_build_mu);
}
static int engine_wait(double timeout_ms, char* err, size_t errlen) {     // 0 = the network is ready
    if (mfrc_engine_ready()) return 0;
    engine_build_async();
    double deadline = mfrc_now_ms() + timeout_ms;
    pthread_mutex_lock(&g_build_mu);
    while (g_building && !mfrc_engine_ready()) if (cv_wait_until(&g_build_cv, &g_build_mu, deadline) == ETIMEDOUT) break;
    int r = mfrc_engine_ready() ? 0 : -1;
    if (r) snprintf(err, errlen, "%s", g_building ? "the engine build did not finish in time" : g_build_err[0] ? g_build_err : "engine not available");
    pthread_mutex_unlock(&g_build_mu);
    return r;
}
static int engine_status(void) {        // TX_MFRC_STATUS: 1 ready, 0 not built (worth a try), -1 not usable right now
    int h = mfrc_engine_health();
    if (h == 1) return 1;
    pthread_mutex_lock(&g_build_mu); int stuck = g_building && mfrc_now_ms() - g_build_t0 > MFRC_BUILD_STUCK_MS; pthread_mutex_unlock(&g_build_mu);
    return stuck ? -1 : h;
}

static int prop_int(const char* name, int def) { char v[PROP_VALUE_MAX] = ""; return __system_property_get(name, v) > 0 ? atoi(v) : def; }
static int neural_mode(void) { const char* e = getenv("MFRC_MODE"); return e ? atoi(e) : prop_int("persist.sys.slowmo_neural", 1); }

// FastRPC CPU latency vote. libSnpeHtpV68Stub.so (setRemoteRpcControl, burst profile) asks libcdsprpc for a 100 us
// PM QoS vote: remote_handle64_control(h, DSPRPC_CONTROL_LATENCY = 1, {RPC_PM_QOS, 100}, 8). libcdsprpc's latency
// thread later releases it with FASTRPC_IOCTL_CONTROL (cmd 12) and enable = 0, which this 5.4 kernel turns into
// dev_pm_qos_update_request(-1) for every silver core: WARN at drivers/base/power/qos.c:158 (apply_constraint),
// "FASTRPC IOCTL FAIL cmd 12 error 1", and the silver cores keep a 0 us resume latency constraint until the session
// is closed. The executable exports this symbol (build.sh: --export-dynamic-symbol), the stub's PLT binds to it
// (the main executable comes first in the lookup order) and the vote is never made; every other request goes to
// libcdsprpc unchanged. persist.sys.slowmo_rpc_qos=1 lets the vote through again (read on every request).
__attribute__((visibility("default"), used))
int remote_handle64_control(uint64_t h, uint32_t req, void* data, uint32_t datalen) {
    static int (*real)(uint64_t, uint32_t, void*, uint32_t);
    static int told;
    if (req == 1 && !prop_int("persist.sys.slowmo_rpc_qos", 0)) {
        if (!__atomic_exchange_n(&told, 1, __ATOMIC_RELAXED)) MFRC_LOG("FastRPC latency vote skipped (persist.sys.slowmo_rpc_qos=0)");
        return 0;
    }
    if (!real) {
        void* lib = dlopen("libcdsprpc.so", RTLD_NOW | RTLD_NOLOAD);
        int (*f)(uint64_t, uint32_t, void*, uint32_t) = lib ? (int (*)(uint64_t, uint32_t, void*, uint32_t)) dlsym(lib, "remote_handle64_control") : NULL;
        if (f == remote_handle64_control) f = NULL;
        real = f;
    }
    return real ? real(h, req, data, datalen) : 20 /* AEE_EUNSUPPORTED */;
}

// ---------------------------------------------------------------------------------------------------------------
typedef struct { int fd; uint8_t* p; size_t size; int valid, stride, scan, dmabuf; } Buf;
typedef struct { int id; long long ts; int flag; } InItem;
typedef struct Pipe {
    pthread_mutex_t mu; pthread_cond_t cv; pthread_t th; int th_started, quit, flushing, busy, wedged;
    AIBinder* cb;
    AIBinder* fwd;      // set when init() handed this video to a classic pipe: every call goes there from then on
    int w, h, stride, elev, factor, range_factor, hold_factor;
    Buf in[MAXBUF], out[MAXBUF]; int out_free[MAXBUF];
    InItem q[MAXBUF]; int qn;
    // Two stages: the pipe thread loads a frame and runs the network for the pair (prev, cur); the output thread warps
    // and hands out the frames of the pair before. One pair per stage at most, so three frames and two flow sets;
    // one frame more (and its network input) when a repeated source frame may be held back (mfrc.h, MfrcSeq).
    MfrcSession *ses, *ses_b;
    uint8_t* fr[4]; const uint8_t *w_prev, *w_cur;      // all frame buffers; the two the output stage may still be reading
    uint8_t *prev, *cur, *held; float *nprev, *ncur, *nheld; int have_prev, have_ts; long long prev_ts, last_ts, held_ts;
    MfrcSeq seq; int dedup; uint8_t* tr_prev;
    pthread_t oth; int oth_started, out_busy, work_has, pipelined; struct Work { const uint8_t *prev, *cur; MfrcSession* ses; long long ts0, tsm, ts1; int factor, repeat, bridge; double ms_inf; } work;
    // statistics of this hold
    int n_in, n_out, n_gen, n_repeat, n_pairs, n_bridge;
    // one hold (factor > 1): when each frame was handed to the player. The player returns an output buffer when it has
    // queued a frame for display, so these intervals follow the display cadence unless this pipe is the slow part.
    struct { int active, factor, n, waited, late50, late100, repeats; double t0, t_prev, max_gap, max_inf, max_warp, max_pair; float gap[2048]; } hs; double ms_inf, ms_warp, ms_prep, t_first_in, t_first_out, t_init, t_last; float max_flow;
} Pipe;

static void write_ok(AParcel* out) { AStatus* s = AStatus_newOk(); AParcel_writeStatusHeader(out, s); AStatus_delete(s); }
static binder_status_t write_err(AParcel* out, int e) { AStatus* s = AStatus_fromServiceSpecificError(e); AParcel_writeStatusHeader(out, s); AStatus_delete(s); return STATUS_OK; }

static void cb_send(Pipe* p, int code, int nargs, int id, long long ts, int flag) {
    if (!p->cb) return;
    AParcel *in = NULL, *out = NULL;
    if (AIBinder_prepareTransaction(p->cb, &in) != STATUS_OK) return;
    if (nargs >= 1) AParcel_writeInt32(in, id);
    if (nargs >= 3) { AParcel_writeInt64(in, ts); AParcel_writeInt32(in, flag); }
    AIBinder_transact(p->cb, code, &in, &out, FLAG_ONEWAY);
    if (out) AParcel_delete(out);
    if (in) AParcel_delete(in);
}

static void hold_frame(Pipe* p, int factor, int waited);
// Event trace of a hold (MFRC_TRACE=<file>): one line per event, "ms kind a b value". Kinds: I input queued (id, queue
// length), F output buffer returned (id, free buffers), P load+prep ms, N inference ms, O post-processing ms, H ms the
// network stage waited for the output stage, W warp ms (k), C copy ms, E frame handed out (kind 0 generated / 1 source /
// 2 guard repeat / 3 generated across a held repeat, free buffers left, ms waited for a buffer; then its time stamp,
// its mean luma difference to the frame handed out before in 8-bit levels, and a hash of its pixels), D a frame was
// held back as a repeat (a: 1) or decided otherwise (a: 0), value = its difference to the frame before.
static struct { pthread_mutex_t mu; const char* path; int n, cap; struct TrEv { double t; char k; int a, b; float v; long long ts; float d; unsigned long long h; } *e; } TR = { .mu = PTHREAD_MUTEX_INITIALIZER };
static void tr(char k, int a, int b, double v) {
    if (!TR.path) return;
    pthread_mutex_lock(&TR.mu);
    if (!TR.e) { TR.cap = 1 << 16; TR.e = malloc(sizeof(struct TrEv) * TR.cap); }
    if (TR.e && TR.n < TR.cap) TR.e[TR.n++] = (struct TrEv) { mfrc_now_ms(), k, a, b, (float) v, 0, 0, 0 };
    pthread_mutex_unlock(&TR.mu);
}
static void tr_dump(const char* head) {
    if (!TR.path) return;
    pthread_mutex_lock(&TR.mu);
    FILE* f = fopen(TR.path, "a");
    if (f) { fprintf(f, "# %s\n", head);
        for (int i = 0; i < TR.n; i++) { const struct TrEv* e = &TR.e[i];
            if (e->k == 'E') fprintf(f, "%.2f %c %d %d %.2f %lld %.4f %016llx\n", e->t, e->k, e->a, e->b, e->v, e->ts, e->d, e->h);
            else fprintf(f, "%.2f %c %d %d %.4f\n", e->t, e->k, e->a, e->b, e->v); }
        fclose(f); }
    TR.n = 0;
    pthread_mutex_unlock(&TR.mu);
}
// trace only: an 'E' event with what is in the frame (y/uv: its planes, stride apart)
static void tr_frame(Pipe* p, int kind, double waited, long long ts, const uint8_t* y, const uint8_t* uv, int stride);
static int free_outs(Pipe* p) { int n = 0; pthread_mutex_lock(&p->mu); for (int i = 0; i < MAXBUF; i++) n += p->out_free[i] && p->out[i].valid; pthread_mutex_unlock(&p->mu); return n; }
// wait for a free output buffer; -1 when the pipe is flushing/quitting
static int take_out(Pipe* p, int* waited) {
    int id = -1; if (waited) *waited = 0;
    pthread_mutex_lock(&p->mu);
    for (;;) {
        if (p->quit || p->flushing) break;
        for (int i = 0; i < MAXBUF; i++) if (p->out_free[i] && p->out[i].valid) { id = i; p->out_free[i] = 0; break; }
        if (id >= 0) break;
        if (waited) *waited = 1;
        pthread_cond_wait(&p->cv, &p->mu);
    }
    pthread_mutex_unlock(&p->mu);
    return id;
}
static void dmabuf_sync(int fd, int end) {     // CPU access bracket for gralloc (ION/dma-buf) memory
    struct dma_buf_sync sy = { DMA_BUF_SYNC_WRITE | (end ? DMA_BUF_SYNC_END : DMA_BUF_SYNC_START) };
    ioctl(fd, DMA_BUF_IOCTL_SYNC, &sy);
}
static void store_nv12(const Pipe* p, const uint8_t* packed, const Buf* o) {   // packed (stride = w) -> buffer layout
    int stride = o->stride, scan = o->scan; uint8_t* dst = o->p;
    if (o->dmabuf) dmabuf_sync(o->fd, 0);
    if (stride == p->w) { memcpy(dst, packed, (size_t) p->w * p->h); memcpy(dst + (size_t) stride * scan, packed + (size_t) p->w * p->h, (size_t) p->w * (p->h / 2)); }
    else {
        for (int y = 0; y < p->h; y++) memcpy(dst + (size_t) y * stride, packed + (size_t) y * p->w, p->w);
        const uint8_t* uv = packed + (size_t) p->w * p->h; uint8_t* d = dst + (size_t) stride * scan;
        for (int y = 0; y < p->h / 2; y++) memcpy(d + (size_t) y * stride, uv + (size_t) y * p->w, p->w);
    }
    if (o->dmabuf) dmabuf_sync(o->fd, 1);
}
static void load_nv12(const Pipe* p, const uint8_t* src, uint8_t* packed) {
    for (int y = 0; y < p->h; y++) memcpy(packed + (size_t) y * p->w, src + (size_t) y * p->stride, p->w);
    const uint8_t* s = src + (size_t) p->stride * p->elev; uint8_t* uv = packed + (size_t) p->w * p->h;
    for (int y = 0; y < p->h / 2; y++) memcpy(uv + (size_t) y * p->w, s + (size_t) y * p->stride, p->w);
}
static int emit(Pipe* p, const uint8_t* packed, long long ts, int flag, int hold, int kind) {
    double t0 = mfrc_now_ms(); int waited = 0, id = take_out(p, &waited);
    if (id < 0) return -1;
    double t1 = mfrc_now_ms();
    if (hold > 1 && flag == FLAG_FRAME) hold_frame(p, hold, waited);
    if (packed) { store_nv12(p, packed, &p->out[id]); tr('C', 0, 0, mfrc_now_ms() - t1); }
    if (TR.path && hold > 1 && packed) tr_frame(p, kind, t1 - t0, ts, packed, packed + (size_t) p->w * p->h, p->w);
    if (!p->n_out) p->t_first_out = mfrc_now_ms();
    p->n_out++; p->t_last = mfrc_now_ms();
    cb_send(p, 2, 3, id, ts, flag);
    return 0;
}
// a generated frame, warped straight into the output buffer. *ms = time of the warp
static int emit_warp(Pipe* p, const struct Work* w, float t, long long ts, int k, double* ms) {
    double t0 = mfrc_now_ms(); int waited = 0, id = take_out(p, &waited);
    if (id < 0) return -1;
    double t1 = mfrc_now_ms(); const Buf* o = &p->out[id];
    if (o->dmabuf) dmabuf_sync(o->fd, 0);
    mfrc_warp_to(w->ses, w->prev, w->cur, o->p, o->p + (size_t) o->stride * o->scan, o->stride, t);
    *ms = mfrc_now_ms() - t1;
    if (TR.path) tr_frame(p, w->bridge ? 3 : 0, t1 - t0, ts, o->p, o->p + (size_t) o->stride * o->scan, o->stride);
    if (o->dmabuf) dmabuf_sync(o->fd, 1);
    tr('W', k, 0, *ms);
    pthread_mutex_lock(&p->mu); int drop = p->flushing || p->quit; if (drop) p->out_free[id] = 1; pthread_mutex_unlock(&p->mu);
    if (drop) return -1;                                                            // flushed meanwhile: the buffer stays ours
    hold_frame(p, w->factor, waited);
    if (!p->n_out) p->t_first_out = mfrc_now_ms();
    p->n_out++; p->t_last = mfrc_now_ms();
    cb_send(p, 2, 3, id, ts, FLAG_FRAME);
    return 0;
}
static void tr_frame(Pipe* p, int kind, double waited, long long ts, const uint8_t* y, const uint8_t* uv, int stride) {
    const int w = p->w, h = p->h, hw = w / 2, hh = h / 2; long sum = 0; unsigned long long hash = 1469598103934665603ULL;
    int first = !p->tr_prev; if (first) p->tr_prev = calloc(1, (size_t) hw * hh);
    for (int r = 0; r < hh; r++) { const uint8_t* a = y + (size_t) (2 * r) * stride; uint8_t* b = p->tr_prev + (size_t) r * hw;
        for (int c = 0; c < hw; c++) { int v = a[2 * c]; sum += v > b[c] ? v - b[c] : b[c] - v; b[c] = (uint8_t) v; } }
    for (int r = 0; r < h + hh; r++) { const uint8_t* a = r < h ? y + (size_t) r * stride : uv + (size_t) (r - h) * stride;
        for (int c = 0; c + 8 <= w; c += 8) { unsigned long long v; memcpy(&v, a + c, 8); hash = (hash ^ v) * 0x9E3779B97F4A7C15ULL; hash ^= hash >> 29; } }
    int fo = free_outs(p);
    pthread_mutex_lock(&TR.mu);
    if (!TR.e) { TR.cap = 1 << 16; TR.e = malloc(sizeof(struct TrEv) * TR.cap); }
    if (TR.e && TR.n < TR.cap) TR.e[TR.n++] = (struct TrEv) { mfrc_now_ms(), 'E', kind, fo, (float) waited, ts, first ? -1.0f : (float) sum / ((float) hw * hh), hash };
    pthread_mutex_unlock(&TR.mu);
}

// pass-through (no hold): input buffer -> output buffer in one copy
static int emit_direct(Pipe* p, const Buf* in, long long ts) {
    int id = take_out(p, NULL);
    if (id < 0) return -1;
    const Buf* o = &p->out[id]; const uint8_t* sy = in->p; const uint8_t* suv = in->p + (size_t) p->stride * p->elev; uint8_t* duv = o->p + (size_t) o->stride * o->scan;
    if (o->dmabuf) dmabuf_sync(o->fd, 0);
    if (o->stride == p->stride) { memcpy(o->p, sy, (size_t) p->stride * p->h); memcpy(duv, suv, (size_t) p->stride * (p->h / 2)); }
    else { for (int y = 0; y < p->h; y++) memcpy(o->p + (size_t) y * o->stride, sy + (size_t) y * p->stride, p->w);
           for (int y = 0; y < p->h / 2; y++) memcpy(duv + (size_t) y * o->stride, suv + (size_t) y * p->stride, p->w); }
    if (o->dmabuf) dmabuf_sync(o->fd, 1);
    if (!p->n_out) p->t_first_out = mfrc_now_ms();
    p->n_out++; p->t_last = mfrc_now_ms();
    if (mfrc_verbose > 2) MFRC_LOG("out id %d ts %lld (direct)", id, ts);
    cb_send(p, 2, 3, id, ts, FLAG_FRAME);
    return 0;
}

static int cmp_float(const void* a, const void* b) { float x = *(const float*) a, y = *(const float*) b; return x < y ? -1 : x > y; }
static void hold_frame(Pipe* p, int factor, int waited) {      // called for every frame emitted while factor > 1
    double now = mfrc_now_ms();
    if (!p->hs.active) { memset(&p->hs, 0, sizeof p->hs); p->hs.active = 1; p->hs.t0 = now; }
    else { double g = now - p->hs.t_prev; if (p->hs.n < 2048) p->hs.gap[p->hs.n] = (float) g; if (g > p->hs.max_gap) p->hs.max_gap = g; if (g > 50) p->hs.late50++; if (g > 100) p->hs.late100++; p->hs.n++; }
    p->hs.t_prev = now; p->hs.factor = factor; p->hs.waited += waited;
}
static void hold_end(Pipe* p, const char* why) {
    if (!p->hs.active) return;
    p->hs.active = 0;
    int n = p->hs.n < 2048 ? p->hs.n : 2048; if (n < 2) return;
    // the first two intervals belong to the start of the hold (first pair + the player's own start-up)
    double start = p->hs.gap[0] + p->hs.gap[1]; float* g = p->hs.gap + 2; n -= 2; double sum = 0, mx = 0; int l50 = 0;
    for (int i = 0; i < n; i++) { sum += g[i]; if (g[i] > mx) mx = g[i]; if (g[i] > 50) l50++; }
    qsort(g, n, sizeof(float), cmp_float);
    MFRC_LOG("hold stats (%s): x%d %dx%d, %d frames in %.1f s = %.1f fps; frame intervals after the start: median %.0f ms, 95%% %.0f ms, max %.0f ms, %d over 50 ms; "
            "start-up %.0f ms; pipe was ahead of the player for %d%% of the frames; worst pair: inference %.0f ms, warp %.0f ms/frame, total %.0f ms; guard repeats %d",
            why, p->hs.factor, p->w, p->h, p->hs.n + 1, (p->hs.t_prev - p->hs.t0) / 1000.0, n > 0 ? 1000.0 * n / sum : 0.0,
            n ? g[n / 2] : 0.0, n ? g[(int) (n * 0.95)] : 0.0, mx, l50, start, 100 * p->hs.waited / (p->hs.n + 1),
            p->hs.max_inf, p->hs.max_warp, p->hs.max_pair, p->hs.repeats);
    { char head[128]; snprintf(head, sizeof head, "hold %s x%d %dx%d frames %d pipelined %d", why, p->hs.factor, p->w, p->h, p->hs.n + 1, p->pipelined); tr_dump(head); }
}

static void log_summary(Pipe* p, const char* why) {
    hold_end(p, why);
    if (!p->n_in) return;
    double span = p->t_last - p->t_first_out;
    MFRC_LOG("pipe summary (%s): neural, last factor x%d, %dx%d, %d in -> %d out (%d generated, %d repeated by the guard, %d repeated source frames bridged), %.1f fps out, "
            "first frame after %.0f ms (engine init %.0f ms), per pair: prep %.1f + inference %.1f ms, warp %.1f ms/frame, max mean flow %.1f px",
            why, p->factor, p->w, p->h, p->n_in, p->n_out, p->n_gen, p->n_repeat, p->n_bridge, span > 0 ? (p->n_out - 1) * 1000.0 / span : 0.0,
            p->t_first_out - p->t_first_in, p->t_init, p->n_pairs ? p->ms_prep / p->n_pairs : 0.0, p->n_pairs ? p->ms_inf / p->n_pairs : 0.0,
            p->n_gen ? p->ms_warp / p->n_gen : 0.0, p->max_flow);
    p->n_in = p->n_out = p->n_gen = p->n_repeat = p->n_pairs = p->n_bridge = 0; p->ms_inf = p->ms_warp = p->ms_prep = 0; p->max_flow = 0;
}

// output stage: the frames of one pair (generated ones, then the newer source frame), in order
static void out_pair(Pipe* p, const struct Work* w) {
    int failed = 0; double wsum = 0;
    if (w->prev) {
        for (int k = 1, n = w->bridge ? 2 * w->factor : w->factor; k < n && !failed; k++) {    // a bridge: 2 * factor steps, the slot of the held frame among them
            float t; long long ts; int newer; mfrc_slot(w->bridge, w->factor, k, w->ts0, w->tsm, w->ts1, &t, &ts, &newer);
            if (w->repeat) { p->n_repeat++; failed = emit(p, newer ? w->cur : w->prev, ts, FLAG_FRAME, w->factor, 2) < 0; if (!failed) p->hs.repeats++; }
            else { double ms = 0; failed = emit_warp(p, w, t, ts, k, &ms) < 0; if (!failed) { p->ms_warp += ms; wsum += ms; if (ms > p->hs.max_warp) p->hs.max_warp = ms; p->n_gen++; } }
        }
    }
    if (!failed) failed = emit(p, w->cur, w->ts1, FLAG_FRAME, w->factor, 1) < 0;
    if (w->prev && p->hs.active) { if (w->ms_inf > p->hs.max_inf) p->hs.max_inf = w->ms_inf; if (w->ms_inf + wsum > p->hs.max_pair) p->hs.max_pair = w->ms_inf + wsum; }  // computing only, without waiting for buffers
}
static void* out_main(void* arg) {
    Pipe* p = arg; mfrc_thread_setup(1);
    for (;;) {
        struct Work w;
        pthread_mutex_lock(&p->mu);
        p->out_busy = 0; pthread_cond_broadcast(&p->cv);
        while (!p->quit && !p->work_has) pthread_cond_wait(&p->cv, &p->mu);
        if (p->quit) { pthread_mutex_unlock(&p->mu); break; }
        w = p->work; p->work_has = 0; p->out_busy = 1; int drop = p->flushing;
        pthread_mutex_unlock(&p->mu);
        if (!drop) out_pair(p, &w);
    }
    return NULL;
}
// wait until the output stage has handed out everything it was given; -1 when the pipe is flushing/quitting
static int out_idle(Pipe* p) {
    pthread_mutex_lock(&p->mu);
    while ((p->work_has || p->out_busy) && !p->quit && !p->flushing) pthread_cond_wait(&p->cv, &p->mu);
    int r = p->quit || p->flushing ? -1 : 0;
    pthread_mutex_unlock(&p->mu);
    return r;
}
// give one pair to the output stage. It has to be idle first: it still reads the buffers that the next pair overwrites.
static int out_submit(Pipe* p, const struct Work* w) {
    if (!p->pipelined) { out_pair(p, w); return 0; }
    double t0 = mfrc_now_ms();
    if (out_idle(p) < 0) return -1;
    tr('H', 0, 0, mfrc_now_ms() - t0);
    pthread_mutex_lock(&p->mu); p->work = *w; p->work_has = 1; pthread_cond_broadcast(&p->cv); pthread_mutex_unlock(&p->mu);
    return 0;
}

// a frame buffer that neither the output stage nor the network stage needs any more
static uint8_t* frame_pick(Pipe* p) {
    for (int i = 0; i < 4; i++) { uint8_t* f = p->fr[i];
        if (f && f != p->w_prev && f != p->w_cur && !(p->have_prev && f == p->prev) && !(p->seq.pend && f == p->held)) return f; }
    return NULL;
}
// network stage for one pair (prev == NULL: the first frame of a hold, nothing to interpolate) and hand-over to the
// output stage. bridge: cur is interpolated against prev across a held repeat with time stamp tsm (2 * factor steps).
static int do_pair(Pipe* p, const uint8_t* prev, const float* nprev, const uint8_t* cur, const float* ncur, long long ts0, long long tsm, long long ts1, int factor, int bridge) {
    struct Work w = { .prev = NULL, .cur = cur, .ses = p->ses, .ts0 = ts0, .tsm = tsm, .ts1 = ts1, .factor = factor, .bridge = bridge };
    if (prev) {
        double ms[2] = { 0, 0 }; float src = 0, wrp = 0, flow = 0;
        int ok = mfrc_infer(p->ses, nprev, ncur, ms) == 0;
        if (ok) { p->ms_inf += ms[0] + ms[1]; p->n_pairs++; mfrc_last_stats(p->ses, &src, &wrp, &flow); if (flow > p->max_flow) p->max_flow = flow; }
        tr('N', 0, 0, ms[0]); tr('O', 0, 0, ms[1]);
        // guard: scene cut or flows that do not explain the change -> repeat the nearer source frame
        // (PC calibration, 1080p: 22 good pairs src <= 0.066, warp/src 0.18..0.91; 8 scene cuts src >= 0.156, warp/src >= 0.94)
        w.repeat = !ok || (src > 0.10f && wrp > 0.85f * src);
        if (mfrc_verbose > 1) MFRC_LOG("pair ts %lld..%lld%s: |src| %.4f |warp| %.4f flow %.2f px, inference %.1f+%.1f ms%s", ts0, ts1, bridge ? " (across a repeated frame)" : "", src, wrp, flow, ms[0], ms[1], w.repeat ? " -> REPEAT" : "");
        w.prev = prev; w.ms_inf = ms[0] + ms[1];
        if (bridge) p->n_bridge++;
    }
    int failed = out_submit(p, &w) < 0;
    // the output stage now reads these two frames and this flow set: the next pair gets other buffers and the other set
    p->w_prev = w.prev; p->w_cur = w.cur;
    MfrcSession* ts = p->ses; p->ses = p->ses_b; p->ses_b = ts;
    return failed;
}
// a held frame that gets no successor to bridge to (release, end of stream): its pair goes out the usual way
static int unhold(Pipe* p) {
    if (!p->seq.pend) return 0;
    p->seq.pend = 0; p->seq.run = 0;
    int failed = do_pair(p, p->prev, p->nprev, p->held, p->nheld, p->prev_ts, 0, p->held_ts, p->seq.pend_factor, 0);
    float* tf = p->nprev; p->nprev = p->nheld; p->nheld = tf; p->prev = p->held; p->prev_ts = p->held_ts; p->held = NULL;
    return failed;
}

static void* pipe_main(void* arg) {
    Pipe* p = arg;
    mfrc_thread_setup(1);
    for (;;) {
        InItem it;
        pthread_mutex_lock(&p->mu);
        p->busy = 0; pthread_cond_broadcast(&p->cv);
        while (!p->quit && (p->qn == 0 || p->flushing)) pthread_cond_wait(&p->cv, &p->mu);
        if (p->quit) { pthread_mutex_unlock(&p->mu); break; }
        it = p->q[0]; memmove(p->q, p->q + 1, sizeof(InItem) * --p->qn); p->busy = 1;
        pthread_mutex_unlock(&p->mu);
        if (!p->n_in) p->t_first_in = mfrc_now_ms();
        int marker_only = (it.flag & FLAG_EOS) && p->have_ts && it.ts <= p->last_ts;    // end marker that repeats the last time stamp
        int bad = it.id < 0 || it.id >= MAXBUF || !p->in[it.id].valid;
        pthread_mutex_lock(&p->mu); int factor = p->factor; pthread_mutex_unlock(&p->mu);
        int failed = 0;
        if (factor <= 1 || marker_only) failed = unhold(p);
        if (factor <= 1 || marker_only || bad) out_idle(p);                           // everything below this line that hands out frames itself comes after the pairs
        if (factor <= 1 && p->hs.active) hold_end(p, "released");
        p->hold_factor = factor;
        int direct = factor <= 1 && !marker_only && !bad;
        if (direct) {                                                               // not held: no copy of our own, no network input
            failed = emit_direct(p, &p->in[it.id], it.ts) < 0;
            p->have_prev = 0; p->seq.run = 0;
        } else if (!marker_only && !bad) {
            double t0 = mfrc_now_ms();
            p->cur = frame_pick(p);
            load_nv12(p, p->in[it.id].p, p->cur);
            mfrc_prep(p->ses, p->cur, p->w, p->ncur);
            p->ms_prep += mfrc_now_ms() - t0; tr('P', 0, 0, mfrc_now_ms() - t0);
        }
        cb_send(p, 1, 1, it.id, 0, 0);                                              // input buffer is free again
        if (bad) continue;
        p->n_in++;
        if (!marker_only && !direct) {
            int step = MFRC_SEQ_PAIR;
            if (!p->have_prev) { p->seq.pend = p->seq.run = 0; failed = do_pair(p, NULL, NULL, p->cur, p->ncur, 0, 0, it.ts, factor, 0); }
            else {
                // a copy of the frame before it? (mfrc.h: an isolated copy is held back and bridged by the next frame)
                float diff = p->dedup ? mfrc_net_diff(p->seq.pend ? p->nheld : p->nprev, p->ncur) : 0;
                step = mfrc_seq_step(&p->seq, p->dedup, p->dedup && diff < MFRC_REPEAT_MAD, factor, it.flag & FLAG_EOS);
                if (p->dedup) tr('D', step == MFRC_SEQ_HOLD, step, diff);
                if (step == MFRC_SEQ_HOLD) { p->held = p->cur; p->held_ts = it.ts; float* tf = p->nheld; p->nheld = p->ncur; p->ncur = tf; }
                else if (step == MFRC_SEQ_BRIDGE) failed = do_pair(p, p->prev, p->nprev, p->cur, p->ncur, p->prev_ts, p->held_ts, it.ts, factor, 1);
                else if (step == MFRC_SEQ_UNHOLD) {
                    failed = do_pair(p, p->prev, p->nprev, p->held, p->nheld, p->prev_ts, 0, p->held_ts, p->seq.pend_factor, 0);
                    if (!failed) failed = do_pair(p, p->held, p->nheld, p->cur, p->ncur, p->held_ts, 0, it.ts, factor, 0);
                } else failed = do_pair(p, p->prev, p->nprev, p->cur, p->ncur, p->prev_ts, 0, it.ts, factor, 0);
            }
            if (step != MFRC_SEQ_HOLD) {     // the new frame is the older one of the next pair
                float* tf = p->nprev; p->nprev = p->ncur; p->ncur = tf; p->prev = p->cur; p->prev_ts = it.ts; p->held = NULL;
                p->have_prev = 1;
            }
        }
        if (!marker_only) { p->have_ts = 1; p->last_ts = it.ts; }
        if (it.flag & FLAG_EOS) { if (out_idle(p) == 0 && !failed) emit(p, p->have_prev ? p->prev : NULL, it.ts, FLAG_EOS, 0, 1); log_summary(p, "end of stream"); }
    }
    return NULL;
}

static void pipe_stop(Pipe* p) {
    pthread_mutex_lock(&p->mu); p->quit = 1; pthread_cond_broadcast(&p->cv); pthread_mutex_unlock(&p->mu);
    if (p->th_started) { pthread_join(p->th, NULL); p->th_started = 0; }
    if (p->oth_started) { pthread_join(p->oth, NULL); p->oth_started = 0; }
}
static void pipe_free_bufs(Pipe* p) {
    for (int i = 0; i < MAXBUF; i++) {
        if (p->in[i].valid) { munmap(p->in[i].p, p->in[i].size); close(p->in[i].fd); p->in[i].valid = 0; }
        if (p->out[i].valid) { munmap(p->out[i].p, p->out[i].size); close(p->out[i].fd); p->out[i].valid = 0; }
        p->out_free[i] = 0;
    }
}
static void pipe_free_frames(Pipe* p) {
    for (int i = 0; i < 4; i++) { free(p->fr[i]); p->fr[i] = NULL; }
    free(p->nprev); free(p->ncur); free(p->nheld); free(p->tr_prev);
    p->prev = p->cur = p->held = NULL; p->w_prev = p->w_cur = NULL; p->nprev = p->ncur = p->nheld = NULL; p->tr_prev = NULL; p->seq.pend = p->seq.run = 0;
}
static void pipe_free(Pipe* p, const char* why) {    // waits for the pipe's threads, then gives everything back
    pipe_stop(p); log_summary(p, why); engine_touch(-1);
    pipe_free_bufs(p);
    if (p->cb) AIBinder_decStrong(p->cb);
    mfrc_session_destroy(p->ses); mfrc_session_destroy(p->ses_b); pipe_free_frames(p);
    pthread_mutex_destroy(&p->mu); pthread_cond_destroy(&p->cv); free(p);
}
static void* pipe_reap_main(void* ud) { pipe_free(ud, "wedged pipe released"); return NULL; }
static void pipe_destroy(void* ud) {
    Pipe* p = ud; if (!p) return;
    if (p->fwd) { AIBinder_decStrong(p->fwd); engine_touch(-1); pthread_mutex_destroy(&p->mu); pthread_cond_destroy(&p->cv); free(p); return; }
    if (p->wedged) {    // a thread may still be stuck in the DSP: a thread of its own waits for it, not this binder thread
        pthread_t t;
        if (pthread_create(&t, NULL, pipe_reap_main, p) == 0) { pthread_detach(t); return; }
        engine_touch(-1); MFRC_LOG("wedged pipe: no thread to wait for it, its memory is kept"); return;
    }
    pipe_free(p, "pipe released");
}

// SehBuffer { id, type, NativeHandle { fds[], ints[] }, size } as written by the V1/V5 clients.
// type 1: ashmem region (fd 0, size); type 2: gralloc buffer of the client's output window (Qualcomm private_handle_t:
// fd 0 = pixel memory, fd 1 = metadata; ints = magic, flags, aligned width, aligned height, width, height, format,
// buffer type, layers, id (2), usage (2), size, ...). Only linear NV12 is taken; it is mapped directly (the same memory the classic pipe locks through gralloc).
static int read_buffer(const AParcel* in, Buf* b, int* id, int* gstride, int* gscan) {
    int32_t nn = 0, size = 0, type = 0, hn = 0, hsize = 0, nfds = 0, nints = 0, bsize = 0, ints[40] = { 0 };
    AParcel_readInt32(in, &nn); if (!nn) return -1;
    int32_t start = AParcel_getDataPosition(in);
    AParcel_readInt32(in, &size); AParcel_readInt32(in, id); AParcel_readInt32(in, &type);
    AParcel_readInt32(in, &hn);
    int fd = -1;
    if (hn) {
        int32_t hstart = AParcel_getDataPosition(in);
        AParcel_readInt32(in, &hsize); AParcel_readInt32(in, &nfds);
        for (int i = 0; i < nfds; i++) { int f = -1; AParcel_readParcelFileDescriptor(in, &f); if (i == 0) fd = f; else if (f >= 0) close(f); }
        AParcel_readInt32(in, &nints);
        for (int i = 0; i < nints && i < 40; i++) AParcel_readInt32(in, &ints[i]);
        AParcel_setDataPosition(in, hstart + hsize);
    }
    AParcel_readInt32(in, &bsize);
    AParcel_setDataPosition(in, start + size);
    b->fd = fd; b->size = (size_t) bsize; b->valid = 0; *gstride = *gscan = 0;
    if (mfrc_verbose > 1) {
        char t[512]; int n = 0; for (int i = 0; i < nints && i < 24; i++) n += snprintf(t + n, sizeof t - n, " %d", ints[i]);
        MFRC_LOG("  buffer id %d type %d fds %d size %d ints(%d):%s", *id, type, nfds, bsize, nints, t);
    }
    if (type == 2 && fd >= 0 && nfds == 2 && nints >= 15 && ints[0] == GRALLOC_MAGIC) {
        int aw = ints[2], ah = ints[3], fmt = ints[6]; unsigned gsize = (unsigned) ints[GRALLOC_SIZE_INT];
        if (fmt == FMT_NV12 && aw > 0 && ah > 0 && gsize >= (unsigned) aw * ah * 3 / 2 && gsize < (64u << 20)) { b->size = gsize; *gstride = aw; *gscan = ah; return 0; }
        MFRC_LOG("unsupported gralloc buffer: format 0x%x %dx%d size %u", fmt, aw, ah, gsize);
    }
    if (type != 1 || fd < 0 || bsize <= 0) { if (fd >= 0) close(fd); MFRC_LOG("unsupported buffer (type %d, fds %d, ints %d, size %d)", type, nfds, nints, bsize); return -1; }
    return 0;
}

static binder_status_t mpp_tx(AIBinder* b, transaction_code_t code, const AParcel* in, AParcel* out) {
    Pipe* p = AIBinder_getUserData(b);
    int32_t a = 0, c = 0, d = 0; int64_t ts = 0;
    if (p->fwd) return forward_to(p->fwd, code, in, out);
    if (p->wedged && code != TX_VERSION && code != TX_HASH) return write_err(out, -5);    // failed at a flush/reset, see there
    switch (code) {
    case 1: {   // init(SehMetadataInfo, SehRequestOutputInfo, ISehMppCallback) -> SehMetadataInfo
        int32_t nn = 0, size = 0, m[7] = { 0 }, r[3] = { 0 }, pos0 = AParcel_getDataPosition(in);
        AParcel_readInt32(in, &nn); int32_t st = AParcel_getDataPosition(in); AParcel_readInt32(in, &size);
        for (int i = 0; i < 7; i++) AParcel_readInt32(in, &m[i]);
        AParcel_setDataPosition(in, st + size);
        AParcel_readInt32(in, &nn); st = AParcel_getDataPosition(in); AParcel_readInt32(in, &size);
        for (int i = 0; i < 3 && i * 4 + 4 < size; i++) AParcel_readInt32(in, &r[i]);
        AParcel_setDataPosition(in, st + size);
        AIBinder* cb = NULL; AParcel_readStrongBinder(in, &cb);
        MFRC_LOG("init: %dx%d stride %d elevation %d [4]=%d size %d colour format %d; requested %d %d format %d", m[0], m[1], m[2], m[3], m[4], m[5], m[6], r[0], r[1], r[2]);
        int w = m[0], h = m[1], stride = m[2] ? m[2] : m[0], elev = m[3] ? m[3] : m[1];
        // SlowMoRouter.isNeuralEligible() mirrors these checks; what still gets here goes to a classic pipe (the player
        // asked for frame rate conversion, not for this engine)
        const char* why = NULL; char err[256] = ""; int classic = 0;
        if (p->th_started) why = "already initialised";
        else if (m[6] != CF_NV12 || r[2] != CF_NV12) { why = "colour format is not NV12"; classic = 1; }
        else if (w < 320 || h < 240 || (w > h ? w : h) > 1920 || (w > h ? h : w) > 1088 || (w & 1) || (h & 1) || stride < w || elev < h) { why = "size not supported"; classic = 1; }
        else if (!cb || !AIBinder_associateClass(cb, cCb)) why = "no callback";
        else if (engine_wait(MFRC_BUILD_WAIT_MS, err, sizeof err)) { why = err; classic = 1; }
        if (why) {
            if (cb) AIBinder_decStrong(cb);
            if (classic && (p->fwd = classic_pipe(TYPE_FRC))) {
                MFRC_LOG("init: %s (%dx%d) -> classic pipe", why, w, h);
                AParcel_setDataPosition(in, pos0);
                return forward_to(p->fwd, code, in, out);
            }
            MFRC_LOG("init refused: %s", why); return write_err(out, -22);
        }
        p->cb = cb; p->w = w; p->h = h; p->stride = stride; p->elev = elev;
        p->factor = p->range_factor ? p->range_factor : 4;      // clients without range infos (probe): x4
        if (getenv("MFRC_FACTOR")) p->factor = atoi(getenv("MFRC_FACTOR"));
        size_t fsz = (size_t) w * h * 3 / 2;
        p->dedup = getenv("MFRC_DEDUP") ? atoi(getenv("MFRC_DEDUP")) : prop_int("persist.sys.slowmo_dedup", 1);
        p->ses = mfrc_session_create(w, h); p->ses_b = mfrc_session_create(w, h);
        for (int i = 0; i < (p->dedup ? 4 : 3); i++) p->fr[i] = malloc(fsz);
        p->nprev = malloc(sizeof(float) * 960 * 544); p->ncur = malloc(sizeof(float) * 960 * 544); if (p->dedup) p->nheld = malloc(sizeof(float) * 960 * 544);
        p->have_prev = p->have_ts = 0; p->seq.pend = p->seq.run = 0; p->w_prev = p->w_cur = NULL;
        // both switches are read per pipe, so a setprop applies to the next hold without restarting the daemon
        p->pipelined = getenv("MFRC_PIPELINE") ? atoi(getenv("MFRC_PIPELINE")) : prop_int("persist.sys.slowmo_pipeline", 1);
        mfrc_warp_scalar = getenv("MFRC_WARP_SCALAR") ? 1 : !prop_int("persist.sys.slowmo_neon", 1); p->work_has = p->out_busy = 0;
        // picture quality of this pipe (mfrc.h): 0 = the original warp/blend, 1 = improved, 2 = one source at the quarter
        // positions. Mode 1 costs about 10 ms per frame pair and, measured at live speed on 9.3.27 (720p x4), pushed the
        // worst pair from ~110 to ~160 ms against the 133 ms budget, so the live hold stays on 0 by default; a pipe that
        // the recorder announced with TX_MFRC_SAVE has no real-time limit and gets the save mode (default 1).
        { double now = mfrc_now_ms(); pthread_mutex_lock(&g_use_mu); int save = g_save_until > now; g_save_until = 0; pthread_mutex_unlock(&g_use_mu);
          int q = getenv("MFRC_QUALITY") ? atoi(getenv("MFRC_QUALITY")) : save ? prop_int("persist.sys.slowmo_quality_save", 1) : prop_int("persist.sys.slowmo_quality", 0);
          mfrc_session_set_quality(p->ses, q); mfrc_session_set_quality(p->ses_b, q); MFRC_LOG("init: %s pipe, picture quality mode %d", save ? "save" : "live", q); }
        pthread_create(&p->th, NULL, pipe_main, p); p->th_started = 1;
        if (p->pipelined) { pthread_create(&p->oth, NULL, out_main, p); p->oth_started = 1; }
        write_ok(out); AParcel_writeInt32(out, 1); AParcel_writeInt32(out, 4 + 7 * 4);
        int32_t om[7] = { w, h, stride, elev, m[4], (int32_t) ((size_t) stride * elev * 3 / 2), CF_NV12 };
        for (int i = 0; i < 7; i++) AParcel_writeInt32(out, om[i]);
        return STATUS_OK; }
    case 2: {   // setBuffer(SehBufferType, SehBuffer[])
        int32_t type = 0, n = 0; AParcel_readInt32(in, &type); AParcel_readInt32(in, &n);
        if (!p->th_started) return write_err(out, -19);
        MFRC_LOG("setBuffer: type %d, %d buffers", type, n);
        for (int i = 0; i < n; i++) {
            Buf nb; int id = -1, gs = 0, gh = 0;
            if (read_buffer(in, &nb, &id, &gs, &gh)) { MFRC_LOG("setBuffer: buffer %d rejected", i); return write_err(out, -22); }
            if (id < 0 || id >= MAXBUF) { MFRC_LOG("setBuffer: buffer %d rejected (id %d)", i, id); close(nb.fd); return write_err(out, -22); }
            nb.stride = gs ? gs : p->stride; nb.scan = gs ? gh : p->elev; nb.dmabuf = gs != 0;
            if ((gs && type == 0) || nb.stride < p->w || nb.scan < p->h || nb.size < (size_t) nb.stride * nb.scan + (size_t) nb.stride * (p->h / 2)) {
                MFRC_LOG("setBuffer: buffer %d rejected (id %d size %zu stride %d scanlines %d)", i, id, nb.size, nb.stride, nb.scan); close(nb.fd); return write_err(out, -22); }
            if (fd_size_ok(nb.fd, nb.size, "setBuffer")) { close(nb.fd); return write_err(out, -22); }
            nb.p = mmap(NULL, nb.size, PROT_READ | PROT_WRITE, MAP_SHARED, nb.fd, 0);
            if (nb.p == MAP_FAILED) { MFRC_LOG("setBuffer: mmap failed: %s", strerror(errno)); close(nb.fd); return write_err(out, -12); }
            nb.valid = 1;
            pthread_mutex_lock(&p->mu);
            Buf* slot = type == 0 ? &p->in[id] : &p->out[id];
            if (slot->valid) {
                // the workers use a buffer without the lock while busy / out_busy / work_has: replace it only when the
                // pipe is idle (the stock player flushes before it sends new buffers, so this normally does not wait)
                double deadline = mfrc_now_ms() + MFRC_SLOT_WAIT_MS;
                while ((p->busy || p->out_busy || p->work_has) && !p->quit)
                    if (cv_wait_until(&p->cv, &p->mu, deadline) == ETIMEDOUT) break;
                if (p->busy || p->out_busy || p->work_has || p->quit) {
                    pthread_mutex_unlock(&p->mu);
                    MFRC_LOG("setBuffer: buffer id %d is in use by the running pipe, not replaced", id);
                    munmap(nb.p, nb.size); close(nb.fd); return write_err(out, -16);
                }
                munmap(slot->p, slot->size); close(slot->fd);
            }
            *slot = nb;
            pthread_mutex_unlock(&p->mu);
        }
        write_ok(out); return STATUS_OK; }
    case 3:     // setParameter(key, value)
        AParcel_readInt32(in, &a); AParcel_readInt32(in, &c);
        MFRC_LOG("setParameter(%d, %d)", a, c);
        write_ok(out); return STATUS_OK;
    case 4:     // emptyBuffer(id, timeUs, flag)
        AParcel_readInt32(in, &a); AParcel_readInt64(in, &ts); AParcel_readInt32(in, &c);
        if (!p->th_started) return write_err(out, -19);
        if (mfrc_verbose > 1) MFRC_LOG("emptyBuffer id %d ts %lld flag %d", a, (long long) ts, c);
        pthread_mutex_lock(&p->mu);
        if (p->qn < MAXBUF) { p->q[p->qn++] = (InItem) { a, ts, c }; d = 1; }
        if (p->hold_factor > 1 || p->factor > 1) tr('I', a, p->qn, 0);
        pthread_cond_broadcast(&p->cv); pthread_mutex_unlock(&p->mu);
        if (!d) return write_err(out, -12);
        write_ok(out); return STATUS_OK;
    case 5:     // fillBuffer(id)
        AParcel_readInt32(in, &a);
        if (!p->th_started || a < 0 || a >= MAXBUF) return write_err(out, -22);
        pthread_mutex_lock(&p->mu); p->out_free[a] = 1; pthread_cond_broadcast(&p->cv); pthread_mutex_unlock(&p->mu);
        if (TR.path && p->hold_factor > 1) tr('F', a, free_outs(p), 0);
        if (mfrc_verbose > 2) MFRC_LOG("fillBuffer id %d", a);
        write_ok(out); return STATUS_OK;
    case 6: case 7: {   // flush / reset
        MFRC_LOG(code == 6 ? "flush" : "reset");
        if (p->th_started) {
            // the worker gives up waiting for output buffers while flushing; wait until it is idle, then drop the queue
            // bounded: a worker stuck in the DSP must not take this binder thread (and with it the store) down too
            InItem q[MAXBUF]; int n; double deadline = mfrc_now_ms() + MFRC_FLUSH_WAIT_MS;
            pthread_mutex_lock(&p->mu);
            p->flushing = 1; pthread_cond_broadcast(&p->cv);
            while (p->busy || p->out_busy || p->work_has) if (cv_wait_until(&p->cv, &p->mu, deadline) == ETIMEDOUT) break;
            if (p->busy || p->out_busy || p->work_has) {
                // the pipe is failed for good: every further call gets an error, the player is told, and the pipe's
                // memory is left alone while its threads may still be inside it (pipe_destroy frees it once they have ended)
                p->wedged = 1; p->quit = 1; pthread_cond_broadcast(&p->cv);
                pthread_mutex_unlock(&p->mu);
                MFRC_LOG("%s: the pipe did not go idle within %.0f ms (busy %d, output busy %d, work %d); pipe failed",
                        code == 6 ? "flush" : "reset", MFRC_FLUSH_WAIT_MS, p->busy, p->out_busy, p->work_has);
                cb_send(p, 4, 1, -110, 0, 0);
                return write_err(out, -110);
            }
            n = p->qn; memcpy(q, p->q, sizeof(InItem) * n); p->qn = 0;
            pthread_mutex_unlock(&p->mu);
            for (int i = 0; i < n; i++) cb_send(p, 1, 1, q[i].id, 0, 0);
            if (code == 7) {    // back to the state before init()
                pipe_stop(p); log_summary(p, "reset"); pipe_free_bufs(p);
                mfrc_session_destroy(p->ses); mfrc_session_destroy(p->ses_b); p->ses = p->ses_b = NULL; pipe_free_frames(p);
                if (p->cb) { AIBinder_decStrong(p->cb); p->cb = NULL; }
                p->quit = 0;
            }
            pthread_mutex_lock(&p->mu); p->have_prev = 0; p->have_ts = 0; p->seq.pend = p->seq.run = 0; p->w_prev = p->w_cur = NULL; p->flushing = 0; pthread_cond_broadcast(&p->cv); pthread_mutex_unlock(&p->mu);
        }
        write_ok(out);
        if (code == 6) cb_send(p, 3, 0, 0, 0, 0);
        return STATUS_OK; }
    case 8:     // getBufferCount(SehBufferType)
        AParcel_readInt32(in, &a); write_ok(out); AParcel_writeInt32(out, a == 0 ? N_IN : N_OUT); return STATUS_OK;
    case 9:     // getBufferFormat(SehColorFormat)
        AParcel_readInt32(in, &a); if (a != CF_NV12) return write_err(out, -22);
        write_ok(out); AParcel_writeInt32(out, FMT_NV12); return STATUS_OK;
    case 10:    // getBufferSize(SehColorFormat, w, h)
        AParcel_readInt32(in, &a); AParcel_readInt32(in, &c); AParcel_readInt32(in, &d); if (a != CF_NV12) return write_err(out, -22);
        write_ok(out); AParcel_writeInt32(out, c * d * 3 / 2); return STATUS_OK;
    case TX_VERSION: write_ok(out); AParcel_writeInt32(out, g_version); return STATUS_OK;
    case TX_HASH: write_ok(out); AParcel_writeString(out, g_hash, (int32_t) strlen(g_hash)); return STATUS_OK;
    }
    {   // V5-only calls of the S26 client. The V1 answer stays "unknown transaction" (as from the classic pipe), but
        // 12 = setRangeInfos is used: it carries what SemMediaPlayer.setVideoFrc() asked for, as one range
        // { int64 start = 0, int64 end = max, int32 mode } with mode 7000 = no interpolation (hold released),
        // 7001 = x2, 7002 = x4. It comes before init() and again, followed by flush(), whenever the request changes.
        int32_t pos = AParcel_getDataPosition(in), size = parcel_getDataSize(in), v[24] = { 0 }; char t[400]; int n = 0;
        for (int i = 0; i < 24 && pos + i * 4 < size; i++) { AParcel_readInt32(in, &v[i]); n += snprintf(t + n, sizeof t - n, " %x", v[i]); }
        if (code == 12 && size - pos >= 32 && v[0] >= 1 && v[2] >= 0x18 && v[7] >= 7000 && v[7] <= 7002) {
            int f = v[7] == 7002 ? 4 : v[7] == 7001 ? 2 : 1;
            pthread_mutex_lock(&p->mu); p->range_factor = f; if (p->th_started && !getenv("MFRC_FACTOR")) p->factor = f; pthread_mutex_unlock(&p->mu);
            MFRC_LOG("range info: mode %d -> %s", v[7], f == 4 ? "x4 (0.25x)" : f == 2 ? "x2 (0.5x)" : "pass-through");
        } else if (mfrc_verbose) MFRC_LOG("pipe: unknown transaction %u, %d bytes:%s", code, size - pos, n ? t : "");
    }
    return STATUS_UNKNOWN_TRANSACTION;
}

// ---------------------------------------------------------------------------------------------------------------
// Diagnostic "spy" pipe (MFRC_MODE=-1): a transparent proxy in front of a classic pipe that logs every transaction and
// every callback with a time stamp. Used to compare the classic pipe's behaviour with ours.
// The proxy and each callback object given to the classic pipe hold one reference on the Spy; the last one frees it.
typedef struct { AIBinder* target; AIBinder* client_cb; double t0; int nfill, nout, nin, refs; } Spy;
static void spy_unref(void* ud) { Spy* s = ud; if (!s || __atomic_sub_fetch(&s->refs, 1, __ATOMIC_ACQ_REL)) return; if (s->client_cb) AIBinder_decStrong(s->client_cb); free(s); }
static AIBinder_Class *cSpy, *cSpyCb;
static void peek(const AParcel* p, int32_t pos, int32_t* v, int n) { int32_t save = AParcel_getDataPosition(p); AParcel_setDataPosition(p, pos); for (int i = 0; i < n; i++) { v[i] = 0; AParcel_readInt32(p, &v[i]); } AParcel_setDataPosition(p, save); }
static binder_status_t spycb_tx(AIBinder* b, transaction_code_t code, const AParcel* in, AParcel* out) {
    (void) out; Spy* s = AIBinder_getUserData(b); int32_t v[4] = { 0 }; int32_t pos = AParcel_getDataPosition(in), size = parcel_getDataSize(in);
    peek(in, pos, v, 4);
    if (code == 2) { long long ts = ((long long) (uint32_t) v[1]) | ((long long) v[2] << 32); MFRC_LOG("SPY %8.1f cb onFillBufferDone #%d id %d ts %lld flag %d", mfrc_now_ms() - s->t0, s->nout++, v[0], ts, v[3]); }
    else MFRC_LOG("SPY %8.1f cb %s(%d) [%d bytes]", mfrc_now_ms() - s->t0, code == 1 ? "onEmptyBufferDone" : code == 3 ? "onFlushDone" : code == 4 ? "onError" : "?", v[0], size - pos);
    AParcel *fin = NULL, *fout = NULL;
    if (s->client_cb && AIBinder_prepareTransaction(s->client_cb, &fin) == STATUS_OK) { if (size > pos) parcel_appendFrom(in, fin, pos, size - pos); AIBinder_transact(s->client_cb, code, &fin, &fout, FLAG_ONEWAY); }
    if (fin) AParcel_delete(fin);
    if (fout) AParcel_delete(fout);
    return STATUS_OK;
}
static binder_status_t spy_tx(AIBinder* b, transaction_code_t code, const AParcel* in, AParcel* out) {
    Spy* s = AIBinder_getUserData(b); int32_t v[6] = { 0 }; int32_t pos = AParcel_getDataPosition(in), size = parcel_getDataSize(in);
    static const char* names[] = { "?", "init", "setBuffer", "setParameter", "emptyBuffer", "fillBuffer", "flush", "reset", "getBufferCount", "getBufferFormat", "getBufferSize" };
    peek(in, pos, v, 6);
    AParcel *fin = NULL, *fout = NULL; binder_status_t st = AIBinder_prepareTransaction(s->target, &fin);
    if (st != STATUS_OK) return st;
    if (code == 1) {    // init: swap the callback for ours
        int32_t nn = 0, sz = 0; AParcel_readInt32(in, &nn); int32_t p0 = AParcel_getDataPosition(in); AParcel_readInt32(in, &sz); AParcel_setDataPosition(in, p0 + sz);
        AParcel_readInt32(in, &nn); p0 = AParcel_getDataPosition(in); AParcel_readInt32(in, &sz); AParcel_setDataPosition(in, p0 + sz);
        int32_t cbpos = AParcel_getDataPosition(in);
        AParcel_readStrongBinder(in, &s->client_cb); if (s->client_cb) AIBinder_associateClass(s->client_cb, cCb);
        __atomic_add_fetch(&s->refs, 1, __ATOMIC_RELAXED);
        AIBinder* my_cb = AIBinder_new(cSpyCb, s); markVintf(my_cb);
        parcel_appendFrom(in, fin, pos, cbpos - pos); AParcel_writeStrongBinder(fin, my_cb); AIBinder_decStrong(my_cb);    // the parcel, then the classic pipe, keep it
    } else if (size > pos) parcel_appendFrom(in, fin, pos, size - pos);
    double t = mfrc_now_ms();
    st = AIBinder_transact(s->target, code, &fin, &fout, 0);
    int32_t r[3] = { -1, -1, -1 }; int32_t rsize = 0;
    if (st == STATUS_OK && fout) { rsize = parcel_getDataSize(fout); peek(fout, 0, r, 3); if (rsize > 0) parcel_appendFrom(fout, out, 0, rsize); }
    if (code == 4) { long long ts = ((long long) (uint32_t) v[1]) | ((long long) v[2] << 32); MFRC_LOG("SPY %8.1f emptyBuffer #%d id %d ts %lld flag %d -> st %d ex %d (%.1f ms)", t - s->t0, s->nin++, v[0], ts, v[3], st, r[0], mfrc_now_ms() - t); }
    else if (code == 5) { MFRC_LOG("SPY %8.1f fillBuffer #%d id %d -> st %d ex %d", t - s->t0, s->nfill++, v[0], st, r[0]); }
    else MFRC_LOG("SPY %8.1f %s(%u) args %d %d %d %d [%d bytes] -> st %d, reply [%d bytes] %d %d %d (%.1f ms)", t - s->t0, code <= 10 ? names[code] : "tx", code, v[0], v[1], v[2], v[3], size - pos, st, rsize, r[0], r[1], r[2], mfrc_now_ms() - t);
    if (fin) AParcel_delete(fin);
    if (fout) AParcel_delete(fout);
    return st;
}
static void spy_destroy(void* ud) { Spy* s = ud; if (!s) return; MFRC_LOG("SPY pipe released: %d in, %d fill, %d out", s->nin, s->nfill, s->nout); if (s->target) AIBinder_decStrong(s->target); spy_unref(s); }
static int spy_create(int32_t type, AParcel* out) {
    AParcel *fin = NULL, *fout = NULL; AStatus* st = NULL; AIBinder* target = NULL; int ok = 0;
    AIBinder* stock = stock_get(); if (!stock) return 0;
    if (AIBinder_prepareTransaction(stock, &fin) == STATUS_OK) { AParcel_writeInt32(fin, type);
        if (AIBinder_transact(stock, 1, &fin, &fout, 0) == STATUS_OK && fout && AParcel_readStatusHeader(fout, &st) == STATUS_OK && AStatus_isOk(st)) AParcel_readStrongBinder(fout, &target); }
    if (st) AStatus_delete(st);
    if (fin) AParcel_delete(fin);
    if (fout) AParcel_delete(fout);
    AIBinder_decStrong(stock);
    if (target && AIBinder_associateClass(target, cMpp)) {
        Spy* s = calloc(1, sizeof *s); s->target = target; s->t0 = mfrc_now_ms(); s->refs = 1;
        AIBinder* mb = AIBinder_new(cSpy, s); if (g_vintf) markVintf(mb);
        write_ok(out); AParcel_writeStrongBinder(out, mb); AIBinder_decStrong(mb); ok = 1;
        MFRC_LOG("SPY create(type %d): proxy in front of the classic pipe", type);
    } else if (target) AIBinder_decStrong(target);
    return ok;
}

// ---------------------------------------------------------------------------------------------------------------
// one call, as it came (from the current data position on), to target; its reply back unchanged
static binder_status_t forward_to(AIBinder* target, transaction_code_t code, const AParcel* in, AParcel* out) {
    AParcel *fin = NULL, *fout = NULL; int stage = 0;
    binder_status_t st = AIBinder_prepareTransaction(target, &fin);
    if (st == STATUS_OK) { stage = 1; int32_t pos = AParcel_getDataPosition(in), size = parcel_getDataSize(in); if (size > pos) st = parcel_appendFrom(in, fin, pos, size - pos); }
    if (st == STATUS_OK) { stage = 2; st = AIBinder_transact(target, code, &fin, &fout, 0); }
    if (st == STATUS_OK && fout) { stage = 3; int32_t size = parcel_getDataSize(fout); if (size > 0) st = parcel_appendFrom(fout, out, 0, size); }
    if (st != STATUS_OK) MFRC_LOG("forward(%u) failed at stage %d: %d", code, stage, st);
    if (fin) AParcel_delete(fin);
    if (fout) AParcel_delete(fout);
    return st;
}
static binder_status_t forward(transaction_code_t code, const AParcel* in, AParcel* out) {
    AIBinder* stock = stock_get();
    if (!stock) return STATUS_DEAD_OBJECT;
    binder_status_t st = forward_to(stock, code, in, out);
    AIBinder_decStrong(stock);
    return st;
}
// a pipe of the classic store (create(type)), for a neural pipe whose video the engine cannot take. NULL = none.
static AIBinder* classic_pipe(int32_t type) {
    AParcel *fin = NULL, *fout = NULL; AStatus* st = NULL; AIBinder* target = NULL;
    AIBinder* stock = stock_get(); if (!stock) return NULL;
    if (AIBinder_prepareTransaction(stock, &fin) == STATUS_OK) { AParcel_writeInt32(fin, type);
        if (AIBinder_transact(stock, 1, &fin, &fout, 0) == STATUS_OK && fout && AParcel_readStatusHeader(fout, &st) == STATUS_OK && AStatus_isOk(st)) AParcel_readStrongBinder(fout, &target); }
    if (st) AStatus_delete(st);
    if (fin) AParcel_delete(fin);
    if (fout) AParcel_delete(fout);
    AIBinder_decStrong(stock);
    if (target && !AIBinder_associateClass(target, cMpp)) { AIBinder_decStrong(target); target = NULL; }
    if (!target) MFRC_LOG("classic pipe (type %d) not available", type);
    return target;
}
static double g_idle_ms;
// called by mfrc_engine_release_if() with the engine lock held (order: engine lock -> g_use_mu, never the other way)
static int engine_idle(void) { pthread_mutex_lock(&g_use_mu); int r = g_live_pipes == 0 && mfrc_now_ms() - g_last_use > g_idle_ms; pthread_mutex_unlock(&g_use_mu); return r; }
// Releases the engine once nothing has used it for g_idle_ms. Event-driven, not a timer: the daemon is resident from
// boot and a 5 s poll woke the CPU all day for a check that is a no-op whenever no slow-mo clip is open. The thread
// sleeps on g_use_cv until engine_touch() reports a use, then waits exactly until last use + idle time (every use
// meanwhile pushes the deadline), and goes back to sleep after the release until the next use.
static void* idle_main(void* a) {
    (void) a; g_idle_ms = (getenv("MFRC_IDLE_S") ? atof(getenv("MFRC_IDLE_S")) : 120.0) * 1000.0;
    for (;;) {
        pthread_mutex_lock(&g_use_mu);
        while (!g_used) pthread_cond_wait(&g_use_cv, &g_use_mu);
        while (g_live_pipes > 0 || mfrc_now_ms() - g_last_use <= g_idle_ms) {
            if (g_live_pipes > 0) pthread_cond_wait(&g_use_cv, &g_use_mu);
            else cv_wait_until(&g_use_cv, &g_use_mu, g_last_use + g_idle_ms + 1.0);
        }
        g_used = 0;
        pthread_mutex_unlock(&g_use_mu);
        if (!mfrc_engine_release_if(engine_idle) && mfrc_engine_ready()) {
            // built but the engine lock was busy (an inference or build that did not count as a pipe): look again in 5 s
            sleep(5);
            pthread_mutex_lock(&g_use_mu); g_used = 1; pthread_mutex_unlock(&g_use_mu);
        }
    }
    return NULL;
}
// ---------------------------------------------------------------------------------------------------------------
// Offline save ("config A", SlowMoExport offline mode): the export decodes the section itself and hands frame pairs
// in one ashmem region of `slots` tightly packed NV12 frames; the session runs v3 + FILM on the DSP and writes the
// generated frames back into the region. Store TX_MFRC_RENDER opens it (FILM is loaded then and freed when the last
// session goes: CLOSE, or the client's reference dies). Calls on the session binder (interface RENDER):
//   1 SCORE  (a, b)                              -> rc, score, cx, cy, diff, score2, cx2, cy2   (mfrc_render_score2)
//   2 RENDER (a, b, film, x0, y0, n, t[n], out0[, film2, x1, y1, quarters]) -> rc, ms v3, ms FILM, ms warp  (mfrc_render_pair2)
//   3 CLOSE
typedef struct { pthread_mutex_t mu; MfrcRender* r; uint8_t* mem; size_t size, fsz; int w, h, slots, open; } Ren;
static int g_renders;       // open sessions (g_use_mu)
static void ren_close(Ren* s) {     // s->mu held
    if (!s->open) return;
    s->open = 0; mfrc_render_destroy(s->r); s->r = NULL; munmap(s->mem, s->size);
    // wake the idle thread: it waits without a timeout while g_live_pipes > 0 and nothing else will touch the engine
    pthread_mutex_lock(&g_use_mu); int last = --g_renders == 0; g_live_pipes--; g_last_use = mfrc_now_ms(); g_used = 1; pthread_cond_broadcast(&g_use_cv); pthread_mutex_unlock(&g_use_mu);
    if (last) mfrc_film_release();
    MFRC_LOG("render session closed");
}
static void ren_destroy(void* ud) { Ren* s = ud; if (!s) return; pthread_mutex_lock(&s->mu); ren_close(s); pthread_mutex_unlock(&s->mu); pthread_mutex_destroy(&s->mu); free(s); }
static int ren_slot(const Ren* s, int i) { return i >= 0 && i < s->slots; }
static binder_status_t ren_tx(AIBinder* b, transaction_code_t code, const AParcel* in, AParcel* out) {
    Ren* s = AIBinder_getUserData(b); int32_t a = -1, c = -1, rc = 0;
    pthread_mutex_lock(&s->mu);
    if (!s->open) { pthread_mutex_unlock(&s->mu); return write_err(out, -19); }
    engine_touch(0);
    if (code == 1) {
        AParcel_readInt32(in, &a); AParcel_readInt32(in, &c);
        float sc = 0, cx = 0, cy = 0, d = 0, s2 = 0, cx2 = 0, cy2 = 0;
        if (!ren_slot(s, a) || !ren_slot(s, c)) { pthread_mutex_unlock(&s->mu); return write_err(out, -22); }
        rc = mfrc_render_score2(s->r, s->mem + s->fsz * a, s->mem + s->fsz * c, &sc, &cx, &cy, &d, &s2, &cx2, &cy2);
        write_ok(out); AParcel_writeInt32(out, rc); AParcel_writeFloat(out, sc); AParcel_writeFloat(out, cx); AParcel_writeFloat(out, cy); AParcel_writeFloat(out, d);
        AParcel_writeFloat(out, s2); AParcel_writeFloat(out, cx2); AParcel_writeFloat(out, cy2);
    } else if (code == 2) {
        int32_t film = 0, x0 = 0, y0 = 0, n = 0, o0 = -1; float ts[8]; uint8_t* outs[8]; double ms[3] = { 0, 0, 0 };
        AParcel_readInt32(in, &a); AParcel_readInt32(in, &c); AParcel_readInt32(in, &film); AParcel_readInt32(in, &x0); AParcel_readInt32(in, &y0); AParcel_readInt32(in, &n);
        for (int i = 0; i < n && i < 8; i++) AParcel_readFloat(in, &ts[i]);
        AParcel_readInt32(in, &o0);
        int32_t film2 = 0, x1 = 0, y1 = 0, quarters = 0;      // optional (hands save); older clients stop after out0
        if (AParcel_readInt32(in, &film2) == STATUS_OK) { AParcel_readInt32(in, &x1); AParcel_readInt32(in, &y1); AParcel_readInt32(in, &quarters); } else film2 = 0;
        int bad = !ren_slot(s, a) || !ren_slot(s, c) || n < 1 || n > 8 || !ren_slot(s, o0) || !ren_slot(s, o0 + n - 1) || (a >= o0 && a < o0 + n) || (c >= o0 && c < o0 + n);
        for (int i = 0; i < n && !bad; i++) { bad = !(ts[i] > 0 && ts[i] < 1); outs[i] = s->mem + s->fsz * (o0 + i); }
        if (bad) { pthread_mutex_unlock(&s->mu); return write_err(out, -22); }
        rc = mfrc_render_pair2(s->r, s->mem + s->fsz * a, s->mem + s->fsz * c, ts, n, x0, y0, film, x1, y1, film2, quarters, outs, ms);
        if (mfrc_verbose > 1) MFRC_LOG("render pair slots %d,%d film %d at %d,%d: rc %d, v3 %.0f FILM %.0f warp %.0f ms", a, c, film, x0, y0, rc, ms[0], ms[1], ms[2]);
        write_ok(out); AParcel_writeInt32(out, rc); for (int i = 0; i < 3; i++) AParcel_writeDouble(out, ms[i]);
    } else if (code == 3) { ren_close(s); write_ok(out); }
    else { pthread_mutex_unlock(&s->mu); return STATUS_UNKNOWN_TRANSACTION; }
    pthread_mutex_unlock(&s->mu);
    return STATUS_OK;
}
static binder_status_t ren_open(const AParcel* in, AParcel* out) {
    int32_t ver = 0, w = 0, h = 0, slots = 0; int fd = -1; char err[256] = "";
    AParcel_readInt32(in, &ver); AParcel_readInt32(in, &w); AParcel_readInt32(in, &h); AParcel_readInt32(in, &slots);
    AParcel_readParcelFileDescriptor(in, &fd);
    size_t fsz = (size_t) w * h * 3 / 2, size = fsz * (size_t) slots;
    const char* why = NULL; uint8_t* mem = MAP_FAILED;
    if (ver != 1) why = "protocol version";
    else if (neural_mode() <= 0) why = "persist.sys.slowmo_neural is off";
    else if (w < 64 || h < 64 || w > 1920 || h > 1920 || (w & 1) || (h & 1) || slots < 3 || slots > 16 || fd < 0) why = "bad arguments";
    else if (fd_size_ok(fd, size, "render session")) why = "memory smaller than the slots";
    else if ((mem = mmap(NULL, size, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0)) == MAP_FAILED) why = strerror(errno);
    if (fd >= 0) close(fd);
    if (!why) {
        pthread_mutex_lock(&g_use_mu); g_live_pipes++; g_renders++; g_last_use = mfrc_now_ms(); pthread_mutex_unlock(&g_use_mu);
        if (engine_wait(MFRC_BUILD_WAIT_MS, err, sizeof err) || mfrc_film_init(&g_cfg, err, sizeof err)) why = err;
        if (why) { pthread_mutex_lock(&g_use_mu); g_live_pipes--; int last = --g_renders == 0; g_last_use = mfrc_now_ms(); g_used = 1; pthread_cond_broadcast(&g_use_cv); pthread_mutex_unlock(&g_use_mu); if (last) mfrc_film_release(); }
    }
    if (why) { if (mem != MAP_FAILED) munmap(mem, size); MFRC_LOG("render session refused (uid %d): %s", (int) AIBinder_getCallingUid(), why); return write_err(out, -38); }
    Ren* s = calloc(1, sizeof *s); pthread_mutex_init(&s->mu, NULL);
    s->r = mfrc_render_create(w, h); s->mem = mem; s->size = size; s->fsz = fsz; s->w = w; s->h = h; s->slots = slots; s->open = 1;
    AIBinder* rb = AIBinder_new(cRender, s); if (g_vintf) markVintf(rb);
    write_ok(out); AParcel_writeStrongBinder(out, rb); AIBinder_decStrong(rb);
    MFRC_LOG("render session open (uid %d): %dx%d, %d slots", (int) AIBinder_getCallingUid(), w, h, slots);
    return STATUS_OK;
}
static binder_status_t store_tx(AIBinder* b, transaction_code_t code, const AParcel* in, AParcel* out) {
    (void) b;
    if (code == 3 && neural_mode() > 0 && !mfrc_engine_ready()) {     // getCapabilityByType(FRC): a player is getting ready to interpolate
        int32_t pos = AParcel_getDataPosition(in), type = 0; AParcel_readInt32(in, &type); AParcel_setDataPosition(in, pos);
        if (type == TYPE_FRC) engine_build_async();
    }
    if (code == TX_MFRC_STATUS) {     // SlowMoRouter, before it asks the player for x4: never waits for the engine
        int st = neural_mode() > 0 ? engine_status() : 0, building;
        pthread_mutex_lock(&g_build_mu); building = g_building; pthread_mutex_unlock(&g_build_mu);
        if (st < 0 && mfrc_verbose) MFRC_LOG("status (uid %d): engine not usable", (int) AIBinder_getCallingUid());
        write_ok(out); AParcel_writeInt32(out, st); AParcel_writeInt32(out, neural_mode()); AParcel_writeInt32(out, building);
        return STATUS_OK;
    }
    if (code == TX_MFRC_SAVE) { pthread_mutex_lock(&g_use_mu); g_save_until = mfrc_now_ms() + 20000.0; pthread_mutex_unlock(&g_use_mu); MFRC_LOG("save announced (uid %d): the next pipe is a recording", (int) AIBinder_getCallingUid()); return STATUS_OK; }
    if (code == TX_MFRC_RENDER) return ren_open(in, out);
    if (code == TX_MFRC_WARMUP) { MFRC_LOG("warm-up requested (uid %d): engine %s", (int) AIBinder_getCallingUid(), mfrc_engine_ready() ? "already built" : "is being built"); if (neural_mode() > 0) engine_build_async(); return STATUS_OK; }
    if (code == 1) {
        int32_t pos = AParcel_getDataPosition(in), type = 0; AParcel_readInt32(in, &type); AParcel_setDataPosition(in, pos);
        int mode = neural_mode(); char err[256] = "";
        if (mode == -1 && type == TYPE_FRC && spy_create(type, out)) return STATUS_OK;
        if (type == TYPE_FRC && mode > 0) {
            pthread_mutex_lock(&g_use_mu); g_live_pipes++; g_last_use = mfrc_now_ms(); pthread_mutex_unlock(&g_use_mu);     // keeps the idle release away
            double t0 = mfrc_now_ms(); int warm = mfrc_engine_ready();
            int bad = engine_status() < 0;     // known bad: no waiting, the classic pipe now and a retry in the background
            if (bad) { engine_build_async(); snprintf(err, sizeof err, "engine not usable right now (last build failed or hangs)"); }
            if (!bad && engine_wait(MFRC_BUILD_WAIT_MS, err, sizeof err) == 0) {
                Pipe* p = calloc(1, sizeof *p); pthread_mutex_init(&p->mu, NULL); pthread_cond_init(&p->cv, NULL); p->t_init = mfrc_now_ms() - t0;
                AIBinder* mb = AIBinder_new(cMpp, p); if (g_vintf) markVintf(mb);
                write_ok(out); AParcel_writeStrongBinder(out, mb); AIBinder_decStrong(mb);
                MFRC_LOG("hold: neural pipe (persist.sys.slowmo_neural=%d, engine %s)", mode, warm ? "was warm" : "built now");
                return STATUS_OK;
            }
            engine_touch(-1);
            MFRC_LOG("hold: classic pipe (neural engine not available: %s)", err);
        } else if (type == TYPE_FRC) MFRC_LOG("hold: classic pipe (persist.sys.slowmo_neural is off)");
    }
    return forward(code, in, out);
}
static void* cls_create(void* a) { return a; }
static void cls_destroy_none(void* a) { (void) a; }
static binder_status_t tx_none(AIBinder* b, transaction_code_t c, const AParcel* i, AParcel* o) { (void) b; (void) c; (void) i; (void) o; return STATUS_UNKNOWN_TRANSACTION; }

static bool hash_alloc(void* data, int32_t length, char** buffer) { if (length <= 0 || length > (int32_t) sizeof g_hash) return false; *buffer = data; return true; }
static void query_stock_meta(AIBinder* stock) {
    for (int k = 0; k < 2; k++) {
        AParcel *in = NULL, *out = NULL; AStatus* st = NULL;
        if (AIBinder_prepareTransaction(stock, &in) == STATUS_OK && AIBinder_transact(stock, k ? TX_HASH : TX_VERSION, &in, &out, 0) == STATUS_OK && out &&
            AParcel_readStatusHeader(out, &st) == STATUS_OK && AStatus_isOk(st)) {
            if (!k) AParcel_readInt32(out, &g_version);
            else AParcel_readString(out, g_hash, hash_alloc);
        }
        if (st) AStatus_delete(st);
        if (in) AParcel_delete(in);
        if (out) AParcel_delete(out);
    }
    MFRC_LOG("classic store %s: interface version %d, hash %s", g_stock_name, g_version, g_hash[0] ? g_hash : "(none)");
}
// The classic store, looked up when first needed and again after it died. NULL = not reachable right now.
static void stock_died(void* cookie) { (void) cookie; pthread_mutex_lock(&g_stock_mu); if (g_stock) { AIBinder_decStrong(g_stock); g_stock = NULL; } pthread_mutex_unlock(&g_stock_mu); MFRC_LOG("classic store died"); }
static AIBinder* stock_get(void) {
    static AIBinder_DeathRecipient* dr;
    pthread_mutex_lock(&g_stock_mu);
    if (!g_stock) {
        AIBinder* s = sm_waitForService(g_stock_name);
        if (s && AIBinder_associateClass(s, cStore)) {
            g_stock = s; if (!dr) dr = AIBinder_DeathRecipient_new(stock_died);
            AIBinder_linkToDeath(s, dr, NULL); query_stock_meta(s);
        } else { MFRC_LOG("classic store %s is not usable", g_stock_name); if (s) AIBinder_decStrong(s); }
    }
    AIBinder* r = g_stock; if (r) AIBinder_incStrong(r);
    pthread_mutex_unlock(&g_stock_mu);
    return r;
}

int main(int argc, char** argv) {
    const char *serve = NULL, *stock = NULL;
    for (int i = 1; i < argc; i++) {
        if (!strcmp(argv[i], "-v")) mfrc_verbose++;
        else if (!strcmp(argv[i], "--serve") && i + 1 < argc) serve = argv[++i];
        else if (!strcmp(argv[i], "--stock") && i + 1 < argc) stock = argv[++i];
        else if (!strcmp(argv[i], "--libdir") && i + 1 < argc) g_cfg.libdir = argv[++i];
        else if (!strcmp(argv[i], "--datadir") && i + 1 < argc) g_cfg.datadir = argv[++i];
        else if (!strcmp(argv[i], "--runtime") && i + 1 < argc) g_cfg.runtime = atoi(argv[++i]);
        else serve = NULL, i = argc;
    }
    if (!serve || !stock || !strcmp(serve, stock)) { fprintf(stderr, "usage: %s --serve NAME --stock NAME [-v] [--libdir D] [--datadir D] [--runtime 2|3|1|0]\n", argv[0]); return 1; }
    signal(SIGPIPE, SIG_IGN);
    void* nb = dlopen("libbinder_ndk.so", RTLD_NOW);
#define NB(var, name) var = dlsym(nb, name); if (!var) { MFRC_LOG("libbinder_ndk: no %s", name); return 2; }
    NB(sm_waitForService, "AServiceManager_waitForService") NB(sm_addService, "AServiceManager_addService")
    NB(markVintf, "AIBinder_markVintfStability") NB(parcel_appendFrom, "AParcel_appendFrom") NB(parcel_getDataSize, "AParcel_getDataSize")
    NB(pool_setMax, "ABinderProcess_setThreadPoolMaxThreadCount") NB(pool_start, "ABinderProcess_startThreadPool") NB(pool_join, "ABinderProcess_joinThreadPool")
    cStore = AIBinder_Class_define(STORE, cls_create, cls_destroy_none, store_tx);
    cMpp = AIBinder_Class_define(MPP, cls_create, pipe_destroy, mpp_tx);
    cCb = AIBinder_Class_define(CB, cls_create, cls_destroy_none, tx_none);
    cRender = AIBinder_Class_define(RENDER, cls_create, ren_destroy, ren_tx);
    cSpy = AIBinder_Class_define(MPP, cls_create, spy_destroy, spy_tx); cSpyCb = AIBinder_Class_define(CB, cls_create, spy_unref, spycb_tx);
    pool_setMax(8); pool_start();      // forwarded traffic must find a free thread even while some wait for the DSP
    // Register first and never exit afterwards: the system MPP client blocks in waitForService() for a declared
    // instance, so this process has to be there even when the classic store or the neural engine is not.
    g_stock_name = stock;
    TR.path = getenv("MFRC_TRACE"); if (getenv("MFRC_WARP_SCALAR")) mfrc_warp_scalar = 1;
    g_vintf = !getenv("MFRC_NO_VINTF");      // test registrations under a name that is not in the VINTF manifest
    AIBinder* self = AIBinder_new(cStore, NULL); if (g_vintf) markVintf(self);
    binder_exception_t e = sm_addService(self, serve);
    MFRC_LOG("mppfrcserver: serving %s (%d), classic store %s; neural FRC mode %d; libs %s, model %s, runtime %d", serve, e, stock,
            neural_mode(), g_cfg.libdir, g_cfg.datadir, g_cfg.runtime);
    for (int i = 0; e && i < 60; i++) { sleep(2); e = sm_addService(self, serve); if (!e) MFRC_LOG("mppfrcserver: registered %s after %d retries", serve, i + 1); }
    if (e) MFRC_LOG("mppfrcserver: could not register %s (%d); staying up without a registration", serve, e);
    { pthread_t t; pthread_create(&t, NULL, idle_main, NULL); }
    pool_join();
    return 0;
}
