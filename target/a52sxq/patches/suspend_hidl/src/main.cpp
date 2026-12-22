/*
 * android.system.suspend-hidl-shim
 *
 * Serves android.system.suspend@1.0::ISystemSuspend/default over hwbinder for
 * legacy (VNDK30-era) vendor HALs whose libpower still does
 * ISystemSuspend::getService(). AOSP removed the HIDL front end of the
 * suspend service (system/hardware/interfaces e17d431 "Remove suspend HIDL."),
 * leaving those HALs without a wake lock provider.
 *
 * Kernel wakelocks are refcounted per "<sanitized debugName>.<caller pid>":
 * the name is written to /sys/power/wake_lock on the 0->1 transition and to
 * /sys/power/wake_unlock on the 1->0 transition. Each IWakeLock handed out
 * holds exactly one reference, dropped on IWakeLock::release() or when the
 * object dies (client death), like the old SystemSuspend did. The pid is part
 * of the name so a restarted HAL can never alias a stale entry. This keeps the
 * number of distinct kernel wakelock names bounded (the device kernel has
 * CONFIG_PM_WAKELOCKS_LIMIT=0 and no CONFIG_PM_WAKELOCKS_GC, so released names
 * are never freed). It never talks to the AIDL suspend service.
 */

#define LOG_TAG "SuspendHidlShim"

#include <android-base/file.h>
#include <android-base/logging.h>
#include <android-base/strings.h>
#include <android/system/suspend/1.0/ISystemSuspend.h>
#include <android/system/suspend/1.0/IWakeLock.h>
#include <hidl/HidlTransportSupport.h>
#include <hwbinder/IPCThreadState.h>
#include <log/log.h>

#include <algorithm>
#include <chrono>
#include <cctype>
#include <cerrno>
#include <cstring>
#include <map>
#include <mutex>
#include <pthread.h>
#include <set>
#include <string>
#include <thread>
#include <utility>

using ::android::OK;
using ::android::sp;
using ::android::status_t;
using ::android::base::ReadFileToString;
using ::android::base::Split;
using ::android::base::WriteStringToFile;
using ::android::hardware::configureRpcThreadpool;
using ::android::hardware::hidl_string;
using ::android::hardware::joinRpcThreadpool;
using ::android::hardware::Return;
using ::android::hardware::Void;
using ::android::system::suspend::V1_0::ISystemSuspend;
using ::android::system::suspend::V1_0::IWakeLock;
using ::android::system::suspend::V1_0::WakeLockType;

namespace {

constexpr const char* kSysPowerWakeLock = "/sys/power/wake_lock";
constexpr const char* kSysPowerWakeUnlock = "/sys/power/wake_unlock";

// Guards gRefs and every WakeLock::mHeld, and serialises the sysfs writes so a
// 0->1 wake_lock and a 1->0 wake_unlock for the same name can never reorder.
std::mutex gLock;
std::map<std::string, int> gRefs;

// A failed final unlock may outlive its HIDL object (including client death).
// Keep its kernel name until a retry succeeds or a new holder reasserts it.
std::set<std::string> gPendingUnlocks;
bool gRetryRunning = false;

// On both supported kernels an unlock of a nonempty, unknown name returns
// EINVAL (kernel/power/wakelock.c). The kernel then has no lock left to release.
bool unlockKernelName(const std::string& name) {
    return WriteStringToFile(name, kSysPowerWakeUnlock) || errno == EINVAL;
}

void* retryUnlocks(void*) {
    unsigned delayMs = 250;
    for (;;) {
        std::this_thread::sleep_for(std::chrono::milliseconds(delayMs));
        std::lock_guard<std::mutex> lock(gLock);
        for (auto it = gPendingUnlocks.begin(); it != gPendingUnlocks.end();) {
            if (unlockKernelName(*it)) {
                ALOGI("retried kernel wakelock release '%s'", it->c_str());
                it = gPendingUnlocks.erase(it);
            } else {
                ++it;
            }
        }
        if (gPendingUnlocks.empty()) {
            gRetryRunning = false;
            return nullptr;
        }
        delayMs = std::min(delayMs * 2, 60000u);
    }
}

void startRetryIfNeededLocked() {
    if (gRetryRunning || gPendingUnlocks.empty()) return;
    pthread_t thread;
    int error = pthread_create(&thread, nullptr, retryUnlocks, nullptr);
    if (error == 0) {
        gRetryRunning = true;
        pthread_detach(thread);
    } else {
        // Keep the names. The next acquire or release can restart cleanup,
        // without crashing the service and restarting all the vendor HALs.
        ALOGE("could not start wakelock retry: %s", strerror(error));
    }
}

// Called with gLock held, after the last HIDL reference is gone.
void releaseKernelLockLocked(const std::string& name) {
    if (unlockKernelName(name)) {
        ALOGD("released kernel wakelock '%s'", name.c_str());
    } else {
        ALOGE("failed to release '%s': %s; retrying", name.c_str(), strerror(errno));
        gPendingUnlocks.insert(name);
    }
    startRetryIfNeededLocked();
}

// Kernel wakelock names must not contain whitespace (the kernel parses
// "<name> [timeout_ns]"); strip spaces and slashes per design, plus anything
// non-printable.
std::string sanitizeName(const std::string& in) {
    std::string out;
    out.reserve(in.size());
    for (unsigned char c : in) {
        if (c == ' ' || c == '/' || c == '\\' || c <= 0x1f || c >= 0x7f) continue;
        out.push_back(static_cast<char>(c));
    }
    if (out.empty()) out = "unnamed";
    return out;
}

int getCallingPid() {
    return ::android::hardware::IPCThreadState::self()->getCallingPid();
}

class WakeLock : public IWakeLock {
  public:
    explicit WakeLock(std::string kernelName) : mName(std::move(kernelName)) {
        std::lock_guard<std::mutex> lock(gLock);
        startRetryIfNeededLocked();
        int& refs = gRefs[mName];
        if (refs == 0) {
            if (!WriteStringToFile(mName, kSysPowerWakeLock)) {
                ALOGE("failed to write '%s' to %s: %s", mName.c_str(), kSysPowerWakeLock,
                      strerror(errno));
                gRefs.erase(mName);
                return;  // mHeld stays false: this object owns no reference.
            }
            // A retry must never unlock a name that obtained a new owner.
            gPendingUnlocks.erase(mName);
            ALOGD("acquired kernel wakelock '%s'", mName.c_str());
        }
        ++refs;
        mHeld = true;
        ALOGV("'%s' refs -> %d", mName.c_str(), refs);
    }

    ~WakeLock() override { releaseOnce(); }

    Return<void> release() override {
        releaseOnce();
        return Void();
    }

  private:
    void releaseOnce() {
        std::lock_guard<std::mutex> lock(gLock);
        if (!mHeld) return;
        mHeld = false;
        auto it = gRefs.find(mName);
        if (it == gRefs.end()) {
            ALOGE("no refcount entry for '%s' on release", mName.c_str());
            return;
        }
        if (--it->second > 0) {
            ALOGV("'%s' refs -> %d", mName.c_str(), it->second);
            return;
        }
        gRefs.erase(it);
        releaseKernelLockLocked(mName);
    }

    const std::string mName;
    bool mHeld = false;  // guarded by gLock
};

class SystemSuspendShim : public ISystemSuspend {
  public:
    Return<sp<IWakeLock>> acquireWakeLock(WakeLockType type,
                                          const hidl_string& debugName) override {
        const int pid = getCallingPid();
        const std::string name = sanitizeName(debugName.c_str()) + "." + std::to_string(pid);
        ALOGV("acquireWakeLock(type=%u, debugName='%s') from pid %d -> '%s'",
              static_cast<unsigned>(type), debugName.c_str(), pid, name.c_str());
        return sp<IWakeLock>(new WakeLock(name));
    }
};

// A restarted shim starts with an empty gRefs, but the kernel wake locks the
// previous instance held stay active (they belong to no process), so the
// device would never suspend again until reboot. Only this shim creates names
// of the form "<name>.<pid>" (every client wake lock it hands out); the vendor's
// own writers use other forms (rmt_storage_<n>, sscrpcd:<pid>, plain names).
// Release every such entry before serving: the clients of the old instance hold
// dead IWakeLock proxies and acquire again through the new one.
bool isShimName(const std::string& name) {
    size_t dot = name.rfind('.');
    if (dot == std::string::npos || dot == 0 || dot + 1 == name.size()) return false;
    for (size_t i = dot + 1; i < name.size(); ++i) {
        if (!isdigit(static_cast<unsigned char>(name[i]))) return false;
    }
    return true;
}

void releaseStaleWakeLocks() {
    std::string active;
    if (!ReadFileToString(kSysPowerWakeLock, &active)) {
        ALOGE("failed to read %s: %s", kSysPowerWakeLock, strerror(errno));
        return;
    }
    for (const std::string& name : Split(active, " \n")) {
        if (!isShimName(name)) continue;
        std::lock_guard<std::mutex> lock(gLock);
        releaseKernelLockLocked(name);
    }
}

}  // namespace

int main() {
    releaseStaleWakeLocks();
    configureRpcThreadpool(1, true /* callerWillJoin */);

    sp<ISystemSuspend> service = new SystemSuspendShim();
    status_t status = service->registerAsService();
    if (status != OK) {
        LOG(FATAL) << "Unable to register android.system.suspend@1.0::ISystemSuspend/default: "
                   << status;
    }
    LOG(INFO) << "android.system.suspend@1.0::ISystemSuspend/default registered";

    joinRpcThreadpool();
    LOG(FATAL) << "joinRpcThreadpool() returned";
    return 1;
}
