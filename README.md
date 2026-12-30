<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="Icono de gdrive-desktop-linux" width="128">
</p>

# gdrive-desktop-linux

![Versión](https://img.shields.io/badge/versi%C3%B3n-1.4.33-blue)
![Estado](https://img.shields.io/badge/estado-estable-brightgreen)
![Licencia](https://img.shields.io/badge/licencia-GPL--3.0-green)
![Lenguaje](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**Idiomas:** [Español](README.md) · [Português (Brasil)](README.pt-BR.md) · [English](README.en.md) · [中文（简体）](README.zh-CN.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Русский](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixteco](README.mix.md) · [Tsotsil](README.tzo.md)

Cliente **no oficial** de Google Drive para Linux, escrito en Rust, con el mismo comportamiento,
aspecto y funcionalidades que Google Drive para computadora (versión Windows).

> **Fork:** este repositorio (`MusiCrazyJavier/gdrive-desktop-linux`) mantiene el código del proyecto
> original, su documentación traducida al español y compilaciones con la traducción `es-MX`, la
> integración con gestores de archivos y las correcciones de seguridad. Las compilaciones se publican
> en las [releases del fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases). El
> proyecto original en portugués está en
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).

---

## Por qué existe este proyecto

Google ofrece Google Drive para computadora solo para Windows y macOS. En Linux, las opciones
actuales son montar Drive con herramientas genéricas de línea de comandos o usar solo el navegador.
Ninguna ofrece la experiencia de la app oficial: instalar, iniciar sesión y tener una carpeta en la
que los archivos viven en la nube hasta que los abres, con icono en la bandeja, «Disponible sin
conexión» y respaldo de carpetas.

Este proyecto quiere llenar ese hueco con una app **nativa de Linux**, hecha desde cero.

## Qué hace la app

<p align="center">
  <img src="docs/imagens/janela-principal.png" alt="Ventana principal: barra superior con búsqueda en línea, pausa, engrane y cuenta; barra lateral reducible y tarjetas de Inicio" width="720">
</p>

| Área | Estado |
|---|---|
| **Carpeta de Drive** | ✅ Todo Mi unidad en `~/Google Drive/Mi unidad` y las unidades compartidas en `~/Google Drive/Unidades compartidas` (cuando la cuenta tiene alguna); los archivos viven en la nube y se descargan solo cuando los abres (y solo los tramos leídos). En el modo Réplica, Mi unidad queda completa en una carpeta de la computadora. |
| **Sin conexión** | ✅ «Disponible sin conexión» en archivos y carpetas, y «Solo en línea» para liberar espacio al instante; los cambios hechos sin internet se suben cuando vuelve la conexión. |
| **Sincronización** | ✅ Subida y descarga automáticas, cola que sobrevive reinicios, conflictos guardados en Lost and Found, papelera (restaurar es arrastrar de vuelta), límites de ancho de banda y pausa. |
| **Documentos de Google** | ✅ Documentos, Hojas de cálculo y Presentaciones aparecen en la carpeta y se abren en el navegador con doble clic; en las carpetas sincronizadas se pueden convertir a Microsoft Office (`.docx`, `.xlsx`, `.pptx`) u OpenDocument (`.odt`, `.ods`, `.odp`) desde Preferencias › Configuración y los cambios locales vuelven al mismo Documento de Google. |
| **Bandeja y ventana** | ✅ Icono en la bandeja, ventana principal minimalista con búsqueda en línea desplegable, botón de pausa y engrane de «Más opciones» en la barra superior, botón para reducir la barra lateral antes de la búsqueda, actividad e historial fusionados con estado de la cola y filtros Todo/Sincronizados/Eliminados, Preferencias unificadas con menú lateral (Mi computadora, Google Drive, Configuración, Archivos sin conexión, Compartidos conmigo, Unidades compartidas —con pestañas Lista y Administrar—, Lista de errores, Preferencias de notificaciones y Acerca de, con los Vínculos centrados al final de Acerca de), notificaciones y menú de la cuenta con foto y uso del espacio. |
| **Idiomas** | ✅ Español (México), portugués (Brasil) e inglés van incluidos en la instalación; chino mandarín, hindi, árabe estándar moderno, francés, ruso, náhuat, maya, mixteco y tsotsil se descargan del repositorio al elegirlos. En Preferencias › Configuración › Idioma, «Automático» toma el idioma del sistema; la ventana, los menús, los avisos y las notificaciones usan el idioma elegido. |
| **Primer uso** | ✅ Guía del ID de cliente dentro de la app, con botones que abren cada página de Google Cloud, Resumen de lo elegido y recorrido por la ventana principal. |
| **Miniaturas** | ✅ Las imágenes se ven con miniatura en Dolphin y otros administradores de archivos, usando las miniaturas de Google, sin descargar los archivos. |
| **Navegador de nube** | ✅ En la barra lateral de la ventana principal: lista Mi unidad, Compartidos conmigo y las unidades compartidas habilitadas con migas de pan, filtro por carpeta, abrir en la web, copiar vínculo, compartir, mover a la papelera y el botón **Nuevo** para crear carpetas, Documentos, Hojas de cálculo o Presentaciones; lo creado o abierto queda en **Recientes**. |
| **Modo headless (servidor)** | ✅ `gdrive-desktop-linuxd --headless` (o `GDL_HEADLESS=1`): sincroniza carpetas del computador sin montar FUSE ni integraciones de escritorio, con credenciales en archivo privado; la CLI permite iniciar sesión, agregar/quitar/cambiar sentido a carpetas y editar preferencias. |
| **Menú contextual** | ✅ Abrir en el navegador, copiar vínculo (con el aviso de quién puede abrir), agregar acceso directo a Drive, agregar una carpeta a Carpetas Sincronizadas (única opción en carpetas todavía no sincronizadas), sin conexión / solo en línea en la montura y en las carpetas sincronizadas locales, nuevo Documento, Hoja de cálculo o Presentación, actualizar y papelera, en Dolphin, Nautilus, Nemo, Caja, Thunar y COSMIC Files. |
| **Compartir y versiones** | ✅ Desde el menú contextual: ventana Compartir (personas, roles, acceso general y vínculo), Administrar versiones (descargar, restaurar, conservar para siempre) y archivos de Office abiertos en Documentos, Hojas de cálculo o Presentaciones. |
| **Instalación y desinstalación** | ✅ Paquetes `.deb`, `.rpm`, Arch y `.tar.gz`, y un desinstalador con la opción de borrar también los datos de la computadora. |
| **Iconos de estado** | ✅ En la nube, descargado (en caché), sin conexión (fijado), sincronizando, en conflicto y con error, en Dolphin (también en las carpetas sincronizadas de la computadora) y en Nautilus, Nemo y Caja para los archivos de Drive. La carpeta de Drive queda fuera del indexador de KDE (Baloo), que descargaría todo para leerlo. |
| **Respaldo y réplica** | ✅ Carpetas de la computadora sincronizadas con «Computadoras» en Drive, Mi unidad en modo Réplica (copia completa en una carpeta común, con el cambio de vuelta a Transmisión) y respaldo de memorias USB y tarjetas de memoria cuando se conectan. |
| **Cuentas** | ✅ Hasta 4 cuentas de Google a la vez, cada una con su carpeta (que se puede cambiar), intercambiadas desde el menú de la cuenta. |
| **Unidades compartidas** | ✅ En la carpeta de cada cuenta y en Preferencias › Unidades compartidas, con dos pestañas: la lista de unidades (abrir en la carpeta o en la web) y «Administrar unidades compartidas» para activar/desactivar, crear una nueva y guardar. |
| **Protección y recuperación** | ✅ Archivos reescritos con apariencia de cifrado por un virus, o renombrados en masa a extensiones de cifrado, pausan las subidas y piden confirmación; datos locales dañados se rehacen desde Drive, con las ediciones pendientes guardadas en Lost and Found, que se puede llevar completo a una carpeta elegida. |
| **Avisos** | ✅ Sin permiso, cuenta bloqueada, almacenamiento casi lleno, disco lleno, subidas detenidas por días, elementos recuperados, límites de Drive, inicio de sesión bloqueado por la organización, elementos movidos a donde otras personas los ven, nueva versión de la app y los demás, cada tipo se puede desactivar en las preferencias de notificaciones. Los avisos con acciones se muestran con el texto arriba y los botones aparte, y desaparecen de la lista en cuanto se atienden. |
| **Actualizaciones** | ✅ Al encontrar una versión nueva, la app ofrece **Actualizar ahora** o **Después** (en la notificación, la bandeja y Preferencias › Acerca de) y se instala sola, verificando la firma del proyecto. |
| **Diagnóstico y comentarios** | ✅ Registro detallado, paquete de información de diagnóstico sin tokens ni correos, Enviar comentarios (issue ya rellenada) e informe de fallos, enviado solo por ti. |
| **Asistentes de IA** | ✅ Servidor MCP: estado y vínculo de una ruta, carpetas supervisadas, ventana Compartir con el correo ya escrito y agregar carpetas a la sincronización. |

La lista completa y detallada está en la especificación en [`docs/`](docs/).

### Pantallas

| Ventana principal | Actividad de sincronización |
|---|---|
| ![Ventana principal con búsqueda en línea, pausa, engrane, cuenta y barra lateral reducible](docs/imagens/janela-principal.png) | ![Actividad e historial fusionados con estado de la cola y filtros Todo, Sincronizados y Eliminados](docs/imagens/atividade.png) |
| **Inicio de sesión (primer uso)** | **Búsqueda en línea** |
| ![Guía del ID de cliente en el primer uso](docs/imagens/primeiro-uso.png) | ![Resultados desplegables de la búsqueda en la barra superior](docs/imagens/pesquisa.png) |
| **Menú de la cuenta** | **Menú de más opciones (engrane)** |
| ![Menú de la cuenta con la foto, el uso del espacio y «Agregar otra cuenta»](docs/imagens/menu-da-conta.png) | ![Menú de más opciones con comentarios, diagnóstico, Preferencias y Acerca de](docs/imagens/mais-opcoes.png) |
| **Preferencias › Google Drive** | **Preferencias › Configuración** |
| ![Sección Google Drive de las Preferencias con el menú lateral unificado](docs/imagens/preferencias.png) | ![Sección Configuración de las Preferencias con el menú lateral unificado](docs/imagens/configuracoes.png) |
| **Preferencias › Mi computadora** | **Preferencias › Archivos sin conexión** |
| ![Sección Mi computadora con carpetas, dispositivos y exclusiones](docs/imagens/meu-computador.png) | ![Sección Archivos sin conexión con la barra de uso del disco y los elementos fijados](docs/imagens/arquivos-off-line.png) |
| **Preferencias › Compartidos conmigo** | **Preferencias › Unidades compartidas** |
| ![Sección Compartidos conmigo con los botones alineados en cuadrícula](docs/imagens/compartilhados.png) | ![Unidades compartidas con las pestañas Lista y Administrar; la lista abre cada unidad en la carpeta o en la web](docs/imagens/visao-drives.png) |
| **Preferencias › Unidades compartidas › Administrar** | **Preferencias › Replicar Mi unidad** |
| ![Pestaña Administrar unidades compartidas con una llave para cada unidad y Nueva unidad compartida](docs/imagens/drives-compartilhados.png) | ![Diálogo para replicar Mi unidad con el tamaño a descargar y el espacio libre](docs/imagens/espelhar.png) |
| **Preferencias › Preferencias de notificaciones** | **Preferencias › Lista de errores** |
| ![Sección Preferencias de notificaciones con una llave por familia de aviso](docs/imagens/notificacoes.png) | ![Sección Lista de errores de las Preferencias](docs/imagens/erros.png) |
| **Compartir** | **Administrar versiones** |
| ![Ventana Compartir con las personas, los roles y el acceso general](docs/imagens/compartilhar.png) | ![Versiones guardadas de un archivo, de la actual a la más antigua](docs/imagens/versoes.png) |
| **Agregar acceso directo a Drive** | **Preferencias › Acerca de** |
| ![Elección de la carpeta del acceso directo: Mi unidad y las unidades compartidas](docs/imagens/adicionar-atalho.png) | ![Sección Acerca de en Preferencias con la versión, la licencia y los vínculos rápidos al final](docs/imagens/sobre.png) |
| **Desinstalar** | **Enviar comentarios** |
| ![Ventana que pregunta si también se borran los datos de la computadora](docs/imagens/desinstalar.png) | ![Enviar comentarios: el tipo, la descripción y el paquete de diagnóstico opcional](docs/imagens/feedback.png) |
| **Resumen del primer uso** | **Recorrido de la ventana principal** |
| ![Resumen con la cuenta, el modo de Mi unidad y las carpetas elegidas](docs/imagens/resumo.png) | ![Globo del recorrido sobre las tarjetas de Inicio](docs/imagens/tour.png) |

## Cómo funciona

```
┌──────────────────────────┐      ┌───────────────────────────────┐
│ Interfaz (Tauri)         │      │ Administradores de archivos   │
│ bandeja, inicio de       │      │ (complemento de Dolphin,      │
│ sesión, preferencias,    │      │  extensión GTK: menú          │
│ actividad                │      │  contextual)                  │
└────────────┬─────────────┘      └───────────────┬───────────────┘
             │              D-Bus                 │
┌────────────┴────────────────────────────────────┴───────────────┐
│ Motor (servicio en Rust)                                         │
│  • carpeta virtual vía FUSE (archivos bajo demanda)              │
│  • base SQLite con los metadatos de todo el Drive                │
│  • caché en bloques (solo se descargan los tramos leídos)        │
│  • cola de subidas que sobrevive reinicios y caídas de red       │
│  • sincronización de cambios y resolución de conflictos          │
└────────────────────────────────┬─────────────────────────────────┘
                                 │ HTTPS + OAuth 2.0
                        API de Google Drive (pública)
```

### Diferencias inevitables respecto a la app oficial

- **Actualizaciones desde la nube:** llegan en segundos, pero no al instante. La app oficial usa un
  canal de notificación interno de Google que no está disponible para terceros.
- **Inicio de sesión:** nunca usa la identidad de la app oficial. En la variante gdrive-desktop-linux,
  cada persona crea su propio ID de cliente en Google Cloud, con la guía dentro de la app o la
  [guía paso a paso](docs/guia-client-id.md); GeraSync usa el ID de cliente del proyecto, incluido en
  la compilación.
- **Avisos al mover a carpetas compartidas:** la app oficial pregunta antes de mover; una carpeta
  montada no puede preguntar en medio de un `mv`, así que el aviso llega justo después, diciendo
  quién pasó a ver el elemento (y se puede desactivar).
- **Versiones de un archivo:** en lugar de una carpeta oculta con las versiones, el menú contextual
  abre la ventana «Administrar versiones» (descargar, restaurar, conservar para siempre).
- **Papelera:** la `.Papelera de Drive` de la carpeta es solo lectura; para restaurar, arrastra el
  elemento a una carpeta de Drive (o usa la papelera del administrador de archivos, que envía a la
  de Drive).
- **Informe de fallos:** nunca sale solo. Con el informe automático activado, la app ofrece
  enviarlo después de un fallo y tú lo revisas antes.
- **Respaldos de carpetas:** la API pública no crea la sección «Computadoras» de Drive. Los respaldos
  quedan en `Mi unidad/Computadoras/<nombre-de-la-computadora>/`, y la carpeta de la app muestra
  «Computadoras» como en la original.
- **Carpetas de red (NAS):** se pueden sincronizar como carpetas del computador; se comparan cada 6 h (sin inotify) y, por defecto, se propone Solo subir (respaldo). La Réplica sigue sin aceptar volúmenes de red.
- **Conversión de Documentos de Google:** opcional y desactivada de fábrica en Preferencias › Configuración › Documentos de Google; Documentos, Hojas de cálculo y Presentaciones se guardan como Microsoft Office o OpenDocument en las carpetas sincronizadas y los cambios vuelven a Google. La montura de Transmisión mantiene los punteros y el formato se cambia sin reiniciar (las copias locales editadas se conservan como archivos binarios aparte).
- **«Agregar a la réplica» en el menú de Dolphin:** no existe, porque en Linux la Réplica es siempre
  de Mi unidad completa (no de carpetas elegidas).
- **Atajo global:** usa solo el portal XDG GlobalShortcuts, que Plasma 6 y GNOME 48 ya implementan;
  sin el portal, el atajo queda desactivado y las Preferencias lo dicen.
- **«Preguntar a Gemini» en el menú de Dolphin:** no hay dirección pública para abrir un archivo en
  Gemini; la tarjeta de la ventana principal lleva a la página de Gemini.
- **Sin el límite de 4 GB por archivo** de la unidad virtual de Windows: aquí el límite es el de la
  nube.
- **Quedan fuera:** presencia en tiempo real de Office, complementos de Outlook/Meet y respaldo a
  Google Fotos (descontinuado por Google).

La especificación completa está en
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md).

## Dos variantes: gdrive-desktop-linux y GeraSync

Los releases del proyecto original traen los instaladores de dos variantes del mismo código. Elige
una (o las dos: conviven en la misma computadora, cada una con su propia carpeta, datos, servicio e
icono). Las compilaciones de este fork publican la variante `gdrive-desktop-linux`; GeraSync sigue
en los releases del proyecto original.

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| Inicio de sesión | creas tu propio ID de cliente en Google Cloud ([guía](docs/guia-client-id.md)) | instala e inicia sesión: el ID de cliente oficial viene incluido |
| Archivos del release | `gdrive-desktop-linux*` | `gerasync*` |
| Carpeta | `~/Google Drive` | `~/GeraSync` |
| Sitio | esta página | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

GeraSync está en verificación por Google. Hasta que termine, la pantalla de inicio de sesión muestra
el aviso de app no verificada (haz clic en Avanzado y luego en Acceder a GeraSync) y aplica el
límite de 100 cuentas de Google para apps en verificación. El material de la solicitud está en
[`docs/verificacao-google/`](docs/verificacao-google/checklist.md).

## Cómo instalar

**1. Instalar.** Descarga de la [página de releases del fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
el archivo de tu distribución (64 bits, x86_64). Para GeraSync, usa los releases del
[proyecto original](https://github.com/junior9283/gdrive-desktop-linux/releases/latest) y cambia
`gdrive-desktop-linux` por `gerasync` en el nombre del archivo:

| Distribución | Archivo | Cómo instalar |
|---|---|---|
| Ubuntu 22.04+, Debian 12+, Mint, Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora, Nobara, openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm` (openSUSE: `sudo zypper install --allow-unsigned-rpm ./…rpm`) |
| Arch, Manjaro, EndeavourOS, CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| Cualquier otra | `.tar.gz` | instala FUSE 3 y WebKitGTK 4.1 de la distribución; luego `tar -xzf gdrive-desktop-linux-*.tar.gz` y `./gdrive-desktop-linux-*/install.sh` (instala en `~/.local`, sin root) |

El `SHA256SUMS` del release verifica los archivos descargados
(`sha256sum -c --ignore-missing SHA256SUMS`), y el `SHA256SUMS.minisig` verifica el propio
`SHA256SUMS` con la clave del proyecto (la misma que la app usa antes de actualizarse sola):

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**Actualizaciones.** Una vez al día (y al abrir Preferencias › Acerca de) la app busca una versión nueva
en GitHub. Si la encuentra, ofrece **Actualizar ahora** o **Después** (en la notificación, el menú de
la bandeja y Preferencias › Acerca de): descarga el paquete de tu formato, verifica la firma e instala
(los paquetes del sistema piden la contraseña de administrador; el `.tar.gz` no). Quien compiló el
código solo recibe el aviso y el enlace de la versión.

<details>
<summary>O compilar el código</summary>

Dependencias (Rust 1.99 o posterior, FUSE 3 y las bibliotecas de la ventana):

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

Compilar e instalar para tu usuario, sin root (en `~/.local`):

```bash
scripts/install-dev.sh                 # compila en release e instala
scripts/install-dev.sh --dry-run       # solo muestra lo que instalaría
scripts/install-dev.sh --prefix /otro/lugar
```

Instala los cuatro programas (servicio, CLI, bandeja y ventana), el servicio de usuario (systemd),
la activación del servicio y de la ventana por D-Bus, el acceso directo en el menú de aplicaciones,
la apertura de los punteros `.gdoc`, los iconos y la extensión del menú contextual para Nautilus,
Nemo, Caja y Thunar. Los complementos de Dolphin (menú e insignias de estado) se compilan con
`integrations/dolphin/build.sh` (CMake y KF6); `scripts/package.sh` lo hace solo y los incluye en los
paquetes (o usa `--dolphin PASTA`), y `install-dev.sh` los instala en `~/.local`.

`scripts/package.sh dist` genera los mismos instaladores del release (requiere
[nfpm](https://nfpm.goreleaser.com)).

GeraSync se compila con `--flavor gerasync` en los dos scripts (`scripts/install-dev.sh --flavor
gerasync`, `scripts/package.sh --flavor gerasync dist`) y necesita el ID de cliente en las variables
`GERASYNC_CLIENT_ID` y `GERASYNC_CLIENT_SECRET`; para probar sin él, `GERASYNC_ALLOW_FAKE_CREDS=1`
usa uno falso (que no inicia sesión). `scripts/cargo-gerasync.sh` ejecuta cualquier comando de cargo
en esa variante (p. ej. `scripts/cargo-gerasync.sh test --workspace`).

</details>

**Desinstalar:** desde el elemento **Desinstalar Google Drive** del menú de aplicaciones o desde el
botón **Desinstalar…** en Preferencias › Acerca de. La ventana pregunta si también borra los datos de
esta computadora (cuenta conectada, caché, archivos sin conexión, miniaturas y preferencias; las
copias de Lost and Found se quedan) y, si la app vino de un paquete, el sistema pide la contraseña de
administrador. Desde la tienda o la terminal (`apt remove`, `dnf remove`, `pacman -R`) solo salen los
programas y los datos se quedan, como es el estándar en Linux; quien instaló por `.tar.gz` también
puede ejecutar `./uninstall.sh`.

**2. Abrir:** busca **Google Drive** en el menú de aplicaciones (o ejecuta
`gdrive-desktop-linux-tray`). La bandeja enciende el servicio y, sin cuenta, abre el primer uso, que
guía la creación de tu ID de cliente parte por parte, con botones que abren cada página de Google
Cloud y copian los valores (el mismo paso a paso de la [guía](docs/guia-client-id.md)). Después,
pega el ID de cliente y el secreto e inicia sesión en el navegador. La carpeta aparece en
`~/Google Drive/Mi unidad`. Otras cuentas entran desde el menú de la cuenta («Agregar otra cuenta») y
reciben su propia carpeta, `~/Google Drive (<correo>)`.

En la bandeja: estado de la sincronización, pausar/reanudar, búsqueda rápida (también por el atajo
global, si el portal de KDE lo acepta), archivos sin conexión, lista de errores, preferencias y salir;
los accesos de la bandeja abren la sección correspondiente de la ventana de Preferencias.

La ventana principal tiene una barra superior con la búsqueda en línea (los resultados aparecen en una
lista desplegable sin abrir otra ventana), el botón Pausar/Reanudar, el engrane de «Más opciones» y la
cuenta en la esquina; antes de la búsqueda está el botón que reduce la barra lateral a iconos. La barra
lateral queda en Inicio, Actividad de sincronización, Carpetas conectadas y Notificaciones. Actividad
e Historial están fusionados: arriba se ve el estado actual de la cola, debajo los filtros **Todo**,
**Sincronizados** y **Eliminados**, y una lista única con icono, nombre, ruta, tamaño, fecha y estado;
al hacer clic en cualquier fila se abre su carpeta contenedora (en los eliminados se intenta la
carpeta local disponible y, si ya no existe, se muestra un aviso). Las Preferencias son una sola
ventana con menú lateral: Mi computadora, Google Drive, Configuración, Archivos sin conexión,
Compartidos conmigo, Unidades compartidas, Lista de errores, Preferencias de notificaciones y Acerca
de. Unidades compartidas tiene dos pestañas en la parte superior: la lista de unidades y
«Administrar unidades compartidas»; cuando no hay unidades, el aviso queda centrado en el recuadro.
Los Vínculos (Drive en la web, preguntas frecuentes, ayuda, privacidad y términos) van centrados al
final de Acerca de, sin leyenda, con dos filas e interlineado corto cuando la ventana es estrecha. El
contenido de cada sección va en un marco redondeado del tono de la barra de búsqueda. En Compartidos
conmigo los botones de cada fila se alinean en celdas invisibles de cuadrícula, con «Agregar acceso
directo a Drive» siempre en dos líneas y los mensajes de error del servicio traducidos al español.

**Menú contextual:** en los archivos y carpetas de Mi unidad, de las unidades compartidas y de las
carpetas sincronizadas locales aparece el submenú **Google Drive**, con abrir en el navegador,
compartir, copiar vínculo, administrar versiones, agregar acceso directo a Drive, Disponible sin
conexión / Solo en línea (marcado según el estado actual), nuevo Documento, Hoja de cálculo o
Presentación de Google en la carpeta, actualizar la carpeta y ver la papelera. En una carpeta que
todavía no se sincroniza el submenú muestra solo **Agregar a Carpetas Sincronizadas**; cuando la
sincronización termina aparece el menú completo, también fuera de la montura. En la carpeta «Unidades
compartidas» crea una unidad nueva y abre la pestaña «Administrar unidades compartidas» dentro
de Unidades compartidas. La opción **Mostrar en
los Lugares del administrador de archivos** de Preferencias agrega la carpeta de Drive a los Lugares
de Dolphin y a los favoritos de Nautilus, Nemo, Caja y Thunar.

| Administrador | Cómo funciona |
|---|---|
| Dolphin (KDE Plasma 6) | complemento que viene en los paquetes `.deb`, `.rpm` y Arch (el menú contextual y las insignias de estado). `scripts/package.sh` lo compila automáticamente si están CMake y KF6, o toma `--dolphin PASTA`; `scripts/install-dev.sh` (instalación en `~/.local`, desde el código fuente) también lo compila e instala, y guarda `QT_PLUGIN_PATH` en `~/.config/environment.d` (vale en la próxima sesión; `--no-dolphin` lo omite). En el `.tar.gz` no viene: Qt solo busca complementos en las carpetas del sistema |
| Nautilus (GNOME, Ubuntu, Pop!_OS 22.04, Zorin), Nemo (Cinnamon, Mint), Caja (MATE), Thunar (Xfce) | extensión que viene en todos los formatos; necesita el paquete de Python del administrador: `nautilus-python`/`python3-nautilus`, `nemo-python`/`python3-nemo`, `python3-caja`/`python-caja` o `thunarx-python`. En Nautilus, Nemo y Caja muestra también los emblemas de estado de los archivos de Drive |
| COSMIC Files (Pop!_OS 24.04) | no acepta extensiones ni submenús: el servicio pone las acciones sueltas, con «Google Drive:» en el nombre, y avisan cuando el elemento no es de Drive |

También hay una CLI:

| Comando | Qué hace |
|---|---|
| `login` / `status [--account <correo>]` | inicia sesión en una cuenta / muestra cuenta, carpeta y subidas pendientes |
| `pin <ruta>` / `unpin <ruta>` | deja disponible sin conexión / solo en línea |
| `pause` / `resume` | pausa y reanuda la sincronización |
| `lost-and-found` | lista las ediciones guardadas por conflicto |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | cierra una cuenta o todas, decidiendo qué hacer con las subidas pendientes (Lost and Found nunca se borra) |
| `open-pointer <archivo>` | abre un `.gdoc`, `.gsheet`… en el navegador (usado por el doble clic) |
| `menu-action <acción> <ruta>…` | ejecuta una acción del menú contextual (usado por COSMIC Files) |
| `uninstall [--purge] [--yes]` | desinstala la app; `--purge` borra también los datos de esta computadora (desconecta la cuenta antes) |

**Servidor MCP:** el programa `gdrive-desktop-linux-mcp` permite que un asistente de IA compatible
con Model Context Protocol (Claude Desktop, Claude Code y otros) consulte y organice Drive a través
del servicio de la app, sin credenciales propias: estado de sincronización de una ruta, vínculo web,
carpetas supervisadas, abrir la ventana Compartir con un correo ya escrito (no se comparte nada sin
que lo confirmes) y agregar una carpeta a la sincronización — `backup` (copia en «Computadoras», la
carpeta se queda donde está) o `stream` (la carpeta va a Mi unidad y un vínculo queda en su lugar; la
original va a la papelera del sistema). Para registrar un cliente MCP:

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

En Claude Code: `claude mcp add google-drive -- gdrive-desktop-linux-mcp`.

Limitaciones conocidas:

- **Vim y Neovim** (con el valor predeterminado `backupcopy=auto`) guardan renombrando el original y
  creando otro: el contenido no se pierde, pero en Drive el archivo obtiene un ID nuevo y el antiguo
  va a la papelera (los vínculos compartidos del antiguo dejan de servir). Con `set backupcopy=yes`
  el ID se conserva.
- Una carpeta creada aquí que aún no se ha subido y se manda a la papelera desaparece solo de esta
  computadora.
- Una cuenta que aún no terminó la primera lectura de Drive y no logra subir al arrancar (sin
  internet o con el inicio de sesión vencido) queda fuera de la lista hasta el siguiente arranque.
- En el modo Réplica, las unidades compartidas siguen en la carpeta de Google Drive (en
  Transmisión), como en la original.

Guion de prueba manual (y lo que ya se comprobó): [docs/testes](docs/testes/README.md).

## Hoja de ruta

Cada etapa sale funcionando antes de la siguiente.

| Versión | Etapa |
|---|---|
| 0.0.x | Diseño y especificación |
| 0.1 | Motor: carpeta virtual, caché, sincronización y modo sin conexión |
| 0.2 | Bandeja, ventana, primer uso con inicio de sesión y preferencias |
| 0.3 | Miniaturas de Google en el administrador de archivos |
| 0.4 | Instaladores para las distribuciones y desinstalador |
| 0.5 | Menú contextual en todos los administradores |
| 0.6 | Rendimiento: CPU en reposo, carpetas grandes, descargas y subidas en paralelo |
| 0.7 | Dolphin completo: iconos de estado, ventanas de compartir y de versiones |
| 0.8 | Varias cuentas y unidades compartidas |
| 0.9 | Respaldo de carpetas, carpetas conectadas, modo réplica y dispositivos |
| 0.10 | Diagnóstico y comentarios, notificaciones restantes, servidor MCP, políticas restantes, ransomware y recuperación de la base de datos |
| 0.11 | Últimos elementos de la ventana, la bandeja y las Preferencias; recorrido de bienvenida; límites de Drive con mensaje propio |
| 1.0 | Paridad con la versión Windows, elemento por elemento en la [matriz de paridad](docs/paridade.md) |
| 1.1 | Pendientes de la 1.0: carreras raras corregidas e insignia de error en las carpetas de la computadora |
| 1.2 | Robustez: el desmontaje, el cambio de carpeta y los avisos no esperan sin fin; errores de permiso en las carpetas de la computadora con texto propio |
| 1.3 | GeraSync, la segunda variante, que entra sin crear ID de cliente |
| 1.4 | Actualización automática: **Actualizar ahora** o **Después**, con releases firmados ← **estamos aquí** |

## Versionado

El proyecto sigue el [Versionado Semántico](https://semver.org/lang/es/) (`MAYOR.MENOR.CORRECCIÓN`).
Todo cambio se registra en el [CHANGELOG](CHANGELOG.md), y cada versión publicada recibe una etiqueta
`vX.Y.Z`.

## Cómo contribuir

Las contribuciones son bienvenidas, ya sea en código, pruebas, traducción, documentación o relatos
de uso. La mejor forma de ayudar es usar la app y abrir un *issue* con lo que salió mal o con
sugerencias. Antes de mandar código, mira cómo ejecutar las pruebas en
[docs/testes](docs/testes/README.md).

Una regla vale para todos: **ningún código, texto, icono, fuente u otro archivo de Google** puede
entrar en el repositorio. El comportamiento de la app oficial se puede estudiar y describir, pero la
implementación tiene que ser propia.

## Preguntas frecuentes

**¿Es oficial?** No. El proyecto no tiene vínculo con Google.

**¿Es seguro?** La app solo accede a tu cuenta mediante la API pública de Google, con tu
autorización (OAuth), y el código es abierto para que cualquiera lo revise.

**¿Por qué Rust?** Por la seguridad de memoria y el rendimiento en un servicio que está corriendo
todo el tiempo y manipula tus archivos.

## Aviso legal

Este proyecto no tiene vínculo con Google LLC ni cuenta con su respaldo. «Google Drive» y «Google
Fotos» son marcas registradas de Google LLC y se mencionan aquí solo para indicar compatibilidad.

## Licencia

[GNU GPL v3.0](LICENSE): puedes usar, estudiar, modificar y redistribuir la app. Las versiones
modificadas distribuidas también deben tener el código abierto.
