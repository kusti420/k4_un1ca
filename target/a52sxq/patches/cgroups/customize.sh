# Kernel cgroup subsystems on a52sxq (5.4.233): cpuset cpu cpuacct blkio memory freezer.
# Android 14 ignored unknown controllers; Android 17 fails SetupCgroups entirely, which
# leaves /sys/fs/cgroup/system/uid_* uncreated and kills ueventd/apexd-bootstrap.
KERNEL_CGROUPS="cpuset cpu cpuacct blkio memory freezer"
for FILE in "$WORK_DIR/system/system/etc/cgroups.json" "$WORK_DIR/vendor/etc/cgroups.json"; do
    [ -f "$FILE" ] || continue
    LOG "- Marking unsupported cgroup v1 controllers optional in ${FILE//$WORK_DIR/}"
    python3 - "$FILE" $KERNEL_CGROUPS <<'PYEOF' || ABORT "Failed to patch ${FILE//$WORK_DIR/}"
import json, sys
path, avail = sys.argv[1], set(sys.argv[2:])
d = json.load(open(path))
for c in d.get("Cgroups", []):
    if c["Controller"] not in avail:
        c["Optional"] = True
        print("    optional: " + c["Controller"])
for c in d.get("Cgroups2", {}).get("Controllers", []):
    if c["Controller"] not in avail:
        c["Optional"] = True
        print("    optional (v2): " + c["Controller"])
json.dump(d, open(path, "w"), indent=2)
open(path, "a").write("\n")
PYEOF
done
unset KERNEL_CGROUPS FILE

# The donor's task profiles send servicemanager, zygote64, mediaextractor and the OMX service into the foreground-boost
# cpuctl and cpuset groups (SystemServicePerformance, SystemServiceCapacityHigh). The donor creates both in its vendor
# init, which this ROM does not ship, so those profiles fail at every boot and the processes stay in the group of the
# previous profile. They are created here, in the same "on init" action that later starts servicemanager.
FILE="$WORK_DIR/system/system/etc/init/hw/init.rc"
if ! grep -q "mkdir /dev/cpuset/foreground-boost" "$FILE"; then
    LOG "- Creating the foreground-boost cgroups in ${FILE//$WORK_DIR/}"
    python3 - "$FILE" <<'PYEOF' || ABORT "Failed to patch ${FILE//$WORK_DIR/}"
import sys
path = sys.argv[1]
s = open(path).read()
anchor = "    mkdir /dev/cpuset/sf\n"
lines = ["    mkdir /dev/cpuctl/foreground-boost",
         "    chown system system /dev/cpuctl/foreground-boost/tasks",
         "    chown system system /dev/cpuctl/foreground-boost/cgroup.procs",
         "    chmod 0664 /dev/cpuctl/foreground-boost/tasks",
         "    chmod 0664 /dev/cpuctl/foreground-boost/cgroup.procs",
         "    mkdir /dev/cpuset/foreground-boost",
         "    copy /dev/cpuset/cpus /dev/cpuset/foreground-boost/cpus",
         "    copy /dev/cpuset/mems /dev/cpuset/foreground-boost/mems",
         "    chown system system /dev/cpuset/foreground-boost/tasks",
         "    chown system system /dev/cpuset/foreground-boost/cgroup.procs",
         "    chmod 0664 /dev/cpuset/foreground-boost/tasks",
         "    chmod 0664 /dev/cpuset/foreground-boost/cgroup.procs"]
block = "\n".join(lines) + "\n\n"
assert s.count(anchor) == 1, "anchor not found once: " + anchor.strip()
open(path, "w").write(s.replace(anchor, block + anchor, 1))
PYEOF
fi
unset FILE
