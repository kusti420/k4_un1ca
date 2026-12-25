# Helpers of the kernel selector (sourced by customize.sh, package.sh and test/run.sh; defines functions only).
#
# kernels.conf: one "[<id>]" block per built-in kernel, "key=value" lines, "#" comments. See kernels.conf.

# KSEL_IDS <conf>: the ids, in file order
KSEL_IDS()
{
    sed -n 's/^\[\([^]]*\)\]$/\1/p' "$1"
}

# KSEL_GET <conf> <id> <key>: the value of key in block [id] (empty if unset)
KSEL_GET()
{
    awk -v id="$2" -v k="$3" '
        /^\[/ { s = ($0 == "[" id "]"); next }
        s && index($0, k "=") == 1 { print substr($0, length(k) + 2); exit }
    ' "$1"
}

# KSEL_ROM_ID <conf>: the id of the entry built from this ROM's own kernel images (source=rom); exactly one
KSEL_ROM_ID()
{
    local id ids=""
    for id in $(KSEL_IDS "$1"); do
        [ "$(KSEL_GET "$1" "$id" source)" = "rom" ] && ids+="${ids:+ }$id"
    done
    [ -n "$ids" ] && [ "${ids// /}" = "$ids" ] || return 1  # build time: the caller says it and the build stops
    echo "$ids"
}

# KSEL_DEFAULT_ID <conf>: the default kernel, whose images the ROM zip itself writes: the entry with default=1, else the
# source=rom one
KSEL_DEFAULT_ID()
{
    local id ids=""
    for id in $(KSEL_IDS "$1"); do
        [ "$(KSEL_GET "$1" "$id" default)" = 1 ] && ids+="${ids:+ }$id"
    done
    [ -n "$ids" ] || { KSEL_ROM_ID "$1"; return; }
    [ "${ids// /}" = "$ids" ] || return 1  # build time: the caller says it and the build stops
    echo "$ids"
}

# KSEL_AK_IMAGES <MODE=ak kernel zip> <image dir> <work dir> <vendor etc dir>: what that zip does on the phone, done to
# <image dir>/{boot,vendor_boot,dtbo}.img in place with the zip's own bin/a52boot (static arm64: run under qemu-aarch64
# on other hosts): the zip's kernel over the ROM's boot ramdisk, its first-stage modules, dtb and command line in the
# ROM's vendor_boot, its dtbo. The images are padded to their partition sizes (TARGET_<PART>_PARTITION_SIZE) for the
# tool and cut to their content again for AVB signing. The zip's own on-phone refusals that a build can check are
# checked here: the kernel release, the bootloader load budget, a first-stage fstab in the vendor ramdisk and (ICE_RAW=1)
# no hardware-wrapped keys in the ROM's /data fstab entry. Prints the new kernel release; problems go to stderr.
KSEL_AK_IMAGES()
{
    local zip="$1" dir="$2" w="$3" etc="$4" ak run p P psz out krel csz fs
    rm -rf "$w" && mkdir -p "$w/old" "$w/new" || return 1  # build time: the tool prints its error, the caller stops the build
    unzip -q -o "$zip" bin/a52boot a52s-k612.conf 'kernel/*' -d "$w/z" || { echo "cannot unpack $zip" >&2; return 1; }
    ak="$w/z/bin/a52boot"; chmod 0755 "$ak" || return 1
    run=()
    if [ "$(uname -m)" != aarch64 ]; then
        run=("$(command -v qemu-aarch64 || command -v qemu-aarch64-static)") && [ -x "${run[0]}" ] || \
            { echo "needs qemu-aarch64 to run the zip's bin/a52boot" >&2; return 1; }
    fi
    krel="$(sed -n 's/^KREL=//p' "$w/z/a52s-k612.conf")"
    [ -n "$krel" ] || { echo "no KREL in a52s-k612.conf" >&2; return 1; }
    if grep -q -x "ICE_RAW=1" "$w/z/a52s-k612.conf"; then
        # as the zip's own check_fstab_ak: the fstab init uses is fstab.<ro.boot.hardware> (a52sxq: qcom); the One UI
        # vendor also ships an unused fstab.emmc WITH wrappedkey_v0 next to it. Only without that one: every fstab.
        if [ -f "$etc/fstab.${KSEL_BOOT_HARDWARE:-qcom}" ]; then fs=("$etc/fstab.${KSEL_BOOT_HARDWARE:-qcom}"); else fs=("$etc"/fstab.*); fi
        [ -f "${fs[0]}" ] || { echo "no vendor fstab in $etc (ICE_RAW=1 needs the /data entry)" >&2; return 1; }
        ! grep -h -E '^[^#]*[[:space:]]/data[[:space:]]' "${fs[@]}" | grep -q wrappedkey || \
            { echo "the ROM's /data fstab entry uses hardware-wrapped keys (wrappedkey): this kernel supports standard keys only" >&2; return 1; }
    fi
    for p in boot vendor_boot dtbo; do
        P="$(tr "[:lower:]" "[:upper:]" <<< "$p")"
        eval "psz=\${TARGET_${P}_PARTITION_SIZE:-}"
        [[ "$psz" =~ ^[1-9][0-9]*$ ]] || { echo "TARGET_${P}_PARTITION_SIZE is not set" >&2; return 1; }
        cp -f "$dir/$p.img" "$w/old/$p.img" || return 1
        ! avbtool info_image --image "$w/old/$p.img" > /dev/null 2>&1 || avbtool erase_footer --image "$w/old/$p.img" >&2 || return 1
        truncate -s "$psz" "$w/old/$p.img" || return 1
    done
    "${run[@]}" "$ak" mkboot "$w/old/boot.img" "$w/z/kernel/Image" "$w/new/boot.img" > "$w/boot.out" || return 1
    "${run[@]}" "$ak" mkvendor "$w/old/vendor_boot.img" "$w/z/kernel/vendor_boot.dtb" "$w/z/kernel/vendor-cmdline.txt" \
        "$w/z/kernel/vendor-ramdisk-a52.cpio.lz4" "$w/new/vendor_boot.img" > "$w/vendor_boot.out" || return 1  # build time: the tool prints its error, the caller stops the build
    "${run[@]}" "$ak" mkdtbo "$w/old/dtbo.img" "$w/z/kernel/dtbo.raw" "$w/new/dtbo.img" > "$w/dtbo.out" || return 1  # build time: the tool prints its error, the caller stops the build
    "${run[@]}" "$ak" budget "$w/new/boot.img" "$w/new/vendor_boot.img" > "$w/budget.out" || return 1  # build time: the tool prints its error, the caller stops the build
    [ "$(sed -n 's/^kernel_version=//p' "$w/boot.out")" = "$krel" ] || { echo "the new boot.img is not Linux $krel" >&2; return 1; }
    [ "$(sed -n 's/^rom_fstab=//p' "$w/vendor_boot.out")" != 0 ] || \
        { echo "the ROM's vendor ramdisk has no first-stage fstab (first_stage_ramdisk/fstab.*)" >&2; return 1; }
    for p in boot vendor_boot dtbo; do
        out="$(sed -n 's/^out_sha256=//p' "$w/$p.out")"
        [ -n "$out" ] && [ "$(sha256sum "$w/new/$p.img" | cut -d " " -f 1)" = "$out" ] || { echo "new $p.img: checksum mismatch" >&2; return 1; }
        "${run[@]}" "$ak" info "$w/new/$p.img" > "$w/$p.info" || return 1
        [ "$(sed -n 's/^type=//p' "$w/$p.info")" = "$p" ] || { echo "the new $p.img is not a $p image" >&2; return 1; }
        csz="$(sed -n 's/^content_size=//p' "$w/$p.info")"
        [[ "$csz" =~ ^[1-9][0-9]*$ ]] || { echo "no content size for the new $p.img" >&2; return 1; }
        # the rest of the partition is zeros: cut it, so avbtool can add its footer
        [ "$(tail -c +$((csz + 1)) "$w/new/$p.img" | tr -d '\0' | head -c 1 | wc -c)" = 0 ] || { echo "the new $p.img has data after its content" >&2; return 1; }
        truncate -s "$csz" "$w/new/$p.img" && cp -f "$w/new/$p.img" "$dir/$p.img" || return 1
    done
    echo "$krel"
}

# KSEL_CHECK_CONF <conf>: syntax and consistency of the source manifest; prints the first problem
KSEL_CHECK_CONF()
{
    local conf="$1" id id2 src en mk bk k
    [ -f "$conf" ] || { echo "no $conf"; return 1; }
    [ -n "$(KSEL_IDS "$conf")" ] || { echo "no entries"; return 1; }
    while IFS= read -r id; do
        [[ "$id" =~ ^[A-Za-z0-9._-]+$ ]] || { echo "bad id [$id]"; return 1; }
        # /data/ota_package/kernel-<id>.zip must never be another entry's kernel-<default>-restore.zip
        [[ "$id" != *-restore ]] || { echo "bad id [$id] (-restore names the way-back zip)"; return 1; }
    done < <(KSEL_IDS "$conf")
    [ "$(KSEL_IDS "$conf" | sort | uniq -d)" = "" ] || { echo "duplicate ids"; return 1; }
    KSEL_ROM_ID "$conf" > /dev/null || { echo "not exactly one entry with source=rom"; return 1; }
    # default=1: at most one, enabled, not the root-free 5.4; a prebuilt default is applied to the ROM's images
    id="$(KSEL_DEFAULT_ID "$conf")" || { echo "more than one entry with default=1"; return 1; }
    [ "$(KSEL_GET "$conf" "$id" enabled)" = 1 ] || { echo "[$id] the default kernel cannot be disabled"; return 1; }
    [ "$id" != 5.4-rootfree ] || { echo "[$id] cannot be the default"; return 1; }
    for id2 in $(KSEL_IDS "$conf"); do
        k="$(KSEL_GET "$conf" "$id2" default)"
        [ -z "$k" ] || [ "$k" = 0 ] || [ "$k" = 1 ] || { echo "[$id2] default must be 0 or 1"; return 1; }
    done
    for id in $(KSEL_IDS "$conf"); do
        [ -n "$(KSEL_GET "$conf" "$id" label)" ] || { echo "[$id] has no label"; return 1; }
        en="$(KSEL_GET "$conf" "$id" enabled)"
        [ "$en" = 0 ] || [ "$en" = 1 ] || { echo "[$id] enabled must be 0 or 1"; return 1; }
        src="$(KSEL_GET "$conf" "$id" source)"
        case "$src" in
            rom)
                [ "$en" = 1 ] || { echo "[$id] the ROM's own kernel cannot be disabled"; return 1; }
                [ -z "$(KSEL_GET "$conf" "$id" uname)" ] || { echo "[$id] uname is generated for source=rom"; return 1; }
                ;;
            prebuilt)
                [[ "$(KSEL_GET "$conf" "$id" file)" =~ ^[A-Za-z0-9._-]+\.zip$ ]] || { echo "[$id] bad file"; return 1; }
                [ -n "$(KSEL_GET "$conf" "$id" uname)" ] || { echo "[$id] has no uname pattern"; return 1; }
                ;;
            *) echo "[$id] source must be rom or prebuilt"; return 1 ;;
        esac
        for k in marker marker_absent; do
            mk="$(KSEL_GET "$conf" "$id" "$k")"
            [ -z "$mk" ] || [[ "$mk" =~ ^ro\.boot\.[A-Za-z0-9._]+=[^[:space:]]+$ ]] || \
                { echo "[$id] $k must be ro.boot.<name>=<value>"; return 1; }
        done
        [ -z "$mk" ] || [ "$mk" != "$(KSEL_GET "$conf" "$id" marker)" ] || \
            { echo "[$id] marker and marker_absent are the same: it could never be the running kernel"; return 1; }
        [ -z "$mk" ] || [ "$src" = "prebuilt" ] || { echo "[$id] marker_absent is for prebuilt entries"; return 1; }
        case "$(KSEL_GET "$conf" "$id" notes)" in *$'\t'*) echo "[$id] notes contain a tab"; return 1 ;; esac
        bk="$(KSEL_GET "$conf" "$id" backups)"
        [ -z "$bk" ] || { [ "$src" = "prebuilt" ] && [[ "$bk" =~ ^[A-Za-z0-9_-][A-Za-z0-9._-]*$ ]]; } || \
            { echo "[$id] backups must be a directory name (prebuilt entries only)"; return 1; }
    done
    # preferred=1: the entry the ROM zip's kernel menu offers first and preselects on a phone without a recorded choice
    # (twrp/keep-kernel.sh menu_choose; Settings shows it by its label). At most one, a prebuilt; disabled = not offered.
    local pref=""
    for id in $(KSEL_IDS "$conf"); do
        k="$(KSEL_GET "$conf" "$id" preferred)"
        [ -z "$k" ] || [ "$k" = 0 ] || [ "$k" = 1 ] || { echo "[$id] preferred must be 0 or 1"; return 1; }
        [ "$k" = 1 ] || continue
        [ -z "$pref" ] || { echo "[$id] preferred=1 is already set on [$pref]"; return 1; }
        [ "$(KSEL_GET "$conf" "$id" source)" = prebuilt ] && [ "$id" != 5.4-rootfree ] || \
            { echo "[$id] preferred=1 is for a prebuilt entry"; return 1; }
        pref=$id
    done
    # Two kernels with one uname pattern (6.12 and 6.12-susfs: the same release) can only be told apart by a boot
    # property: one of the two must carry a marker that is the other's marker_absent, or Settings could not say which
    # one runs (and a switch between them could not be confirmed after the restart).
    for id in $(KSEL_IDS "$conf"); do
        [ "$(KSEL_GET "$conf" "$id" source)" = "prebuilt" ] || continue
        for id2 in $(KSEL_IDS "$conf"); do
            [[ "$id" < "$id2" ]] && [ "$(KSEL_GET "$conf" "$id2" source)" = "prebuilt" ] || continue
            [ "$(KSEL_GET "$conf" "$id" uname)" = "$(KSEL_GET "$conf" "$id2" uname)" ] || continue
            mk="$(KSEL_GET "$conf" "$id" marker)"; bk="$(KSEL_GET "$conf" "$id2" marker)"
            { [ -n "$mk" ] && [ "$mk" = "$(KSEL_GET "$conf" "$id2" marker_absent)" ]; } || \
                { [ -n "$bk" ] && [ "$bk" = "$(KSEL_GET "$conf" "$id" marker_absent)" ]; } || \
                { echo "[$id] and [$id2] share a uname pattern: one needs a marker that is the other's marker_absent"; return 1; }
        done
    done
    return 0
}

# KSEL_CHECK_PREBUILT <patch dir> <conf> <id>: an enabled prebuilt kernel zip is complete and pinned; prints the problem
#   prebuilt/<id>/<file>, prebuilt/<id>/SHA256SUMS (pins the zip), prebuilt/<id>/PROVENANCE.txt,
#   and the zip is a kernel-only AnyKernel build of the 6.12 tree (a52s-k612.conf: MODE=ak, ADDON=none - One UI 9's
#   /vendor is read-only EROFS, so the add-on must live in vendor_boot) whose KREL matches the entry's uname pattern.
#   The entry's marker ro.boot.<name>=<value> must be in the zip as "androidboot.<name>=<value>" (the vendor command
#   line, the kernel image's built-in one or the device tree's), its marker_absent must not: so the zip of one kernel
#   cannot be shipped under the id of another that has the same release (6.12 / 6.12-susfs).
KSEL_CHECK_PREBUILT()
{
    local dir="$1/prebuilt/$3" conf="$2" id="$3" file pat cfg krel mk
    local members="kernel/vendor-cmdline.txt kernel/Image kernel/vendor_boot.dtb"
    file="$(KSEL_GET "$conf" "$id" file)"
    pat="$(KSEL_GET "$conf" "$id" uname)"
    [ -f "$dir/$file" ] || { echo "[$id] prebuilt/$id/$file is missing"; return 1; }
    [ -s "$dir/PROVENANCE.txt" ] || { echo "[$id] prebuilt/$id/PROVENANCE.txt is missing"; return 1; }
    [ -f "$dir/SHA256SUMS" ] || { echo "[$id] prebuilt/$id/SHA256SUMS is missing"; return 1; }
    grep -q -E "^[0-9a-f]{64}  (\./)?$file\$" "$dir/SHA256SUMS" || { echo "[$id] SHA256SUMS does not list $file"; return 1; }
    (cd "$dir" && grep -E "^[0-9a-f]{64}  (\./)?$file\$" SHA256SUMS | sha256sum --quiet --strict -c - > /dev/null 2>&1) || \
        { echo "[$id] $file does not match SHA256SUMS"; return 1; }
    unzip -t -q "$dir/$file" > /dev/null 2>&1 || { echo "[$id] $file is not a valid zip"; return 1; }
    unzip -l "$dir/$file" META-INF/com/google/android/update-binary > /dev/null 2>&1 || \
        { echo "[$id] $file has no META-INF/com/google/android/update-binary"; return 1; }
    cfg="$(unzip -p "$dir/$file" a52s-k612.conf 2> /dev/null)"
    [ -n "$cfg" ] || { echo "[$id] $file has no a52s-k612.conf (not a 6.12 AnyKernel zip)"; return 1; }
    grep -q -x "MODE=ak" <<< "$cfg" || { echo "[$id] $file is not a MODE=ak (kernel-only) zip"; return 1; }
    grep -q -x "ADDON=none" <<< "$cfg" || \
        { echo "[$id] $file installs a /vendor add-on (One UI 9's vendor is read-only: needs an ADDON=vendor_boot build)"; return 1; }
    krel="$(sed -n 's/^KREL=//p' <<< "$cfg")"
    [ -n "$krel" ] && grep -q -x -E -- "$pat" <<< "$krel" || \
        { echo "[$id] kernel $krel of $file does not match uname=$pat"; return 1; }
    mk="$(KSEL_GET "$conf" "$id" marker)"
    if [ -n "$mk" ]; then
        # (grep -c reads to the end: no SIGPIPE into unzip under pipefail; members a zip lacks are skipped)
        # shellcheck disable=SC2086
        [ "$(unzip -p "$dir/$file" $members 2> /dev/null | grep -a -c -F -- "androidboot.${mk#ro.boot.}" || true)" != 0 ] || \
            { echo "[$id] $file does not set androidboot.${mk#ro.boot.} (marker=$mk): not this entry's kernel"; return 1; }
    fi
    mk="$(KSEL_GET "$conf" "$id" marker_absent)"
    if [ -n "$mk" ]; then
        # shellcheck disable=SC2086
        [ "$(unzip -p "$dir/$file" $members 2> /dev/null | grep -a -c -F -- "androidboot.${mk#ro.boot.}" || true)" = 0 ] || \
            { echo "[$id] $file sets androidboot.${mk#ro.boot.} (marker_absent=$mk): another entry's kernel"; return 1; }
    fi
    return 0
}

# KSEL_KEEP_EDIFY <installed conf> <rom version> <boot device> <vendor_boot device> <dtbo device>
# The ROM zip's updater-script lines for "the selected kernel survives a ROM update" (twrp/keep-kernel.sh has the
# rules), to run after the zip wrote its own boot, vendor_boot and dtbo. From the INSTALLED manifest (package.sh's):
# A failed probe leaves the already verified default images in place. A failed
# install restores all three, even if a stale result file still says kept.
KSEL_KEEP_PROP()
{
    printf 'keep=\nstate=none\nresult=\n'
}

# Keep Settings and both recovery front ends on the same incoming allowlist.
# A single digest line can name more than one verified version.
KSEL_TETHERING()
{
    [ -f "$1" ] || return 0
    (set -o pipefail; grep -oE 'Tethering [1-9][0-9]* [(][^)]*[)]' "$1" | sed 's/^/# /')
}

# KSEL_IDENT_EDIFY <boot device> <vendor_boot device>
# The updater-script lines that read which kernel is INSTALLED, to be placed BEFORE the zip writes boot, vendor_boot or
# dtbo (keep-kernel.sh identify): the answer (/tmp/k4-keep-kernel.ident) is what the keep step falls back on when
# Settings' choice in /data cannot be read (locked /data in TWRP).
KSEL_IDENT_EDIFY()
{
    local l
    for l in "$1" "$2"; do
        [[ "$l" =~ ^/dev/block/[A-Za-z0-9._/-]+$ ]] || { echo "bad device <$l>" >&2; return 1; }
    done
    echo "# Kernel selector (target/a52sxq/patches/kernel_selector): which kernel is installed now, before anything is written."
    echo 'assert(package_extract_file("kernels/keep-kernel.sh", "/tmp/k4-keep-kernel.sh"));'
    echo 'assert(package_extract_file("kernels/kernels.conf", "/tmp/k4-keep-kernels.conf"));'
    echo "run_program(\"/system/bin/sh\", \"/tmp/k4-keep-kernel.sh\", \"preflight\", \"/tmp/k4-keep-kernels.conf\", \"$1\", \"$2\") == 0 || abort(\"Kernel check stopped this update. See the kernel check message above or save the recovery log. No partitions were changed.\");"
}

KSEL_KEEP_EDIFY()
{
    local conf="$1" rom="$2" dboot="$3" dvboot="$4" ddtbo="$5" id def l
    local sh='"/system/bin/sh", "/tmp/k4-keep-kernel.sh"' c='"/tmp/k4-keep-kernels.conf"' pr='"/tmp/k4-keep-kernel.prop"'
    def="$(awk '/^\[/ { id = substr($0, 2, length($0) - 2) } $0 == "default=1" { print id; exit }' "$conf")"
    [ -n "$def" ] || { echo "no default kernel in $conf" >&2; return 1; }
    [[ "$rom" =~ ^[A-Za-z0-9._+-]+$ ]] || { echo "bad ROM version <$rom>" >&2; return 1; }
    for l in "$dboot" "$dvboot" "$ddtbo"; do
        [[ "$l" =~ ^/dev/block/[A-Za-z0-9._/-]+$ ]] || { echo "bad device <$l>" >&2; return 1; }
    done
    echo "# Kernel selector (target/a52sxq/patches/kernel_selector): the kernel selected in Settings survives the update."
    # Do not execute remnants of an earlier recovery session on extraction failure.
    # the module checker and the netd object it compares with; without them keep-kernel.sh trusts its list only
    echo 'package_extract_file("kernels/a52_bpfcheck", "/tmp/k4-bpfcheck");'
    echo 'package_extract_file("kernels/a52_netd.o", "/tmp/k4-netd.o");'
    echo 'if package_extract_file("kernels/keep-kernel.sh", "/tmp/k4-keep-kernel.sh") &&'
    echo "   package_extract_file(\"kernels/kernels.conf\", $c) &&"
    echo "   package_extract_file(\"kernels/keep-kernel.prop\", $pr) &&"
    echo "   run_program($sh, \"probe\", $c, \"$rom\") == 0 then"
    for id in $(KSEL_IDS "$conf"); do
        [ "$id" != "$def" ] && [ "$id" != 5.4-rootfree ] && [ "$(KSEL_GET "$conf" "$id" enabled)" = 1 ] && [ -n "$(KSEL_GET "$conf" "$id" package)" ] || continue
        echo "if file_getprop($pr, \"keep\") == \"$id\" then"
        echo "  if run_program($sh, \"install\", $c, \"$id\", \"$rom\") == 0 && file_getprop($pr, \"result\") == \"kept\" then"
        echo '    "";'
        echo '  else'
        echo "    ui_print(\"WARNING: $id not installed.\");"
        # the kernel installed before this update first (saved by preflight); this build's default only without one
        echo "    if run_program($sh, \"restore-installed\", $c) == \"0\" then"
        echo '      "";'
        echo '    else'
        echo "    package_extract_file(\"boot.img\", \"$dboot\");"
        echo "    package_extract_file(\"vendor_boot.img\", \"$dvboot\");"
        echo "    package_extract_file(\"dtbo.img\", \"$ddtbo\");"
        echo "    ui_print(\"Installed default kernel $def.\");"
        echo '    ui_print("K4_UN1CA Settings > UI > Change kernel");'
        echo '    ui_print("Log: /cache/recovery/k4-keep-kernel.log");'
        echo '    endif;'
        echo '  endif;'
        echo 'endif;'
    done
    echo "if file_getprop($pr, \"state\") == \"missing\" then"
    echo "  ui_print(\"Kernel choice not in this build.\");"
    echo "  ui_print(\"Kernel: default $def.\");"
    echo 'endif;'
    echo "if file_getprop($pr, \"state\") == \"locked\" || file_getprop($pr, \"state\") == \"unknown\" then"
    echo '  ui_print("WARNING: installed kernel unknown.");'
    echo "  ui_print(\"Kernel: default $def.\");"
    echo '  ui_print("K4_UN1CA Settings > UI > Change kernel");'
    echo 'endif;'
    echo 'else'
    echo '  ui_print("WARNING: kernel selection failed.");'
    echo "  ui_print(\"Kernel: default $def.\");"
    echo '  ui_print("Save the recovery log.");'
    echo 'endif;'
}
