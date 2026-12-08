# Cube #001 in R//LINK Web

Cube #001 is the first node shown by the interface. The web app displays its status, camera, and controls when the node is connected. The process that owns the session, kinematics, watchdog, and motion limits lives in [r-link-node](https://github.com/mbrq13/r-link-node).

```text
Browser → HTTPS / WebSocket → Node API → SafetyGateway → SO-ARM or MuJoCo
Camera MJPEG ────────────────────────────────────────────────→ Browser
```

To run both repositories in simulation, follow the [r-link-node quick start](https://github.com/mbrq13/r-link-node). For a physical arm, see its [remote operation guide](https://github.com/mbrq13/r-link-node/blob/main/docs/REMOTE_WEB_DEMO.md).
