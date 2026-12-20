# Política de Privacidad

gdrive-desktop-linux es un cliente **no oficial** de Google Drive, de código abierto (GPL-3.0). No
tiene relación con Google ni cuenta con su aprobación.

## Qué guarda la app en tu computadora

- **Metadatos de los archivos** (nombres, carpetas, tamaños, fechas y revisiones) en una base local,
  para mostrar la carpeta de Drive sin consultar internet en cada acceso.
- **El contenido que abriste o marcaste como sin conexión**, en caché, hasta que se libere.
- **El token de acceso de cada cuenta conectada** (hasta 4), en el Secret Service de tu entorno (el
  «llavero» de KDE o de GNOME), nunca en un archivo de texto.
- **Preferencias y registros** de la app, en las carpetas de configuración y de estado de tu usuario.

## Con quién habla la app

- Con las API de Google Drive y del inicio de sesión de Google, usando el ID de cliente que **tú**
  creaste en tu proyecto de Google Cloud (mira la [guía del ID de cliente](guia-client-id.md)).
- Una vez al día, con la API pública de GitHub, solo para saber cuál es la última versión de la app
  (`api.github.com/repos/MusiCrazyJavier/gdrive-desktop-linux/releases/latest`). La petición lleva solo la
  versión instalada, en el encabezado de identificación; ningún dato tuyo ni de tus archivos.
- Cuando eliges **Actualizar ahora**, de nuevo con GitHub, para descargar de la página de la versión
  el paquete de la app, el `SHA256SUMS` y su firma. No se envía nada tuyo; el paquete solo se instala
  si la firma del proyecto y la suma coinciden.

El proyecto no tiene servidores propios y no recibe ningún dato tuyo.

## Para qué usa la app los datos de Google

La app pide tres permisos al iniciar sesión: Google Drive (`drive`), para listar, abrir, subir y
organizar tus archivos (y, cuando lo pides, compartirlos, ver las versiones guardadas, crear accesos
directos o crear una unidad compartida), y `openid` y `email`, para saber qué cuenta está conectada.
Usa esos datos solo para mostrar y sincronizar tu Drive en tu computadora. No los vende, no los usa
para publicidad y no los entrega a nadie.

El uso y la transferencia de la información recibida de las API de Google siguen la
[Política de datos de usuario de los servicios de API de Google](https://developers.google.com/terms/api-services-user-data-policy),
incluidos los requisitos de uso limitado.

## Qué no hace la app

- No envía estadísticas de uso ni telemetría.
- Nada se envía solo. «Enviar comentarios» y, con el informe de errores activado (viene
  **desactivado**), «Enviar informe» después de un fallo solo abren en el navegador la página de
  issues del proyecto con el texto ya rellenado: quien envía eres tú, con tu cuenta de GitHub. Antes,
  el texto pasa por un filtro que quita tokens, contraseñas y correos completos.
- El paquete de «Generar información de diagnóstico» queda en tu computadora (pasado por el mismo
  filtro); solo sale de ahí si lo adjuntas.
- El servidor MCP (`gdrive-desktop-linux-mcp`) solo atiende al programa que lo abrió en tu
  computadora y no comparte nada sin que lo confirmes en la ventana Compartir.
- La interfaz y el icono de la bandeja no acceden a internet: todo pasa por el servicio local.

## Cómo borrar los datos

Desconecta la cuenta desde la ventana principal (menú de la cuenta → Desconectar). La app elimina el
token, la caché y los archivos sin conexión de esa cuenta. Las preferencias quedan en
`~/.config/gdrive-desktop-linux` y se pueden borrar a mano.

Los datos en Google Drive siguen las reglas de Google.
