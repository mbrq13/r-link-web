# Product UI — Remote Robot Lab

R//LINK Web is a static, database-free SPA. It presents the first configured
node, Cube #001 / SO-ARM, without representing unimplemented commercial or
access features as available.

Routes:

- `/` — product landing: remote-lab message, workflow, safety context,
  capabilities, and Cube #001 overview.
- `/robots` — configured-node catalog; it is not a public booking catalog.
- `/robots/soarm-001` — node status, node-reported capabilities, safety and
  access requirements, and separate demo/session actions.
- `/session/soarm-001` — private cockpit with session/cell status, prioritized
  STOP, video states, teleop/code panels, and a read-only 3D Twin placeholder.

## Node contract and session boundary

The frontend calls only the existing Cube REST endpoints and its authenticated
session WebSocket. `Start session` is rendered enabled only for a node status
of `AVAILABLE`. Session tokens remain in JavaScript memory only; they are not
written to local storage, cookies, query history, or configuration files.

The cockpit labels `SIMULATION BACKEND` and `REAL ROBOT` from the node-reported
backend. Video has explicit `OFFLINE`, `CONNECTING`, `LIVE`, and `PAUSED` UI
states. `Enable audio` and `Resume video` are intentionally UX affordances for
a future WebRTC media track; neither manufactures a media connection nor
affects robot control. The 3D Twin tab is read-only and says `Coming from node
/ unavailable` until a node-provided twin is available.

The Teleoperate tab is touch-first: XY arrows and explicit Z+/Z− controls each
send a single bounded Cartesian step. The browser receives the accepted IK
residual, but it never chooses joints. Keyboard `W/S`, `A/D`, and `R/F` remains
an optional local convenience and sends the identical finite XYZ messages.

## Request a demo

The modal collects name, email, optional company, and use case with local
validation. On completion it explicitly confirms that no request was sent and
no personal data was stored. It does not use `REQUEST_DEMO_URL` and does not
call a new REST endpoint.

To enable submissions later, wire the form submission handler to an approved
external service such as a Cloudflare Worker, CRM, or transactional email
service. That integration must define consent text, anti-abuse controls,
retention, error handling, and the public endpoint configuration. It is
deliberately outside this static client and requires infrastructure work.

## Not implemented

- WebRTC/LiveKit video and audio delivery with browser-compatible ephemeral
  media credentials.
- Authentication, authorization, access approvals, public reservations, and
  payment.
- Real CRM or email form delivery.
- A node-synchronized 3D digital twin.
- Session history or result storage.

These need changes in `r-link-node` and/or external infrastructure. This web
repository must remain an HTTPS/WSS client and must never become a bridge to
serial/USB, hardware drivers, robot calibration, or secrets.
