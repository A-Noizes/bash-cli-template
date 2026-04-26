#!/usr/bin/env bash
## Subcommand: greet

# This script accepts its own options via getopts:
#   -n <name>   Name to greet (default: "User")
#   -h          Show help

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"

print_help() {
  cat <<EOF
Usage: $(basename "$0") [-h] [-n name]

Options:
  -h        Show this help message and exit
  -n NAME   Name to greet (default: "User")
EOF
}

cmd_greet() {
  local NAME="User"
  local opt
  while getopts ":hn:" opt; do
    case $opt in
      h) print_help; return 0 ;;
      n) NAME="$OPTARG" ;;
      \?) echo "Invalid option: -$OPTARG" >&2; print_help; return 2 ;;
      :) echo "Option -$OPTARG requires an argument." >&2; print_help; return 2 ;;
    esac
  done

  # Source common helpers
  # shellcheck source=/dev/null
  source "$ROOT/lib/functions/helpers.sh"

  say "Hello, $NAME! (from greet subcommand)"
}

# If executed directly, run the command function
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  cmd_greet "$@"
fi
