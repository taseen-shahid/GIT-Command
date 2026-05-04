#!/bin/bash

fail=0

[ $(bash calc.sh add 2 2) -eq 4 ] || fail=1
[ $(bash calc.sh sub 5 2) -eq 3 ] || fail=1
[ $(bash calc.sh mul 3 3) -eq 9 ] || fail=1
[ $(bash calc.sh div 8 2) -eq 4 ] || fail=1

exit $fail