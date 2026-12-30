---
title: gdrive-desktop-linux
---

<p align="center">
  <img src="https://raw.githubusercontent.com/MusiCrazyJavier/gdrive-desktop-linux/main/assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="Icono de gdrive-desktop-linux" width="128">
</p>

# gdrive-desktop-linux

Cliente **no oficial** de Google Drive para Linux, de código abierto (GPL-3.0), escrito en Rust.
Muestra tu Drive como una carpeta en la computadora, en la que los archivos viven en la nube hasta
que los abres, con icono en la bandeja, búsqueda, archivos disponibles sin conexión, sincronización
automática, hasta 4 cuentas a la vez, unidades compartidas, el modo Réplica (Mi unidad completa en
una carpeta de la computadora), carpetas de la computadora sincronizadas, respaldo de memorias USB,
un recorrido de bienvenida y, en el administrador de archivos, insignias de estado (incluso de
error), compartir, versiones y accesos directos desde el menú contextual. Desde la 1.0 tiene
paridad con la app oficial para Windows, elemento por elemento en la
[matriz de paridad](paridade.md); la 1.1 cierra sus pendientes y la 1.2 quita las esperas sin fin
del desmontaje, del cambio de carpeta y de los avisos. También pausa las subidas ante archivos que
parecen cifrados por un virus, recupera las ediciones si los datos locales se dañan y tiene un
servidor MCP para asistentes de IA. Desde la 1.4 se actualiza sola, con un clic
([cómo funciona](ajuda.md#actualizaciones)).

En Dolphin, el menú contextual y las nubes de estado vienen de complementos que ahora también instala
`scripts/install-dev.sh` (instalación en `~/.local`), y no solo los paquetes: el menú ya no
desaparece si cambias el paquete por la instalación desde el código fuente.

La app corre completa en tu computadora y habla con las API de Google usando un ID de cliente que tú
mismo creas en tu proyecto de Google Cloud (y, una vez al día, pregunta a GitHub cuál es la última
versión de la app; si pides actualizar, descarga de ahí el paquete nuevo). El proyecto no tiene
servidores y no recibe ningún dato tuyo. No tiene relación con Google ni cuenta con su aprobación.

## Descargas e instalación

Las compilaciones de este fork se publican en las
[releases del fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases) para Linux
x86_64:

- **gdrive-desktop-linux** (archivos `gdrive-desktop-linux*`): usa un ID de cliente creado en tu
  propio proyecto de Google Cloud. Incluye el código del proyecto original, la traducción es-MX,
  el navegador de nube, el visor de almacenamiento, la protección contra borrados masivos y la
  actualización firmada. Se
  publica como `.deb`, `.rpm`, `.pkg.tar.zst` y `.tar.gz`, con `SHA256SUMS` y firma minisign.
- **Proyecto original**: el proyecto en portugués
  ([`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux)) mantiene
  la variante **GeraSync** y sus propios releases.

Para instalar, descarga el archivo de tu distribución en la
[página de releases del fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
y sigue las instrucciones del `README.md` del repositorio.

- [Código fuente e instalación](https://github.com/MusiCrazyJavier/gdrive-desktop-linux)
- [Política de Privacidad](politica-de-privacidade.md)
- [Términos de uso](termos-de-uso.md)
- [Guía del ID de cliente](guia-client-id.md)
- [Ayuda](ajuda.md) · [Preguntas frecuentes](perguntas-frequentes.md)

> **Fork:** esta documentación está traducida al español en
> [`MusiCrazyJavier/gdrive-desktop-linux`](https://github.com/MusiCrazyJavier/gdrive-desktop-linux).
> El proyecto original en portugués está en
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).
