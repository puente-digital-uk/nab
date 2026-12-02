#!/usr/bin/env bash
# Print the SHA-256 recorded for one file in a SHA256SUMS file, and fail loudly
# if it is missing or malformed. The sums file is written on Windows (CRLF line
# endings), so carriage returns are stripped before matching.
# Usage: release-sha.sh <SHA256SUMS file> <file name>
set -euo pipefail
if [ "$#" -ne 2 ]; then
  echo "usage: $0 <SHA256SUMS file> <file name>" >&2
  exit 2
fi
sums=$1
name=$2
[ -f "$sums" ] || { echo "error: $sums not found" >&2; exit 1; }
# Exact match on the name field ("<hash>  <name>" or "<hash> *<name>"), never a regex.
hash=$(tr -d '\r' < "$sums" | awk -v n="$name" '
  { f = $0; sub(/^[^ ]+ [ *]/, "", f) }
  f == n { print $1; c++ }
  END { if (c != 1) exit 1 }') || {
  echo "error: expected exactly one entry for '$name' in $sums" >&2
  exit 1
}
if ! printf '%s' "$hash" | grep -Eqx '[0-9a-f]{64}'; then
  echo "error: hash for '$name' is not 64 lowercase hex characters: '$hash'" >&2
  exit 1
fi
printf '%s\n' "$hash"
