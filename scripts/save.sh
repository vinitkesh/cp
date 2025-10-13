#!/usr/bin/env bash

# This script saves the practise/main.cpp problem being solved in the practise folder.
# Behavior:
# - Asks whether the problem is from Codeforces. If yes, prompts for problem ID
#   and suggests a filename <ProblemID>.cpp.
# - Otherwise prompts for a unique problem code.
# - Copies practise/main.cpp to practise/<unique>.cpp. If that filename already exists, appends
#   _v<version> (e.g. _v2, _v3) to avoid overwriting.

set -euo pipefail

# Resolve directories relative to this script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PRACTISE_DIR="$ROOT_DIR/practise"
CF_DIR="$ROOT_DIR/codeforces"
PROBLEMS_DIR="$ROOT_DIR/problems"
SRC_FILE="$PRACTISE_DIR/main.cpp"

if [ ! -f "$SRC_FILE" ]; then
    echo "Error: source file '$SRC_FILE' not found. Create or save your work in practise/main.cpp first."
    exit 1
fi

# ensure CF_DIR exists
mkdir -p "$CF_DIR"

read -r -p "Is this problem from Codeforces? [y/N]: " is_cf
is_cf_lower="$(echo "$is_cf" | tr '[:upper:]' '[:lower:]')"
unique_name=""

if [[ "$is_cf_lower" == "y" || "$is_cf_lower" == "yes" ]]; then
    read -r -p "Enter Codeforces problemID (e.g. 1705A): " problem_id
    problem_id="$(echo "$problem_id" | tr -d '[:space:]')"
    if [ -n "$problem_id" ]; then
        unique_name="$problem_id"
    fi
fi

# fallback to manual input if needed
if [ -z "$unique_name" ]; then
    while [ -z "$unique_name" ]; do
        read -r -p "Enter unique problem code (e.g. my_problem): " unique_name
        unique_name="$(echo "$unique_name" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
        [ -n "$unique_name" ] || echo "Name cannot be empty. Try again."
    done
fi

# determine destination directory and sanitize filename
if [[ "$is_cf_lower" == "y" || "$is_cf_lower" == "yes" ]]; then
    dest_dir="$CF_DIR"
else
    dest_dir="$PROBLEMS_DIR"
fi
mkdir -p "$dest_dir"

safe_name="$(echo "$unique_name" | sed -E 's/[^A-Za-z0-9._-]/_/g')"
dest="$dest_dir/${safe_name}.cpp"

# versioning if file exists
if [ -e "$dest" ]; then
    version=2
    while [ -e "$dest_dir/${safe_name}_v${version}.cpp" ]; do
        version=$((version + 1))
    done
    dest="$dest_dir/${safe_name}_v${version}.cpp"
fi

# prepend header and save
timestamp="$(date '+%Y-%m-%d %H:%M:%S')"
tmpfile="$(mktemp "${PRACTISE_DIR}/.save_tmp_XXXXXX")"

{
    echo "// Saved from practise/main.cpp"
    echo "// Saved at: $timestamp"
    echo "// Source: $SRC_FILE"
    echo
    cat "$SRC_FILE"
} > "$tmpfile"

mv "$tmpfile" "$dest"

echo "✅ Saved: $dest"

