#!/usr/bin/env bash
set -euo pipefail

node --check app.js
test -f index.html
test -f _redirects
test -f config.local.example.js
