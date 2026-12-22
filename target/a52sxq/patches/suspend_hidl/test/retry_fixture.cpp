#include <algorithm>
#include <atomic>
#include <cassert>
#include <cerrno>
#include <chrono>
#include <condition_variable>
#include <cctype>
#include <cstring>
#include <iostream>
#include <map>
#include <mutex>
#include <set>
#include <sstream>
#include <string>
#include <thread>
#include <utility>
#include <vector>

#define ALOGE(...) ((void)0)
#define ALOGW(...) ((void)0)
#define ALOGI(...) ((void)0)
#define ALOGD(...) ((void)0)
#define ALOGV(...) ((void)0)
template<typename T> struct Return {};
static Return<void> Void() { return {}; }
struct IWakeLock {
    virtual ~IWakeLock() = default;
    virtual Return<void> release() = 0;
};

using namespace std::chrono_literals;
std::mutex sysfs;
std::condition_variable changed;
std::set<std::string> held;
std::map<std::string, unsigned> failAcquire, failUnlock, acquired, unlocked, attempts;

static bool WriteStringToFile(const std::string& name, const char* path) {
    std::lock_guard<std::mutex> guard(sysfs);
    if (!std::strcmp(path, "/sys/power/wake_lock")) {
        if (failAcquire[name]) { --failAcquire[name]; errno = EIO; return false; }
        ++acquired[name];
        held.insert(name);
    } else {
        assert(!std::strcmp(path, "/sys/power/wake_unlock"));
        ++attempts[name];
        if (failUnlock[name]) { --failUnlock[name]; errno = EIO; return false; }
        if (!held.count(name)) { errno = EINVAL; return false; }
        ++unlocked[name];
        held.erase(name);
    }
    changed.notify_all();
    return true;
}

static bool ReadFileToString(const char*, std::string* out) {
    std::lock_guard<std::mutex> guard(sysfs);
    for (const auto& name : held) *out += name + " ";
    return true;
}
static std::vector<std::string> Split(const std::string& value, const char*) {
    std::istringstream input(value);
    std::vector<std::string> names;
    for (std::string name; input >> name;) names.push_back(name);
    return names;
}

std::atomic<bool> failWorkerStart(false);
[[maybe_unused]] static int createWorker(pthread_t* t, const pthread_attr_t* a, void* (*f)(void*), void* arg) {
    if (failWorkerStart.exchange(false)) return EAGAIN;
    return pthread_create(t, a, f, arg);
}
#define pthread_create createWorker
/* production lock implementation */
#undef pthread_create

static void failNextUnlock(const std::string& name, unsigned count = 1) {
    std::lock_guard<std::mutex> guard(sysfs);
    failUnlock[name] = count;
}

static void waitReleased(const std::string& name) {
    std::unique_lock<std::mutex> guard(sysfs);
    if (!changed.wait_for(guard, 3s, [&] { return !held.count(name); })) {
        std::cerr << "kernel lock leaked after last owner: " << name << std::endl;
        std::exit(1);
    }
    guard.unlock();
    // The mock kernel wakes us before the worker drops its bookkeeping lock.
    std::lock_guard<std::mutex> barrier(gLock);
}

int main() {
    {
        WakeLock first("radio.10"), second("radio.10");
        first.release();
        first.release();
        assert(acquired["radio.10"] == 1 && held.count("radio.10") && !unlocked["radio.10"]);
    }
    assert(unlocked["radio.10"] == 1);
    std::cout << "PASS normal shared refs, explicit and duplicate release, client death\n";

    // Deliberately fail both final release and the first retry. No further client calls.
    failNextUnlock("radio.11", 2);
    { WakeLock departed("radio.11"); }
    waitReleased("radio.11");
    assert(attempts["radio.11"] == 3 && unlocked["radio.11"] == 1);
    std::cout << "PASS ownerless transient unlock retries\n";

    failNextUnlock("radio.12");
    { WakeLock departed("radio.12"); }
    {
        WakeLock resumed("radio.12"), duplicate("radio.12");
        // Another failed name proves the retry worker has run while these owners live.
        failNextUnlock("sensor.15");
        { WakeLock sensor("sensor.15"); }
        waitReleased("sensor.15");
        std::lock_guard<std::mutex> guard(sysfs);
        assert(held.count("radio.12") && !unlocked["radio.12"] && acquired["radio.12"] == 2);
    }
    assert(unlocked["radio.12"] == 1);
    std::cout << "PASS new holders survive retry of independent name\n";

    {
        WakeLock original("radio.13");
        failNextUnlock("radio.13");
        original.release();
        failAcquire["radio.13"] = 1;
        WakeLock rejected("radio.13");
        rejected.release();
        waitReleased("radio.13");
    }
    assert(unlocked["radio.13"] == 1 && acquired["radio.13"] == 1);
    std::cout << "PASS failed reacquire preserves outstanding cleanup\n";

    failWorkerStart = true;
    failNextUnlock("radio.14");
    { WakeLock failedWorker("radio.14"); }
    {
        std::lock_guard<std::mutex> guard(sysfs);
        assert(held.count("radio.14") && attempts["radio.14"] == 1);
    }
    { WakeLock next("gps.90"); }
    waitReleased("radio.14");
    std::cout << "PASS failed worker creation keeps ownership and recovers on next request\n";

    {
        std::lock_guard<std::mutex> guard(sysfs);
        held = {"rild.88", "rmt_storage_7", "name.unrelated"};
        failUnlock["rild.88"] = 1;
    }
    releaseStaleWakeLocks();
    waitReleased("rild.88");
    {
        std::lock_guard<std::mutex> guard(sysfs);
        assert(held == std::set<std::string>({"rmt_storage_7", "name.unrelated"}));
    }
    std::cout << "PASS startup stale-release retry preserves independent kernel names\n";
}
