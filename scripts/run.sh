#!/usr/bin/env bash
# Test entry for this package source. It calls the engine's own primitives directly:
# there is no shared orchestration layer to reuse, and this repository is small enough
# that it does not need one. The only cross-repository contract here is the engine's.
#
#   scripts/run.sh test [package ...]   run package tests and single-root conformance
#   scripts/run.sh check                 syntax-check every tracked shell script
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

resolve_bin() {
  [ -n "${BIN:-}" ] && [ -x "${BIN}" ] && return 0
  [ -f "$ROOT/.env" ] && . "$ROOT/.env"
  [ -n "${BIN:-}" ] || { echo "error: BIN is required; set it or put it in $ROOT/.env" >&2; exit 2; }
  [ -x "$BIN" ] || { echo "error: BIN is not executable: $BIN" >&2; exit 2; }
}

cmd_test() {
  resolve_bin
  local packages=("$@")
  if [ "${#packages[@]}" -eq 0 ]; then
    while IFS= read -r d; do packages+=("$(basename "$d")"); done < <(find "$ROOT/packages" -maxdepth 1 -mindepth 1 -type d | sort)
  fi
  local failed=0
  for p in "${packages[@]}"; do
    echo "=== $p ==="
    "$BIN" test --project-root "$ROOT/packages/$p" --package-root "$ROOT/packages/$p" || failed=1
  done
  [ "$failed" -eq 0 ] || { echo "FAILED: at least one package"; exit 1; }
  echo "OK: ${#packages[@]} package(s)"
}

cmd_check() {
  local failed=0
  while IFS= read -r f; do bash -n "$f" || failed=1; done < <(find "$ROOT/scripts" -name '*.sh')
  [ "$failed" -eq 0 ] || exit 1
  echo "OK: shell syntax"
}

case "${1:-}" in
  test)  shift; cmd_test "$@" ;;
  check) shift; cmd_check ;;
  *) echo "usage: scripts/run.sh <test|check> [args]" >&2; exit 2 ;;
esac
