#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -eq 0 ]; then
  echo "usage: $(basename "$0") <command> [args...]" >&2
  exit 2
fi

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
repo_root=$(cd -- "$script_dir/.." && pwd)
venv_activate="$repo_root/.venv/bin/activate"

tmp_dir="$repo_root/.tmp"
mkdir -p "$tmp_dir"
export TMPDIR="$tmp_dir"

if [ ! -f "$venv_activate" ]; then
  echo "venv not found at $venv_activate" >&2
  exit 1
fi

# shellcheck disable=SC1090
source "$venv_activate"
exec "$@"
