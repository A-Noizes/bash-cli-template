#!/usr/bin/env bash
## Subcommand: do-task

# This script accepts its own options via getopts:
#   -r <repeats>   Number of times to repeat the sample task (default: 1)
#   -h             Show help

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

print_help() {
  cat <<EOF
Usage: $(basename "$0") [-h] [-r repeats]

Options:
  -h         Show this help message and exit
  -r NUM     Repeat the task NUM times (default: 1)
EOF
}

cmd_do_task() {
  local REPEATS=1
  local opt
  while getopts ":hr:" opt; do
    case $opt in
      h) print_help; return 0 ;;
      r) REPEATS="$OPTARG" ;;
      \?) echo "Invalid option: -$OPTARG" >&2; print_help; return 2 ;;
      :) echo "Option -$OPTARG requires an argument." >&2; print_help; return 2 ;;
    esac
  done

  # shellcheck source=/dev/null
  source "$ROOT/lib/functions/helpers.sh"
  # shellcheck source=/dev/null
  source "$ROOT/lib/functions/tasks.sh"

  for i in $(seq 1 "$REPEATS"); do
    say "Run $i/$REPEATS"
    perform_task
  done
}

# If executed directly, run the command function
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  cmd_do_task "$@"
fi
