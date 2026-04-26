# Bash Template Project

This is a modern, minimal Bash project template that includes:

- A main CLI script using `getopts` for option parsing.
- Sourcing-capable sub-scripts placed in `lib/`.
- A small test harness that uses plain Bash (no external test frameworks required).
- A `Makefile` with `test`, `lint`, and `install` targets.

Quick start

1. Make the main script executable:

   ```bash
   make install
   ```

2. Run the CLI help:

   ```bash
   ./bin/template.sh -h
   ```

3. Run tests:

   ```bash
   make test
   ```

Files

- `bin/template.sh` — main CLI script; uses positional subcommands. Subcommands live in `lib/commands/` and handle their own `getopts` parsing.
- `lib/functions/helpers.sh` — helper functions (meant to be sourced).
- `lib/functions/tasks.sh` — task functions (meant to be sourced).
- `lib/commands/greet.sh` — `greet` subcommand (handles `-n` option).
- `lib/commands/do-task.sh` — `do-task` subcommand (handles `-r` option).
- `tests/run_tests.sh` — simple test harness (no external deps).
- `Makefile` — targets: `install`, `test`, `lint`, `help`.

Notes

- All documentation and inline descriptions are in English.
- The test harness is intentionally dependency-free so it runs on plain Bash.
