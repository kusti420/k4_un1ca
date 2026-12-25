# shell.sh MODULE_DIR: the shell helper against the table the Java helper uses. Prints OK or what differs.
. "$1/k4cause.sh"; bad=0; T="$(printf '\t')"
while IFS= read -r l; do a="${l%%"$T"*}"; b="${l#*"$T"}"; g="$(k4cause_clean "$a")"
    [ "$g" = "$b" ] || { bad=1; echo "[$a] want [$b] got [$g]"; }; done < "$1/test/clean.tsv"
K4CAUSE_OUT="$(mktemp)"
k4cause a b c "exit 3" e 5 2026-12-25T09:14:03Z s; k4cause a b c d e 5 "" s; k4cause a2 b c d "" x "" s
[ "$(cat "$K4CAUSE_OUT")" = "K4CAUSE action=a step=b expected=c got=exit_3 waiting_on=e since=5 last_good=2026-12-25T09:14:03Z src=s
K4CAUSE action=a2 step=b expected=c got=d waiting_on=unknown since=unknown last_good=unknown src=s" ] || { bad=1; cat "$K4CAUSE_OUT"; }
rm -f "$K4CAUSE_OUT"
[ $bad = 0 ] && echo OK
