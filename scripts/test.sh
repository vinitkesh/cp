#!/bin/bash

# ===========================================
# cprun test script
# Usage:
#   Press Enter to run practise/main.cpp
#   Or press A/B/C/D/E/F to run corresponding contest problems
# ===========================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
CONTEST_DIR="$ROOT_DIR/contest"
PRACTISE_DIR="$ROOT_DIR/practise"

echo "Press [Enter] to run practise/main.cpp"
echo "Or press A/B/C/D/E/F to run respective contest file:"
read -r REPLY

# Convert reply to uppercase
REPLY=$(echo "$REPLY" | tr '[:lower:]' '[:upper:]')

if [[ -z "$REPLY" ]]; then
    CPP_FILE="$PRACTISE_DIR/main.cpp"
    INPUT_FILE="$PRACTISE_DIR/input.txt"
    EXEC_FILE="$PRACTISE_DIR/main.out"
    OUTPUT_FILE="$PRACTISE_DIR/output.txt"
    echo "Running practise/main.cpp..."
elif [[ "$REPLY" =~ ^[A-F]$ ]]; then
    CPP_FILE="$CONTEST_DIR/$REPLY.cpp"
    INPUT_FILE="$CONTEST_DIR/input.txt"
    EXEC_FILE="$CONTEST_DIR/$REPLY.out"
    OUTPUT_FILE="$CONTEST_DIR/output.txt"
    echo "Running contest/$REPLY.cpp..."
else
    echo "Invalid option. Please press Enter or A-F."
    exit 1
fi

# Check if input file exists
if [[ ! -f "$INPUT_FILE" ]]; then
    echo "Error: input.txt not found at $ROOT_DIR"
    exit 1
fi

# Compile
g++ -std=c++17 -O2 -Wall "$CPP_FILE" -o "$EXEC_FILE"

# Run with input/output redirection
"$EXEC_FILE" < "$INPUT_FILE" > "$OUTPUT_FILE"

echo "✅ Execution finished. Output saved to output.txt"
