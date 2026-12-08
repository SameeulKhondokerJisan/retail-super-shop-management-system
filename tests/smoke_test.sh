#!/bin/sh
# Smoke test: runs the program in an empty folder with scripted input.
# Usage: sh tests/smoke_test.sh ./retail_management_system
set -eu
BIN=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"
fail() { echo "FAIL: $1"; exit 1; }

# 1. A wrong password is refused.
out=$(printf 'admin\nwrong-password\n' | timeout 10 "$BIN") || fail "program exited with an error on a wrong password"
echo "$out" | grep -q "Invalid credentials." || fail "wrong password was not refused"

# 2. The default admin logs in; a letter at the menu asks again instead of looping; the exit choice ends the program.
out=$(printf 'admin\nadmin123\nabc\n5\n' | timeout 10 "$BIN") || fail "program did not exit cleanly"
echo "$out" | grep -q "Please enter a whole number" || fail "invalid menu input was not rejected"
grep -qi "login successful" retail_logs.txt || fail "successful login was not logged"

# 3. End of input at the menu ends the program instead of looping.
printf 'admin\nadmin123\n' | timeout 10 "$BIN" > /dev/null || fail "program did not stop at the end of input"

echo "Smoke test passed"
