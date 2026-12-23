#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"
run_check() {
  local output
  output="$(mktemp)"
  if ! "$GODOT" "$@" 2>&1 | tee "$output"; then
    rm -f "$output"
    return 1
  fi
  if grep -Eq '^(SCRIPT ERROR:|ERROR:)' "$output"; then
    rm -f "$output"
    return 1
  fi
  rm -f "$output"
}
run_check --headless --import
run_check --headless --check-only --script court.gd
run_check --headless --script tests/foundation.gd
run_check --headless --script tests/prologue.gd
run_check --headless --script tests/run.gd
run_check --headless --resolution 1156x697 --script tests/ink_check.gd
run_check --headless --script tests/origins.gd
run_check --headless --script tests/economy.gd
run_check --headless --script tests/recovery.gd
run_check --headless --script tests/loyalty.gd
run_check --headless --script tests/state_council.gd
run_check --headless --resolution 784x473 --script tests/briefing.gd
run_check --headless --script tests/cabinet.gd
run_check --headless --script tests/panel_bounds.gd
run_check --headless --script tests/dispatches.gd
run_check --headless --script tests/development.gd
run_check --headless --script tests/living.gd
run_check --headless --script tests/charter.gd
run_check --headless --script tests/clarity.gd
run_check --headless --resolution 1920x1080 --script tests/cards.gd
run_check --headless --script tests/continuity.gd
run_check --headless --script tests/estate.gd
run_check --headless --script tests/mandate.gd
run_check --headless --script tools/check_handoff.gd
