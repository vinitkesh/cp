#!/bin/bash
# ===========================================
# Competitive Programming CLI
# Usage: cprun <command> [args...]
# Commands: build, run, test, save, clear, ready
# ===========================================

# Resolve script directory (repo folder)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPTS_DIR="$SCRIPT_DIR/scripts"

# Verify scripts folder exists
if [[ ! -d "$SCRIPTS_DIR" ]]; then
    echo "❌ Error: Scripts directory not found at $SCRIPTS_DIR"
    exit 1
fi

# Display usage/help
show_help() {
    cat <<EOF
Usage: cprun <command> [args...]

Commands:
  build     Build project/problem
  run       Execute a solution
  test      Run tests
  save      Save current solution
  clear     Remove build artifacts / temp files
  ready     Prepare environment
  help      Show this help message

Examples:
  cprun build
  cprun run contest/A.cpp contest/input.txt contest/output.txt
EOF
}

# Ensure at least one argument is provided
if [[ $# -lt 1 ]]; then
    show_help
    exit 1
fi

COMMAND="$1"
shift

# Handle help flags
case "$COMMAND" in
    help|-h|--help)
        show_help
        exit 0
        ;;
esac

# Map commands to scripts
declare -A COMMAND_MAP=(
    [build]="build.sh"
    [run]="run-problem.sh"
    [test]="test.sh"
    [save]="save.sh"
    [clear]="clear.sh"
    [ready]="ready.sh"
)

SCRIPT_TO_RUN="${COMMAND_MAP[$COMMAND]}"

if [[ -n "$SCRIPT_TO_RUN" && -f "$SCRIPTS_DIR/$SCRIPT_TO_RUN" ]]; then
    bash "$SCRIPTS_DIR/$SCRIPT_TO_RUN" "$@"
else
    echo "❌ Unknown command: $COMMAND"
    echo "Available commands: ${!COMMAND_MAP[@]}"
    exit 1
fi
