#!/usr/bin/env bash
# Host tests of "Abyss is dormant until it is turned on": bash test/run.sh
#  - rc_sim.py: abyss.rc's actions run with init's trigger rules (never on: no trace and no way in; arm live and at
#    boot; enter / leave; turn off while idle and while active; the switch written again while active; crash guard)
#  - host_init_verifier on abyss.rc when the binary is there (HOST_INIT_VERIFIER, default the IchthysOS tree's)
#  - the Settings master switch: AbyssEnableController's rules (javac against stubs), its generated smali, and
#    settings_entry.sh's edit run on a copy of unica/mods/settings' K4_UN1CA Settings page
#  - the same property and the same "only 1 is on" rule in abyss.rc, the Settings switch, the power menu item, the
#    entry app and the SELinux rule that lets SystemUI read it
# Nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$(cd "$HERE/../../../.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
PROP="persist.abyss.enabled"

grep -Eq "^sys[.]abyss[.]leave_stage +u:object_r:abyss_state_prop:s0 exact enum stopped-enter stopped-leave display framework$" "$HERE/sepolicy/property_contexts" || { echo "leave stage enum incomplete"; exit 1; }
# A partial build can already have the old property declaration and all CIL rules.
(
    WORK_DIR="$TMP/policy"
    MODPATH="$HERE"
    ABORT() { echo "$*" >&2; exit 1; }
    LOG() { :; }
    plat="$WORK_DIR/system/system/etc/selinux"
    mkdir -p "$plat" "$WORK_DIR/vendor/etc/selinux"
    touch "$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
    cat "$HERE/sepolicy/abyss.cil" > "$plat/plat_sepolicy.cil"
    sed -n "s/^required //p" "$HERE/sepolicy/abyss_vendor_rules.txt" >> "$plat/plat_sepolicy.cil"
    sed 's/@DOMAIN@/system_app/g' "$HERE/sepolicy/abyss_entry.cil" >> "$plat/plat_sepolicy.cil"
    cp "$HERE/sepolicy/file_contexts" "$plat/plat_file_contexts"
    pc="$plat/plat_property_contexts"
    sed '/^sys[.]abyss[.]restore_cass /d; s/enum stopped-enter stopped-leave display framework$/enum display framework/' "$HERE/sepolicy/property_contexts" > "$pc"
    cp "$plat/plat_sepolicy.cil" "$TMP/current.cil"
    sed -i '/^(allow system_app abyss_data_file (file /s/open lock)))/open)))/' "$plat/plat_sepolicy.cil"
    ! cmp -s "$TMP/current.cil" "$plat/plat_sepolicy.cil" || exit 1
    source "$HERE/sepolicy.sh"
    cmp "$TMP/current.cil" "$plat/plat_sepolicy.cil"
    cmp "$pc" "$HERE/sepolicy/property_contexts"
    source "$HERE/sepolicy.sh"
    cmp "$pc" "$HERE/sepolicy/property_contexts"
    grep -v '^(allow abyss_wake sysfs_ss_writable ' "$TMP/current.cil" > "$plat/plat_sepolicy.cil"
    if (source "$HERE/sepolicy.sh") 2>"$TMP/reject"; then
        echo "accepted stale wake reader policy" >&2
        exit 1
    fi
    grep -q 'invalid wake reader rule' "$TMP/reject"
    cp "$TMP/current.cil" "$plat/plat_sepolicy.cil"
    for bad in missing duplicate changed cass-duplicate cass-changed wake-missing wake-prefix; do
        cp "$HERE/sepolicy/property_contexts" "$pc"
        case "$bad" in
            wake-missing) sed -i '/^sys[.]abyss[.]volkey_saved /d' "$pc" ;;
            wake-prefix) sed -i '/^sys[.]abyss[.]volkey_active /s/abyss_wake_prop/abyss_prop/' "$pc" ;;
            cass-duplicate) grep '^sys[.]abyss[.]restore_cass ' "$HERE/sepolicy/property_contexts" >> "$pc" ;;
            cass-changed) sed -i '/^sys[.]abyss[.]restore_cass /s/abyss_state_prop/abyss_prop/' "$pc" ;;
            missing) sed -i '/^sys[.]abyss[.]leave_stage /d' "$pc" ;;
            duplicate) grep '^sys[.]abyss[.]leave_stage ' "$HERE/sepolicy/property_contexts" >> "$pc" ;;
            changed) sed -i 's/enum stopped-enter stopped-leave display framework$/enum other/' "$pc" ;;
        esac
        if (source "$HERE/sepolicy.sh") 2>"$TMP/reject"; then
            echo "accepted $bad property declaration" >&2
            exit 1
        fi
        case "$bad" in
            wake-*) grep -q "wake property contexts" "$TMP/reject" ;;
            cass-*) grep -q 'restore_cass' "$TMP/reject" ;;
            *) grep -q 'leave_stage' "$TMP/reject" ;;
        esac
    done
)
python3 "$HERE/test/rc_sim.py" "$HERE/abyss.rc"
python3 -B "$HERE/test/wake_restore.py"

V="${HOST_INIT_VERIFIER:-$HOME/git/android/out/host/linux-x86/bin/host_init_verifier}"
if [ -x "$V" ]; then
    "$V" "$HERE/abyss.rc" > "$TMP/verifier.log" 2>&1 || { cat "$TMP/verifier.log"; echo "host_init_verifier FAILED"; exit 1; }
    echo "host_init_verifier: accepted"
    python3 -B "$HERE/test/netd_recovery.py" "$V" >&2
    python3 -B "$HERE/test/display_recovery.py" "$V" >&2
else
    echo "host_init_verifier not found ($V): skipped"
    python3 -B "$HERE/test/netd_recovery.py" >&2
    python3 -B "$HERE/test/display_recovery.py" >&2
fi

# ---- Network debug log: the shared zip must be readable by the receiving app ------------------------------------------
# UriGrantsManagerService refuses URI grants issued by uid system (the app's uid), so the receiver got an empty file
# (#11010). One UI exempts providers that carry this meta-data.
python3 - "$HERE/app/AndroidManifest.xml" <<'PY'
import sys
import xml.etree.ElementTree as ET
A = "{http://schemas.android.com/apk/res/android}"
m = ET.parse(sys.argv[1]).getroot()
p = [x for x in m.iter("provider") if x.get(A + "name") == ".NetLogProvider"]
assert len(p) == 1 and p[0].get(A + "exported") == "false" and p[0].get(A + "grantUriPermissions") == "true", "NetLogProvider changed"
meta = {x.get(A + "name"): x.get(A + "value") for x in p[0].findall("meta-data")}
assert meta.get("com.samsung.android.exempt.GRANT_URI_PERMISSION") == "true", "NetLogProvider: system uid grant not exempted, shared log would be empty"
print("network debug log: share grant exempted")
PY

python3 "$HERE/test/netlog_export.py"
python3 "$HERE/test/netlog_known.py"
python3 "$HERE/test/netlog_erase.py"
python3 "$HERE/test/netlog_mark.py"
python3 "$HERE/test/header_locale.py"
python3 -B "$HERE/test/confirm_locale.py" >&2

# ---- Settings switch: logic --------------------------------------------------------------------------------------------
mkdir -p "$TMP/stubs" "$TMP/cls"
javac -nowarn -d "$TMP/stubs" $(find "$HERE/test/stubs" -name '*.java') \
    "$HERE/settings/src/stubs/com/android/settings/core/TogglePreferenceController.java" \
    "$HERE/settings/src/stubs/com/android/settingslib/core/AbstractPreferenceController.java"
javac -nowarn -cp "$TMP/stubs" -d "$TMP/cls" "$HERE/settings/src/com/samsung/android/settings/extended/AbyssEnableController.java" \
    "$HERE/test/com/samsung/android/settings/extended/AbyssEnableControllerTest.java"
java -cp "$TMP/cls:$TMP/stubs" com.samsung.android.settings.extended.AbyssEnableControllerTest

# ---- Settings switch: settings_entry.sh's edit on a copy of the page ----------------------------------------------------
S="$TMP/SecSettings"
mkdir -p "$S/res/xml" "$S/res/values" "$S/smali/com/android/settings/core" "$S/smali_classes3/com/samsung/android/settings/extended/ui" \
    "$S/smali_classes4"
cp "$SRC/unica/mods/settings/SecSettings.apk/res/xml/sec_ext_top_settings.xml" "$S/res/xml/"
printf '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n</resources>\n' > "$S/res/values/strings.xml"
: > "$S/smali/com/android/settings/core/TogglePreferenceController.smali"
: > "$S/smali_classes3/com/samsung/android/settings/extended/ui/LiveBlurPreferenceController.smali"
sed -n "/<< 'PYEOF'/,/^PYEOF\$/p" "$HERE/settings_entry.sh" | sed '1d;$d' > "$TMP/entry.py"
[ -s "$TMP/entry.py" ] || { echo "FAIL: no python block in settings_entry.sh"; exit 1; }
python3 "$TMP/entry.py" "$S" "$HERE/settings/AbyssEnableController.smali" > "$TMP/entry.log"
cp "$S/res/xml/sec_ext_top_settings.xml" "$TMP/once.xml"
python3 "$TMP/entry.py" "$S" "$HERE/settings/AbyssEnableController.smali" > "$TMP/entry2.log"   # a second run changes nothing
cmp -s "$TMP/once.xml" "$S/res/xml/sec_ext_top_settings.xml" || { echo "FAIL: settings_entry.sh is not idempotent"; exit 1; }
python3 - "$S" << 'PYEOF'
import sys, xml.dom.minidom, re
root = sys.argv[1]
x = open(root + "/res/xml/sec_ext_top_settings.xml").read()
doc = xml.dom.minidom.parseString(x)
rows = [n for n in doc.documentElement.childNodes if n.nodeType == n.ELEMENT_NODE]
keys = [n.getAttribute("android:key") for n in rows]
i = keys.index("sec_ext_software_update")
assert keys[i + 1:i + 3] == ["sec_ext_abyss_enabled", "sec_ext_abyss"], keys
sw, row = rows[i + 1], rows[i + 2]
assert sw.tagName == "SecSwitchPreference" and sw.getAttribute("settings:controller") == "com.samsung.android.settings.extended.AbyssEnableController"
assert row.getAttribute("android:dependency") == "sec_ext_abyss_enabled", "the control center row must follow the switch"
intent = row.getElementsByTagName("intent")[0]
assert intent.getAttribute("android:targetPackage") == "org.ichthys.abyss"
s = open(root + "/res/values/strings.xml").read()
xml.dom.minidom.parseString(s)
for ref in re.findall(r"@string/(sec_ext_abyss\w*)", x):
    assert '<string name="%s">' % ref in s, ref
assert "Off: Abyss leaves no trace on the system until you turn it on" in s
assert "'" not in re.sub(r"<\?xml[^>]*>", "", s), "unescaped apostrophe (aapt2)"
import os
assert os.path.isfile(root + "/smali_classes4/com/samsung/android/settings/extended/AbyssEnableController.smali")
print("settings_entry.sh: switch + dependent control center row after Software update, strings, controller")
PYEOF

# ---- one property, one rule, everywhere ---------------------------------------------------------------------------------
fail() { echo "FAIL: $*"; exit 1; }
sm="$HERE/settings/AbyssEnableController.smali"
grep -q -F "\"$PROP\"" "$sm" || fail "controller smali is stale (run settings/build.sh)"
grep -q "^\.super Lcom/android/settings/core/TogglePreferenceController;" "$sm" || fail "controller base class"
grep -q "^on property:$PROP=1\$" "$HERE/abyss.rc" || fail "abyss.rc ARM trigger"
grep -q -F "$PROP " "$HERE/sepolicy/property_contexts" && fail "$PROP must stay in the persist.abyss. prefix context (abyss_config_prop)"
grep -q "^persist\.abyss\. .*u:object_r:abyss_config_prop:s0 prefix" "$HERE/sepolicy/property_contexts" || fail "persist.abyss. context"
grep -q -x -F "(allow @DOMAIN@ abyss_config_prop (property_service (set)))" "$HERE/sepolicy/abyss_entry.cil" || fail "Settings may not set $PROP"
grep -q -x -F "(allow platform_app_all abyss_config_prop (file (read getattr map open)))" "$HERE/sepolicy/abyss.cil" || fail "SystemUI may not read $PROP"
# no app domain other than the system uid and the platform-signed ones reads the config type
if grep -E "^\(allow [a-z_0-9]*app[a-z_0-9]* abyss_[a-z_]*prop " "$HERE/sepolicy/abyss.cil" | grep -v -x -F "(allow platform_app_all abyss_config_prop (file (read getattr map open)))" | grep -q .; then
    fail "an app domain got an Abyss property rule in sepolicy/abyss.cil"
fi
pm="$HERE/power_menu/AbyssPowerMenuAction.smali"
python3 - "$pm" "$PROP" << 'PYEOF'
import re, sys
s, prop = open(sys.argv[1]).read(), sys.argv[2]
m = re.search(r"^\.method private isAvailable\(\)Z\n.*?^\.end method\n", s, re.M | re.S)
assert m, "isAvailable"
body = m.group(0)
gate = re.search(r'const-string v0, "%s"\n\n    const-string v1, "0"\n\n    invoke-static \{v0, v1\}, Landroid/os/SystemProperties;->get\(Ljava/lang/String;Ljava/lang/String;\)Ljava/lang/String;\n\n'
                 r'    move-result-object v0\n\n    const-string v1, "1"\n\n    invoke-virtual \{v1, v0\}, Ljava/lang/String;->equals\(Ljava/lang/Object;\)Z\n\n'
                 r'    move-result v0\n\n    if-eqz v0, :cond_no\n' % re.escape(prop), body)
assert gate, "power menu: the master switch gate (default 0, only 1 shows the item)"
assert gate.start() < body.index('"persist.sys.abyss_power_menu"'), "the master switch is checked first"
assert body.index(":try_start_0") < gate.start(), "inside the try block (a failed read hides the item)"
assert s.count('"%s"' % prop) == 1
print("power menu: hidden unless %s is 1" % prop)
PYEOF
app="$HERE/app"
grep -q -F "\"$PROP\"" "$app/src/org/ichthys/abyss/Enter.java" && grep -q -F "\"$PROP\"" "$app/smali/org/ichthys/abyss/Enter.smali" || \
    fail "entry app: Enter.enabled() missing in src or smali (run app/build.sh)"
grep -q -F "Lorg/ichthys/abyss/Enter;->enabled()Z" "$app/smali/org/ichthys/abyss/EntryActivity.smali" || \
    fail "entry app: EntryActivity does not check the master switch (run app/build.sh)"
grep -q '<string name="not_installed">Abyss is turned off\. Turn on Abyss in Settings first' "$app/res/values/strings.xml" || \
    fail "entry app: the turned-off text"
# nothing of the app but Enter reads or writes the request / state when the switch is off: the app has no boot-time
# write of its own (BootReceiver only restores and deletes)
if grep -n "SystemProperties.set" "$app/src/org/ichthys/abyss/BootReceiver.java" | grep -v "PROP_AFTER_LEAVE" | grep -q .; then
    fail "entry app: BootReceiver writes a property at boot"
fi
# /system_ext/etc/abyss is abyss_etc_file, not system_file (apps may list and read system_file): abyssd and the entry
# domain read it, no app domain rule names it, customize.sh labels the installed paths with it
grep -q -x -F "(allow abyssd abyss_etc_file (file (getattr open read)))" "$HERE/sepolicy/abyss.cil" || fail "abyssd cannot read abyss_etc_file"
grep -q -x -F "(allow @DOMAIN@ abyss_etc_file (file (getattr open read)))" "$HERE/sepolicy/abyss_entry.cil" || fail "entry app cannot read abyss_etc_file"
grep -q -E "^/\(system_ext\|system/system_ext\)/etc/abyss[(]/[.][*][)][?] +u:object_r:abyss_etc_file:s0$" "$HERE/sepolicy/file_contexts" || fail "file_contexts: abyss_etc_file line"
grep -q "(typeattributeset file_type (.*abyss_etc_file" "$HERE/sepolicy/abyss.cil" && grep -q "(typeattributeset system_file_type (.*abyss_etc_file" "$HERE/sepolicy/abyss.cil" || fail "abyss_etc_file attributes"
if grep -E "^\(allow (appdomain|untrusted_app[a-z_0-9]*|priv_app|platform_app[a-z_0-9]*|isolated_app|ephemeral_app|shell) abyss_etc_file " "$HERE/sepolicy/abyss.cil" "$HERE/sepolicy/abyss_entry.cil" | grep -q .; then
    fail "an app domain was granted abyss_etc_file"
fi
[ "$(grep -c 'abyss_etc_file:s0"' "$HERE/customize.sh")" = 2 ] && ! grep -q 'etc/abyss.*system_file:s0' "$HERE/customize.sh" || fail "customize.sh labels etc/abyss"
# A daemon without leave reasons makes a fatal exit look like a requested return.
daemon_sum="$(grep -E '^[0-9a-f]{64}  [.]/system_ext/bin/abyssd$' "$HERE/prebuilt/SHA256SUMS")" || fail "missing abyssd checksum"
(cd "$HERE/prebuilt" && sha256sum --status -c <<< "$daemon_sum") || fail "missing or corrupt abyssd binary"
LC_ALL=C grep -aFq 'sys.abyss.leave_why' "$HERE/prebuilt/system_ext/bin/abyssd" || fail "abyssd lacks the leave reason required by abyss.rc"
LC_ALL=C grep -aFq "Opening library…" "$HERE/prebuilt/system_ext/bin/abyssd" || fail "abyssd startup must describe both cache hits and scans"
LC_ALL=C grep -aFq 'output lost: paused' "$HERE/prebuilt/system_ext/bin/abyssd" || fail "abyssd must pause, not skip, when the USB DAC is pulled"
LC_ALL=C grep -aFq 'some of its storage is not available now' "$HERE/prebuilt/system_ext/bin/abyssd" || fail "abyssd must keep the music index while the card is absent"

# ---- abyss-guard (the 10 s power-key escape): the rc service, its SELinux domain, the install line ---------------------
guard_sum="$(grep -F '  ./system_ext/bin/abyss-guard' "$HERE/prebuilt/SHA256SUMS")" || fail "missing abyss-guard checksum"
(cd "$HERE/prebuilt" && sha256sum --status -c <<< "$guard_sum") || fail "missing or corrupt abyss-guard binary"
readelf -h "$HERE/prebuilt/system_ext/bin/abyss-guard" | grep -q 'Machine:.*AArch64' || fail "abyss-guard must be an arm64 ELF"
grep -q "^service abyss-guard /system_ext/bin/abyss-guard$" "$HERE/abyss.rc" || fail "abyss.rc: no abyss-guard service"
grep -q "^    seclabel u:r:abyss_guard:s0$" "$HERE/abyss.rc" || fail "abyss.rc: abyss-guard seclabel"
for t in abyss_guard abyss_guard_exec abyss_guard_socket; do
    grep -q -x -F "(type $t)" "$HERE/sepolicy/abyss.cil" || fail "abyss.cil: type $t"
done
grep -q -E "^/\(system_ext\|system/system_ext\)/bin/abyss-guard +u:object_r:abyss_guard_exec:s0$" "$HERE/sepolicy/file_contexts" || fail "file_contexts: abyss-guard"
grep -q -E "^/dev/socket/abyss_guard +u:object_r:abyss_guard_socket:s0$" "$HERE/sepolicy/file_contexts" || fail "file_contexts: abyss_guard socket"
grep -q "abyss_guard_exec:s0" "$HERE/customize.sh" || fail "customize.sh: abyss-guard label"
# the guard may only set the request and read the state: no other property, no app domain rule
[ "$(grep -c -E "^\(allow abyss_guard [a-z_]*prop " "$HERE/sepolicy/abyss.cil")" = 4 ] || fail "abyss.cil: abyss_guard property rules changed"
echo "abyss-guard wiring: rc service, domain, contexts, install"

# ---- entry app: welcome-back card numbers + going-dark hand-over (pure Java) ------------------------------------------
python3 -B "$HERE/test/entry/countdown.py"
python3 "$HERE/test/entry/wifi_restore.py"
python3 "$HERE/test/entry/gpu_trial.py"
python3 -B "$HERE/test/entry/wifi_handoff.py" >&2
python3 -B "$HERE/test/entry/page_results.py" >&2
python3 -B "$HERE/test/entry/off_page.py" >&2
python3 -B "$HERE/test/entry/segments.py" >&2
python3 -B "$HERE/test/entry/rtl.py" >&2
python3 -B "$HERE/test/entry/captures_export.py" >&2
bash "$HERE/test/entry/run_welcome.sh" | tail -1

python3 -B "$HERE/test/entry/provider.py" "$HERE"
battery_result=$(bash "$HERE/test/entry/run_battery.sh")
[ "$battery_result" = "Abyss session energy controls passed" ] || fail "energy controls: $battery_result"

python3 -B "$HERE/test/netlog_labels.py" >&2
python3 -B "$HERE/test/module_refusals.py" >&2
python3 -B "$HERE/test/module_words.py" >&2
bash "$HERE/test/module_store.sh"
python3 -B "$HERE/test/module_reads.py" >&2
python3 -B "$HERE/test/capture_membership.py" >&2
python3 -B "$HERE/test/capture_owners.py" >&2
bash "$HERE/test/btd_teardown.sh" >&2
echo "abyss dormant-by-default test: all passed"
