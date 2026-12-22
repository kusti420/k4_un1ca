#!/usr/bin/env bash
# Replay the real share result with private paths and injected Android metadata operations.
set -eu
k=$(realpath "$(dirname "$0")/..")
r=$(mktemp -d)
trap 'rm -rf "$r"' EXIT
mkdir -p "$r/media/Download" "$r/media/backups"
sed -n '/^share_backups() {/,/^}/p' "$k/twrp/keep-kernel.sh" |
    sed 's@/data/media/0 /sdcard@"$r/media"@' > "$r/share"
grep -qF 'for b in "$r/media";' "$r/share" || exit 1
cat > "$r/run" <<'EOF'
TESTMODE=0
r=$1
bits=$2
log() { echo "$*"; }
chown() { echo owner >> "$r/calls"; return $((bits & 1)); }
find() {
    case "$*" in
        *'chmod 2770'*) echo dirs >> "$r/calls"; return $((bits & 2));;
        *'chmod 0660'*) echo files >> "$r/calls"; return $((bits & 4));;
        *) exit 99;;
    esac
}
. "$r/share"
share_backups backups
EOF
bad=0
for mask in {0..7}; do
    : > "$r/calls"
    sh "$r/run" "$r" "$mask" > "$r/log"
    test "$(cat "$r/calls")" = $'owner\ndirs\nfiles'
    if ((mask)); then
        if grep -q '^shared ' "$r/log" || ! grep -q 'failed' "$r/log"; then
            echo "FAIL share result for $mask"; bad=$((bad+1))
        fi
    else
        grep -q '^shared ' "$r/log"
    fi
done
echo "$bad/8 incorrect sharing results"
exit "$bad"
