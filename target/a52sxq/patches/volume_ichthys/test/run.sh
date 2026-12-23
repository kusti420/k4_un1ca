#!/usr/bin/env bash
# Host test of volume_ichthys (no make_rom, no phone). Nothing here is shipped.
#   1. Build order: qs_ichthys_style/customize.sh, then this customize.sh, on a copy of a FRESH decode of One UI 9's
#      SystemUI (apply_modules.sh runs the target patches in LC_ALL=C order, qs_ichthys_style first; it adds a dex of
#      its own, so this helper goes into the one after it). qs_ichthys_style's last line sources services/services.sh,
#      which patches services.jar only (no SystemUI dex, no numbering): the copy run here has that line stubbed out.
#      Checked: the three hook sites, the helper dex (exactly src/build.sh's output, the next free smali_classesN),
#      the switch overlay (the sentinel only), metadata, the preload allowlist, SystemUI resources untouched, the
#      hooked dex and the helper dex assemble (smali: also the 64K reference limit), no ROM names in the helper, every
#      SystemUI / framework member the helper links against exists, a second run changes nothing.
#   2. Anchors: customize.sh ABORTs on a SystemUI that no longer matches (each hook site, the controller API, the
#      stubbed members, the sentinel) and writes nothing.
#   3. The helper: src/build.sh reproduces smali/; src/test/run.sh (host unit tests of the ported logic).
#   4. settings.sh (unchanged switch carrier): row, strings, controller, idempotent; settings/build.sh reproduces the
#      controller. post_mods.sh sources it unless the patch is disabled.
# Usage: [OUT=<MonsterROM out dir>] [SUI=<fresh decoded SystemUI.apk dir>] [SECSETTINGS=<decoded SecSettings.apk dir>]
#        [FRAMEWORK=<decoded framework.jar dir>] [TEST_TMP=<dir for a ~1 GB scratch copy>] run.sh
set -uo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
MOD="$(cd "$HERE/.." && pwd)"
SRC_DIR="$(cd "$MOD/../../../.." && pwd)"
OUT="${OUT:-$SRC_DIR/out}"
SUI="${SUI:-/mnt/B1/OneUi9/scratch/oneui7_sysui/SystemUI9}"
SECSETTINGS="${SECSETTINGS:-$OUT/target/a52sxq/apktool/system/priv-app/SecSettings/SecSettings.apk}"
FRAMEWORK="${FRAMEWORK:-$OUT/target/a52sxq/apktool/system/framework/framework.jar}"
APKTOOL_JAR="$OUT/tools/bin/apktool.jar"
QS="$SRC_DIR/target/a52sxq/patches/qs_ichthys_style"
for need in "$SUI/res/values/public.xml" "$SECSETTINGS/res/values/strings.xml" "$FRAMEWORK/smali" "$APKTOOL_JAR" "$QS/customize.sh"; do
    [ -e "$need" ] || { echo "missing $need (set OUT / SUI / SECSETTINGS / FRAMEWORK)"; exit 2; }
done
if grep -q -e "# qs_ichthys_style" -e "# volume_ichthys" "$SUI"/smali*/com/android/systemui/volume/SamsungVolumeDialogImpl*.smali \
        "$SUI"/smali*/com/android/systemui/samsung/quicksetting/SecQSPanelCompose.smali 2> /dev/null; then
    echo "$SUI holds hooks of an earlier build: decode a fresh SystemUI"; exit 2
fi
T="$(mktemp -d -p "${TEST_TMP:-${TMPDIR:-/tmp}}")"
trap 'rm -rf "$T"' EXIT
PASS=0; FAIL=0; CASE=""
ok() { PASS=$((PASS + 1)); }
bad() { FAIL=$((FAIL + 1)); echo "FAIL [$CASE]: $*"; }
eq() { [ "$2" = "$3" ] && ok || bad "$1: expected '$3', got '$2'"; }
has() { grep -qF -- "$2" "$3" && ok || bad "$1: '$2' not in ${3#"$T"/}"; }
sums() { (cd "$1" && find . -type f -exec sha256sum {} + | sort -k2); }

# One run of a patch script with the pipeline helpers it uses; ABORT ends the subshell with 1.
# run_script <apktool dir> <work dir> <script> -> output in $T/log, status returned
run_script() {
    (
        export SRC_DIR APKTOOL_DIR="$1" WORK_DIR="$2" MODPATH="$(dirname "$3")"
        LOG() { echo "$@"; }
        ABORT() { echo "ABORT: $*"; exit 1; }
        EVAL() { eval "$1"; }
        SET_METADATA() { echo "SET_METADATA $*"; }
        DECODE_APK() { [ -d "$APKTOOL_DIR/$1/${2//system\/}" ]; }
        GET_PROP() { case "$2" in ro.build.version.incremental) echo S948BXXS4BZIG;; ro.build.version.sdk) echo 37;; ro.build.version.release) echo 17;; esac; }
        # shellcheck source=/dev/null
        source "$3"
    ) > "$T/log" 2>&1
}
mk_work() {   # <dir>
    mkdir -p "$1/system/system/etc/sysconfig"
    printf '<?xml version="1.0" encoding="utf-8"?>\n<config>\n    <allowed-system-preload package="com.example.present"/>\n</config>\n' \
        > "$1/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
}
# SecSettings: only what settings.sh reads, at the decoded tree's own paths, plus the UN1CA settings mod's UI page
mk_settings() {   # <dir>
    local d="$1/system/priv-app/SecSettings/SecSettings.apk" s rel
    mkdir -p "$d/res/values" "$d/res/xml"
    for s in "$SECSETTINGS"/smali*; do mkdir -p "$d/$(basename "$s")"; done
    for rel in com/android/settings/core/TogglePreferenceController com/android/settingslib/core/AbstractPreferenceController; do
        for s in "$SECSETTINGS"/smali*/"$rel.smali"; do
            [ -f "$s" ] || { echo "SecSettings has no $rel"; exit 2; }
            mkdir -p "$(dirname "$d/${s#"$SECSETTINGS"/}")"; cp "$s" "$d/${s#"$SECSETTINGS"/}"
        done
    done
    # $SECSETTINGS is usually the tree of an earlier build, which holds the strings that build's fragments added
    grep -v '<string name="sec_ext_oneui[678]_' "$SECSETTINGS/res/values/strings.xml" > "$d/res/values/strings.xml"
    cp "$SRC_DIR/unica/mods/settings/SecSettings.apk/res/xml/sec_ext_ui_settings.xml" "$d/res/xml/"
    cp -r "$SRC_DIR/unica/mods/settings/SecSettings.apk"/smali* "$d/"
}
# qs_ichthys_style/customize.sh without its services.jar part (see 1. above)
sed 's|^source "$SRC_DIR/target/a52sxq/patches/qs_ichthys_style/services/services.sh"$|: services.sh not run here|' \
    "$QS/customize.sh" > "$T/qs_customize.sh"
[ "$(grep -c '^: services.sh not run here$' "$T/qs_customize.sh")" = 1 ] || { echo "qs_ichthys_style/customize.sh: services.sh line moved"; exit 2; }

HELPER="com/android/systemui/volume/oneui"
H="Lcom/android/systemui/volume/oneui/OneUiVolume;"
SVDI_REL="com/android/systemui/volume/SamsungVolumeDialogImpl"
# method <file> <signature> -> the method's text
method() { awk -v sig="$2" 'index($0, ".method ") == 1 && substr($0, length($0) - length(sig) + 1) == sig {p = 1} p {print} p && /^\.end method/ {exit}' "$1"; }

# ---- 1. build order: qs_ichthys_style, then volume_ichthys ----------------------------------------------------------
CASE="build order"
A="$T/apktool"; W="$T/work"
D="$A/system_ext/priv-app/SystemUI/SystemUI.apk"
mkdir -p "$A/system_ext/priv-app/SystemUI"; mk_work "$W"
cp -r "$SUI" "$D"
NDEX0="$(ls -d "$D"/smali_classes* | wc -l)"
RES0="$(cd "$D" && find res AndroidManifest.xml -type f -exec sha256sum {} + | sort -k2)"
run_script "$A" "$W" "$T/qs_customize.sh"; eq "qs_ichthys_style/customize.sh status" "$?" "0"
[ "$FAIL" = 0 ] || tail -20 "$T/log"
NDEX1="$(ls -d "$D"/smali_classes* | wc -l)"
RES1="$(cd "$D" && find res AndroidManifest.xml -type f -exec sha256sum {} + | sort -k2)"
run_script "$A" "$W" "$MOD/customize.sh"; eq "customize.sh status" "$?" "0"
[ "$FAIL" = 0 ] || tail -20 "$T/log"
cp "$T/log" "$T/log1"
eq "SystemUI resources untouched by this patch" "$(cd "$D" && find res AndroidManifest.xml -type f -exec sha256sum {} + | sort -k2)" "$RES1"
[ "$NDEX1" -gt "$NDEX0" ] && ok || bad "qs_ichthys_style added no dex (numbering assumption of this test)"
HDEX="$D/smali_classes$((NDEX1 + 2))"
eq "helper in the next free dex after qs_ichthys_style's" "$(ls -d "$D"/smali*/$HELPER)" "$HDEX/$HELPER"
eq "that dex holds the helper only" "$(cd "$HDEX" && find . -type f -not -path "./$HELPER/*" | wc -l)" "0"
diff -r "$HDEX/$HELPER" "$MOD/smali/$HELPER" > /dev/null && ok || bad "installed helper is not smali/"
eq "smali/ holds the helper package only" "$(cd "$MOD/smali" && find . -type f -not -path "./$HELPER/*" | wc -l)" "0"
SVDI="$(ls "$D"/smali*/$SVDI_REL.smali)"; CB="$(ls "$D"/smali*/$SVDI_REL\$callbacks\$1.smali)"
eq "init: hook right after One UI's addCallback, before getState" \
    "$(method "$SVDI" 'init(ILcom/android/systemui/plugins/VolumeDialog$Callback;)V' | grep -v '^$' | grep -A3 'VolumeDialogController;->addCallback(' | sed 's/^ *//' | tr '\n' '|')" \
    "invoke-interface {p2, v0, p1}, Lcom/android/systemui/plugins/VolumeDialogController;->addCallback(Lcom/android/systemui/plugins/VolumeDialogController\$Callbacks;Landroid/os/Handler;)V|# volume_ichthys: the IchthysOS volume dialog|invoke-static {p0}, $H->init(Ljava/lang/Object;)V|invoke-interface {p2}, Lcom/android/systemui/plugins/VolumeDialogController;->getState()V|"
eq "init: one hook in the class" "$(grep -c "$H->init(" "$SVDI")" "1"
eq "onShowRequested: the helper decides first" \
    "$(method "$CB" 'onShowRequested(IZI)V' | grep -v '^$' | sed -n 2,9p | sed 's/^ *//' | tr '\n' '|')" \
    ".locals 1|# volume_ichthys: the IchthysOS dialog takes the show (true) or leaves it to One UI|iget-object v0, p0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl\$callbacks\$1;->this\$0:Lcom/android/systemui/volume/SamsungVolumeDialogImpl;|invoke-static {v0, p1, p2, p3}, $H->onShowRequested(Ljava/lang/Object;IZI)Z|move-result v0|if-eqz v0, :volume_ichthys_stock|return-void|:volume_ichthys_stock|"
for sig in 'onPlaySound(IZ)V' 'onPlaySound(IZI)V'; do
    eq "$sig: the helper decides first" \
        "$(method "$CB" "$sig" | grep -v '^$' | sed -n 2,14p | sed 's/^ *//' | tr '\n' '|')" \
        ".locals 2|# volume_ichthys: the volume-key tone follows the IchthysOS dialog|invoke-static {p1, p2}, $H->onPlaySound(IZ)I|move-result v0|if-gez v0, :volume_ichthys_sound|return-void|:volume_ichthys_sound|if-eqz v0, :volume_ichthys_not_key|const/4 p2, 0x1|goto :volume_ichthys_sound_go|:volume_ichthys_not_key|const/4 p2, 0x0|:volume_ichthys_sound_go|"
done
eq "callbacks: three hooks" "$(grep -c "$H->" "$CB")" "3"
eq "no other SystemUI class calls the helper" \
    "$(grep -rl "Lcom/android/systemui/volume/oneui/" "$D"/smali* --include='*.smali' | grep -v "/$HELPER/" | sed "s|$D/smali[^/]*/||" | sort | tr '\n' ' ')" \
    "$SVDI_REL\$callbacks\$1.smali $SVDI_REL.smali "
OV="$A/product/overlay/OneUi6Volume/OneUi6Volume.apk"
overlay_files=(./AndroidManifest.xml ./apktool.yml ./res/values/dimens.xml ./res/values{,-ar,-de,-es,-fr,-ja,-ru,-tr}/strings.xml)
eq "overlay sources" "$(cd "$OV" && find . -type f | LC_ALL=C sort)" "$(printf '%s\n' "${overlay_files[@]}" | LC_ALL=C sort)"
overlay_tree="$(cd "$OV" && find res -mindepth 1 | LC_ALL=C sort)"
[ -d "$OV/original/META-INF" ] && ok || bad "overlay has no original/META-INF"
eq "the sentinel" "$(grep -c '<dimen name="volume_panel_shadow_padding">36.0dp</dimen>' "$OV/res/values/dimens.xml"),$(grep -c '<dimen ' "$OV/res/values/dimens.xml")" "1,1"
has "manifest package" 'package="com.android.systemui.theme.oneui6volume"' "$OV/AndroidManifest.xml"
has "manifest target" '<overlay android:targetPackage="com.android.systemui"/>' "$OV/AndroidManifest.xml"
grep -q 'isStatic\|android:priority' "$OV/AndroidManifest.xml" && bad "the overlay must stay mutable (off by default)" || ok
grep -qi 'ichthys\|k4' "$OV/AndroidManifest.xml" && bad "ROM name in the overlay manifest" || ok
has "sentinel is One UI's 15 dp in SystemUI" '<dimen name="volume_panel_shadow_padding">15.0dp</dimen>' "$D/res/values/dimens.xml"
has "metadata dir" "SET_METADATA product overlay/OneUi6Volume 0 0 755 u:object_r:system_file:s0" "$T/log"
has "metadata apk" "SET_METADATA product overlay/OneUi6Volume/OneUi6Volume.apk 0 0 644 u:object_r:system_file:s0" "$T/log"
AL="$W/system/system/etc/sysconfig/allowed-system-preload-apps.xml"
eq "allowlist entry" "$(grep -c '<allowed-system-preload package="com.android.systemui.theme.oneui6volume"/>' "$AL")" "1"
eq "allowlist still closes once" "$(grep -c '^</config>' "$AL")" "1"
python3 -I -c 'import sys, xml.dom.minidom as m; [m.parse(f) for f in sys.argv[1:]]' "$AL" "$OV/AndroidManifest.xml" "$OV/res/values/dimens.xml" \
    2> "$T/xml.err" && ok || bad "not well-formed: $(cat "$T/xml.err")"
# integrity: no ROM names in shipped class names or strings (dex strings are app-readable)
eq "no ichthys / k4 in the helper" "$(grep -rli -e 'ichthys' -e 'k4' "$HDEX" | wc -l),$(find "$HDEX" -iname '*ichthys*' -o -iname '*k4*' | wc -l)" "0,0"
# the hooked dex and the helper dex assemble (smali fails past 64K method / field references)
HOOKDEX="$(dirname "${SVDI%/$SVDI_REL.smali}/x")"
[ "$(dirname "${CB%/$SVDI_REL\$callbacks\$1.smali}/x")" = "$HOOKDEX" ] && ok || bad "the hooked classes are in two dexes"
for s in "$HOOKDEX" "$HDEX"; do
    java -cp "$APKTOOL_JAR" com.android.tools.smali.smali.Main a -a 34 -j 8 -o "$T/$(basename "$s").dex" "$s" > "$T/asm.log" 2>&1 \
        && [ -s "$T/$(basename "$s").dex" ] && ok || bad "smali $(basename "$s"): $(tail -5 "$T/asm.log")"
done
# every member the helper links against exists (SystemUI after both patches, framework.jar); classes of neither
# (libcore, ...) are counted, not checked: ART's verifier (scripts/internal/verify_dex.py) covers those
python3 -I - "$D" "$FRAMEWORK" "$HDEX/$HELPER" > "$T/link.out" 2>&1 << 'PY'
import glob, os, re, sys
sui, fw, helper = sys.argv[1:4]
own = "Lcom/android/systemui/volume/oneui/"
idx = {}
for root in (sui, fw):
    for d in glob.glob(root + "/smali*"):
        for dp, _, fs in os.walk(d):
            for f in fs:
                if f.endswith(".smali"):
                    idx.setdefault("L" + os.path.relpath(os.path.join(dp, f), d)[:-6] + ";", os.path.join(dp, f))
info = {}
def load(c):
    if c not in info:
        p = idx.get(c)
        if p is None:
            info[c] = None
        else:
            s = open(p).read()
            sup = re.findall(r"^\.super (\S+)$", s, re.M)
            info[c] = (sup + re.findall(r"^\.implements (\S+)$", s, re.M),
                       set(re.findall(r"^\.method [^\n]*?(\S+\(.*)$", s, re.M)),
                       set(re.findall(r"^\.field [^\n]*?(\S+:\S+)(?: = .*)?$", s, re.M)))
    return info[c]
def find(c, member, kind, seen=None):
    """True = found, None = a class of the chain is not here, False = not found anywhere in a complete chain"""
    seen = seen or set()
    if c in seen:
        return False
    seen.add(c)
    i = load(c)
    if i is None:
        return None
    if member in (i[1] if kind == "m" else i[2]):
        return True
    res = False
    for s in i[0]:
        r = find(s, member, kind, seen)
        if r:
            return True
        if r is None:
            res = None
    return res
REF = re.compile(r"(L[^;\s]+;)->([^\s(:]+(?:\([^)]*\)\S+|:\S+))")
bad, checked, external = [], 0, set()
for f in sorted(glob.glob(helper + "/*.smali")):
    for c, m in REF.findall(open(f).read()):
        if c.startswith(own):
            continue
        kind = "m" if "(" in m else "f"
        r = find(c, m, kind)
        if r is None:
            external.add(c)
        elif not r:
            bad.append("%s->%s (%s)" % (c, m, os.path.basename(f)))
        else:
            checked += 1
for b in sorted(set(bad)):
    print("missing " + b)
print("checked %d, external classes %d" % (checked, len(external)))
sys.exit(1 if bad else 0)
PY
[ $? = 0 ] && ok || bad "helper links against members that do not exist: $(grep '^missing' "$T/link.out" | head -20)"
echo "  link check: $(tail -1 "$T/link.out")"
# second run: nothing changes
SUM1="$(sums "$A/product")$(sums "$HOOKDEX")$(sums "$HDEX")$(sums "$W")"
run_script "$A" "$W" "$MOD/customize.sh"; eq "customize.sh again status" "$?" "0"
eq "second run: hooks already present" "$(grep -c 'hooks: .*(already present)' "$T/log")" "1"
eq "second run: overlay already present" "$(grep -c 'sentinel .*(already present)' "$T/log")" "1"
has "second run finds the allowlist entry" "is already an allowed system preload package" "$T/log"
eq "second run changes nothing" "$(sums "$A/product")$(sums "$HOOKDEX")$(sums "$HDEX")$(sums "$W")" "$SUM1"
eq "still one helper dex" "$(ls -d "$D"/smali*/$HELPER | wc -l)" "1"
# an overlay left by the earlier re-skin (same package) is reduced to the sentinel
mkdir -p "$OV/res/values-night" "$OV/res/drawable"; echo '<resources/>' > "$OV/res/values-night/colors.xml"; echo '<x/>' > "$OV/res/drawable/a.xml"
run_script "$A" "$W" "$MOD/customize.sh"; eq "customize.sh over the re-skin's sources" "$?" "0"
eq "re-skin sources removed" "$(cd "$OV" && find res -mindepth 1 | LC_ALL=C sort)" "$overlay_tree"

# ---- 2. anchors -----------------------------------------------------------------------------------------------------
# A small fixture with everything customize.sh reads, taken from the copy above BEFORE this patch ran (the stock
# SystemUI + qs_ichthys_style): the classes it checks, the resource files, every smali_classesN directory.
FIX="$T/fixture"
mkdir -p "$FIX/system_ext/priv-app/SystemUI/SystemUI.apk/res/values"
F="$FIX/system_ext/priv-app/SystemUI/SystemUI.apk"
for s in "$SUI"/smali "$SUI"/smali_classes*; do mkdir -p "$F/$(basename "$s")"; done
for i in $(seq $((NDEX0 + 2)) $((NDEX1 + 1))); do mkdir -p "$F/smali_classes$i"; touch "$F/smali_classes$i/.qs"; done
for rel in com/android/systemui/plugins/VolumeDialogController 'com/android/systemui/plugins/VolumeDialogController$Callbacks' \
    'com/android/systemui/plugins/VolumeDialogController$State' 'com/android/systemui/plugins/VolumeDialogController$StreamState' \
    "$SVDI_REL" "$SVDI_REL\$callbacks\$1" com/android/systemui/volume/VolumePanelImpl com/android/systemui/volume/store/VolumePanelStore \
    com/samsung/systemui/splugins/volume/VolumeInfraMediator com/samsung/systemui/splugins/volume/VolumePanelState com/android/systemui/volume/UiCombinedState com/android/systemui/BasicRune \
    com/android/systemui/Dependency com/android/systemui/util/SettingsHelper; do
    for s in "$SUI"/smali*/"$rel.smali"; do
        [ -f "$s" ] || { bad "fixture: SystemUI has no $rel"; continue; }
        mkdir -p "$(dirname "$F/${s#"$SUI"/}")"; cp "$s" "$F/${s#"$SUI"/}"
    done
done
cp "$SUI"/res/values/{public,styles,strings}.xml "$F/res/values/"
for r in "$SUI"/res/values*/dimens.xml; do mkdir -p "$F/res/$(basename "$(dirname "$r")")"; cp "$r" "$F/res/$(basename "$(dirname "$r")")/"; done
mk_work "$T/fwork"
run_script "$FIX" "$T/fwork" "$MOD/customize.sh"; eq "fixture: customize.sh passes on the unchanged fixture" "$?" "0"
[ "$FAIL" = 0 ] || tail -5 "$T/log"
rm -rf "$FIX/product"; find "$F" -path "*/$HELPER" -prune -exec rm -rf {} +
for s in "$SUI"/smali*/"$SVDI_REL.smali" "$SUI"/smali*/"$SVDI_REL\$callbacks\$1.smali"; do cp "$s" "$F/${s#"$SUI"/}"; done
mk_work "$T/fwork"
anchor() {   # <name> <file relative to the decoded APK, glob over smali*> <python expression on s>
    CASE="anchor: $1"
    rm -rf "$T/fx"; cp -r "$FIX" "$T/fx"; rm -rf "$T/fw"; cp -r "$T/fwork" "$T/fw"
    local f
    f="$(ls "$T/fx/system_ext/priv-app/SystemUI/SystemUI.apk"/$2 2>/dev/null | head -1)"
    [ -f "$f" ] || { bad "fixture has no $2"; return; }
    python3 -I -c 'import sys
p = sys.argv[1]; s = open(p).read(); t = eval(sys.argv[2])
assert t != s, "mutation did not apply"
open(p, "w").write(t)' "$f" "$3" || { bad "mutation failed"; return; }
    local before; before="$(sums "$T/fx")$(sums "$T/fw")"
    run_script "$T/fx" "$T/fw" "$MOD/customize.sh"; eq "status" "$?" "1"
    has "ABORT" "ABORT: volume_ichthys" "$T/log"
    eq "nothing written" "$(sums "$T/fx")$(sums "$T/fw")" "$before"
}
anchor "init: addCallback" "smali*/$SVDI_REL.smali" 's.replace("VolumeDialogController;->addCallback(", "VolumeDialogController;->addCallbackX(", 1)'
anchor "init: p0 reassigned before the hook" "smali*/$SVDI_REL.smali" 's.replace("    new-instance p1, Landroid/os/Handler;\n", "    move-object p0, p1\n\n    new-instance p1, Landroid/os/Handler;\n", 1)'
anchor "init: p2 not the controller" "smali*/$SVDI_REL.smali" 's.replace("iget-object p2, p0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl;->volumeController:", "iget-object v3, p0, Lcom/android/systemui/volume/SamsungVolumeDialogImpl;->volumeController:", 1)'
anchor "onShowRequested registers" "smali*/$SVDI_REL\$callbacks\$1.smali" '__import__("re").sub(r"(onShowRequested\(IZI\)V\n    \.locals )0", r"\g<1>1", s)'
anchor "onShowRequested: no ACTION_PANEL_SHOW" "smali*/$SVDI_REL\$callbacks\$1.smali" 's.replace("->ACTION_PANEL_SHOW:", "->ACTION_PANEL_SHOWX:")'
anchor "onPlaySound(IZ) registers" "smali*/$SVDI_REL\$callbacks\$1.smali" 's.replace("onPlaySound(IZ)V\n    .locals 2", "onPlaySound(IZ)V\n    .locals 3", 1)'
anchor "onPlaySound(IZI) without isFromKey" "smali*/$SVDI_REL\$callbacks\$1.smali" 's[:s.index("onPlaySound(IZI)V")] + s[s.index("onPlaySound(IZI)V"):].replace("->isFromKey(Z)", "->isFromKeyX(Z)", 1)'
anchor "half hooked (an older run)" "smali*/$SVDI_REL.smali" 's.replace("    invoke-interface {p2}, Lcom/android/systemui/plugins/VolumeDialogController;->getState()V\n", "    # volume_ichthys\n    invoke-interface {p2}, Lcom/android/systemui/plugins/VolumeDialogController;->getState()V\n", 1)'
anchor "controller: setStreamVolume" "smali*/com/android/systemui/plugins/VolumeDialogController.smali" 's.replace("setStreamVolume(IIZ)V", "setStreamVolume(IIIZ)V")'
anchor "Callbacks: a new abstract method" "smali*/com/android/systemui/plugins/VolumeDialogController\$Callbacks.smali" 's.replace(".method public abstract onScreenOff()V\n", ".method public abstract onScreenOff()V\n.end method\n\n.method public abstract onNewThing()V\n", 1)'
anchor "TV volume sync" "smali*/com/samsung/systemui/splugins/volume/VolumeInfraMediator.smali" 's.replace("isSupportTvVolumeSync()Z", "isSupportTvVolumeSyncX()Z")'
anchor "State: zenMode" "smali*/com/android/systemui/plugins/VolumeDialogController\$State.smali" 's.replace("\n.field public zenMode:I\n", "\n.field public zenModeX:I\n")'
anchor "StreamState: level" "smali*/com/android/systemui/plugins/VolumeDialogController\$StreamState.smali" 's.replace("\n.field public level:I\n", "\n.field public levelX:I\n")'
anchor "VolumePanelState.isAnimating" "smali*/com/samsung/systemui/splugins/volume/VolumePanelState.smali" 's.replace("isAnimating()Z", "isAnimatingX()Z")'
anchor "BasicRune.VOLUME_PARTIAL_BLUR" "smali*/com/android/systemui/BasicRune.smali" 's.replace("VOLUME_PARTIAL_BLUR:Z", "VOLUME_PARTIAL_BLURX:Z")'
anchor "SettingsHelper.isReduceTransparencyEnabled" "smali*/com/android/systemui/util/SettingsHelper.smali" 's.replace("isReduceTransparencyEnabled()Z", "isReduceTransparencyEnabledX()Z")'
anchor "sentinel: other stock value" "res/values/dimens.xml" 's.replace("<dimen name=\"volume_panel_shadow_padding\">15.0dp</dimen>", "<dimen name=\"volume_panel_shadow_padding\">16.0dp</dimen>")'
CASE="anchor: sentinel in a second configuration"
rm -rf "$T/fx"; cp -r "$FIX" "$T/fx"; rm -rf "$T/fw"; cp -r "$T/fwork" "$T/fw"
mkdir -p "$T/fx/system_ext/priv-app/SystemUI/SystemUI.apk/res/values-sw9999dp"
printf '<?xml version="1.0" encoding="utf-8"?>\n<resources>\n    <dimen name="volume_panel_shadow_padding">20.0dp</dimen>\n</resources>\n' \
    > "$T/fx/system_ext/priv-app/SystemUI/SystemUI.apk/res/values-sw9999dp/dimens.xml"
BEFORE="$(sums "$T/fx")$(sums "$T/fw")"
run_script "$T/fx" "$T/fw" "$MOD/customize.sh"; eq "status" "$?" "1"
eq "nothing written" "$(sums "$T/fx")$(sums "$T/fw")" "$BEFORE"
CASE="anchor: sentinel referenced by a layout"
rm -rf "$T/fx"; cp -r "$FIX" "$T/fx"; rm -rf "$T/fw"; cp -r "$T/fwork" "$T/fw"
mkdir -p "$T/fx/system_ext/priv-app/SystemUI/SystemUI.apk/res/layout"
printf '<View xmlns:android="http://schemas.android.com/apk/res/android" android:padding="@dimen/volume_panel_shadow_padding"/>\n' \
    > "$T/fx/system_ext/priv-app/SystemUI/SystemUI.apk/res/layout/x.xml"
BEFORE="$(sums "$T/fx")$(sums "$T/fw")"
run_script "$T/fx" "$T/fw" "$MOD/customize.sh"; eq "status" "$?" "1"
eq "nothing written" "$(sums "$T/fx")$(sums "$T/fw")" "$BEFORE"

# ---- 3. the helper --------------------------------------------------------------------------------------------------
CASE="helper"
APKTOOL_JAR="$APKTOOL_JAR" OUT_SMALI="$T/helper_smali" bash "$MOD/src/build.sh" > "$T/helper_build.log" 2>&1 \
    && ok || bad "src/build.sh: $(tail -5 "$T/helper_build.log")"
diff -r "$T/helper_smali" "$MOD/smali" > "$T/helper.diff" && ok || bad "smali/ is not what src/ builds (run src/build.sh): $(head -5 "$T/helper.diff")"
bash "$MOD/src/test/run.sh" > "$T/unit.log" 2>&1 && ok || bad "src/test/run.sh: $(tail -15 "$T/unit.log")"
echo "  unit tests: $(tail -1 "$T/unit.log")"

# ---- 4. settings.sh -------------------------------------------------------------------------------------------------
CASE="settings"
A="$T/sapktool"; mk_settings "$A"; mkdir -p "$A/product/overlay/OneUi6Volume/OneUi6Volume.apk"
S="$A/system/priv-app/SecSettings/SecSettings.apk"
cp -r "$S" "$T/settings_before"
run_script "$A" "$W" "$MOD/settings.sh"; eq "settings.sh status" "$?" "0"
[ "$FAIL" = 0 ] || tail -5 "$T/log"
X="$S/res/xml/sec_ext_ui_settings.xml"
P="com.samsung.android.settings.extended.ui"
UI="com/samsung/android/settings/extended/ui"
eq "one row" "$(grep -c 'android:key="sec_ext_oneui6_volume"' "$X")" "1"
has "row controller" "settings:controller=\"$P.OneUi6VolumeController\"" "$X"
eq "the row is the last one of the page" "$(grep -o 'android:key="[^"]*"' "$X" | tail -1)" 'android:key="sec_ext_oneui6_volume"'
eq "the page gained exactly one line" "$(diff "$T/settings_before/res/xml/sec_ext_ui_settings.xml" "$X" | grep -c '^[<>]')" "1"
eq "strings.xml gained exactly two lines" "$(diff "$T/settings_before/res/values/strings.xml" "$S/res/values/strings.xml" | grep -c '^[<>]')" "2"
LAST="$(ls -d "$S"/smali_classes* | sort -V | tail -1)"
eq "controller installed once, in the last dex" "$(ls "$S"/smali*/$UI/OneUi6VolumeController.smali 2>/dev/null)" "$LAST/$UI/OneUi6VolumeController.smali"
cmp -s "$LAST/$UI/OneUi6VolumeController.smali" "$MOD/settings/OneUi6VolumeController.smali" && ok || bad "installed controller is not settings/"
SUM2="$(sums "$S")"
run_script "$A" "$W" "$MOD/settings.sh"; eq "settings.sh again status" "$?" "0"
eq "second run changes nothing" "$(sums "$S")" "$SUM2"
rm -rf "$A/product"
run_script "$A" "$W" "$MOD/settings.sh"; eq "settings.sh without the overlay sources" "$?" "1"
# the controller calls OwnerOnly: a SecSettings without it would crash the page, so nothing may be installed
CASE="settings without OwnerOnly"
mk_settings "$T/noowner"; mkdir -p "$T/noowner/product/overlay/OneUi6Volume/OneUi6Volume.apk"
find "$T/noowner" -name OwnerOnly.smali -delete
BEFORE="$(sums "$T/noowner")"
run_script "$T/noowner" "$W" "$MOD/settings.sh"; eq "status" "$?" "1"
eq "nothing written" "$(sums "$T/noowner")" "$BEFORE"
CASE="settings"
cp -r "$MOD/settings" "$T/settings_src"
APKTOOL_JAR="$APKTOOL_JAR" SRC_DIR="$SRC_DIR" bash "$T/settings_src/build.sh" > "$T/build.log" 2>&1 && ok || bad "settings/build.sh: $(tail -5 "$T/build.log")"
cmp -s "$T/settings_src/OneUi6VolumeController.smali" "$MOD/settings/OneUi6VolumeController.smali" && ok \
    || bad "settings/OneUi6VolumeController.smali is not what settings/src builds (run settings/build.sh)"
eq "controller names one overlay" "$(grep -o '"com\.android\.systemui\.theme\.[a-z0-9]*"' "$MOD/settings/OneUi6VolumeController.smali" | sort -u | tr '\n' ' ')" \
    '"com.android.systemui.theme.oneui6volume" '
CASE="post_mods"
PM="$SRC_DIR/target/a52sxq/post_mods.sh"
eq "post_mods.sh sources settings.sh once, unless disabled" \
    "$(grep -c 'source "$SRC_DIR/target/a52sxq/patches/volume_ichthys/settings.sh"' "$PM"),$(grep -B2 'patches/volume_ichthys/settings.sh' "$PM" | grep -c 'patches/volume_ichthys/disable')" "1,1"
eq "no reference to the old patch directory" "$(grep -rl 'volume_oneui6_style' "$SRC_DIR/target/a52sxq" --include='*.sh' --include='*.py' | grep -v -c "^$HERE/run.sh$")" "0"

echo "volume_ichthys test: $PASS passed, $FAIL failed"
[ "$FAIL" = 0 ]
