#!/usr/bin/env bash
# Task functions intended to be sourced by other scripts.

set -euo pipefail

greet_user() {
  local name
  name="User"
  say "Hello, $name! This is the Bash template."
}

perform_task() {
  say "Performing a sample task..."
  sleep 0.1
  say "Task completed."
}
