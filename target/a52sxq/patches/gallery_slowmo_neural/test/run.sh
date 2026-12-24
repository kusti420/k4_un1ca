#!/bin/bash
# Host test for leaks in src/mppfrcserver.c (no phone). Usage: test/run.sh [other mppfrcserver.c]
set -eu
HERE=$(cd "$(dirname "$0")" && pwd); SRC=${1:-$HERE/../src/mppfrcserver.c}
T=$(mktemp -d); trap 'rm -r "$T"' EXIT
DEF=(); ! grep -q 'spy_unref' "$SRC" || DEF=(-DSPY_REFS)
${CC:-gcc} -g -O1 -w -fno-pie -fsanitize=address -D_GNU_SOURCE -Dmain=daemon_main -include semaphore.h -I"$HERE/stub" -I"$HERE/../src" \
    -DSRC="\"$(realpath "$SRC")\"" "${DEF[@]}" -c "$HERE/leaktest.c" -o "$T/t.o"
${CC:-gcc} -no-pie -fsanitize=address "$T/t.o" -o "$T/t" -lpthread -ldl -lm -Wl,--unresolved-symbols=ignore-all
rc=0
for t in pipe spy; do ASAN_OPTIONS=detect_leaks=0 "$T/t" "$t" || rc=1; done
exit $rc
