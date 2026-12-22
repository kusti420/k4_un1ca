#!/usr/bin/env bash
# Regression test for EVAL diagnostics in strict-mode build modules.
set -eu

SRC_DIR="$(cd "$(dirname "$0")/../../.." && pwd)"
export SRC_DIR
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export fixture="$tmp/command with spaces"
cat > "$fixture" <<'CHILD'
#!/usr/bin/env bash
echo "fixture stdout"
printf '%s\n' 'fixture stderr: 100% done' >&2
exit 42
CHILD
chmod +x "$fixture"

# Match the direct EVAL calls in set -e module execution. The child must
# terminate early, so use a separate shell instead of testing EVAL in an if.
status=0
bash -e > "$tmp/out" 2> "$tmp/err" <<'STRICT' || status=$?
source "$SRC_DIR/scripts/utils/common_utils.sh"
EVAL '"$fixture"'
echo unexpected-continuation
STRICT
[[ $status -eq 1 && ! -s "$tmp/out" ]]
for expected in 'non-zero exit code' '"$fixture"' 'fixture stdout' 'fixture stderr: 100% done'; do
    grep -Fq -- "$expected" "$tmp/err"
done

source "$SRC_DIR/scripts/utils/common_utils.sh"
status=0
EVAL '"$fixture"' > "$tmp/out" 2> "$tmp/err" || status=$?
[[ $status -eq 1 && ! -s "$tmp/out" && -s "$tmp/err" ]]
EVAL 'echo success; echo success >&2' > "$tmp/out" 2> "$tmp/err"
[[ ! -s "$tmp/out" && ! -s "$tmp/err" ]]
