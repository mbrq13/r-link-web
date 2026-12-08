# R//LINK Web: pantallas y alcance

R//LINK Web es una SPA estática. Muestra Cube #001 y se conecta al nodo por HTTPS y WebSocket; no contiene drivers, calibración ni credenciales del robot.

| Ruta | Contenido |
| --- | --- |
| `/` | Landing con el concepto de acceso remoto, el flujo y el estado del primer nodo. |
| `/robots` | Nodos configurados; por ahora, Cube #001. |
| `/robots/soarm-001` | Estado, capacidades reportadas y acceso a sesión. |
| `/session/soarm-001` | Cámara, estado de la celda, STOP, teleoperación, código y referencia cinemática. |

## Sesión de control

El nodo concede una sesión a un operador cuando informa `AVAILABLE`. El token se conserva en memoria del navegador. Los controles XYZ envían pasos cartesianos finitos al nodo; la web no calcula ángulos de servo. `W/S`, `A/D` y `R/F` son alternativas de teclado a los botones. La cámara informa estados de conexión, pero el video no decide si se puede mover el robot.

La pestaña de código envía el programa al nodo para validación y preflight. La ejecución física requiere un backend real, un preflight exitoso y confirmación explícita. La pestaña de referencia cinemática muestra lecturas articulares y un esquema de solo lectura; no es una escena 3D sincronizada.

## Solicitud de contacto

El formulario de **Request a demo** valida nombre, correo y caso de uso y envía los datos a `/api/contact`. La función de Cloudflare Pages usa Resend para entregar un correo al equipo. Sin las variables de producción descritas en [CONTACT_FORM.md](CONTACT_FORM.md), el endpoint responde `503` y la web muestra el error. El servidor local de desarrollo solo sirve archivos estáticos; no ejecuta Pages Functions.

## Alcance actual

El repositorio no implementa autenticación pública autónoma, reservas, pagos, historial de sesiones, audio WebRTC ni un gemelo digital sincronizado. El acceso físico remoto depende de la configuración local del nodo y de la protección del endpoint público.
