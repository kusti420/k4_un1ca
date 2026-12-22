# Abyss SELinux policy (ported from IchthysOS device/samsung/sm7325-common/abyss/sepolicy). Sourced by customize.sh.
#
# Adds the domains abyssd, abyss_net (abyssd --net-helper) and abyss_btd, their exec/socket/data/property types, the
# entry app's rules, and the file/property contexts. Same mechanism as adreno_driver / kernel_feature_check: CIL is
# appended to /system/etc/selinux/plat_sepolicy.cil, contexts to plat_file_contexts / plat_property_contexts. The
# phone has no precompiled policy (stock vendor ships none, sepolicy_tighten removes the odm one), so init compiles
# plat + mapping + system_ext + product + vendor CIL at every boot: a rule naming a missing type would stop the boot.
# Every type and attribute the CIL names is therefore checked first, and scripts/internal/check_sepolicy.sh compiles
# the result at the end of make_rom.
#
# The executables must carry these labels in the image (customize.sh, SET_METADATA):
#   system/system_ext/bin/abyssd      u:object_r:abyssd_exec:s0
#   system/system_ext/bin/abyss-btd   u:object_r:abyss_btd_exec:s0
#
# ABYSS_ENTRY_DOMAINS: the domain(s) the entry app org.ichthys.abyss runs in. Default system_app
# (android:sharedUserId="android.uid.system" + signed with the ROM platform key, as on IchthysOS). An app without the
# shared uid would be platform_app_36 / platform_app (platform key) or priv_app (any other key in priv-app).
ABYSS_SE="${MODPATH:-$SRC_DIR/target/a52sxq/patches/abyss}/sepolicy"
ABYSS_CIL="$WORK_DIR/system/system/etc/selinux/plat_sepolicy.cil"
ABYSS_VCIL="$WORK_DIR/vendor/etc/selinux/vendor_sepolicy.cil"
ABYSS_FC="$WORK_DIR/system/system/etc/selinux/plat_file_contexts"
ABYSS_PC="$WORK_DIR/system/system/etc/selinux/plat_property_contexts"
ABYSS_ENTRY_DOMAINS="${ABYSS_ENTRY_DOMAINS:-system_app}"

for f in "$ABYSS_CIL" "$ABYSS_VCIL" "$ABYSS_FC" "$ABYSS_PC"; do
    [ -f "$f" ] || ABORT "abyss: ${f//$WORK_DIR/} not found"
done
for f in abyss.cil abyss_entry.cil abyss_vendor_rules.txt file_contexts property_contexts; do
    [ -s "$ABYSS_SE/$f" ] || ABORT "abyss: sepolicy/$f missing"
done

if ! grep -q -x -F "(type abyssd)" "$ABYSS_CIL"; then
    grep -q "abyss" "$ABYSS_CIL" && ABORT "abyss: plat_sepolicy.cil already mentions abyss without the abyssd type"
    ABYSS_TMP="$(mktemp)"
    {
        echo "; Abyss (target/a52sxq/patches/abyss/sepolicy)"
        cat "$ABYSS_SE/abyss.cil"
        for d in $ABYSS_ENTRY_DOMAINS; do
            echo "; entry app as $d"
            sed "s/@DOMAIN@/$d/g" "$ABYSS_SE/abyss_entry.cil"
        done
    } > "$ABYSS_TMP"

    # Every name in the 2nd/3rd place of a rule and every attribute that gets new members must be declared: by the
    # platform policy, or by abyss.cil itself.
    ABYSS_OWN="$(sed -n "s/^(type \([a-z_]*\))$/\1/p" "$ABYSS_TMP")"
    for t in $(grep -E "^\((allow|dontaudit|typetransition) " "$ABYSS_TMP" | cut -d " " -f 2,3 | tr " " "\n" | sort -u); do
        [ "$t" = "self" ] && continue
        grep -q -x -F "$t" <<< "$ABYSS_OWN" && continue
        grep -q -x -F -e "(type $t)" -e "(typeattribute $t)" "$ABYSS_CIL" || \
            ABORT "abyss: type $t not in plat_sepolicy.cil, review sepolicy/abyss.cil"
    done
    for t in $(sed -n "s/^(typeattributeset \([a-z_]*\) .*/\1/p" "$ABYSS_TMP" | sort -u); do
        grep -q -x -F "(typeattribute $t)" "$ABYSS_CIL" || \
            ABORT "abyss: attribute $t not in plat_sepolicy.cil, review sepolicy/abyss.cil"
    done

    # Rules on the stock vendor's own types: see sepolicy/abyss_vendor_rules.txt.
    while read -r KIND RULE; do
        case "$KIND" in
            required|optional) ;;
            *) continue ;;
        esac
        t="$(cut -d " " -f 3 <<< "$RULE")"
        if grep -q -x -F "(type $t)" "$ABYSS_VCIL"; then
            echo "$RULE" >> "$ABYSS_TMP"
        elif [ "$KIND" = "required" ]; then
            rm -f "$ABYSS_TMP"
            ABORT "abyss: vendor type $t not in vendor_sepolicy.cil, review sepolicy/abyss_vendor_rules.txt"
        else
            LOG "  (vendor type $t not in this vendor policy, rule skipped)"
        fi
    done < "$ABYSS_SE/abyss_vendor_rules.txt"

    grep -q -E "abyss" "$ABYSS_FC" && ABORT "abyss: plat_file_contexts already mentions abyss"
    grep -q -E "^(persist|sys)\.abyss\." "$ABYSS_PC" && ABORT "abyss: sys.abyss. already in plat_property_contexts"

    # Other patches (adreno_driver, kernel_feature_check, ...) extend the platform's attribute sets in place and insist
    # on exactly one "(typeattributeset <attr> (" line per attribute. So where the platform has exactly one such line,
    # our members are merged into it; our own statement is kept only for attributes with none or several.
    python3 - "$ABYSS_CIL" "$ABYSS_TMP" << 'PYEOF' || ABORT "abyss: failed to merge attribute sets into plat_sepolicy.cil"
import re, sys
cil, tmp = sys.argv[1], sys.argv[2]
plat = open(cil).read()
out = []
for line in open(tmp).read().split("\n"):
    m = re.fullmatch(r"\(typeattributeset (\w+) \(([\w ]+)\)\)", line)
    if m:
        head = "(typeattributeset %s (" % m.group(1)
        if len(re.findall("^" + re.escape(head), plat, re.M)) == 1:
            plat = re.sub("^" + re.escape(head), head + m.group(2) + " ", plat, count=1, flags=re.M)
            continue
    out.append(line)
open(cil, "w").write(plat)
open(tmp, "w").write("\n".join(out))
PYEOF
    [ -z "$(tail -c 1 "$ABYSS_CIL")" ] || echo >> "$ABYSS_CIL"
    cat "$ABYSS_TMP" >> "$ABYSS_CIL"
    rm -f "$ABYSS_TMP"
    [ -z "$(tail -c 1 "$ABYSS_FC")" ] || echo >> "$ABYSS_FC"
    cat "$ABYSS_SE/file_contexts" >> "$ABYSS_FC"
    [ -z "$(tail -c 1 "$ABYSS_PC")" ] || echo >> "$ABYSS_PC"
    cat "$ABYSS_SE/property_contexts" >> "$ABYSS_PC"
fi

grep -q -x -F "(allow abyssd abyssd_exec (file (read getattr map execute open entrypoint)))" "$ABYSS_CIL" && \
    grep -q -x -F "(allow abyssd vendor_proc_audiod (file (ioctl read getattr lock map open watch watch_reads)))" "$ABYSS_CIL" || \
    ABORT "abyss: rules missing from plat_sepolicy.cil"
for d in $ABYSS_ENTRY_DOMAINS; do
    grep -q -x -F "(allow $d abyss_prop (property_service (set)))" "$ABYSS_CIL" || \
        ABORT "abyss: entry app rules for $d missing from plat_sepolicy.cil"
done
# A partial build can already have the pre-lock entry rules. Upgrade only
# that exact declaration and reject missing, duplicate or changed permissions.
python3 - "$ABYSS_CIL" "$ABYSS_ENTRY_DOMAINS" <<'PYEOF' || ABORT "abyss: unexpected module lock policy"
from pathlib import Path
import re, sys
path = Path(sys.argv[1])
original = policy = path.read_text()
for domain in sys.argv[2].split():
    head = f"(allow {domain} abyss_data_file (file ("
    old = head + "read write create getattr setattr unlink rename open)))"
    current = old[:-3] + " lock)))"
    pattern = r"^\s*\(allow\s+" + re.escape(domain) + r"\s+abyss_data_file\s+\(file\b"
    if len(re.findall(pattern, policy, re.M)) != 1:
        sys.exit(f"missing or duplicate abyss_data_file rule for {domain}")
    if old in policy.splitlines():
        policy = policy.replace(old, current, 1)
    if current not in policy.splitlines():
        sys.exit(f"unexpected abyss_data_file rule for {domain}")
if policy != original:
    path.write_text(policy)
PYEOF
grep -q "^/data/misc/abyss" "$ABYSS_FC" || ABORT "abyss: plat_file_contexts entries missing"
grep -q "^sys\.abyss\.request " "$ABYSS_PC" || ABORT "abyss: plat_property_contexts entries missing"
# A previous build may already have the CIL rules but lack the two stopped states.
# Upgrade only the shipped legacy declaration. Never guess at a conflicting type.
[ "$(grep -Ec '^sys[.]abyss[.]leave_stage[[:space:]]' "$ABYSS_PC")" = 1 ] || ABORT "abyss: missing or duplicate sys.abyss.leave_stage"
if grep -Eq '^sys[.]abyss[.]leave_stage +u:object_r:abyss_state_prop:s0 exact enum display framework$' "$ABYSS_PC"; then
    sed -i '/^sys[.]abyss[.]leave_stage /s/enum display framework$/enum stopped-enter stopped-leave display framework/' "$ABYSS_PC" || \
        ABORT "abyss: cannot upgrade sys.abyss.leave_stage"
fi
grep -Eq '^sys[.]abyss[.]leave_stage +u:object_r:abyss_state_prop:s0 exact enum stopped-enter stopped-leave display framework$' "$ABYSS_PC" || \
    ABORT "abyss: unexpected sys.abyss.leave_stage declaration"
# Older partial builds have only the writable sys.abyss. prefix for this flag.
if ! grep -Eq '^sys[.]abyss[.]restore_cass[[:space:]]' "$ABYSS_PC"; then
    grep '^sys[.]abyss[.]restore_cass ' "$ABYSS_SE/property_contexts" >> "$ABYSS_PC" || ABORT "abyss: cannot add restore_cass"
fi
[ "$(grep -Ec '^sys[.]abyss[.]restore_cass[[:space:]]' "$ABYSS_PC")" = 1 ] &&
    grep -Eq '^sys[.]abyss[.]restore_cass +u:object_r:abyss_state_prop:s0 exact bool$' "$ABYSS_PC" ||
    ABORT "abyss: invalid or duplicate sys.abyss.restore_cass"
# Do not install the new rc against stale partial policy or let the writable
# sys.abyss. prefix cover the init rollback values.
python3 - "$ABYSS_CIL" "$ABYSS_PC" "$ABYSS_SE" <<'PYEOF' || ABORT "abyss: wake policy incomplete or changed, restage clean policy"
import sys
from pathlib import Path
cil, pc, source = map(Path, sys.argv[1:])
rules = cil.read_text().splitlines()
for line in (source / "abyss.cil").read_text().splitlines():
    if "abyss_wake" not in line or not line.startswith("("):
        continue
    if line.startswith("(typeattributeset "):
        _, attr, members = line.split(" ", 2)
        member = members.rstrip(")").split()[-1]
        head = "(typeattributeset " + attr + " ("
        if sum(r[len(head):].rstrip(")").split().count(member) for r in rules if r.startswith(head)) != 1:
            sys.exit("missing wake attribute " + attr)
    elif rules.count(line) != 1:
        sys.exit("missing or duplicate " + line)
if rules.count("(allow abyss_wake sysfs_ss_writable (file (read getattr open)))") != 1:
    sys.exit("invalid wake reader rule")
expected = [s for s in (source / "property_contexts").read_text().splitlines() if s.startswith("sys.abyss.volkey_")]
actual = [s for s in pc.read_text().splitlines() if s.strip().startswith("sys.abyss.volkey_")]
if len(expected) != 2 or sorted(expected) != sorted(actual):
    sys.exit("invalid wake property contexts")
PYEOF
LOG "- Abyss SELinux policy added (abyssd, abyss_net, abyss_btd; entry app as $ABYSS_ENTRY_DOMAINS)"
unset ABYSS_SE ABYSS_CIL ABYSS_VCIL ABYSS_FC ABYSS_PC ABYSS_ENTRY_DOMAINS ABYSS_TMP ABYSS_OWN KIND RULE d f t
