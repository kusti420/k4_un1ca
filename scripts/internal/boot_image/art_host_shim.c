// SPDX-License-Identifier: GPL-3.0-or-later
//
// LD_PRELOAD shim for the device's ART tools that build_boot_image.sh runs under qemu-aarch64. Its definitions take
// precedence over libc's and liblog's:
//  - liblog writes go to stderr (there is no logd on the build host, dex2oat/dalvikvm errors would be lost);
//  - system properties are read from the file named by $ART_HOST_PROPS ("name=value" lines: the build props of the
//    ROM), so the tools see what they see on the device (ro.build.version.sdk, dalvik.vm.*) instead of nothing.
// Built with -nostdlib against the ART module's own bionic, so no NDK is needed.
#include <stdarg.h>
#include <stddef.h>
#include <stdint.h>

int vsnprintf(char* buf, size_t size, const char* fmt, va_list ap);
long write(int fd, const void* buf, size_t count);
long read(int fd, void* buf, size_t count);
int open(const char* path, int flags, ...);
int close(int fd);
size_t strlen(const char* s);
int strcmp(const char* a, const char* b);
char* getenv(const char* name);
int pthread_once(int* once, void (*init)(void));

// ---- logging

struct log_message {
    size_t struct_size;
    int32_t buffer_id;
    int32_t priority;
    const char* tag;
    const char* file;
    uint32_t line;
    const char* message;
};

static void out(int prio, const char* tag, const char* msg) {
    static const char kLevels[] = "??VDIWEFS";
    char buf[8192];
    size_t n = 0;
    buf[n++] = (prio >= 0 && prio < 9) ? kLevels[prio] : '?';
    buf[n++] = ' ';
    if (tag != NULL) {
        for (size_t i = 0, len = strlen(tag); i < len && i < 64; i++) buf[n++] = tag[i];
        buf[n++] = ':';
        buf[n++] = ' ';
    }
    if (msg != NULL) {
        for (size_t i = 0, len = strlen(msg); i < len && n < sizeof(buf) - 1; i++) buf[n++] = msg[i];
    }
    buf[n++] = '\n';
    write(2, buf, n);
}

void __android_log_write_log_message(struct log_message* m) { out(m->priority, m->tag, m->message); }
int __android_log_buf_write(int id, int prio, const char* tag, const char* text) { out(prio, tag, text); return 1; }
int __android_log_write(int prio, const char* tag, const char* text) { out(prio, tag, text); return 1; }

int __android_log_vprint(int prio, const char* tag, const char* fmt, va_list ap) {
    char buf[4096];
    vsnprintf(buf, sizeof(buf), fmt, ap);
    out(prio, tag, buf);
    return 1;
}

int __android_log_print(int prio, const char* tag, const char* fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    int ret = __android_log_vprint(prio, tag, fmt, ap);
    va_end(ap);
    return ret;
}

int __android_log_buf_print(int id, int prio, const char* tag, const char* fmt, ...) {
    va_list ap;
    va_start(ap, fmt);
    int ret = __android_log_vprint(prio, tag, fmt, ap);
    va_end(ap);
    return ret;
}

// INFO and above, like ANDROID_LOG_TAGS="*:i".
int __android_log_is_loggable(int prio, const char* tag, int def) { return prio >= 4; }
int __android_log_is_loggable_len(int prio, const char* tag, size_t len, int def) { return prio >= 4; }

// ---- system properties

#define PROP_VALUE_MAX 92
#define MAX_PROPS 8192

struct prop { const char* name; const char* value; };

static char g_buf[1 << 20];
static struct prop g_props[MAX_PROPS];
static int g_count;
static int g_once;

static void load_props(void) {
    const char* path = getenv("ART_HOST_PROPS");
    if (path == NULL) return;
    int fd = open(path, 0 /* O_RDONLY */);
    if (fd < 0) return;
    size_t len = 0;
    long n;
    while (len < sizeof(g_buf) - 1 && (n = read(fd, g_buf + len, sizeof(g_buf) - 1 - len)) > 0) len += n;
    close(fd);
    g_buf[len] = '\0';
    char* line = g_buf;
    while (*line != '\0' && g_count < MAX_PROPS) {
        char* end = line;
        while (*end != '\0' && *end != '\n') end++;
        char* next = (*end == '\n') ? end + 1 : end;
        *end = '\0';
        char* eq = line;
        while (*eq != '\0' && *eq != '=') eq++;
        if (*eq == '=' && line[0] != '#' && eq != line) {
            *eq = '\0';
            // a later definition overrides an earlier one, as when init loads the build props
            int i;
            for (i = 0; i < g_count && strcmp(g_props[i].name, line) != 0; i++) {}
            g_props[i].name = line;
            g_props[i].value = eq + 1;
            if (i == g_count) g_count++;
        }
        line = next;
    }
}

const void* __system_property_find(const char* name) {
    pthread_once(&g_once, load_props);
    for (int i = 0; i < g_count; i++) {
        if (strcmp(g_props[i].name, name) == 0) return &g_props[i];
    }
    return NULL;
}

void __system_property_read_callback(const void* pi,
                                     void (*callback)(void* cookie, const char* name, const char* value,
                                                      uint32_t serial),
                                     void* cookie) {
    const struct prop* p = pi;
    callback(cookie, p->name, p->value, 0);
}

static int copy_value(const struct prop* p, char* value) {
    size_t len = strlen(p->value);
    if (len >= PROP_VALUE_MAX) len = PROP_VALUE_MAX - 1;
    for (size_t i = 0; i < len; i++) value[i] = p->value[i];
    value[len] = '\0';
    return (int)len;
}

int __system_property_read(const void* pi, char* name, char* value) {
    const struct prop* p = pi;
    if (name != NULL) {
        size_t len = strlen(p->name);
        for (size_t i = 0; i <= len; i++) name[i] = p->name[i];
    }
    return copy_value(p, value);
}

int __system_property_get(const char* name, char* value) {
    const struct prop* p = __system_property_find(name);
    if (p == NULL) {
        value[0] = '\0';
        return 0;
    }
    return copy_value(p, value);
}

uint32_t __system_property_serial(const void* pi) { return 0; }
