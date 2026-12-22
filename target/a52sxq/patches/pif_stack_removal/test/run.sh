#!/bin/bash
# Host tests for pif_cleanup: bash test/run.sh
H="$(cd "$(dirname "$0")/.." && pwd)"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
pass=0; failn=0
ok() { pass=$((pass + 1)); }
bad() { failn=$((failn + 1)); echo "FAIL [$CASE] $*"; }
eq() { [ "$2" = "$3" ] && ok || bad "$1: got '$2' want '$3'"; }
has() { [ -e "$2" ] && ok || bad "$1: $2 missing"; }
no_() { [ ! -e "$2" ] && ok || bad "$1: $2 still there"; }
prop() { awk -v k="$1" 'index($0, k "=") == 1 { v = substr($0, length(k) + 2) } END { print v }' "$T/props"; }
ADB="$T/root/data/adb"
cat > "$T/ksud" << 'K'
#!/bin/bash
[ "$1 $2" = "module uninstall" ] || exit 2
echo "$3" >> "$PIFC_ROOT/calls"
if [ "$STAGE_DURING" = "$3" ]; then
    new="$PIFC_ROOT/data/adb/modules_update/$3"
    mkdir -p "$new"
    cp "$PIFC_ROOT/data/adb/modules/$3/module.prop" "$new/"
    echo replacement > "$new/user-data"
fi
[ -n "$KSUD_FAIL" ] && exit 1
[ -d "$PIFC_ROOT/data/adb/modules/$3" ] || exit 1
touch "$PIFC_ROOT/data/adb/modules/$3/remove"
K
cat > "$T/settings" << 'S'
#!/bin/bash
echo "$*" >> "$PIFC_ROOT/settings.log"
S
chmod +x "$T/ksud" "$T/settings"
mod() { mkdir -p "$ADB/modules/$1"; printf 'id=%s\nversionCode=%s\n' "$1" "$2" > "$ADB/modules/$1/module.prop"; [ -z "$3" ] || mkdir -p "$ADB/modules/$1/zygisk"; }
fresh() {
    CASE="$1"; rm -rf "$T/root" "$T/props"; mkdir -p "$ADB/.k4_gmscompat"; : > "$T/props"; touch "$ADB/ksud"; chmod +x "$ADB/ksud"
    echo log > "$ADB/.k4_gmscompat.log"
    mod zygisksu 864; mod teesim 73; mod playintegrityfix 490 z
    echo 864 > "$ADB/.k4_gmscompat/zygisksu.ours"; echo 73 > "$ADB/.k4_gmscompat/teesim.ours"; echo 490 > "$ADB/.k4_gmscompat/playintegrityfix.ours"
    mkdir -p "$ADB/teesim"
    cp "$T/seed_config" "$ADB/teesim/config.json"
    cp "$T/seed_overrides" "$ADB/teesim/overrides.json"; cp "$T/seed_pif" "$ADB/pif.prop"; cp "$T/kb_shipped" "$ADB/teesim/keybox.xml"
}
run() { PIFC_ROOT="$T/root" PIFC_PROPFILE="$T/props" PIFC_KSUD="$T/ksud" PIFC_SETTINGS="$T/settings" PIFC_KMSG="$T/kmsg" sh "$H/pif_cleanup"; }
# the seeds as shipped, from git history: 48488c07 is 9.3.97, the last release with pif_stack
for p in "pif.prop seed_pif" "teesim_config.json seed_config" "teesim_overrides.json seed_overrides"; do
    set -- $p; git -C "$H" show "48488c07:target/a52sxq/patches/pif_stack/seed/$1" > "$T/$2" || { echo "cannot get seed $1"; exit 1; }
done
# a stand-in "shipped keybox" with the shipped hash cannot be made; patch the script copy's hash list instead
printf '<AndroidAttestation>shipped</AndroidAttestation>\n' > "$T/kb_shipped"
KBSHA="$(sha256sum "$T/kb_shipped" | cut -d ' ' -f 1)"
sed "s/^SHA_SHIPPED_KEYBOXES=\"/SHA_SHIPPED_KEYBOXES=\"$KBSHA /" "$H/pif_cleanup" > "$T/pif_cleanup"; H2="$H"; H="$T"
# the seed hashes in the script must match the real seeds
for v in "SHA_PIF_PROP seed_pif" "SHA_TEESIM_CONFIG seed_config" "SHA_TEESIM_OVERRIDES seed_overrides"; do
    set -- $v; CASE=hashes; eq "$1" "$(sed -n "s/^$1=//p" "$H2/pif_cleanup")" "$(sha256sum "$T/$2" | cut -d ' ' -f 1)"
done

# ksud removes modules marked "remove" at the next boot
reboot_() { for m in "$ADB"/modules/*; do [ -e "$m/remove" ] && rm -rf "$m"; done; }

fresh "no old stack: nothing happens"
rm -rf "$ADB/.k4_gmscompat"; run
eq status "$(prop sys.pif_cleanup)" none; has "teesim kept" "$ADB/modules/teesim/module.prop"; no_ "no remove" "$ADB/modules/teesim/remove"
no_ "settings untouched" "$T/root/settings.log"

fresh "boot 1 uninstalls, files wait for boot 2 (modules still running)"
mkdir -p "$T/root/data/system/users/0" "$T/root/data/system/users/10"; run
for m in teesim playintegrityfix; do has "$m marked" "$ADB/modules/$m/remove"; done
no_ "zygisksu kept" "$ADB/modules/zygisksu/remove"
eq status "$(prop sys.pif_cleanup)" "pending:teesim,playintegrityfix"
for f in pif.prop teesim/config.json teesim/keybox.xml .k4_gmscompat; do has "$f still there" "$ADB/$f"; done
no_ "Settings keybox import left alone (framework hooks use it again)" "$T/root/settings.log"
grep -q '^persist.sys.gms_certprops=false$' "$T/props" && ok || bad "persist.sys.gms_certprops not reset to the explicit default false"
grep -q '^persist\.[^=]*=$' "$T/props" && bad "an empty persist value was stored" || ok
grep -q '^persist.sys.keystore_compat=' "$T/props" && bad "keybox switch touched" || ok
CASE="boot 1 again (system_server restart re-run): still pending, nothing deleted"; run
eq status "$(prop sys.pif_cleanup)" "pending: teesim still installed, next boot"; has "config still there" "$ADB/teesim/config.json"
CASE="boot 2: modules gone -> files removed, state gone"; reboot_; run
for f in pif.prop teesim/config.json teesim/overrides.json teesim/keybox.xml .k4_gmscompat .k4_gmscompat.log teesim; do no_ "$f" "$ADB/$f"; done
eq status "$(prop sys.pif_cleanup)" "done:teesim,playintegrityfix"
CASE="boot 3: nothing left to do"; run; eq status "$(prop sys.pif_cleanup)" none

fresh "teesim runtime files go with our teesim (boot 2), the user's keybox stays"
echo '{"rewritten":1}' > "$ADB/teesim/config.json"; echo x > "$ADB/teesim/harvest.json"; echo x > "$ADB/teesim/.state"
echo "<AndroidAttestation>mine</AndroidAttestation>" > "$ADB/teesim/keybox.xml"; run
has "harvest still there on boot 1" "$ADB/teesim/harvest.json"
reboot_; run
eq "only the user's keybox left" "$(ls -A "$ADB/teesim")" keybox.xml

fresh "user's own teesim: its runtime files stay"
mod teesim 80; echo x > "$ADB/teesim/harvest.json"; run; reboot_; run
has "harvest kept" "$ADB/teesim/harvest.json"; has "config kept" "$ADB/teesim/config.json"

fresh "LSPosed keeps zygisksu"
mod zygisk_lsposed 7000 z; run
no_ "zygisksu kept" "$ADB/modules/zygisksu/remove"; has "teesim removed" "$ADB/modules/teesim/remove"; has "pif removed" "$ADB/modules/playintegrityfix/remove"
reboot_; run; eq status "$(prop sys.pif_cleanup)" "done:teesim,playintegrityfix"; has "zygisksu still installed" "$ADB/modules/zygisksu/module.prop"

fresh "zygisksu stays even with no other zygisk user"
run
no_ "zygisksu kept" "$ADB/modules/zygisksu/remove"

fresh "user-updated modules stay, with their configs (done in one boot: nothing to wait for)"
mod teesim 80; mod playintegrityfix 500 z; run
no_ "teesim kept" "$ADB/modules/teesim/remove"; no_ "pif kept" "$ADB/modules/playintegrityfix/remove"
no_ "zygisksu kept (user PIF uses zygisk)" "$ADB/modules/zygisksu/remove"
has "teesim config kept" "$ADB/teesim/config.json"; has "keybox kept" "$ADB/teesim/keybox.xml"; has "pif.prop kept" "$ADB/pif.prop"
eq status "$(prop sys.pif_cleanup)" "done"

fresh "user update staged in modules_update: kept"
mkdir -p "$ADB/modules_update/teesim"; printf 'versionCode=80\n' > "$ADB/modules_update/teesim/module.prop"; run
no_ "teesim kept" "$ADB/modules/teesim/remove"; has "staged update kept" "$ADB/modules_update/teesim/module.prop"

fresh "edited configs and a foreign/imported keybox stay"
echo "edited" >> "$ADB/pif.prop"; echo "<AndroidAttestation>mine</AndroidAttestation>" > "$ADB/teesim/keybox.xml"; run; reboot_; run
has "pif.prop kept" "$ADB/pif.prop"; has "own keybox kept" "$ADB/teesim/keybox.xml"; no_ "seeded config gone" "$ADB/teesim/config.json"
has "teesim dir kept" "$ADB/teesim"

fresh "modules the user removed: seeds still cleaned (nothing to uninstall: done in one boot)"
rm -rf "$ADB/modules/teesim" "$ADB/modules/playintegrityfix"; run
no_ "keybox" "$ADB/teesim/keybox.xml"; no_ "pif.prop" "$ADB/pif.prop"; has "zygisksu kept" "$ADB/modules/zygisksu/module.prop"
eq status "$(prop sys.pif_cleanup)" "done"

fresh "ksud failure: nothing deleted, state kept for a retry next boot"
export KSUD_FAIL=1; run; unset KSUD_FAIL
eq status "$(prop sys.pif_cleanup)" retry; has "state kept" "$ADB/.k4_gmscompat/teesim.ours"; has "config kept" "$ADB/teesim/config.json"
CASE="retry succeeds over two boots"; run; reboot_; run; eq status "$(prop sys.pif_cleanup)" "done:teesim,playintegrityfix"; no_ "state gone" "$ADB/.k4_gmscompat"

fresh "no ksud"
rm -f "$ADB/ksud"; PIFC_ROOT="$T/root" PIFC_PROPFILE="$T/props" PIFC_KSUD="$ADB/ksud" PIFC_SETTINGS="$T/settings" PIFC_KMSG="$T/kmsg" sh "$H/pif_cleanup"
eq status "$(prop sys.pif_cleanup)" noksud; has "state kept" "$ADB/.k4_gmscompat"

# Keep the original suite's receipt intact. This separate mandatory suite
# must also finish every assertion before the original receipt can be emitted.
(
pass=0
failn=0
fresh "old module removed, unrelated backups and edits retained outside active paths"
mkdir -p "$ADB/teesim/my backups" "$ADB/.retired-data.previous"
echo previous > "$ADB/.retired-data.previous/note"
echo backup > "$ADB/teesim/my backups/a"
echo hidden > "$ADB/teesim/.notes"
echo edited > "$ADB/teesim/overrides.json"
run
has "backup survives first boot" "$ADB/teesim/my backups/a"
reboot_; run
no_ "old module gone" "$ADB/modules/teesim"
no_ "active data gone" "$ADB/teesim"
eq "previous backup unchanged" "$(cat "$ADB/.retired-data.previous/note")" previous
eq "nested backup" "$(cat "$ADB"/.retired-data.*/"my backups/a" 2>/dev/null)" backup
eq "hidden backup" "$(cat "$ADB"/.retired-data.*/.notes 2>/dev/null)" hidden
eq "edited file" "$(cat "$ADB"/.retired-data.*/overrides.json 2>/dev/null)" edited
run
eq "repeat keeps backup" "$(cat "$ADB"/.retired-data.*/"my backups/a" 2>/dev/null)" backup

fresh "cannot create backup: keep data and retry"
echo original > "$ADB/teesim/notes"
run; reboot_
printf '#!/bin/sh\nexit 1\n' > "$T/mktemp"
chmod +x "$T/mktemp"
PATH="$T:$PATH" run
eq status "$(prop sys.pif_cleanup)" retry
has "retry state" "$ADB/.k4_gmscompat/phase2"
has "file retained" "$ADB/teesim/notes"
run
eq "retry saved data" "$(cat "$ADB"/.retired-data.*/notes 2>/dev/null)" original
no_ "retry complete" "$ADB/.k4_gmscompat"

fresh "interrupted move preserves prior backup and retries remaining files"
echo first > "$ADB/teesim/a"
echo second > "$ADB/teesim/b"
run; reboot_
cat > "$T/mv" <<'STUB'
#!/bin/sh
case "$1" in */b) exit 1 ;; esac
exec /bin/mv "$@"
STUB
chmod +x "$T/mv"
rm -f "$T/mktemp"
PATH="$T:$PATH" run
eq status "$(prop sys.pif_cleanup)" retry
eq "first saved" "$(cat "$ADB"/.retired-data.*/a 2>/dev/null)" first
eq "second retained" "$(cat "$ADB/teesim/b" 2>/dev/null)" second
run
eq "first still saved" "$(cat "$ADB"/.retired-data.*/a 2>/dev/null)" first
eq "second saved" "$(cat "$ADB"/.retired-data.*/b 2>/dev/null)" second
no_ "inactive" "$ADB/teesim"

fresh "linked data directory never traversed"
mv "$ADB/teesim" "$ADB/foreign"
ln -s foreign "$ADB/teesim"
run; reboot_; run
has "foreign seed" "$ADB/foreign/config.json"
no_ "removed module" "$ADB/modules/teesim"
eq status "$(prop sys.pif_cleanup)" "done:teesim,playintegrityfix"

if [ "$pass" != 22 ] || [ "$failn" != 0 ]; then
    echo "FAIL backup preservation suite pass=$pass/22 fail=$failn"
    exit 1
fi
) || exit 1

# Mandatory upgrade cases, preserving the original test receipt below.
(
pass=0
failn=0
stage_both() {
    for id in teesim playintegrityfix; do
        new="$ADB/modules_update/$id"
        mkdir -p "$new"
        cp "$ADB/modules/$id/module.prop" "$new/"
        echo replacement > "$new/user-data"
    done
}
preserved() {
    for id in teesim playintegrityfix; do
        eq "$id staged data" "$(cat "$ADB/modules_update/$id/user-data" 2>/dev/null)" replacement
    done
    has "seed config" "$ADB/teesim/config.json"
    has "seed PIF" "$ADB/pif.prop"
}
for failure in "" 1; do
    fresh "same version staged, fail=$failure"
    stage_both
    KSUD_FAIL="$failure" run
    no_ "no uninstaller called" "$T/root/calls"
    preserved
    eq status "$(prop sys.pif_cleanup)" done
done
fresh "staged between boots"
stage_both
mv "$ADB/modules_update" "$T/waiting"
echo personal > "$ADB/teesim/state"
run; reboot_
mv "$T/waiting" "$ADB/modules_update"
run
preserved
has "runtime data stays in place" "$ADB/teesim/state"
eq status "$(prop sys.pif_cleanup)" done

fresh "staged only, no active directory"
stage_both
rm -rf "$ADB/modules"
run
preserved

for failure in "" 1; do
    fresh "staged during uninstall, fail=$failure"
    STAGE_DURING=teesim KSUD_FAIL="$failure" run
    eq "staged survives operation" "$(cat "$ADB/modules_update/teesim/user-data" 2>/dev/null)" replacement
    if [ -n "$failure" ]; then
        eq status "$(prop sys.pif_cleanup)" retry
        has "state retained" "$ADB/.k4_gmscompat/teesim.ours"
    fi
    run; reboot_; run
    eq "staged survives retry" "$(cat "$ADB/modules_update/teesim/user-data" 2>/dev/null)" replacement
    has "seed still in place" "$ADB/teesim/config.json"
done
for timing in before during; do
    fresh "replacement promoted before retry ($timing)"
    if [ "$timing" = before ]; then
        stage_both
        rm -rf "$ADB/modules_update/playintegrityfix"
        KSUD_FAIL=1 run
    else
        STAGE_DURING=teesim KSUD_FAIL=1 run
    fi
    eq status "$(prop sys.pif_cleanup)" retry
    rm -rf "$ADB/modules/teesim"
    mv "$ADB/modules_update/teesim" "$ADB/modules/"
    run
    no_ "promoted replacement kept" "$ADB/modules/teesim/remove"
    reboot_; run
    eq "active data retained" "$(cat "$ADB/modules/teesim/user-data" 2>/dev/null)" replacement
    has "active config" "$ADB/teesim/config.json"
    no_ "unrelated uninstall retried" "$ADB/modules/playintegrityfix"
done
fresh "same version active metadata newer than ownership"
touch -t 202001010100 "$ADB/.k4_gmscompat/teesim.ours"
run
no_ "newer active replacement kept" "$ADB/modules/teesim/remove"
fresh "replacement promoted between boots"
stage_both
mv "$ADB/modules_update" "$T/waiting"
run; reboot_
mv "$T/waiting/teesim" "$ADB/modules/"
run
has "active replacement" "$ADB/modules/teesim/user-data"
has "active config" "$ADB/teesim/config.json"
eq status "$(prop sys.pif_cleanup)" done:playintegrityfix

fresh "staged replacement with exhausted inodes"
stage_both
mkdir -p "$T/no-inodes"
printf '#!/bin/sh\nexit 1\n' > "$T/no-inodes/mkdir"
chmod +x "$T/no-inodes/mkdir"
rm -rf "$ADB/modules_update/playintegrityfix"
PATH="$T/no-inodes:$PATH" KSUD_FAIL=1 run
has "stale receipt retired" "$ADB/.k4_gmscompat/teesim.replaced"
rm -rf "$ADB/modules/teesim"
mv "$ADB/modules_update/teesim" "$ADB/modules/"
run; reboot_; run
has "promoted data kept" "$ADB/modules/teesim/user-data"
fresh "ambiguous ownership"
echo 7x3 > "$ADB/.k4_gmscompat/teesim.ours"
printf 'id=other\nversionCode=490\n' > "$ADB/modules/playintegrityfix/module.prop"
run
no_ "no uninstall on ambiguous owner" "$T/root/calls"
if [ "$pass" != 47 ] || [ "$failn" != 0 ]; then
    echo "FAIL staged preservation suite pass=$pass/47 fail=$failn"
    exit 1
fi
) || exit 1

echo "pass=$pass fail=$failn"
[ "$failn" = 0 ]
