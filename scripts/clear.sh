#!/bin/bash

set -euo pipefail

# Determine script and repo root so paths are absolute
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
TEMPLATE="$ROOT_DIR/templates/cp_template.cpp"
CONTEST_DIR="$ROOT_DIR/contest"
PRACTISE_DIR="$ROOT_DIR/practise"

# This script restores the .cpp files to the default template.

if [ ! -f "$TEMPLATE" ]; then
    echo "Error: template not found at $TEMPLATE"
    exit 1
fi

echo "Do you wish to reset all .cpp files to the default template? This will overwrite any existing code. (Y/n)"
read -r REPLY
if [[ $REPLY =~ ^[Yy]$ || -z $REPLY ]]; then
    echo "Resetting .cpp files to template..."
else
    echo "Aborting."
    exit 1
fi

# Ensure target directories exist
mkdir -p "$CONTEST_DIR"
mkdir -p "$PRACTISE_DIR"

# Copy template into each .cpp file in contest/ (safely handle no-match)
shopt -s nullglob
contest_files=("$CONTEST_DIR"/*.cpp)
if [ ${#contest_files[@]} -gt 0 ]; then
    for f in "${contest_files[@]}"; do
        echo "Writing template to $f"
        if ! cat "$TEMPLATE" > "$f"; then
            echo "Error: failed to write template to $f"
        fi
        echo "  -> $(stat -c%s "$f") bytes written"
    done
else
    # If there are no contest files, create a default A.cpp
    echo "No .cpp files found in $CONTEST_DIR. Creating A.cpp with template."
    if ! cat "$TEMPLATE" > "$CONTEST_DIR/A.cpp"; then
        echo "Error: failed to write template to $CONTEST_DIR/A.cpp"
    fi
    echo "  -> $(stat -c%s "$CONTEST_DIR/A.cpp") bytes written"
fi
shopt -u nullglob

# Reset practise/main.cpp
echo "Writing template to $PRACTISE_DIR/main.cpp"
if ! cat "$TEMPLATE" > "$PRACTISE_DIR/main.cpp"; then
    echo "Error: failed to write template to $PRACTISE_DIR/main.cpp"
fi
echo "  -> $(stat -c%s "$PRACTISE_DIR/main.cpp") bytes written"

# Clear example input/output
: > "$CONTEST_DIR/input.txt"
: > "$CONTEST_DIR/output.txt"
: > "$PRACTISE_DIR/input.txt"
: > "$PRACTISE_DIR/output.txt"