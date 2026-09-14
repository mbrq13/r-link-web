# R//LINK Web

![R//LINK network](docs/assets/network.svg)

Public static product UI for R//LINK. Deploy this repository root to Cloudflare
Pages. It contains no robot drivers, calibration values, private camera URL, or
credentials.

The current UI presents Cube #001 as a remote robot lab: a product landing,
node detail, private operator cockpit, and a locally validated **Request a
demo** form. The demo form intentionally sends and stores nothing; see
[`docs/PRODUCT_UI.md`](docs/PRODUCT_UI.md) for its future integration boundary.

For local development:

```bash
PUBLIC_API_URL=http://127.0.0.1:8000 \
PUBLIC_WS_URL=ws://127.0.0.1:8000 \
scripts/prepare-frontend-config.sh
scripts/start-frontend-dev.sh
```

For production on Cloudflare Pages, use the build command
`scripts/build-pages.sh` and build output directory `dist`. Set these **Pages
production environment variables** (they are public browser URLs, not secrets):

```text
PUBLIC_API_URL=https://cube.r-link.site
PUBLIC_WS_URL=wss://cube.r-link.site
PUBLIC_CAMERA_URL=                 # optional; omit or leave empty for now
```

The build creates `dist/config.local.js`; the source file remains ignored by
Git. `cube.r-link.site` must point to the local node through Cloudflare Tunnel
and be protected by Cloudflare Access. See the node repository's
`docs/REMOTE_WEB_DEMO.md` for the exact local variables and tunnel procedure.

The browser never connects to a serial port or local robot process directly.
It communicates only with the configured Cube API over HTTPS/WSS.
