# Cube #001 desde R//LINK Web

Cube #001 es el primer nodo mostrado por la interfaz. La web presenta su estado, cámara y controles cuando el nodo está conectado. El proceso que maneja la sesión, la cinemática, el watchdog y los límites vive en [r-link-node](https://github.com/mbrq13/r-link-node).

```text
Navegador → HTTPS / WebSocket → API del nodo → SafetyGateway → SO-ARM o MuJoCo
Cámara MJPEG ────────────────────────────────────────────────→ navegador
```

Para arrancar ambos repositorios en simulación, sigue el [inicio rápido de r-link-node](https://github.com/mbrq13/r-link-node#inicio-rápido-nodo-y-web-en-simulación). Para un brazo físico, consulta su [guía de teleoperación remota](https://github.com/mbrq13/r-link-node/blob/main/docs/REMOTE_WEB_DEMO.md).
