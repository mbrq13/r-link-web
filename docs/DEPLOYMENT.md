# Deploy to Cloudflare Pages

R//LINK Web is a static site with a Pages Function for `/api/contact`. The robot backend is deployed separately from [r-link-node](https://github.com/mbrq13/r-link-node).

## Project configuration

- Repository: `r-link-web`.
- Build command: `scripts/build-pages.sh`.
- Output directory: `dist`.
- Functions directory: `functions/` at the repository root.

`_redirects` allows direct navigation to routes such as `/robots/soarm-001` and `/session/soarm-001`. The build writes `dist/config.local.js` from these public variables:

```text
PUBLIC_API_URL=https://cube.YOUR_DOMAIN.example
PUBLIC_WS_URL=wss://cube.YOUR_DOMAIN.example
PUBLIC_CAMERA_URL=https://camera.YOUR_DOMAIN.example/stream.mjpg
```

`PUBLIC_CAMERA_URL` is optional. Use an HTTPS address the browser can reach, not a private address on the robot network. The node must include the exact Pages origin in `ALLOWED_ORIGINS`. Protect a remote physical node with Cloudflare Access before enabling Cartesian teleoperation.

The build also copies `demo.html` and its MP4 and poster image into `dist`. The public video player is at `/demo.html`; it can be opened without a control session.

## Contact form

Set `RESEND_API_KEY` as a Pages secret and `CONTACT_TO_EMAIL` and `CONTACT_FROM_EMAIL` as Pages variables. The Function sends mail through Resend. Configuration and a delivery check are in [CONTACT_FORM.md](CONTACT_FORM.md). Never put the Resend key in public build variables or `config.local.js`.

## Verification

1. Open the landing page and a robot route directly.
2. Check that node status and camera availability match the configured endpoints.
3. Open `/demo.html` and play the recording.
4. Submit a contact request and confirm delivery when the variables are configured.
5. Start a control session only on a prepared, protected node; verify STOP and session end.

For local development, `scripts/start-frontend-dev.sh` supplies the route fallback on port 3000. The local server does not execute `/api/contact`; test email delivery on Pages.
