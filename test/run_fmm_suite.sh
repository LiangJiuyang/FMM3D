#!/bin/sh
set -eu

report=$1
shift
status=0
: > print_testres.txt
for driver do
    "$driver" || { echo "$driver failed" >&2; status=1; }
done

# Each driver should append one summary line, so the expected total is $#.
# Some drivers report a numerical failure only in the summary file.
awk -v expected="$#" '
    $1 == "Successfully" && $2 == "completed" {
        reports++
        if ($3 != $6) failed = 1
    }
    END { exit (failed || reports != expected) }
' print_testres.txt || status=1

mv print_testres.txt "$report"
rm -f fort.13
exit "$status"
