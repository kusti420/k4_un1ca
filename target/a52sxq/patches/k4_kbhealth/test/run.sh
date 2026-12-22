#!/usr/bin/env bash
# Host test of "the keybox health helper runs on demand only": bash test/run.sh
#  - kbhealth.rc: one action, on the request property; it creates and labels the report directory before the start;
#    the service is disabled + oneshot; nothing hangs on a boot stage
#  - Settings (unica/mods/settings KeyboxHealthPreferenceController, source and generated smali) does not need the
#    directory to exist before the first request, and never writes the request property empty
#  - the request / result properties are a type of their own that no app domain and not adb shell may read
#  - host_init_verifier on the rc when the binary is there (HOST_INIT_VERIFIER, default the IchthysOS tree's)
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$(cd "$HERE/../../../.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
python3 - "$HERE" "$SRC/unica/mods/settings" << 'PYEOF'
import re, sys
here, settings = sys.argv[1], sys.argv[2]
rc = open(here + "/kbhealth.rc").read()
ons = re.findall(r"^on (.*)$", rc, re.M)
assert ons == ["property:sys.k4.kbhealth.req=*"], "actions: %s" % ons
body = [l.strip() for l in rc.split("on property:sys.k4.kbhealth.req=*\n", 1)[1].split("\n") if l.strip() and not l.strip().startswith("#")]
assert body == ["mkdir /data/misc/k4 0755 root system", "restorecon /data/misc/k4", "start kbhealth"], body
svc = rc.split("service kbhealth /system_ext/bin/kbhealth\n", 1)[1].split("\non ", 1)[0]
opts = [l.strip() for l in svc.split("\n") if l.strip() and not l.strip().startswith("#")]
assert "disabled" in opts and "oneshot" in opts and "seclabel u:r:kbhealth:s0" in opts, opts
assert not any(o.startswith("class ") for o in opts), "no class: class_start must not reach it"

pc = open(here + "/sepolicy/property_contexts").read()
assert re.search(r"^sys\.k4\.kbhealth\.\s+u:object_r:kbhealth_prop:s0 prefix", pc, re.M), "property context"
cil = open(here + "/sepolicy/kbhealth.cil").read()
readers = sorted(set(re.findall(r"^\(allow (\w+) kbhealth_prop \(file ", cil, re.M)))
assert readers == ["kbhealth", "system_app"], "kbhealth_prop readers: %s" % readers
assert "(allow init kbhealth_data_file (dir (create search getattr setattr read open write add_name relabelto)))" in cil, "init mkdir + restorecon"
# kbhealth_prop must not be a core_property_type (every app may read those); customize.sh adds exactly these two
cust = open(here + "/customize.sh").read()
assert '"property_type kbhealth_prop" "system_property_type kbhealth_prop"' in cust and "core_property_type" not in cust

java = open(settings + "/src/com/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController.java").read()
smali = open(settings + "/SecSettings.apk/smali_classes3/com/samsung/android/settings/extended/integrity/KeyboxHealthPreferenceController.smali").read()
m = re.search(r"public int getAvailabilityStatus\(\) \{.*?\n    \}", java, re.S)
assert m and "HELPER_RC.isFile()" in m.group(0) and "REPORT_DIR" not in m.group(0), "availability must not need /data/misc/k4"
assert 'new File("/system_ext/etc/init/kbhealth.rc")' in java
assert '"/system_ext/etc/init/kbhealth.rc"' in smali, "controller smali is stale: run unica/mods/settings/src/build.sh"
m = re.search(r"^\.method public getAvailabilityStatus\(\)I\n.*?^\.end method", smali, re.M | re.S)
assert m and "->HELPER_RC:" in m.group(0) and "isDirectory" not in m.group(0), "smali availability"
sets = re.findall(r"SemSystemProperties\.set\((\w+), ([^;]+)\);", java)
assert [s for s in sets if s[0] == "PROP_REQ"] == [("PROP_REQ", "Long.toString(ts)")], "the request is only ever a timestamp: %s" % sets
print("kbhealth: on demand only; Settings asks and waits; properties readable by Settings and the helper only")
PYEOF
V="${HOST_INIT_VERIFIER:-$HOME/git/android/out/host/linux-x86/bin/host_init_verifier}"
if [ -x "$V" ]; then
    "$V" "$HERE/kbhealth.rc" > "$TMP/verifier.log" 2>&1 || { cat "$TMP/verifier.log"; echo "host_init_verifier FAILED"; exit 1; }
    echo "host_init_verifier: accepted"
else
    echo "host_init_verifier not found ($V): skipped"
fi
echo "kbhealth test: all passed"
