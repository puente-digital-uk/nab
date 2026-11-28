#!/usr/bin/env bash
# Tests for release-sha.sh. Run: bash scripts/test-release-sha.sh
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
a=$(printf 'a%.0s' $(seq 64))
b=$(printf 'b%.0s' $(seq 64))
fail=0
check() { # name expected-status expected-output sums file
  local out st
  out=$(bash "$here/release-sha.sh" "$4" "$5" 2>/dev/null); st=$?
  if [ "$st" = "$2" ] && [ "$out" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1 (status $st, out '$out')"; fail=1; fi
}
printf '%s  nab.exe\r\n%s  nab.zip\r\n' "$a" "$b" > "$t/crlf.txt"
printf '%s  nab.exe\n%s  nab.zip\n' "$a" "$b" > "$t/lf.txt"
printf '%s  nab.exe' "$a" > "$t/nonl.txt"
printf '%s *nab.exe\n' "$a" > "$t/binary.txt"
printf '%s  xnab.exe\n%s  nab.exe.sig\n' "$b" "$b" > "$t/near.txt"
printf '  nab.exe\n' > "$t/empty.txt"
printf 'xyz  nab.exe\n' > "$t/short.txt"
printf '%s  nab.exe\n%s  nab.exe\n' "$a" "$b" > "$t/dup.txt"
printf '%s  nab.exe\n' "$(printf 'A%.0s' $(seq 64))" > "$t/upper.txt"
check "CRLF file"            0 "$a" "$t/crlf.txt"   nab.exe
check "CRLF second entry"    0 "$b" "$t/crlf.txt"   nab.zip
check "LF file"              0 "$a" "$t/lf.txt"     nab.exe
check "no final newline"     0 "$a" "$t/nonl.txt"   nab.exe
check "binary-mode marker"   0 "$a" "$t/binary.txt" nab.exe
check "near names only"      1 ""   "$t/near.txt"   nab.exe
check "empty hash"           1 ""   "$t/empty.txt"  nab.exe
check "short hash"           1 ""   "$t/short.txt"  nab.exe
check "duplicate entry"      1 ""   "$t/dup.txt"    nab.exe
check "uppercase hash"       1 ""   "$t/upper.txt"  nab.exe
check "missing file"         1 ""   "$t/none.txt"   nab.exe
check "regex chars in name"  1 ""   "$t/lf.txt"     nab.ex.
exit $fail
