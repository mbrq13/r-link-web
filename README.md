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

For production, generate `config.local.js` using the public `https://cube...`
and `wss://cube...` endpoints. The file is intentionally ignored by Git.

The browser never connects to a serial port or local robot process directly.
It communicates only with the configured Cube API over HTTPS/WSS.
