// A52s SNPE 2.46, synchronous arm64 FastRPC only. g_lock serializes models.
// Thread-local phases: 1 availability, 2 build, 3 V3 execute, 4 FILM execute.
// SNPE registers DMA handles on a worker during build. Publish model 1 or 2
// to that worker and keep the two registries independent through teardown.
// The shared 136-byte version response sometimes stays blank when mapped.
// Copy both aliases via the driver, leaving the version check to SNPE.
// Sync registered handles before execution. Pin each descriptor during
// sync and discard entries whose file identity changed since registration.
#include <errno.h>
#include <fcntl.h>
#include <linux/dma-buf.h>
#include <pthread.h>
#include <stdint.h>
#include <sys/ioctl.h>
#include <sys/stat.h>
#include <sys/syscall.h>
#include <unistd.h>

struct entry {
    int fd;
    dev_t dev;
    ino_t ino;
};
static struct registry {
    struct entry table[32];
    unsigned count;
} banks[2];
static pthread_mutex_t mutex = PTHREAD_MUTEX_INITIALIZER;

static int transfer(int fd, uint64_t flags) {
    struct dma_buf_sync sync = {.flags = flags};
    int rc;
    do
        rc = syscall(SYS_ioctl, fd, DMA_BUF_IOCTL_SYNC, &sync);
    while (rc < 0 && (errno == EINTR || errno == EAGAIN));
    return rc;
}
static int prepare(struct registry *bank) {
    for (unsigned i = 0; i < bank->count;) {
        struct entry e = bank->table[i];
        int copy = fcntl(e.fd, F_DUPFD_CLOEXEC, 0);
        if (copy < 0 && errno != EBADF)
            return -1;
        struct stat st;
        if (copy >= 0 && fstat(copy, &st)) {
            int error = errno;
            close(copy);
            errno = error;
            return -1;
        }
        if (copy < 0 || st.st_dev != e.dev || st.st_ino != e.ino) {
            if (copy >= 0)
                close(copy);
            bank->table[i] = bank->table[--bank->count];
            continue;
        }
        int rc = transfer(copy, DMA_BUF_SYNC_START | DMA_BUF_SYNC_WRITE);
        if (!rc)
            rc = transfer(copy, DMA_BUF_SYNC_END | DMA_BUF_SYNC_WRITE);
        int error = errno;
        close(copy);
        if (rc) {
            errno = error;
            return -1;
        }
        i++;
    }
    if (!bank->count) {
        errno = ENODATA;
        return -1;
    }
    return 0;
}
static int remember(struct registry *bank, int fd) {
    struct stat st;
    if (fd < 0)
        return 0;
    if (fstat(fd, &st))
        return -1;
    unsigned i = 0;
    while (i < bank->count && bank->table[i].fd != fd)
        i++;
    if (i == 32) {
        errno = ENOSPC;
        return -1;
    }
    bank->table[i] = (struct entry){fd, st.st_dev, st.st_ino};
    if (i == bank->count)
        bank->count++;
    return 0;
}
// AArch64 assembly alias forwards x2 without reading a missing va_arg.
struct invoke {
    uint32_t handle, sc;
    void *args;
    int *fds;
};
#include <string.h>
struct buf {
    void *p;
    size_t len;
};
struct route_request {
    struct invoke inv;
    void *tail[4];
};
_Static_assert(sizeof(struct route_request) == 56, "requires AArch64 layout");
static int version_route(int fd, unsigned cmd, struct invoke *v, unsigned mask) {
    struct buf *b = v->args;
    size_t bytes = _IOC_SIZE(cmd);
    if (v->sc != 0x4040300 || !b || !v->fds || !mask || mask > 3 ||
        !(bytes == 24 || bytes == 32 || bytes == 40 || bytes == 56) || b[1].len != 8 || b[3].len != 136 ||
        b[6].len != 136 || !b[3].p || b[3].p != b[6].p || v->fds[3] != v->fds[6] || v->fds[3] < 0 ||
        v->fds[1] < 0)
        return syscall(SYS_ioctl, fd, cmd, v);
    struct route_request copy;
    int fds[7];
    memcpy(&copy, v, bytes);
    memcpy(fds, v->fds, sizeof fds);
    if (mask & 1)
        fds[3] = fds[6] = -1;
    if (mask & 2)
        fds[1] = -1;
    copy.inv.fds = fds;
    return syscall(SYS_ioctl, fd, cmd, &copy.inv);
}
_Thread_local int ga_phase;
_Atomic int ga_building;
static int owner_fd = -1;
static uint32_t owner_handle;
int probe_ioctl(int fd, int request, uintptr_t arg) __asm__("ioctl");
int probe_ioctl(int fd, int request, uintptr_t arg) {
    unsigned cmd = request, nr = _IOC_NR(cmd);
    if ((!ga_phase && !(ga_building && nr == 7)) ||
        !((nr == 4 && _IOC_SIZE(cmd) == 24) || (nr == 7 && _IOC_SIZE(cmd) == 32) ||
          (nr == 11 && _IOC_SIZE(cmd) == 40) || (nr == 21 && _IOC_SIZE(cmd) == 56)) ||
        _IOC_DIR(cmd) != (_IOC_READ | _IOC_WRITE))
        return syscall(SYS_ioctl, fd, cmd, arg);
    if (_IOC_TYPE(cmd) == 'R' && (nr == 1 || nr == 4 || nr == 7 || nr == 11 || nr == 21) && arg &&
        _IOC_SIZE(cmd) >= 16) {
        struct invoke *v = (void *)arg;
        if (ga_phase == 1 && v->handle > 4 && v->sc == 0x4040300) {
            pthread_mutex_lock(&mutex);
            if (owner_fd == -1) {
                owner_fd = fd;
                owner_handle = v->handle;
            }
            pthread_mutex_unlock(&mutex);
        }
        if (ga_phase == 1)
            if (v->handle > 4 && v->sc == 0x4040300 && _IOC_SIZE(cmd) >= 24)
                return version_route(fd, cmd, v, 1);
        if (!((ga_building && nr == 7 && v->sc == 0x5010101) ||
              ((ga_phase == 3 || ga_phase == 4) && v->sc == 0x7020100)))
            return syscall(SYS_ioctl, fd, cmd, arg);
        unsigned n = ((v->sc >> 16) & 255) + ((v->sc >> 8) & 255);
        unsigned h = ((v->sc >> 4) & 15) + (v->sc & 15);
        if (v->handle > 4 && v->args && n <= 16 && (h || v->sc == 0x7020100)) {
            struct registry *bank = banks;
            if (ga_phase == 4 || (h && ga_building == 2))
                bank = banks + 1;
            int saved = errno, rc = 0;
            pthread_mutex_lock(&mutex);

            if (fd != owner_fd || v->handle != owner_handle) {
                pthread_mutex_unlock(&mutex);
                if (h)
                    return syscall(SYS_ioctl, fd, cmd, arg);
                errno = ENODATA;
                return -1;
            }
            if (_IOC_SIZE(cmd) >= 24 && v->fds)
                for (unsigned i = n; i < n + h && !rc; i++)
                    rc = remember(bank, v->fds[i]);
            if (!rc && v->sc == 0x7020100)
                rc = prepare(bank);
            pthread_mutex_unlock(&mutex);
            if (rc)
                return -1;
            errno = saved;
        }
    }
    return syscall(SYS_ioctl, fd, cmd, arg);
}

// Called under the engine lock after SNPE teardown.
void reset_handles(void) {
    pthread_mutex_lock(&mutex);
    banks[0].count = 0;
    owner_fd = -1;
    pthread_mutex_unlock(&mutex);
}

void reset_film(void) {
    pthread_mutex_lock(&mutex);
    banks[1].count = 0;
    pthread_mutex_unlock(&mutex);
}
