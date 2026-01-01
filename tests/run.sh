#!/bin/sh
# The project's own tests: run from the repository root, exit 0 only if every check passes.
cd "$(dirname "$0")/.." || exit 2
. ./src/greet.sh
fail=0
check() {
	if [ "$2" = "$3" ]; then echo "ok - $1"; else echo "FAIL - $1: expected '$3' got '$2'"; fail=1; fi
}
check "a lower-case name is capitalised" "$(greet alice)" "Hello, Alice!"
check "an empty name greets a stranger" "$(greet "")" "Hello, stranger!"
check "a capitalised name is unchanged" "$(greet Bob)" "Hello, Bob!"
exit $fail
