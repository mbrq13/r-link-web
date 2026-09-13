#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

node --check "${repo_root}/app.js"
test -f "${repo_root}/index.html"
test -f "${repo_root}/_redirects"
test -f "${repo_root}/config.local.example.js"
