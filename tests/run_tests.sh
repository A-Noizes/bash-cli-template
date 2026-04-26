#!/usr/bin/env bash
# Simple, dependency-free test harness for the Bash template.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

run_test() {
  local name="$1"; shift
  printf "[TEST] %s... " "$name"
  if "$@" >/dev/null 2>&1; then
    printf "OK\n"
  else
    printf "FAIL\n"
    exit 1
  fi
}

# Test invoking the greet subcommand through the main script
test_greet_subcommand() {
  local out
  out=$(bash "$ROOT/bin/template.sh" greet -n "Tester") || return 1
  [[ $out == *Tester* ]] || return 1
}

# Test invoking the do-task subcommand through the main script
test_do_task_subcommand() {
  bash "$ROOT/bin/template.sh" do-task -r 1 >/dev/null
}

run_test "greet subcommand" test_greet_subcommand
run_test "do-task subcommand" test_do_task_subcommand

echo "All tests passed."
