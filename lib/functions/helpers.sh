#!/usr/bin/env bash
# Helper functions intended to be sourced by other scripts.

set -euo pipefail

# say: print a timestamped message to stdout
say() {
  local msg="$*"
  printf "%s %s\n" "$(date --iso-8601=seconds)" "$msg"
}

# simple assert helper for tests
assert_eq() {
  local expected="$1"; shift
  local actual="$1"; shift
  if [[ "$expected" != "$actual" ]]; then
    echo "ASSERTION FAILED: expected=[$expected] actual=[$actual]" >&2
    return 1
  fi
  return 0
}
