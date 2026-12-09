#!/bin/sh
# Smoke test: runs the program in an empty folder with scripted input.
# Usage: sh tests/smoke_test.sh ./retail_management_system
set -eu
BIN=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"
fail() { echo "FAIL: $1"; exit 1; }

# A time limit stops a looping program. Stock macOS has no timeout command (Homebrew coreutils
# installs it as gtimeout); without either, the tests run without a limit.
if command -v timeout > /dev/null 2>&1; then
    LIMIT="timeout 10"
elif command -v gtimeout > /dev/null 2>&1; then
    LIMIT="gtimeout 10"
else
    LIMIT=""
fi
logins() { grep -ci "login successful" retail_logs.txt 2> /dev/null || true; }

# 1. A wrong password is refused.
out=$(printf 'admin\nwrong-password\n' | $LIMIT "$BIN") || fail "program exited with an error on a wrong password"
echo "$out" | grep -q "Invalid credentials." || fail "wrong password was not refused"

# 2. The default admin logs in; a letter at the menu asks again instead of looping; the exit choice ends the program.
out=$(printf 'admin\nadmin123\nabc\n5\n' | $LIMIT "$BIN") || fail "program did not exit cleanly"
echo "$out" | grep -q "Please enter a whole number" || fail "invalid menu input was not rejected"
[ "$(logins)" -ge 1 ] || fail "successful login was not logged"

# 3. End of input at the menu ends the program instead of looping.
printf 'admin\nadmin123\n' | $LIMIT "$BIN" > /dev/null || fail "program did not stop at the end of input"

# 4. Windows line endings (CRLF) still log in and reach the menu.
before=$(logins)
printf 'admin\r\nadmin123\r\n5\r\n' | $LIMIT "$BIN" > /dev/null || fail "program did not exit cleanly with CRLF input"
[ "$(logins)" -gt "$before" ] || fail "CRLF input did not log in"

# 5. An overlong entry is refused and asked for again instead of being cut short.
before=$(logins)
long=$(printf '%0200d' 0)
out=$(printf '%s\nadmin\nadmin123\n5\n' "$long" | $LIMIT "$BIN") || fail "program did not exit cleanly after a long entry"
echo "$out" | grep -q "Too long" || fail "overlong entry was not refused"
[ "$(logins)" -gt "$before" ] || fail "login after an overlong entry failed"

echo "Smoke test passed"
