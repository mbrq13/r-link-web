#!/usr/bin/env bash
set -euo pipefail

# The static UI detects port 3000 and talks to the local API on port 8000.
# spa_server.py mirrors Cloudflare Pages' history fallback for local routes.
script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
exec python3 "${script_dir}/spa_server.py" --port 3000 --directory "${script_dir}/.."
