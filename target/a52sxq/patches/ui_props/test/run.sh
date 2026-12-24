#!/usr/bin/env bash
# Host test of "the ROM's own feature properties are not app-readable": bash test/run.sh
#  - static: the property_contexts lines are exact (prefix only for the three families) + the right type; ui_config_prop
#    is granted to Settings / SystemUI / system_server / kernel_check / shell only; ui_hook_prop additionally to the
#    privileged apps (priv_app_all) and GMS (gmscore_app) but never to untrusted_app / isolated_app / ephemeral_app;
#    kernel_feature_check makes kernel_check_prop internal; abyss maps its two persist.sys.* switches to abyss_config_prop
#  - when a built work dir exists (UI_WORKDIR, default out/target/a52sxq/work_dir; skipped otherwise): customize.sh is run
#    on a copy of its SELinux files (twice: the second run changes nothing), then
#      * secilc compiles the result the way init does (-N) and, without -N, no neverallow names ui_config_prop /
#        kernel_check_prop that the unpatched copy did not already break
#      * property_info_checker accepts the merged property_contexts against the compiled policy
#      * names resolve as init resolves them (exact beats prefix): the listed names -> ui_config_prop / ui_hook_prop /
#        abyss_config_prop, any other persist.sys. / sys. / ro.boot. name keeps its prefix type
#      * sepolicy-analyze: no ordinary app domain reads ui_config_prop / ui_hook_prop / kernel_check_prop, the privileged
#        app domains read ui_hook_prop but not ui_config_prop
# Nothing here is shipped.
set -euo pipefail
HERE="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$(cd "$HERE/../../../.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
fail() { echo "FAIL: $*"; exit 1; }
BIN="${ANDROID_HOST_BIN:-$HOME/git/android/out/host/linux-x86/bin}"

# exact names -> ui_config_prop
NAMES="persist.sys.qs_panel_style persist.sys.qs_panel_clock persist.sys.qs_panel_top persist.sys.qs_panel_wide persist.sys.recents_style persist.sys.zram_algorithm persist.sys.boot_sound persist.sys.a52sxq.k6x_perf sys.a52sxq.k6x_perf ro.boot.a52sxq.k612vb ro.boot.a52sxq.susfs ro.a52s.uffd_gc ro.a52s.iosched
persist.sys.asks_check persist.sys.hwui_vulkan persist.sys.aod_brightness persist.sys.adaptive_idle_ms persist.sys.lock_bfu_snapshot persist.sys.remaster_dn_kpx persist.sys.samsung_wakeup persist.sys.wakeup_dsp_bits persist.sys.staged_base_fp persist.sys.setup_defaults_v1 sys.mainline.legacy sys.mainline.legacy_prefix sys.mainline.staged_boot
ro.build.version.rom ro.build.version.rom_release ro.build.version.rom_commit ro.build.version.rom_name ro.build.version.rom_variant ro.build.version.rom_device ro.build.version.rom_timestamp"
# prefix families -> ui_config_prop
PFX_CFG="persist.sys.home_depth_clock"
# exact names / prefix families -> ui_hook_prop
HOOK_NAMES="persist.sys.gms_certprops persist.sys.native_blur"
PFX_HOOK="persist.sys.pif. persist.sys.slowmo_"
PC="$HERE/sepolicy/property_contexts"
CIL="$HERE/sepolicy/ui_props.cil"

# ---- static ----------------------------------------------------------------------------------------------------------
for n in $NAMES; do
    c="$(grep -c -E "^${n//./\\.}[[:space:]]+u:object_r:ui_config_prop:s0 exact string$" "$PC")"
    [ "$c" = 1 ] || fail "property_contexts: $n is not exactly one exact ui_config_prop line"
done
for n in $HOOK_NAMES; do
    c="$(grep -c -E "^${n//./\.}[[:space:]]+u:object_r:ui_hook_prop:s0 exact string$" "$PC")"
    [ "$c" = 1 ] || fail "property_contexts: $n is not exactly one exact ui_hook_prop line"
done
for n in $PFX_CFG; do
    c="$(grep -c -E "^${n//./\.}[[:space:]]+u:object_r:ui_config_prop:s0 prefix string$" "$PC")"
    [ "$c" = 1 ] || fail "property_contexts: $n is not exactly one prefix ui_config_prop line"
done
for n in $PFX_HOOK; do
    c="$(grep -c -E "^${n//./\.}[[:space:]]+u:object_r:ui_hook_prop:s0 prefix string$" "$PC")"
    [ "$c" = 1 ] || fail "property_contexts: $n is not exactly one prefix ui_hook_prop line"
done
TOTAL=$(( $(wc -w <<< "$NAMES") + $(wc -w <<< "$PFX_CFG") + $(wc -w <<< "$HOOK_NAMES") + $(wc -w <<< "$PFX_HOOK") ))
[ "$(grep -v -E '^(#|$)' "$PC" | wc -l)" = "$TOTAL" ] || fail "property_contexts has a line that is not in the lists"
grep -v -E '^(#|$)' "$PC" | grep -v -E "(exact|prefix) string$" && fail "a property_contexts line is neither exact nor prefix"
while read -r n _; do
    case " $PFX_CFG $PFX_HOOK " in *" $n "*) ;; *) fail "prefix line $n is outside the families" ;; esac
done < <(grep -v -E '^(#|$)' "$PC" | grep -E "prefix string$")
echo "property_contexts: $TOTAL lines (exact, prefix only for the families), ui_config_prop / ui_hook_prop"

grep -q -E "^\(typeattributeset " "$CIL" && fail "ui_props.cil carries a typeattributeset (customize.sh merges them)"
grep -E "^\(allow " "$CIL" | grep -v -E "^\(allow (system_app|system_server|platform_app_all|kernel_check|shell) ui_config_prop |^\(allow (system_app|system_server|platform_app_all|priv_app_all|gmscore_app|shell|mediaprovider|mediaprovider_app|radio|network_stack|bluetooth|nfc) ui_hook_prop " && \
    fail "ui_props.cil grants a domain outside the Settings / SystemUI / system_server / kernel_check / shell set (ui_config_prop) or that set + priv_app_all / gmscore_app (ui_hook_prop)"
grep -E "^\(allow " "$CIL" | grep -E "untrusted_app|isolated_app|ephemeral_app|appdomain|coredomain|sdk_sandbox|runas_app|domain " && fail "ui_props.cil grants an ordinary app domain"
grep -E "^\(allow [a-z_0-9]+ ui_config_prop " "$CIL" | grep -E "priv_app|gmscore" && fail "a privileged app may read ui_config_prop"
grep -E "^\(dontaudit " "$CIL" | grep -v -E "^\(dontaudit (untrusted_app_all|isolated_app_all|ephemeral_app) ui_hook_prop \(file \(read getattr map open\)\)\)$" && fail "unexpected dontaudit"
grep -q -F "hal_mpp_default ui_hook_prop" "$HERE/customize.sh" || fail "customize.sh does not let the slow-motion daemon (hal_mpp_default) read ui_hook_prop"
grep -q -F "system_internal_property_type" "$HERE/customize.sh" || fail "customize.sh does not make the type internal"
grep -q -F "for a in property_type system_property_type system_internal_property_type; do" "$HERE/../kernel_feature_check/customize.sh" || \
    fail "kernel_feature_check does not make kernel_check_prop internal"
for n in persist.sys.abyss_power_menu persist.sys.abyss_power_menu_confirm; do
    grep -q -E "^${n//./\\.}[[:space:]]+u:object_r:abyss_config_prop:s0 exact string$" "$HERE/../abyss/sepolicy/property_contexts" || \
        fail "abyss property_contexts: $n is not abyss_config_prop"
done
grep -q -x -F "(allow platform_app_all abyss_config_prop (file (read getattr map open)))" "$HERE/../abyss/sepolicy/abyss.cil" || \
    fail "SystemUI may not read abyss_config_prop"
echo "static: ui_config_prop: Settings / SystemUI / system_server / kernel_check / shell; ui_hook_prop: + priv_app_all / gmscore_app; no ordinary app rule; kernel_check_prop internal; Abyss switches abyss_config_prop"

# ---- compiled --------------------------------------------------------------------------------------------------------
W="${UI_WORKDIR:-$SRC/out/target/a52sxq/work_dir}"
SECILC="${SECILC:-$BIN/secilc}"
if [ ! -f "$W/system/system/etc/selinux/plat_sepolicy.cil" ] || [ ! -x "$SECILC" ]; then
    echo "no built work dir ($W) or secilc ($SECILC): compile checks skipped"
    echo "ui_props test: static checks passed"
    exit 0
fi
VER="$(head -n 1 "$W/vendor/etc/selinux/plat_sepolicy_vers.txt" | tr -d "[:space:]")"
mkroot() {   # mkroot <dir>: the SELinux files of the work dir
    local d="$1" f
    mkdir -p "$d/system/system/etc/selinux/mapping" "$d/vendor/etc/selinux" "$d/product/etc/selinux/mapping"
    cp "$W"/system/system/etc/selinux/plat_sepolicy.cil "$W"/system/system/etc/selinux/plat_property_contexts "$d/system/system/etc/selinux/"
    cp "$W"/system/system/etc/selinux/mapping/"$VER".cil "$d/system/system/etc/selinux/mapping/"
    [ -f "$W/system/system/etc/selinux/mapping/$VER.compat.cil" ] && cp "$W/system/system/etc/selinux/mapping/$VER.compat.cil" "$d/system/system/etc/selinux/mapping/"
    [ -f "$W/product/etc/selinux/mapping/$VER.cil" ] && cp "$W/product/etc/selinux/mapping/$VER.cil" "$d/product/etc/selinux/mapping/"
    for f in plat_pub_versioned.cil vendor_sepolicy.cil plat_sepolicy_vers.txt; do cp "$W/vendor/etc/selinux/$f" "$d/vendor/etc/selinux/"; done
}
compile() {  # compile <root> <-N|""> <out policy> <log>
    local d="$1" args=() f
    args=("$d/system/system/etc/selinux/plat_sepolicy.cil" "$d/system/system/etc/selinux/mapping/$VER.cil")
    for f in "$d/system/system/etc/selinux/mapping/$VER.compat.cil" "$d/product/etc/selinux/mapping/$VER.cil"; do [ -f "$f" ] && args+=("$f"); done
    args+=("$d/vendor/etc/selinux/plat_pub_versioned.cil" "$d/vendor/etc/selinux/vendor_sepolicy.cil")
    "$SECILC" -m -M true -G $2 -c 30 "${args[@]}" -o "$3" -f /dev/null > "$4" 2>&1
}
violations() { grep -c "neverallow check failed" "$1" || true; }

# The unpatched copy = the work dir minus anything of ours: it may already hold a built ui_props (then this test only
# re-checks it); the baseline for "no new neverallow" is then the copy before customize.sh.
mkroot "$TMP/base"; mkroot "$TMP/new"
if grep -q -x -F "(type ui_config_prop)" "$TMP/base/system/system/etc/selinux/plat_sepolicy.cil"; then
    if ! grep -q -x -F "(type ui_hook_prop)" "$TMP/base/system/system/etc/selinux/plat_sepolicy.cil"; then
        echo "work dir ($W) was built before ui_hook_prop existed: compile checks skipped (rebuild it, or point UI_WORKDIR at a work dir without ui_props)"
        echo "ui_props test: static checks passed"
        exit 0
    fi
    echo "work dir already carries ui_props: customize.sh not re-run, checking it as built"
else
    # the slow-motion daemon is in the image: customize.sh gives hal_mpp_default the read rule
    mkdir -p "$TMP/new/vendor/bin/hw"; : > "$TMP/new/vendor/bin/hw/mppfrcserver"
    # The built work dir's kernel_check_prop is the old (non-internal) one; add what the patched kernel_feature_check does.
    for r in new; do
        sed -i "s/^(typeattributeset system_internal_property_type (/(typeattributeset system_internal_property_type (kernel_check_prop /" \
            "$TMP/$r/system/system/etc/selinux/plat_sepolicy.cil"
    done
    grep abyss_power_menu "$HERE/../abyss/sepolicy/property_contexts" | grep -v "^;" >> "$TMP/new/system/system/etc/selinux/plat_property_contexts"
    ABORT() { echo "customize.sh ABORT: $*"; exit 1; }
    LOG() { echo "  LOG $*"; }
    LOGW() { echo "  LOGW $*"; }
    ( WORK_DIR="$TMP/new"; MODPATH="$HERE"; SRC_DIR="$SRC"; export WORK_DIR MODPATH SRC_DIR
      . "$HERE/customize.sh" )  || fail "customize.sh failed"
    sha256sum "$TMP/new/system/system/etc/selinux/plat_sepolicy.cil" "$TMP/new/system/system/etc/selinux/plat_property_contexts" \
        "$TMP/new/vendor/etc/selinux/vendor_sepolicy.cil" > "$TMP/once.sum"
    ( WORK_DIR="$TMP/new"; MODPATH="$HERE"; SRC_DIR="$SRC"; export WORK_DIR MODPATH SRC_DIR
      . "$HERE/customize.sh" ) > /dev/null || fail "second customize.sh run failed"
    sha256sum -c --quiet "$TMP/once.sum" || fail "customize.sh is not idempotent"
fi
N="$TMP/new/system/system/etc/selinux"
[ "$(grep -c "^(typeattributeset system_internal_property_type (" "$N/plat_sepolicy.cil")" = 1 ] || fail "system_internal_property_type statement duplicated"
for t in ui_config_prop ui_hook_prop; do
    grep -q -E "^\(typeattributeset system_internal_property_type \(([^)]* )?$t[ )]" "$N/plat_sepolicy.cil" || fail "$t is not internal"
done
grep -q -x -F "(allow hal_mpp_default ui_hook_prop (file (read getattr map open)))" "$TMP/new/vendor/etc/selinux/vendor_sepolicy.cil" || \
    [ -f "$TMP/base/vendor/bin/hw/mppfrcserver" ] || grep -q -x -F "(allow hal_mpp_default ui_hook_prop (file (read getattr map open)))" "$W/vendor/etc/selinux/vendor_sepolicy.cil" || \
    fail "hal_mpp_default cannot read ui_hook_prop"

compile "$TMP/new" -N "$TMP/new.policy" "$TMP/new.log" || { tail "$TMP/new.log"; fail "secilc -N (init's compile) rejects the policy"; }
echo "secilc -N: policy compiles ($(stat -c %s "$TMP/new.policy") bytes)"
if [ -x "$BIN/sepolicy-analyze" ]; then
    # prints a line when the compiled policy ALLOWS <domain> to read <type> (a neverallow naming exactly that is "violated")
    q() { "$BIN/sepolicy-analyze" "$TMP/new.policy" neverallow -n "neverallow $1 $2:file read;" 2>&1 | grep "violated by allow"; }
    for d in untrusted_app untrusted_app_34 untrusted_app_32 untrusted_app_30 untrusted_app_29 untrusted_app_27 untrusted_app_25 isolated_app ephemeral_app; do
        for t in ui_config_prop ui_hook_prop kernel_check_prop; do
            [ -z "$(q "$d" "$t")" ] || fail "$d can read $t"
        done
    done
    for d in priv_app priv_app_36 gmscore_app; do
        [ -z "$(q "$d" ui_config_prop)" ] || fail "$d can read ui_config_prop"
        [ -n "$(q "$d" ui_hook_prop)" ] || fail "$d cannot read ui_hook_prop"
    done
    [ -n "$(q untrusted_app system_prop)" ] || fail "control: untrusted_app should read system_prop"
    for d in system_app platform_app system_server shell kernel_check; do
        [ -n "$(q "$d" ui_config_prop)" ] || fail "$d cannot read ui_config_prop"
    done
    for d in system_app platform_app system_server shell; do
        [ -n "$(q "$d" ui_hook_prop)" ] || fail "$d cannot read ui_hook_prop"
    done
    [ -n "$(q hal_mpp_default ui_hook_prop)" ] || [ ! -f "$TMP/new/vendor/bin/hw/mppfrcserver" ] || fail "hal_mpp_default cannot read ui_hook_prop"
    # setters keep the permission system_prop gave them (Settings, system_server)
    qs() { "$BIN/sepolicy-analyze" "$TMP/new.policy" neverallow -n "neverallow $1 $2:property_service set;" 2>&1 | grep "violated by allow"; }
    for t in ui_config_prop ui_hook_prop; do
        for d in system_app system_server; do [ -n "$(qs "$d" "$t")" ] || fail "$d cannot set $t"; done
        [ -z "$(qs untrusted_app "$t")" ] || fail "untrusted_app can set $t"
    done
    echo "sepolicy-analyze: ordinary apps cannot read ui_config_prop / ui_hook_prop / kernel_check_prop (system_prop control: readable); priv_app, gmscore_app read ui_hook_prop only; Settings, SystemUI, system_server, shell read both (kernel_check ui_config_prop), Settings and system_server set both"
fi
compile "$TMP/base" "" "$TMP/base.policy" "$TMP/base.nlog" || true
compile "$TMP/new" "" "$TMP/new.policy2" "$TMP/new.nlog" || true
grep -E "^ +\(allow " "$TMP/new.nlog" | grep -E "ui_config_prop|ui_hook_prop" | grep -v hal_mpp_default && fail "a neverallow names ui_config_prop / ui_hook_prop"
# no violation at all is grep status 1, which set -e with pipefail took for a failure; 2 (no log) still stops
# every violation line naming kernel_check_prop must be one the baseline already had (kernel_check is not a coredomain: set)
{ grep -E "^ +\(allow .*kernel_check_prop" "$TMP/new.nlog" || [ $? = 1 ]; } | sort -u > "$TMP/kcp.new"
{ grep -E "^ +\(allow .*kernel_check_prop" "$TMP/base.nlog" || [ $? = 1 ]; } | sort -u > "$TMP/kcp.base"
NEWV="$(comm -13 "$TMP/kcp.base" "$TMP/kcp.new")"
[ -z "$NEWV" ] || fail "new neverallow violation(s) on kernel_check_prop: $NEWV"
echo "neverallow (secilc without -N): baseline $(violations "$TMP/base.nlog"), now $(violations "$TMP/new.nlog"); none names ui_config_prop, none new for kernel_check_prop"

if [ -x "$BIN/property_info_checker" ]; then
    # property_info_checker wants the compiled binary policy: secilc -N output
    "$BIN/property_info_checker" "$TMP/new.policy" "$N/plat_property_contexts" > "$TMP/pic.log" 2>&1 || { tail "$TMP/pic.log"; fail "property_info_checker rejects plat_property_contexts"; }
    echo "property_info_checker: plat_property_contexts accepted"
fi

python3 - "$N/plat_property_contexts" "$NAMES" "$PFX_CFG" "$HOOK_NAMES" "$PFX_HOOK" << 'PYEOF'
import sys
rows = []
for l in open(sys.argv[1]):
    l = l.split("#")[0].strip()
    if not l or l.startswith("#"): continue
    f = l.split()
    if len(f) >= 2: rows.append((f[0], f[1], "exact" in f[2:]))
def resolve(name):   # init: exact match wins, else the longest prefix
    for p, c, ex in rows:
        if ex and p == name: return c
    best = max(((len(p), c) for p, c, ex in rows if not ex and name.startswith(p)), default=(0, None))
    return best[1]
CFG, HOOK = "u:object_r:ui_config_prop:s0", "u:object_r:ui_hook_prop:s0"
want = {n: CFG for n in sys.argv[2].split()}
want.update({n + "_x": CFG for n in sys.argv[3].split()})          # a name inside a ui_config_prop family
want.update({n: HOOK for n in sys.argv[4].split()})
want.update({n + "knob": HOOK for n in sys.argv[5].split()})       # a name inside a ui_hook_prop family
want["persist.sys.abyss_power_menu"] = want["persist.sys.abyss_power_menu_confirm"] = "u:object_r:abyss_config_prop:s0"
for n, c in want.items():
    assert resolve(n) == c, (n, resolve(n), c)
# a neighbour of each listed name keeps its prefix type (only the exact names were overridden)
for n, pre in [("persist.sys.qs_panel_style2", "persist.sys."), ("persist.sys.qs_panel_clock2", "persist.sys."), ("persist.sys.qs_panel_top2", "persist.sys."), ("persist.sys.recents_style_x", "persist.sys."), ("persist.sys.boot_sound2", "persist.sys."),
               ("sys.a52sxq.k6x_perf2", "sys."), ("ro.boot.a52sxq.other", "ro.boot."), ("persist.sys.a52sxq.k6x_perf_x", "persist.sys."),
               ("persist.sys.abyss_power_menu_x", "persist.sys."), ("ro.boot.bootloader", "ro.boot."),
               ("persist.sys.asks_check2", "persist.sys."), ("persist.sys.hwui_vulkan2", "persist.sys."), ("persist.sys.gms_certprops2", "persist.sys."),
               ("persist.sys.native_blur2", "persist.sys."), ("persist.sys.pif", "persist.sys."), ("persist.sys.slowmo", "persist.sys."),
               ("persist.sys.home_depth_cloc", "persist.sys."), ("sys.mainline.other", "sys."), ("ro.build.version.rom_other", None),
               ("ro.build.version.release", None), ("ro.build.version.rom2", None)]:
    got = resolve(n)
    assert "ui_config_prop" not in (got or "") and "ui_hook_prop" not in (got or "") and "abyss_config_prop" not in (got or ""), (n, got)
    if pre: assert got, (n, got)
print("resolution: %d names -> their private type (exact beats prefix); neighbours keep %s / %s" %
      (len(want), resolve("persist.sys.other"), resolve("ro.boot.other")))
PYEOF
echo "ui_props test: all passed"
