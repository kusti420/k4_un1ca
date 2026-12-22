// Neural frame interpolation: engine interface (mfrc_engine.c) used by the MPP front HAL (mppfrcserver.c).
#pragma once
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

#define MFRC_TAG "MppFrc"
#ifdef __ANDROID__
#include <android/log.h>
#define MFRC_LOG(...) do { __android_log_print(ANDROID_LOG_INFO, MFRC_TAG, __VA_ARGS__); if (mfrc_verbose) { fprintf(stderr, __VA_ARGS__); fputc('\n', stderr); } } while (0)
#else
#define MFRC_LOG(...) do { fprintf(stderr, __VA_ARGS__); fputc('\n', stderr); } while (0)
#endif
extern int mfrc_verbose;

typedef struct {
    const char* libdir;     // libSNPE.so, libSnpeHtpV68Stub.so
    const char* datadir;    // mfrc_v3_htp.dlc (runtime 2), mfrc_v3_gpu.dlc (runtime 1/3)
    int runtime;            // SNPE runtime: 2 = Hexagon HTP, 3 = GPU FP16, 1 = GPU, 0 = CPU
} MfrcConfig;

typedef struct MfrcSession MfrcSession;

double mfrc_now_ms(void);
// Loads SNPE (once) and builds the network. 0 = ready. After a failure the next attempt is made 30 s later at the earliest.
int mfrc_engine_init(const MfrcConfig* cfg, char* err, size_t errlen);
// Never waits for a build or a running inference.
int mfrc_engine_ready(void);
// 1 = ready, -1 = the last build (or inference) failed and nothing has succeeded since, 0 = not built (never tried, or
// released after idling). Never waits.
int mfrc_engine_health(void);
// Frees the network (SNPE session, DSP process domain); mfrc_engine_init() builds it again.
void mfrc_engine_release(void);
// The same, only when the engine is idle right now (idle() is called with the engine lock held, so nothing can start
// using the network in between) and the lock is free. 1 = released.
int mfrc_engine_release_if(int (*idle)(void));
MfrcSession* mfrc_session_create(int w, int h);
void mfrc_session_destroy(MfrcSession* s);
// picture quality mode of this session: 0 = original behaviour (default), 1 = improved, live-safe, 2 = best quality (saving)
void mfrc_session_set_quality(MfrcSession* s, int q);
// luma plane -> network input (960*544 floats)
void mfrc_prep(const MfrcSession* s, const uint8_t* y, int stride, float* net);
// flows prev<->next into the session; ms[0] = inference, ms[1] = post-processing
int mfrc_infer(MfrcSession* s, const float* netPrev, const float* netNext, double* ms);
// post-processing of one network output (272x480x20 floats): flow grid + reliability statistics
void mfrc_flow_from_fm(MfrcSession* s, const float* fm, const float* netPrev, const float* netNext);
// mean |prev-next|, mean |warp(prev)-warp(next)| (0..1 luma, network resolution), mean |flow| (network pixels)
void mfrc_last_stats(const MfrcSession* s, float* src, float* warp, float* flow);
// frame at time tpos (0 = prev, 1 = next) from two packed NV12 frames (stride = w)
void mfrc_warp(const MfrcSession* s, const uint8_t* prev, const uint8_t* next, uint8_t* out, float tpos);
// the same, written into an NV12 buffer with its own stride (oy: luma rows, ouv: chroma rows)
void mfrc_warp_to(const MfrcSession* s, const uint8_t* prev, const uint8_t* next, uint8_t* oy, uint8_t* ouv, int ostride, float tpos);
// scheduling of a thread that does frame work (big = keep it on the big cores); the engine's own threads call it
void mfrc_thread_setup(int big);
extern int mfrc_warp_scalar;     // 1: reference C warp (tests)

// ---------------------------------------------------------------------------------------------------------------
// Repeated source frames. Videos converted from 24/25/27 to 30 fps repeat a frame every few frames. Interpolating
// between a frame and its copy gives `factor` identical outputs = a freeze. The pipe holds such a frame back and
// bridges the doubled interval instead: the next frame is interpolated against the frame before the copy, in
// 2 * factor steps. Only an isolated copy is bridged; two or more in a row are a still picture and go the usual way.
// The decisions are here (plain functions, no state of their own) so that the host test runs the same code.

// mean |a - b| of two network inputs, in 8-bit levels
float mfrc_net_diff(const float* a, const float* b);
// A frame is taken as a copy of the one before below this. Measured (levels): copies in a 27->30 fps re-encode
// 0.006..0.097 (74 of 742 pairs); every other pair of that clip >= 0.37; the same clip slowed down x4 by this pipe
// >= 0.24; five camera/test clips at 24/30/60 fps >= 0.95.
#define MFRC_REPEAT_MAD 0.15f

typedef struct { int pend, run, pend_factor; } MfrcSeq;      // pend: a frame is held back; run: copies in a row so far
enum { MFRC_SEQ_PAIR, MFRC_SEQ_HOLD, MFRC_SEQ_BRIDGE, MFRC_SEQ_UNHOLD };
// What to do with a new frame that has a predecessor. rep: it is a copy of the frame before it; last: the stream ends with it.
//   PAIR   interpolate (previous, new) as always
//   HOLD   nothing goes out for it yet
//   BRIDGE a frame was held: interpolate (frame before the held one, new) in 2 * factor steps
//   UNHOLD a frame was held and this one is a copy too (or the factor changed): (before, held) and (held, new) as always
static inline int mfrc_seq_step(MfrcSeq* q, int enabled, int rep, int factor, int last) {
    if (q->pend) { q->pend = 0;
        if (rep || factor != q->pend_factor) { q->run = rep ? 2 : 0; return MFRC_SEQ_UNHOLD; }
        q->run = 0; return MFRC_SEQ_BRIDGE; }
    if (enabled && rep && !q->run && !last) { q->pend = 1; q->pend_factor = factor; return MFRC_SEQ_HOLD; }
    q->run = rep ? q->run + 1 : 0; return MFRC_SEQ_PAIR;
}
// Generated frame k (1 .. n-1; n = factor, or 2 * factor for a bridge) between ts0 and ts1 (tsm: time stamp of the
// held frame in the middle of a bridge): its position between the two frames, its time stamp, and which source
// frame stands in for it when the guard refuses to interpolate (0 = the older one). Returns n.
static inline int mfrc_slot(int bridge, int factor, int k, long long ts0, long long tsm, long long ts1, float* t, long long* ts, int* newer) {
    if (!bridge) { *t = (float) k / factor; *ts = ts0 + (ts1 - ts0) * k / factor; *newer = !(*t < 0.5f); return factor; }
    *t = (float) k / (2 * factor);
    if (k <= factor) { *ts = ts0 + (tsm - ts0) * k / factor; *newer = 0; }                     // k == factor: the slot of the held frame
    else { *ts = tsm + (ts1 - tsm) * (k - factor) / factor; *newer = !((float) (k - factor) / factor < 0.5f); }
    return 2 * factor;
}

// ---------------------------------------------------------------------------------------------------------------
// Offline save, "config A": per source pair FILM (Google film_net, DLC prepared for the HTP) makes the middle frame on one
// 256x256 crop around the motion, pasted with a 24 px feather into the v3 middle frame; the other positions come from
// v3 on (prev, middle) and (middle, next). The crop is chosen from v3's own flows (mfrc_render_score) and smoothed over
// neighbouring pairs by the caller (SlowMoExport). Nothing of this runs in the live hold.
#define MFRC_FILM_CS 256
#define MFRC_FILM_FEATHER 24
// FILM network: <datadir>/mfrc_film256_htp.dlc on cfg->runtime (needs mfrc_engine_init first: same libSNPE). 0 = ready.
int mfrc_film_init(const MfrcConfig* cfg, char* err, size_t errlen);
void mfrc_film_release(void);
typedef struct MfrcRender MfrcRender;
MfrcRender* mfrc_render_create(int w, int h);
void mfrc_render_destroy(MfrcRender* r);
// pass 1: v3 on (prev, next) -> best crop score, its centre (image pixels) and the mean |prev - next| of the network
// inputs in 8-bit levels (the repeated-frame test, MFRC_REPEAT_MAD). 0 = ok, -1 = engine failure.
int mfrc_render_score(MfrcRender* r, const uint8_t* prev, const uint8_t* next, float* score, float* cx, float* cy, float* diff);
// + the best second window outside the first (score2 0 when there is none) - "hands" save: a second moving hand gets its own
// FILM crop. The first window is also shifted so its strongest 16x16 motion block stays >= MFRC_FILM_EDGE px inside it.
#define MFRC_FILM_EDGE 48
int mfrc_render_score2(MfrcRender* r, const uint8_t* prev, const uint8_t* next, float* score, float* cx, float* cy, float* diff,
                      float* score2, float* cx2, float* cy2);
// pass 2: the frames at ts[0..n-1] (0 < t < 1) as packed NV12 into out[i]; film: FILM on the crop at (x0, y0) (even,
// inside the frame), else plain v3. ms (optional): v3 inference, FILM, warps (all summed). 0 = ok, -1 = v3 failed,
// -2 = FILM failed (the frames are then plain v3; the caller decides).
int mfrc_render_pair(MfrcRender* r, const uint8_t* prev, const uint8_t* next, const float* ts, int n, int x0, int y0, int film, uint8_t** out, double* ms);
// + film2: a second FILM crop at (x1, y1); quarters: FILM also makes t = .25 / .75 inside the crop(s) as FILM(prev, FILM mid) and
// FILM(FILM mid, next) (pasted over the v3 frames; 2 more FILM calls per crop). Reference: quality/hands3.py, hands4_quarters.py.
int mfrc_render_pair2(MfrcRender* r, const uint8_t* prev, const uint8_t* next, const float* ts, int n, int x0, int y0, int film,
                     int x1, int y1, int film2, int quarters, uint8_t** out, double* ms);
// crop helpers (exposed for the host tests): NV12 (tight) <-> RGB float 0..1 NHWC, BT.601 limited range as the reference
void mfrc_rgb_crop(const uint8_t* nv12, int w, int h, int x0, int y0, float* rgb);
void mfrc_paste_crop(uint8_t* nv12, int w, int h, const float* rgb, int x0, int y0);
