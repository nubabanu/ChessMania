#!/bin/sh
# Import the project, then run the headless rule tests. Requires Godot 4.4.
# Set GODOT to the console executable.
set -eu
if [ -z "${GODOT:-}" ]; then
  echo 'Set GODOT to the Godot 4.4 console executable.' >&2
  exit 1
fi
root=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
"$GODOT" --headless --import --path "$root" --quit
"$GODOT" --headless --path "$root" -s res://tests/test_standard_castling.gd
"$GODOT" --headless --path "$root" -s res://tests/test_tamerlane_check.gd
