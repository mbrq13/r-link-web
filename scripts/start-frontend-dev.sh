#!/usr/bin/env bash
set -euo pipefail

# The static UI detects port 3000 and talks to the local API on port 8000.
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
exec python3 -m http.server 3000 --directory "${script_dir}/.."
