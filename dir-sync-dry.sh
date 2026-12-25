#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: bash dir-sync-dry.sh <src-dir> <dst-dir>"
  echo "Preview file changes rsync would apply without modifying files."
}

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" || $# -lt 2 ]]; then
  usage
  exit $([[ "${1:-}" == "--help" || "${1:-}" == "-h" ]] && echo 0 || echo 1)
fi

if ! command -v rsync >/dev/null 2>&1; then
  echo "Error: rsync is required." >&2
  exit 1
fi

src="${1%/}/"
dst="${2%/}/"
rsync -avhn --itemize-changes "$src" "$dst"
