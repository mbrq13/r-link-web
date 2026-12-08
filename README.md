# R//LINK Web

**A web interface for accessing physical robotics hardware remotely.** R//LINK Web introduces the project, shows the first connected node, and provides a supervised workspace for observation, teleoperation, and restricted code execution. Robot drivers, calibration, safety checks, and the control API live in [r-link-node](https://github.com/mbrq13/r-link-node).

![R//LINK landing page with the node disconnected](docs/assets/landing.png)

*Local landing page capture. Availability and camera indicators update from the configured node.*

## See it in action

[![Animated preview of a physical SO-ARM controlled through R//LINK Web](docs/assets/teleoperation-preview.gif)](https://r-link.site/demo.html)

**[Watch the full operation video](https://r-link.site/demo.html)** · [Open the public site](https://r-link.site)

The recording shows a physical SO-ARM controlled from a phone browser. The operator can see the workspace camera, move the TCP in XYZ, control the gripper, and stop the robot. The MP4 source is kept at `docs/media/r-link-demo.mp4`. The linked video page provides browser playback because GitHub's repository file view does not preview the MP4.

## What the web app includes

| Route | Purpose |
| --- | --- |
| `/` | Landing page with the project concept, access flow, and first node. |
| `/robots` | List of configured nodes; currently Cube #001. |
| `/robots/soarm-001` | Robot status, reported capabilities, and session entry. |
| `/session/soarm-001` | Workspace camera, XYZ teleoperation, gripper controls, restricted code editor, and STOP. |
| `/demo.html` | Browser player for the recorded physical operation. |
| `/api/contact` | Cloudflare Pages Function that emails contact requests through Resend when configured. |

The browser reads status over HTTPS and maintains the active control session over WebSocket. Session credentials stay in browser memory. The kinematic reference is read only; it is not a synchronized 3D twin. Public self service access, bookings, and payments are not implemented.

![Connection from the web interface through the node to the robot](docs/assets/network.svg)

## Run locally

You need Python 3 for the local static server. Start [r-link-node](https://github.com/mbrq13/r-link-node) in simulation on `127.0.0.1:8000` first.

```bash
git clone https://github.com/mbrq13/r-link-web.git
cd r-link-web
PUBLIC_API_URL=http://127.0.0.1:8000 \
PUBLIC_WS_URL=ws://127.0.0.1:8000 \
scripts/prepare-frontend-config.sh
scripts/start-frontend-dev.sh
```

Open `http://127.0.0.1:3000`. The landing page works without a node; control requires a node reporting `AVAILABLE` and an active session. `config.local.js` is generated locally and ignored by Git. The local static server does not execute the contact Pages Function.

## Deploy

Deploy the repository root to Cloudflare Pages with build command `scripts/build-pages.sh` and output directory `dist`. Set the node's public URLs and, optionally, a browser accessible camera URL:

```text
PUBLIC_API_URL=https://cube.YOUR_DOMAIN.example
PUBLIC_WS_URL=wss://cube.YOUR_DOMAIN.example
PUBLIC_CAMERA_URL=https://camera.YOUR_DOMAIN.example/stream.mjpg
```

Allow the exact Pages origin in the node's `ALLOWED_ORIGINS` and protect a remote physical node with an access layer. For contact delivery, configure `RESEND_API_KEY`, `CONTACT_TO_EMAIL`, and `CONTACT_FROM_EMAIL` in Pages. Without them, the endpoint reports that delivery is not configured. See [deployment](docs/DEPLOYMENT.md) and [contact delivery](docs/CONTACT_FORM.md).

## Development

```bash
bash scripts/check.sh
```

This frontend uses plain HTML, CSS, and JavaScript. See [product UI](docs/PRODUCT_UI.md) for the screen behavior and current limits. The physical control code, API, and calibration are in [r-link-node](https://github.com/mbrq13/r-link-node).
