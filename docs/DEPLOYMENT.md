# Deploy to Cloudflare Pages

Create a Pages project from this repository with no build command and `/` as
the output directory. `_redirects` preserves direct navigation to product
routes such as `/robots/soarm-001` and `/session/soarm-001`.

Before deployment, generate `config.local.js` from public URLs only:

```bash
PUBLIC_API_URL=https://cube.YOUR_DOMAIN.example \
PUBLIC_WS_URL=wss://cube.YOUR_DOMAIN.example \
scripts/prepare-frontend-config.sh
```

`config.local.js` is ignored by Git. The Cube node must allow the Pages origin
through `ALLOWED_ORIGINS`; do not use wildcard CORS. The web site never needs
serial, SSH, tunnel credentials, or a private camera endpoint.

For local development, `scripts/start-frontend-dev.sh` supplies the same SPA
history fallback as `_redirects`; direct routes such as `/session/soarm-001`
therefore work on port 3000 too.

The demo-request modal is local-only in this phase. Do not point it at a node
endpoint: a real submission path belongs in separately configured external
infrastructure (for example, a Cloudflare Worker in front of a CRM or email
service). Any future media configuration must likewise use public WebRTC/HTTPS
endpoints and short-lived credentials, never a private camera URL or token in
this repository.
