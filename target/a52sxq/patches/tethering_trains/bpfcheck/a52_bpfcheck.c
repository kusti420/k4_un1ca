/*
 * a52_bpfcheck <module etc/bpf/mainline dir> <our netd.o>
 * Can a 5.4 boot run this Tethering module with our frozen loader? The one owner of that answer on the phone:
 * Settings > Kernel and the TWRP kernel menu run it instead of keeping a list of versions. Same rules as
 * ../check_netd.py (the build-time check), read from the module's own BPF objects.
 *   exit 0  yes
 *   exit 1  no: something the loader or the module's userspace needs cannot exist (first reason on stdout)
 *   exit 2  cannot tell: unreadable, unknown format or a case these rules do not decide (reason on stdout)
 * The module is untrusted input: every offset is bounds-checked.
 */
#include <setjmp.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "kernel_facts.h"

#define MAXN 256
#define RINGBUF 27
/* the one pin the factory module itself does not get on 5.4 (dscpPolicy.o, same in every module read so far) */
#define FACTORY_GAP "/sys/fs/bpf/net_shared/prog_dscpPolicy_schedcls_set_dscp_ether"

static const char *file = "?";
static char unsure[300];

static void end(int rc, const char *fmt, va_list ap) {
    printf("%s: ", file);
    vprintf(fmt, ap);
    printf("\n");
    exit(rc);
}
static void no(const char *fmt, ...) { va_list ap; va_start(ap, fmt); end(1, fmt, ap); }
static void cannot(const char *fmt, ...) { va_list ap; va_start(ap, fmt); end(2, fmt, ap); }
/* undecided findings wait: a certain "no" elsewhere outranks them */
static void doubt(const char *fmt, ...) {
    va_list ap;
    if (unsure[0]) return;
    int n = snprintf(unsure, sizeof unsure, "%s: ", file);
    va_start(ap, fmt);
    vsnprintf(unsure + n, sizeof unsure - n, fmt, ap);
    va_end(ap);
}
#define NEED(x) do { if (!(x)) cannot("malformed object (line %d)", __LINE__); } while (0)

static uint32_t u16(const uint8_t *p) { return p[0] | p[1] << 8; }
static uint32_t u32(const uint8_t *p) { return u16(p) | u16(p + 2) << 16; }
static uint64_t u64(const uint8_t *p) { return u32(p) | (uint64_t)u32(p + 4) << 32; }

struct sec { const char *name; uint32_t type, link, info; const uint8_t *d; size_t n; };
struct sym { const char *name; uint32_t info, shndx; uint64_t val, size; };
struct elf { struct sec s[MAXN]; int ns; struct sym *y; size_t ny; };

static const char *str(const struct sec *t, uint32_t off) {
    NEED(off < t->n && memchr(t->d + off, 0, t->n - off));
    return (const char *)t->d + off;
}

static struct elf *load(const char *path) {
    FILE *f = fopen(path, "rb");
    if (!f) cannot("cannot read %s", path);
    static const size_t CAP = 8u << 20;
    uint8_t *b = malloc(CAP);
    NEED(b);
    size_t n = fread(b, 1, CAP, f);
    NEED(!ferror(f) && n > 64 && n < CAP);
    fclose(f);
    NEED(!memcmp(b, "\177ELF\2\1", 6) && u16(b + 0x10) == 1 && u16(b + 0x3a) == 64);
    struct elf *e = calloc(1, sizeof *e);
    NEED(e);
    uint64_t shoff = u64(b + 0x28);
    e->ns = u16(b + 0x3c);
    uint32_t strx = u16(b + 0x3e);
    NEED(e->ns > 0 && e->ns <= MAXN && strx < (uint32_t)e->ns && shoff <= n && (size_t)e->ns * 64 <= n - shoff);
    for (int i = 0; i < e->ns; i++) {
        const uint8_t *h = b + shoff + 64 * i;
        struct sec *s = &e->s[i];
        s->type = u32(h + 4);
        s->link = u32(h + 40);
        s->info = u32(h + 44);
        uint64_t off = u64(h + 24), size = u64(h + 32);
        if (s->type == 8) size = 0;
        NEED(off <= n && size <= n - off);
        s->d = b + off;
        s->n = size;
    }
    for (int i = 0; i < e->ns; i++) e->s[i].name = str(&e->s[strx], u32(b + shoff + 64 * i));
    for (int i = 0; i < e->ns; i++) {
        if (e->s[i].type != 2) continue;
        NEED(!e->y && e->s[i].link < (uint32_t)e->ns);
        e->ny = e->s[i].n / 24;
        e->y = calloc(e->ny + 1, sizeof *e->y);
        NEED(e->y);
        for (size_t k = 0; k < e->ny; k++) {
            const uint8_t *p = e->s[i].d + 24 * k;
            e->y[k] = (struct sym){str(&e->s[e->s[i].link], u32(p)), p[4], u16(p + 6), u64(p + 8), u64(p + 16)};
        }
    }
    NEED(e->y);
    return e;
}

static int find(const struct elf *e, const char *name) {
    int r = -1;
    for (int i = 0; i < e->ns; i++)
        if (!strcmp(e->s[i].name, name)) { NEED(r < 0); r = i; }
    return r;
}

/* ---- BTF: the key/value/max_entries of 180-byte map records, and newer kinds ---- */
struct btf { const uint8_t *t[8192]; int n; const uint8_t *str; size_t nstr; };

static void btf_load(const struct elf *e, struct btf *b) {
    int si = find(e, ".BTF");
    b->n = 1;
    if (si < 0) return;
    const uint8_t *d = e->s[si].d;
    size_t n = e->s[si].n;
    NEED(n >= 24 && u16(d) == 0xeb9f);
    uint64_t h = u32(d + 4), to = h + u32(d + 8), tl = u32(d + 12), so = h + u32(d + 16), sl = u32(d + 20);
    NEED(to + tl <= n && so + sl <= n);
    b->str = d + so;
    b->nstr = sl;
    for (uint64_t p = to; p < to + tl;) {
        NEED(p + 12 <= to + tl && b->n < 8192);
        uint32_t info = u32(d + p + 4), kind = info >> 24 & 31, v = info & 0xffff;
        uint64_t x = kind == 1 || kind == 14 || kind == 17 ? 4 : kind == 3 ? 12 : kind == 6 || kind == 13 ? 8ull * v :
                     kind == 4 || kind == 5 || kind == 15 || kind == 19 ? 12ull * v : 0;
        NEED(kind >= 1 && kind <= 19 && x <= to + tl - p - 12);
        b->t[b->n++] = d + p;
        p += 12 + x;
    }
}
static uint32_t kind_of(const uint8_t *t) { return u32(t + 4) >> 24 & 31; }
static const char *btf_str(const struct btf *b, uint32_t o) {
    NEED(o < b->nstr && memchr(b->str + o, 0, b->nstr - o));
    return (const char *)b->str + o;
}
static const uint8_t *btf_type(const struct btf *b, uint32_t id) {
    for (int hop = 0; hop < 32; hop++) {
        NEED(id > 0 && id < (uint32_t)b->n);
        const uint8_t *t = b->t[id];
        uint32_t k = kind_of(t);
        if (k != 8 && k != 9 && k != 10 && k != 11 && k != 18) return t;
        id = u32(t + 8);
    }
    cannot("BTF type loop");
    return 0;
}
static uint64_t btf_size(const struct btf *b, uint32_t id, int depth) {
    NEED(depth < 16);
    const uint8_t *t = btf_type(b, id);
    uint32_t k = kind_of(t);
    if (k == 2) return 8;
    if (k == 3) return (uint64_t)u32(t + 20) * btf_size(b, u32(t + 12), depth + 1);
    NEED(k == 1 || k == 4 || k == 5 || k == 6 || k == 19 || k == 16);
    return u32(t + 8);
}
/* __uint(name, N) is a pointer to int[N]; __type(name, T) a pointer to T */
static uint64_t btf_member(const struct btf *b, uint32_t id, int number) {
    const uint8_t *p = btf_type(b, id);
    NEED(kind_of(p) == 2);
    if (!number) return btf_size(b, u32(p + 8), 0);
    const uint8_t *a = btf_type(b, u32(p + 8));
    NEED(kind_of(a) == 3);
    return u32(a + 20);
}
static void btf_map_sizes(const struct btf *b, const char *name, uint64_t kvm[3]) {
    for (int i = 1; i < b->n; i++) {
        const uint8_t *t = b->t[i];
        if (kind_of(t) != 15 || strcmp(btf_str(b, u32(t)), ".maps")) continue;
        for (uint32_t k = 0; k < (u32(t + 4) & 0xffff); k++) {
            uint32_t vid = u32(t + 12 + 12 * k);
            NEED(vid > 0 && vid < (uint32_t)b->n && kind_of(b->t[vid]) == 14);
            if (strcmp(btf_str(b, u32(b->t[vid])), name)) continue;
            const uint8_t *s = btf_type(b, u32(b->t[vid] + 8));
            NEED(kind_of(s) == 4);
            kvm[0] = kvm[1] = kvm[2] = 0;
            for (uint32_t m = 0; m < (u32(s + 4) & 0xffff); m++) {
                const char *mn = btf_str(b, u32(s + 12 + 12 * m));
                uint32_t mt = u32(s + 16 + 12 * m);
                if (!strcmp(mn, "key")) kvm[0] = btf_member(b, mt, 0);
                else if (!strcmp(mn, "value")) kvm[1] = btf_member(b, mt, 0);
                else if (!strcmp(mn, "key_size")) kvm[0] = btf_member(b, mt, 1);
                else if (!strcmp(mn, "value_size")) kvm[1] = btf_member(b, mt, 1);
                else if (!strcmp(mn, "max_entries")) kvm[2] = btf_member(b, mt, 1);
            }
            return;
        }
    }
    cannot("map %s has no BTF .maps definition", name);
}

/* ---- maps and programs as the loader's definitions describe them ---- */
struct map { char name[72], pin[72], create[72]; uint32_t type, flags, uid, gid, mode, name_idx, mink, maxk;
             int32_t mina, maxa; uint64_t kvm[3]; };

static size_t rec_size(const struct elf *e, int si) {
    size_t n = e->s[si].n, sz = 0;
    for (size_t i = 0; i < e->ny; i++)
        if (e->y[i].shndx == (uint32_t)si && e->y[i].size) {
            if (sz && sz != e->y[i].size) cannot("unknown struct bpf_map_def layout");
            sz = e->y[i].size;
        }
    if (!sz) sz = !(n % 192) == !(n % 180) ? 0 : !(n % 192) ? 192 : 180;
    if ((sz != 192 && sz != 180) || n % sz) cannot("unknown struct bpf_map_def layout (%zu bytes)", sz);
    return sz;
}

static int maps_of(const struct elf *e, struct map *m) {
    int si = find(e, ".android_maps"), n = 0;
    if (si < 0) return 0;
    size_t sz = rec_size(e, si);
    static struct btf b;
    if (sz == 180) btf_load(e, &b);
    for (size_t o = 0; o < e->s[si].n; o += sz, n++) {
        const uint8_t *r = e->s[si].d + o;
        int v1 = sz == 192;
        NEED(n < MAXN);
        struct map *x = &m[n];
        memset(x, 0, sizeof *x);
        x->type = u32(r);
        x->flags = u32(r + (v1 ? 16 : 4));
        const uint8_t *u = r + (v1 ? 20 : 8), *a = r + (v1 ? 32 : 20), *k = r + (v1 ? 40 : 28);
        x->uid = u32(u), x->gid = u32(u + 4), x->mode = u32(u + 8);
        x->mina = (int32_t)u32(a), x->maxa = (int32_t)u32(a + 4);
        x->mink = u32(k), x->maxk = u32(k + 4);
        memcpy(x->create, r + (v1 ? 48 : 36), 70);
        memcpy(x->pin, r + (v1 ? 118 : 106), 70);
        x->name_idx = u32(r + (v1 ? 188 : 176));
        NEED(x->name_idx <= strlen(x->pin));
        strcpy(x->name, x->pin + x->name_idx);
        if (v1) x->kvm[0] = u32(r + 4), x->kvm[1] = u32(r + 8), x->kvm[2] = u32(r + 12);
        else btf_map_sizes(&b, x->name, x->kvm);
    }
    return n;
}

struct prog { char pin[72]; uint32_t type, opt, mink, maxk; int32_t mina, maxa; uint64_t off; };

static int progs_of(const struct elf *e, struct prog *p) {
    int si = find(e, ".android_progs"), n = 0;
    if (si < 0) return 0;
    if (e->s[si].n % 180) cannot("unknown struct bpf_prog_def layout");
    for (size_t i = 0; i < e->ny; i++)
        if (e->y[i].shndx == (uint32_t)si && e->y[i].size && e->y[i].size != 180) cannot("unknown struct bpf_prog_def layout");
    for (size_t o = 0; o < e->s[si].n; o += 180, n++) {
        const uint8_t *r = e->s[si].d + o;
        NEED(n < MAXN);
        struct prog *x = &p[n];
        memset(x, 0, sizeof *x);
        x->type = u32(r), x->opt = r[24];
        x->mink = u32(r + 16), x->maxk = u32(r + 20);
        x->mina = (int32_t)u32(r + 28), x->maxa = (int32_t)u32(r + 32);
        memcpy(x->pin, r + 106, 70);
        x->off = o;
    }
    return n;
}

static int on_api(int32_t mina, int32_t maxa) { return mina <= API && API < maxa; }
static int in_window(uint32_t mink, uint32_t maxk, int32_t mina, int32_t maxa) {
    return mink <= KERNEL && KERNEL < maxk && on_api(mina, maxa);
}
static void check_dir(const char *loc) {
    const char *s = strrchr(loc, '/');
    if (!*loc) return;
    for (size_t i = 0; s && i < sizeof LOADER_DIRS / sizeof *LOADER_DIRS; i++)
        if (strlen(LOADER_DIRS[i]) == (size_t)(s - loc) && !memcmp(loc, LOADER_DIRS[i], s - loc)) return;
    no("%s is pinned into a directory our loader does not create", loc);
}

static void check_insns(const uint8_t *c, size_t n, uint32_t type, uint64_t lo, uint64_t hi, const char *pin) {
    for (size_t i = 0; i + 8 <= n;) {
        uint32_t op = c[i], src = c[i + 1] >> 4, cls = op & 7;
        int off = (int16_t)u16(c + i + 2);
        int32_t imm = (int32_t)u32(c + i + 4);
        const char *bad = 0;
        if (op == 0x18) {
            if (src > 2) no("%s: ld_imm64 pseudo %u needs a newer kernel", pin, src);
            i += 16;
            continue;
        }
        if (op == 0x85) {
            if (src == 0 && !(imm >= 0 && imm < 128 && ((imm < 64 ? lo >> imm : hi >> (imm - 64)) & 1)))
                no("%s: helper %d is not in the 5.4 kernel for program type %u", pin, imm, type);
            if (src == 2) bad = "kfunc call";
        } else if (cls == 1 && (op & 0xe0) == 0x80) bad = "sign-extending load (6.6)";
        else if (cls == 3 && (op & 0xe0) == 0xc0 && imm) bad = "atomic operation (5.12)";
        else if ((cls == 4 || cls == 7) && ((op & 0xf0) == 0x30 || (op & 0xf0) == 0x90 || (op & 0xf0) == 0xb0) && off)
            bad = "signed div/mod or movsx (6.6)";
        else if (op == 0xd7 || (cls == 6 && !(op & 0xf0)) || op == 0xe5) bad = "instruction from 6.6 or later";
        if (bad) no("%s: %s is not in the 5.4 kernel", pin, bad);
        i += 8;
    }
}

/* relocations and calls of code section si, the way the object's loader path handles them */
static void check_code(const struct elf *e, int si, int libbpf, const struct map *m, int nm, const char *made,
                       uint32_t type, uint64_t lo, uint64_t hi, const char *pin, int text_seen) {
    int ti = find(e, ".text");
    const uint8_t *c = e->s[si].d;
    size_t n = e->s[si].n;
    check_insns(c, n, type, lo, hi, pin);
    for (size_t i = 0; i + 8 <= n;) {
        uint32_t op = c[i], src = c[i + 1] >> 4;
        int64_t imm = (int32_t)u32(c + i + 4);
        const struct sym *r = 0;
        for (int k = 0; k < e->ns; k++) {
            if (e->s[k].type != 9 || e->s[k].info != (uint32_t)si) continue;
            for (size_t j = 0; j + 16 <= e->s[k].n; j += 16)
                if (u64(e->s[k].d + j) == i) {
                    uint64_t x = u64(e->s[k].d + j + 8) >> 32;
                    NEED(x < e->ny);
                    r = &e->y[x];
                }
        }
        const char *sec = r && r->shndx > 0 && r->shndx < (uint32_t)e->ns ? e->s[r->shndx].name : "";
        if (op == 0x85 && src == 1) {
            if (r && !*sec) no("%s: calls the kernel function %s", pin, r->name);
            if (!libbpf || (r && strcmp(sec, ".text"))) no("%s: subprogram call our loader cannot link", pin);
            int64_t tgt = r ? (int64_t)(r->val / 8) + imm + 1 : si == ti ? (int64_t)(i / 8) + imm + 1 : -1;
            if (ti < 0 || tgt < 0 || (uint64_t)tgt >= e->s[ti].n / 8) no("%s: subprogram call without a target", pin);
            if (!text_seen && si != ti) check_code(e, ti, libbpf, m, nm, made, type, lo, hi, pin, 1);
        } else if (r && op == 0x18) {
            if (!strcmp(sec, ".maps")) {
                int k = 0;
                while (k < nm && strcmp(m[k].name, r->name)) k++;
                if (k == nm || !made[k]) no("%s: uses map %s, which is not created on 5.4", pin, r->name);
            } else if (!strncmp(sec, ".rodata", 7) || !strncmp(sec, ".data", 5) || !strncmp(sec, ".bss", 4)) {
                if (!libbpf) no("%s: global data the legacy loader ignores", pin);
            } else no("%s: relocation into '%s' our loader cannot resolve on 5.4", pin, sec);
        } else if (r) no("%s: invalid relocation", pin);
        i += op == 0x18 ? 16 : 8;
    }
}

/* one object the loader takes from the module: everything it creates must be possible on 5.4 */
static void check_loaded(const char *path, int libbpf) {
    static struct map m[MAXN];
    static struct prog p[MAXN];
    static char made[MAXN], got[MAXN], pgot[MAXN];
    struct elf *e = load(path);
    memset(made, 0, sizeof made), memset(got, 0, sizeof got), memset(pgot, 0, sizeof pgot);
    if (find(e, "license") < 0) no("no license section");
    for (int i = 0; i < e->ns; i++) {
        const char *s = strchr(e->s[i].name, '/');
        if (e->s[i].name[0] != '.' && s && strchr(s + 1, '/')) no("section %s has two '/'", e->s[i].name);
    }
    int nm = maps_of(e, m), np = progs_of(e, p);
    for (int i = 0; i < nm; i++) {
        if (!in_window(m[i].mink, m[i].maxk, m[i].mina, m[i].maxa)) continue;
        check_dir(m[i].create), check_dir(m[i].pin);
        if (m[i].type >= 64 || !(MAP_TYPES >> m[i].type & 1)) no("map %s: type %u is not in the 5.4 kernel", m[i].name, m[i].type);
        made[i] = 1;
    }
    int mi = find(e, ".maps");
    if (libbpf) {
        int count = 0;
        for (size_t k = 0; k < e->ny; k++) {
            if (mi < 0 || e->y[k].shndx != (uint32_t)mi || !*e->y[k].name) continue;
            int i = 0;
            while (i < nm && strcmp(m[i].name, e->y[k].name)) i++;
            if (i == nm) doubt("map %s is only in .maps", e->y[k].name);
            else got[i] = 1;
            count++;
        }
        for (int i = 0; i < nm; i++)
            if (!got[i]) no("map %s has no libbpf definition", m[i].name);
    }
    int pi = find(e, ".android_progs");
    for (int si = 0; si < e->ns && pi >= 0; si++) {
        const char *name = e->s[si].name;
        if (name[0] == '.' || !strchr(name, '/') || !e->s[si].n) continue;
        const struct sym *f = 0;
        for (size_t k = 0; k < e->ny && !f; k++)
            if (e->y[k].shndx == (uint32_t)si && (e->y[k].info & 15) == 2) f = &e->y[k];
        NEED(f);
        char def[256];
        snprintf(def, sizeof def, "%s_def", f->name);
        int i = np;
        for (size_t k = 0; k < e->ny; k++)
            if (e->y[k].shndx == (uint32_t)pi && !strcmp(e->y[k].name, def))
                for (i = 0; i < np && p[i].off != e->y[k].val; i++) {}
        NEED(i < np);
        if (!libbpf)
            for (int k = 0; k < e->ns; k++)
                if (e->s[k].type == 9 && e->s[k].info == (uint32_t)si && k != si + 1) no("%s: relocations the legacy loader skips", name);
        if (!in_window(p[i].mink, p[i].maxk, p[i].mina, p[i].maxa)) continue;
        size_t t = 0;
        while (t < sizeof PROG / sizeof *PROG && PROG[t].type != p[i].type) t++;
        /* only the legacy path skips an optional program the kernel rejects */
        if (libbpf && p[i].opt) no("%s: optional program, which our loader's libbpf path refuses", p[i].pin);
        if (!libbpf && p[i].opt) { doubt("%s: optional program, not verified", p[i].pin); continue; }
        if (t == sizeof PROG / sizeof *PROG) no("%s: program type %u is not in the 5.4 kernel", p[i].pin, p[i].type);
        check_dir(p[i].pin);
        check_code(e, si, libbpf, m, nm, made, p[i].type, PROG[t].lo, PROG[t].hi, p[i].pin, 0);
        pgot[i] = 1;
    }
    for (int i = 0; i < np; i++)
        if (on_api(p[i].mina, p[i].maxa) && !pgot[i] && strcmp(p[i].pin, FACTORY_GAP)) {
            int other = 0;   /* a 5.4 variant may share the pin */
            for (int k = 0; k < np; k++) other |= pgot[k] && !strcmp(p[k].pin, p[i].pin);
            if (!other) doubt("%s is not created on 5.4, the module may expect it", p[i].pin);
        }
    int x = find(e, ".BTF.ext");
    if (x >= 0 && e->s[x].n >= 32 && u32(e->s[x].d + 4) >= 32 && u32(e->s[x].d + 28)) doubt("CO-RE relocations, not verifiable here");
    static struct btf b;
    btf_load(e, &b);
    for (int i = 1; i < b.n && !libbpf; i++)
        if (kind_of(b.t[i]) > MAX_BTF_KIND) no("BTF kind %u is unknown to 5.4", kind_of(b.t[i]));
}

/* the module's netd.o is never loaded; its userspace opens what it defines, so ours must provide all of it */
static void check_netd(const char *theirs, const char *ours) {
    static struct map a[MAXN], b[MAXN];
    static struct prog p[MAXN], q[MAXN];
    file = "our netd.o";
    struct elf *o = load(ours);
    int na = maps_of(o, a), np = progs_of(o, p);
    file = "netd.o";
    struct elf *t = load(theirs);
    int nb = maps_of(t, b), nq = progs_of(t, q);
    if (!nb || !nq) cannot("no map or program definitions");
    for (int i = 0; i < nb; i++) {
        const struct map *y = &b[i], *x = 0;
        for (int k = 0; k < na; k++)
            if (!strcmp(a[k].name, y->name)) x = &a[k];
        if (!x) no("needs map %s, which this ROM does not create", y->name);
        int ring = y->type == RINGBUF && x->mink <= y->mink;
        if ((x->type != y->type || x->flags != y->flags || x->uid != y->uid || x->gid != y->gid || x->mode != y->mode ||
             x->mina != y->mina || x->maxa != y->maxa || (!ring && x->mink != y->mink) || x->maxk != y->maxk ||
             strcmp(x->create, y->create) || strcmp(x->pin, y->pin) || x->name_idx != y->name_idx ||
             memcmp(x->kvm, y->kvm, sizeof x->kvm)) && !(x->mink > KERNEL && y->mink > KERNEL))
            no("map %s differs from the one this ROM creates", y->name);
    }
    for (int i = 0; i < nq; i++) {
        if (!in_window(q[i].mink, q[i].maxk, q[i].mina, q[i].maxa)) continue;
        int k = 0;
        while (k < np && !(in_window(p[k].mink, p[k].maxk, p[k].mina, p[k].maxa) && !strcmp(p[k].pin, q[i].pin))) k++;
        if (k == np) no("needs program %s, which this ROM does not provide", q[i].pin);
    }
}

int main(int argc, char **argv) {
    static const char *const OBJ[] = {"offload", "test", "clatd", "dscpPolicy"};
    static char path[4096], name[32];
    if (argc != 3) cannot("usage: a52_bpfcheck <module mainline dir> <our netd.o>");
    snprintf(path, sizeof path, "%s/netd.o", argv[1]);
    check_netd(path, argv[2]);
    for (int i = 0; i < 4; i++) {
        snprintf(path, sizeof path, "%s/%s.o", argv[1], OBJ[i]);
        snprintf(name, sizeof name, "%s.o", OBJ[i]);
        file = name;
        check_loaded(path, i != 0);
    }
    if (unsure[0]) { puts(unsure); return 2; }
    puts("every object of this module works on 5.4");
    return 0;
}
