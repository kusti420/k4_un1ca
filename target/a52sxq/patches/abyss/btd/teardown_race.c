// Runs shim_avrcp_set_playstate() and shim_avrcp_cleanup() out of the shipped abyss-btd (arm64, under QEMU) on two
// threads, as the event thread and shutdown() do, against a fake AVRCP service that behaves like the stack's:
// Cleanup() lets a "main thread" delete the connection handler, SendMediaUpdate() walks its device map.
// usage: teardown_race FILE log|walk|after    one forced interleaving, the same in every run:
//          log    the call is held at its log line, between its g_media_callbacks check and SendMediaUpdate()
//          walk   the call is held in SendMediaUpdate(), between the stack's handler check and the map walk
//          after  the teardown is over before the call is made
//        While the call is held the teardown runs until it returns or waits for a mutex the call holds.
//        Prints what happened; exit 3 = SIGSEGV (address printed).
//        teardown_race FILE random ROUNDS     unforced timing, exit 0 = never called after the teardown
#include <elf.h>
#include <fcntl.h>
#include <errno.h>
#include <pthread.h>
#include <semaphore.h>
#include <signal.h>
#include <stdatomic.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

enum { CLEANUP = 0x38f750, PLAYSTATE = 0x38f808, INITIALIZED = 0xd867e1, AVRCP = 0xd867e8, CALLBACKS = 0xd867f0,
       VOLUME_MAP = 0xd867b8 };

struct node { char pad[0x28]; void* device; };           // std::map node: the shared_ptr is at +0x28
struct handler { char pad[0x28]; struct node* _Atomic begin; };
struct service { void** vtable; struct handler* _Atomic handler; };
typedef struct { const char* p; uint64_t n; } str;

static uint8_t* base;
static struct service svc;
static struct node live_node;
static struct handler live;
static atomic_int inside, calls, late, walks;
static pthread_barrier_t gate;
static unsigned seed = 1;
static const char* hold_at = "";          // where the forced call waits; "" in the random run
static __thread int in_call, in_teardown;
static sem_t resume;
static pthread_t teardown_thread;
static int held, waited;

static void us(long n) { struct timespec t = {0, n * 1000}; nanosleep(&t, NULL); }
static void* teardown(void* a) {
  in_teardown = 1;
  ((void (*)(void))(base + CLEANUP))();
  sem_post(&resume);
  return NULL;
}
// The forced interleaving: the caller stops here until the teardown has returned or is stuck behind the caller.
static void hold(const char* here) {
  if (!in_call || held || strcmp(hold_at, here)) return;
  held = 1;
  pthread_create(&teardown_thread, NULL, teardown, NULL);
  sem_wait(&resume);
}
static int lock_hook(pthread_mutex_t* m) {
  if (in_teardown) {
    int r = pthread_mutex_trylock(m);
    if (r != EBUSY) return r;
    waited = 1;
    sem_post(&resume);
  }
  return pthread_mutex_lock(m);
}
static int log_hook(int p, const char* t, const char* f, ...) { hold("log"); return 0; }
static void unknown(void) { static const char m[] = "unexpected library call\n"; write(1, m, sizeof m - 1); _exit(4); }

static void send_media_update(struct service* s, int track, int play, int queue) {
  atomic_fetch_add(&calls, 1);
  struct handler* h = s->handler;
  if (!h) { atomic_fetch_add(&late, 1); return; }        // the stack's own null check
  atomic_store(&inside, 1);
  if (*hold_at) hold("walk");                            // GetListOfDevices() waits for the device map lock
  else us(300);
  struct node* n = h->begin;
  void* volatile d = n->device;                          // what 0x699880 does; n is null once deleted
  (void)d;
  atomic_fetch_add(&walks, 1);
  atomic_store(&inside, 0);
}
static void* main_thread(void* a) { live.begin = NULL; return NULL; }
static int service_cleanup(struct service* s) {
  s->handler = NULL;
  pthread_t t;
  pthread_create(&t, NULL, main_thread, NULL);
  pthread_join(t, NULL);
  return 1;
}
static void* vtable[8] = {[0] = send_media_update, [6] = service_cleanup};

static void segv(int sig, siginfo_t* i, void* c) {
  char b[80];
  int n = snprintf(b, sizeof b, "SIGSEGV fault addr %p after %d calls\n", i->si_addr, atomic_load(&calls));
  write(1, b, n);
  _exit(3);
}
static void hang(int s) { static const char m[] = "deadlock\n"; write(1, m, sizeof m - 1); _exit(5); }

static void load(const char* path) {
  int fd = open(path, O_RDONLY);
  struct stat st;
  if (fd < 0 || fstat(fd, &st)) { perror(path); _exit(2); }
  uint8_t* f = mmap(NULL, st.st_size, PROT_READ, MAP_PRIVATE, fd, 0);
  Elf64_Ehdr* e = (void*)f;
  Elf64_Phdr* p = (void*)(f + e->e_phoff);
  base = mmap(NULL, 0xe10000, PROT_READ | PROT_WRITE | PROT_EXEC, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
  Elf64_Dyn* dyn = NULL;
  for (int i = 0; i < e->e_phnum; i++) {
    if (p[i].p_type == PT_LOAD) memcpy(base + p[i].p_vaddr, f + p[i].p_offset, p[i].p_filesz);
    if (p[i].p_type == PT_DYNAMIC) dyn = (void*)(base + p[i].p_vaddr);
  }
  Elf64_Rela* r = NULL; Elf64_Sym* sym = NULL; const char* names = NULL; size_t n = 0;
  for (; dyn->d_tag; dyn++) {
    if (dyn->d_tag == DT_JMPREL) r = (void*)(base + dyn->d_un.d_ptr);
    if (dyn->d_tag == DT_PLTRELSZ) n = dyn->d_un.d_val / sizeof *r;
    if (dyn->d_tag == DT_SYMTAB) sym = (void*)(base + dyn->d_un.d_ptr);
    if (dyn->d_tag == DT_STRTAB) names = (void*)(base + dyn->d_un.d_ptr);
  }
  static const struct { const char* n; void* f; } lib[] = {
      {"pthread_mutex_lock", lock_hook}, {"pthread_mutex_unlock", pthread_mutex_unlock},
      {"__android_log_print", log_hook}, {"malloc", malloc}, {"free", free}, {"memcpy", memcpy},
      {"memmove", memmove}, {"memset", memset}, {"memcmp", memcmp}, {"strlen", strlen}};
  for (size_t i = 0; i < n; i++) {
    void* to = unknown;
    for (size_t k = 0; k < sizeof lib / sizeof *lib; k++)
      if (!strcmp(names + sym[ELF64_R_SYM(r[i].r_info)].st_name, lib[k].n)) to = lib[k].f;
    *(void**)(base + r[i].r_offset) = to;
  }
  __builtin___clear_cache((char*)base, (char*)base + 0xe10000);
}

static int rounds;
static void* event_thread(void* a) {
  void (*set)(uint8_t, str, str, str, uint32_t, uint32_t) = (void*)(base + PLAYSTATE);
  for (int i = 0; i < rounds; i++) {
    str t = {i & 1 ? "a" : "b", 1}, e = {"", 0};
    pthread_barrier_wait(&gate);
    us(rand_r(&seed) % 400);
    set(i & 1 ? 1 : 0, t, e, e, ~0u, ~0u);
    pthread_barrier_wait(&gate);
  }
  return NULL;
}
static void arm(void) {                                  // a connected service with one device
  live.begin = &live_node;
  svc.handler = &live;
  *(void**)(base + AVRCP) = &svc;
  *(void**)(base + CALLBACKS) = &svc;                    // what RegisterUpdateCallback() leaves
  *(void**)(base + VOLUME_MAP) = base + VOLUME_MAP + 8;  // an empty std::map
  base[INITIALIZED] = 1;
}
static int forced(void) {
  void (*set)(uint8_t, str, str, str, uint32_t, uint32_t) = (void*)(base + PLAYSTATE);
  str t = {"a", 1}, e = {"", 0};
  int after = !strcmp(hold_at, "after");
  sem_init(&resume, 0, 0);
  arm();
  if (after) ((void (*)(void))(base + CLEANUP))();
  in_call = 1;
  set(1, t, e, e, ~0u, ~0u);
  in_call = 0;
  if (held) pthread_join(teardown_thread, NULL);
  else if (!after) { puts("the hold point was never reached"); return 8; }
  if (*(void**)(base + CALLBACKS)) { puts("callback pointer left behind"); return 6; }
  printf("calls=%d walks=%d late=%d waited=%d\n", calls, walks, late, waited);
  return 0;
}
int main(int c, char** v) {
  struct sigaction sa = {.sa_sigaction = segv, .sa_flags = SA_SIGINFO};
  sigaction(SIGSEGV, &sa, NULL);
  signal(SIGALRM, hang);
  alarm(100);
  load(v[1]);
  svc.vtable = vtable;
  if (strcmp(v[2], "random")) { hold_at = v[2]; return forced(); }
  rounds = atoi(v[3]);
  pthread_barrier_init(&gate, NULL, 2);
  pthread_t t;
  pthread_create(&t, NULL, event_thread, NULL);
  unsigned s2 = 7;
  for (int i = 0; i < rounds; i++) {
    arm();
    pthread_barrier_wait(&gate);
    us(rand_r(&s2) % 700);
    ((void (*)(void))(base + CLEANUP))();
    pthread_barrier_wait(&gate);
    if (*(void**)(base + CALLBACKS)) { puts("callback pointer left behind"); return 6; }
  }
  pthread_join(t, NULL);
  if (late) { printf("%d of %d calls after the teardown\n", late, calls); return 7; }
  puts("no call after the teardown");
  return 0;
}
