# R//LINK Web

**Interfaz web de R//LINK para acceder a hardware robótico a distancia.** Presenta el proyecto, muestra Cube #001 y ofrece un panel para observar, teleoperar y probar programas en una sesión controlada. Es un cliente estático: el robot, la seguridad y la API viven en [r-link-node](https://github.com/mbrq13/r-link-node).

![Landing de R//LINK Web ejecutada localmente, con el nodo desconectado](docs/assets/landing.png)

La captura muestra la landing sin un nodo conectado. Los indicadores de disponibilidad y cámara cambian según la respuesta del nodo configurado.

## Demostración

[![Panel de teleoperación con cámara y SO-ARM físico](docs/assets/live-cockpit.jpg)](docs/media/r-link-demo.mp4)

[Ver el video de Cube #001](docs/media/r-link-demo.mp4) · [Ver la web pública](https://r-link.site)

El video muestra la teleoperación de un SO-ARM físico desde el navegador de un teléfono. La sesión incluye cámara, controles cartesianos, gripper y parada visible.

## Qué incluye

| Vista | Función |
| --- | --- |
| `/` | Landing con el concepto de la red, el flujo de acceso y el primer nodo. |
| `/robots` | Catálogo de nodos configurados; hoy muestra Cube #001. |
| `/robots/soarm-001` | Estado, capacidades y acceso al primer robot. |
| `/session/soarm-001` | Panel con cámara, teleoperación XYZ, gripper, editor de código restringido y STOP. |
| `/api/contact` | Función de Cloudflare Pages que envía solicitudes de contacto mediante Resend cuando se configuran sus credenciales. |

El panel recibe el estado por HTTPS y mantiene una sesión de control por WebSocket. El token de sesión permanece en memoria del navegador. La vista de referencia cinemática es de solo lectura; no es un gemelo 3D sincronizado. El acceso público autónomo, las reservas y los pagos no están implementados.

![Conexión entre la web, el nodo y el robot](docs/assets/network.svg)

## Ejecutar localmente

Requisitos: Python 3 para el servidor local y Node.js para las comprobaciones. Arranca antes [r-link-node en simulación](https://github.com/mbrq13/r-link-node) en `127.0.0.1:8000`.

```bash
git clone https://github.com/mbrq13/r-link-web.git
cd r-link-web
PUBLIC_API_URL=http://127.0.0.1:8000 \
PUBLIC_WS_URL=ws://127.0.0.1:8000 \
scripts/prepare-frontend-config.sh
scripts/start-frontend-dev.sh
```

Abre `http://127.0.0.1:3000`. La landing se puede explorar sin nodo; las funciones de control requieren que el nodo informe `AVAILABLE` y una sesión activa. `config.local.js` se genera localmente y está ignorado por Git.

## Despliegue

La web se publica desde la raíz del repositorio en Cloudflare Pages. Usa `scripts/build-pages.sh` como comando de build y `dist` como directorio de salida. Configura las URLs **públicas** del nodo y, si existe, la cámara:

```text
PUBLIC_API_URL=https://cube.YOUR_DOMAIN.example
PUBLIC_WS_URL=wss://cube.YOUR_DOMAIN.example
PUBLIC_CAMERA_URL=https://camera.YOUR_DOMAIN.example/stream.mjpg
```

El nodo debe permitir el origen exacto de la web en `ALLOWED_ORIGINS` y estar protegido con una capa de acceso para uso físico remoto. Para el formulario de contacto, configura `RESEND_API_KEY`, `CONTACT_TO_EMAIL` y `CONTACT_FROM_EMAIL` en Pages; sin ellos, la función responde que el envío no está configurado. El flujo completo está en [despliegue](docs/DEPLOYMENT.md) y [formulario de contacto](docs/CONTACT_FORM.md).

## Desarrollo

```bash
bash scripts/check.sh
```

La interfaz usa HTML, CSS y JavaScript sin framework de frontend. Los detalles de pantallas y límites funcionales están en [Product UI](docs/PRODUCT_UI.md). El código del control físico, la API y la calibración pertenecen a [r-link-node](https://github.com/mbrq13/r-link-node).
