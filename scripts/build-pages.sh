#!/usr/bin/env bash
set -euo pipefail

# Cloudflare Pages runs this at build time. The generated values are public
# browser URLs only; credentials and robot settings never belong in Pages.
: "${PUBLIC_API_URL:?Set PUBLIC_API_URL, e.g. https://cube.r-link.site}"
: "${PUBLIC_WS_URL:?Set PUBLIC_WS_URL, e.g. wss://cube.r-link.site}"
: "${PUBLIC_CAMERA_URL:=}"

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
output_dir="${repo_root}/dist"
mkdir -p "${output_dir}"

cp "${repo_root}/index.html" "${repo_root}/app.js" "${repo_root}/config.js" \
  "${repo_root}/styles.css" "${repo_root}/controls.css" "${repo_root}/_redirects" "${output_dir}/"
sed \
  -e "s|__PUBLIC_API_URL__|${PUBLIC_API_URL}|g" \
  -e "s|__PUBLIC_WS_URL__|${PUBLIC_WS_URL}|g" \
  -e "s|__PUBLIC_CAMERA_URL__|${PUBLIC_CAMERA_URL}|g" \
  "${repo_root}/config.local.template.js" > "${output_dir}/config.local.js"

echo "Built static Pages output in ${output_dir} (public URLs only)."
