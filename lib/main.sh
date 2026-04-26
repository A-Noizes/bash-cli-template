#!/usr/bin/env bash
# Main entry point for the CLI. This file is meant to be sourced
# by the lightweight launcher in `bin/template.sh` and exposes
# a `main()` function that implements the CLI dispatch.

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

print_help() {
    cat <<EOF
Usage: $(basename "$0") <command> [options]

Commands (implemented as scripts in lib/commands/):
  greet      Greet a user. See: lib/commands/greet.sh
  do-task    Perform a sample task. See: lib/commands/do-task.sh

Use `$(basename "$0") <command> -h` to see command-specific help.
All descriptions are in English.
EOF
}

main() {
  # Accept arguments passed from the launcher
  if [[ ${1:-} == "" || ${1:-} == "-h" || ${1:-} == "--help" ]]; then
    print_help
    return 0
  fi
  local CMD
  CMD="${1:-}"
  case "${CMD}" in
    greet)
      shift
      # source and call cmd_greet
      CMD_SCRIPT="$PROJECT_ROOT/lib/commands/greet.sh"
      if [[ -f "$CMD_SCRIPT" ]]; then
        # shellcheck source=/dev/null
        source "$CMD_SCRIPT"
        if declare -F cmd_greet >/dev/null; then
          cmd_greet "$@"
          return $?
        else
          exec bash "$CMD_SCRIPT" "$@"
        fi
      else
        echo "Unknown command: greet" >&2
        return 3
      fi
      ;;
    do-task)
      shift
      # source and call cmd_do_task
      CMD_SCRIPT="$PROJECT_ROOT/lib/commands/do-task.sh"
      if [[ -f "$CMD_SCRIPT" ]]; then
        # shellcheck source=/dev/null
        source "$CMD_SCRIPT"
        if declare -F cmd_do_task >/dev/null; then
          cmd_do_task "$@"
          return $?
        else
          exec bash "$CMD_SCRIPT" "$@"
        fi
      else
        echo "Unknown command: do-task" >&2
        return 3
      fi
      ;;
    *)
      print_help
      return 3
      ;;
  esac
}
