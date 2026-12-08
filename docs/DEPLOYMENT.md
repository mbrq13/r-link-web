# Despliegue en Cloudflare Pages

R//LINK Web se sirve como sitio estático con una Pages Function para `/api/contact`. El backend del robot se despliega por separado desde [r-link-node](https://github.com/mbrq13/r-link-node).

## Configuración del proyecto

- Repositorio: `r-link-web`.
- Comando de build: `scripts/build-pages.sh`.
- Directorio de salida: `dist`.
- Directorio de Functions: `functions/` en la raíz del repositorio.

`_redirects` permite abrir directamente rutas como `/robots/soarm-001` y `/session/soarm-001`. El build escribe `dist/config.local.js` a partir de estas variables públicas:

```text
PUBLIC_API_URL=https://cube.YOUR_DOMAIN.example
PUBLIC_WS_URL=wss://cube.YOUR_DOMAIN.example
PUBLIC_CAMERA_URL=https://camera.YOUR_DOMAIN.example/stream.mjpg
```

`PUBLIC_CAMERA_URL` es opcional. Usa la URL HTTPS accesible al navegador, no una dirección privada de la red del robot. El nodo debe incluir el origen exacto de Pages en `ALLOWED_ORIGINS`; para hardware remoto, protege el nodo mediante Cloudflare Access antes de habilitar la teleoperación cartesiana.

## Formulario de contacto

Configura `RESEND_API_KEY` como secreto y `CONTACT_TO_EMAIL` y `CONTACT_FROM_EMAIL` como variables de Pages. La Function envía un correo mediante Resend. Los valores y la prueba de envío están en [CONTACT_FORM.md](CONTACT_FORM.md). No incluyas la clave de Resend en las variables públicas del build ni en `config.local.js`.

## Verificación

1. Abre la landing y una ruta directa del robot.
2. Comprueba que el estado viene del nodo configurado y que la cámara indica correctamente su disponibilidad.
3. Envía una solicitud de contacto de prueba y confirma la entrega del correo cuando las variables estén configuradas.
4. Abre una sesión únicamente con el nodo preparado y protegido, y verifica STOP y cierre de sesión.

Para desarrollo local, `scripts/start-frontend-dev.sh` aporta el fallback de rutas en el puerto 3000. El servidor local no ejecuta `/api/contact`; la entrega de correo se comprueba en Pages.
