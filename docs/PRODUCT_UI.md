# Product UI — Phase 1

The public frontend is a small static SPA, deliberately without a database.
It renders product metadata returned by `/api/node/status`, including location,
hourly rate, currency, configured demo URL, availability, camera and watchdog
state. The only catalog entry is the actual configured Cube #001 node.

Routes:

- `/` — R//LINK home and live-network overview.
- `/robots` — catalog.
- `/robots/soarm-001` — Cube / SO-ARM detail and pricing.
- `/session/soarm-001` — operator console.

The console calls only existing Cube endpoints and the authenticated session
WebSocket. It does not send robot commands from the frontend by any other path.
Raw state remains under **Show advanced**. `REQUEST_DEMO_URL` is optional; when
absent, the UI labels the request-demo action unavailable rather than faking a
submission.

Configuration is in `.env.example`: `HOURLY_RATE`, `CURRENCY`,
`ROBOT_LOCATION`, and `REQUEST_DEMO_URL`. These are product presentation
metadata only—there is no billing, reservation, CRM, history, or database.
