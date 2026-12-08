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
  "${repo_root}/styles.css" "${repo_root}/controls.css" "${repo_root}/design.css" "${repo_root}/_redirects" \
  "${repo_root}/_headers" "${output_dir}/"

# The demo page serves the MP4 with a video player. README links point here
# because GitHub's repository file view does not play the committed MP4.
mkdir -p "${output_dir}/docs/media" "${output_dir}/docs/assets"
cp "${repo_root}/demo.html" "${output_dir}/"
cp "${repo_root}/docs/media/r-link-demo.mp4" "${output_dir}/docs/media/"
cp "${repo_root}/docs/assets/live-cockpit.jpg" "${output_dir}/docs/assets/"

# Do not interpolate shell variables into JavaScript source. A quote, a
# newline, or a copied value with surrounding quotes would turn config.local.js
# into invalid syntax. Node's JSON serializer produces valid JavaScript string
# literals for every environment-variable value.
OUTPUT_CONFIG_PATH="${output_dir}/config.local.js" OUTPUT_APP_PATH="${output_dir}/app.js" OUTPUT_INDEX_PATH="${output_dir}/index.html" node <<'NODE'
const fs = require("node:fs");
const crypto = require("node:crypto");

const config = {
  apiBase: process.env.PUBLIC_API_URL,
  wsBase: process.env.PUBLIC_WS_URL,
  cameraUrl: process.env.PUBLIC_CAMERA_URL || "",
};

const configSource = `window.RLINK_CONFIG = ${JSON.stringify(config, null, 2)};\n`;
fs.writeFileSync(process.env.OUTPUT_CONFIG_PATH, configSource, "utf8");

// The HTML page is normally revalidated on navigation, while an older
// config.local.js can remain in a mobile browser cache. A content-versioned
// URL makes a deployment request the matching configuration immediately.
const version = crypto.createHash("sha256").update(configSource).digest("hex").slice(0, 12);
const appSource = fs.readFileSync(process.env.OUTPUT_APP_PATH, "utf8");
const appVersion = crypto.createHash("sha256").update(appSource).digest("hex").slice(0, 12);
const indexPath = process.env.OUTPUT_INDEX_PATH;
const index = fs.readFileSync(indexPath, "utf8");
let renderedIndex = index.replace(
  'src="/config.local.js"',
  `src="/config.local.js?v=${version}"`,
);
if (renderedIndex === index) {
  throw new Error("Could not add a version to config.local.js in index.html");
}
renderedIndex = renderedIndex.replace('src="/app.js"', `src="/app.js?v=${appVersion}"`);
if (!renderedIndex.includes(`/app.js?v=${appVersion}`)) {
  throw new Error("Could not add a content version to app.js in index.html");
}

// app.js is already versioned, but an old browser could otherwise combine it
// with cached CSS after a visual deployment. Version every stylesheet from the
// same artifact so markup, behavior, and presentation always travel together.
for (const stylesheet of ["styles.css", "controls.css", "design.css"]) {
  const source = fs.readFileSync(`${process.env.OUTPUT_CONFIG_PATH.replace(/config\.local\.js$/, "")}${stylesheet}`, "utf8");
  const stylesheetVersion = crypto.createHash("sha256").update(source).digest("hex").slice(0, 12);
  const reference = `href="/${stylesheet}"`;
  renderedIndex = renderedIndex.replace(reference, `href="/${stylesheet}?v=${stylesheetVersion}"`);
  if (!renderedIndex.includes(`/${stylesheet}?v=${stylesheetVersion}`)) {
    throw new Error(`Could not add a content version to ${stylesheet} in index.html`);
  }
}
fs.writeFileSync(indexPath, renderedIndex, "utf8");
NODE

echo "Built static Pages output in ${output_dir} (public URLs only)."
