#!/usr/bin/env bash
# Builds the lab-only driver module "762.45 OpenGL + 863.1 Vulkan" with the private helpers that 9.3.129/130 lacked.
# Nothing of it goes into the ROM: the firmware the 762 files were taken from is unknown (PROVENANCE.txt).
#   make.sh <unpacked pack: directory with system/vendor> <output.zip>
# The set equals that of 9.3.130 plus the four not*.so, so a different result has one cause.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
pack=$(cd "$1" && pwd)/system/vendor
out=$(realpath "$2")
v863=$here/../../v863/vendor
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
v=$work/system/vendor
mkdir -p "$v/lib64/egl" "$v/lib64/hw" "$v/firmware"
while read -r _ f; do
    case "$f" in
        pack/*) cp "$pack/${f#pack/}" "$v/${f#pack/}" ;;
        v863/*) cp "$v863/${f#v863/}" "$v/${f#v863/}" ;;
    esac
done < "$here/SHA256SUMS"
sed 's|  [a-z0-9]*/|  |' "$here/SHA256SUMS" > "$work/sums"
(cd "$v" && sha256sum --quiet --strict -c "$work/sums")
python3 "$here/../deps.py" "$work/system"
printf 'id=lab_gpu762\nname=LAB: Adreno 762.45 GL + 863.1 Vulkan\nversion=762.45\nversionCode=1\nauthor=lab\ndescription=Lab trial only\n' > "$work/module.prop"
printf 'SKIPMOUNT=true\n' > "$work/customize.sh"
rm -f "$out"
(cd "$work" && python3 -c 'import shutil,sys; shutil.make_archive(sys.argv[1], "zip", ".")' "$work.lab")
mv "$work.lab.zip" "$out"
sha256sum "$out"
