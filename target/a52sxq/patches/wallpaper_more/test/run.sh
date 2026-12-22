#!/usr/bin/env bash
# Exercise the final decoded resources with the real wallpaper fragments.
set -euo pipefail
mod="$(cd "$(dirname "$0")/.." && pwd)"
SRC_DIR="$(cd "$mod/../../../.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
WORK_DIR="$tmp/work"
APKTOOL_DIR="$tmp/decode"
rel=system/priv-app/wallpaper-res/wallpaper-res.apk
d="$APKTOOL_DIR/$rel"
mkdir -p "$d/res/values" "$d/res/raw" "$WORK_DIR/system/$(dirname "$rel")"
touch "$WORK_DIR/system/$rel" "$d/apktool.yml"
echo '{"phone":[{"screen":0,"isDefault":true,"type":0,"filename":"still.png"}]}' > "$d/res/raw/resources_info.json"
cat > "$d/res/values/raws.xml" <<'XML'
<resources>
    <item type="raw" name="video_005" format="string">res/raw/video_005.mp4</item>
    <item type="raw" name="video_006" format="string">res/raw/video_006.mp4</item>
</resources>
XML
DECODE_APK() { :; }
LOG() { :; }
ABORT() { echo "$*" >&2; exit 1; }
apply_wallpapers() { (source "$mod/customize.sh") 2>"$tmp/errors" || { cat "$tmp/errors" >&2; return 1; }; }
apply_wallpapers
for n in 5 6; do
    grep -Fq ">@raw/wpm_s26u_v0$n</item>" "$d/res/values/raws.xml" || { echo "missing alias video_00$n" >&2; exit 1; }
    cmp "$d/res/raw/wpm_s26u_v0$n.mp4" "$SRC_DIR/prebuilts/wallpapers/s26u/wpm_s26u_v0$n.mp4"
done
sha256sum "$d/res/values/raws.xml" "$d/res/raw/resources_info.json" > "$tmp/sums"
apply_wallpapers
sha256sum --quiet -c "$tmp/sums"
sed -i '/video_006/d' "$d/res/values/raws.xml"
if apply_wallpapers 2>/dev/null; then echo 'missing alias accepted' >&2; exit 1; fi
grep -q video_006 "$tmp/errors"
echo 'Wallpaper aliases: gold and silver payloads, repeat and omission checked'
