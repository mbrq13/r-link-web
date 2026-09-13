# R//LINK Web

Public static product UI for R//LINK. Deploy this repository root to Cloudflare
Pages. It contains no robot drivers, calibration values, private camera URL, or
credentials.

For local development:

```bash
PUBLIC_API_URL=http://127.0.0.1:8000 \
PUBLIC_WS_URL=ws://127.0.0.1:8000 \
scripts/prepare-frontend-config.sh
scripts/start-frontend-dev.sh
```

For production, generate `config.local.js` using the public `https://cube...`
and `wss://cube...` endpoints. The file is intentionally ignored by Git.
