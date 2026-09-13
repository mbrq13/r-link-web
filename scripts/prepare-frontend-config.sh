#!/usr/bin/env bash
set -euo pipefail

: "${PUBLIC_API_URL:?Set PUBLIC_API_URL (for example http://127.0.0.1:8000)}"
: "${PUBLIC_WS_URL:?Set PUBLIC_WS_URL (for example ws://127.0.0.1:8000)}"
: "${PUBLIC_CAMERA_URL:=}"

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

sed \
  -e "s|__PUBLIC_API_URL__|${PUBLIC_API_URL}|g" \
  -e "s|__PUBLIC_WS_URL__|${PUBLIC_WS_URL}|g" \
  -e "s|__PUBLIC_CAMERA_URL__|${PUBLIC_CAMERA_URL}|g" \
  "${repo_root}/config.local.template.js" > "${repo_root}/config.local.js"
echo "Wrote ${repo_root}/config.local.js (public URLs only)."
