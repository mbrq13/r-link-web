# R//LINK Web: screens and scope

R//LINK Web is a static single page app. It shows Cube #001 and connects to the node over HTTPS and WebSocket. It contains no robot drivers, calibration, or control credentials.

| Route | Content |
| --- | --- |
| `/` | Landing page with the remote access concept, workflow, and first node status. |
| `/robots` | Configured nodes; currently Cube #001. |
| `/robots/soarm-001` | Node reported status, capabilities, and session entry. |
| `/session/soarm-001` | Camera, cell status, STOP, teleoperation, code, and kinematic reference. |
| `/demo.html` | Recorded physical operation with a browser video player. |

## Control session

The node grants one operator a session when it reports `AVAILABLE`. The token stays in browser memory. The XYZ controls send finite Cartesian steps to the node; the web app does not compute servo angles. `W/S`, `A/D`, and `R/F` provide keyboard alternatives to the buttons. Camera connectivity is visible, but video availability does not authorize robot motion.

The code tab sends programs to the node for validation and simulation preflight. Physical execution needs a real backend, a successful preflight, and explicit confirmation. The kinematic reference shows joint readings and a read only schematic, not a synchronized 3D scene.

## Contact request

The **Request a demo** form validates name, email, and use case, then posts to `/api/contact`. The Cloudflare Pages Function uses Resend to email the team. Without the production variables listed in [CONTACT_FORM.md](CONTACT_FORM.md), the endpoint returns `503` and the app shows the error. The local development server only serves static files; it does not execute Pages Functions.

## Current limits

This repository does not implement public self service authentication, bookings, payments, session history, WebRTC audio, or a synchronized digital twin. Remote physical access depends on local node configuration and protection of its public endpoint.
