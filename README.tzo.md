<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="Ikono de gdrive-desktop-linux" width="128">
</p>

# gdrive-desktop-linux

![Versión](https://img.shields.io/badge/versi%C3%B3n-1.4.32-blue)
![Estado](https://img.shields.io/badge/estado-estable-brightgreen)
![Licencia](https://img.shields.io/badge/licencia-GPL--3.0-green)
![Lenguaje](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**K'opetik:** [Español](README.md) · [Português (Brasil)](README.pt-BR.md) · [English](README.en.md) · [中文（简体）](README.zh-CN.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Русский](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixteco](README.mix.md) · [Tsotsil](README.tzo.md)

Cliente **no oficial** de Google Drive sventa Linux, tz'ib'em ta Rust, xchi'uk mismo
comportamiento, aspecto xchi'uk funcionalidades jech ko'ol Google Drive sventa computadora (versión Windows).

> **Fork:** li repositorio li'e (`MusiCrazyJavier/gdrive-desktop-linux`) ta x-guardar li código del proyecto
> original, s documentación traducida ta español xchi'uk compilaciones xchi'uk li traducción `es-MX`, li
> integración xchi'uk administradores de archivos xchi'uk li correcciones de seguridad. Ta x-publicar li compilaciones
> ta [releases del fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases). Li
> proyecto original ta portugués oy ta
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).

---

## K'u yu'un oy li proyecto li'e

Google ta x-ofrecer Google Drive sventa computadora solo sventa Windows xchi'uk macOS. Ta Linux, li opciones
oy ora e ja' montar Drive xchi'uk herramientas genéricas de línea de comandos o usar solo li navegador.
Mu'yuk jun ta x-ofrecer li experiencia de app oficial: instalar, och ta cuenta xchi'uk oy jun carpeta b'ay
ta x-kux li archivos ta nube hasta k'alal cha jev, xchi'uk icono ta bandeja, «Disponible sin internet» xchi'uk
respaldo de carpetas.

Li proyecto li'e ta x-k'an cha tz'ak li hueco taje xchi'uk jun app **nativa de Linux**, pasem desde cero.

## K'usi ta x-pas li app e

<p align="center">
  <img src="docs/imagens/tzo/janela-principal.png" alt="Ventana principal: barra de arriba xchi'uk búsqueda en línea, pausa, engrane xchi'uk cuenta; barra lateral xu' x-ts'ap xchi'uk tarjetas de Inicio" width="720">
</p>

| Área | Estado |
|---|---|
| **Carpeta de Drive** | ✅ Skotol Mi Drive ta `~/Google Drive/Mi unidad` xchi'uk li drive compartidos ta `~/Google Drive/Unidades compartidas` (k'alal oy ta cuenta); ta x-kux li archivos ta nube sok ta x-descargar solo k'alal cha jev (sok solo li tramos leídos). Ta modo Réplica, ta x-kom skotol Mi Drive ta jun carpeta de computadora. |
| **Sin internet** | ✅ «Disponible sin internet» ta archivos xchi'uk carpetas, xchi'uk «Solo con internet» sventa liberar espacio ta mismo ora; li cambios pasem sin internet ta x-subir k'alal ta x-sut li conexión e. |
| **Sincronización** | ✅ Subida xchi'uk descarga automáticas, cola ta x-kom asta reinicios, conflictos guardados ta Lost and Found, basura (restaurar ja' cha arrastrar ta s lugar), límites de ancho de banda xchi'uk pausa. |
| **Documentos de Google** | ✅ Documentos, Hojas de cálculo xchi'uk Presentaciones ta x-lok' ta carpeta sok ta x-jev ta navegador xchi'uk doble clic; ta carpetas sincronizadas xu' x-convertir ta Microsoft Office (`.docx`, `.xlsx`, `.pptx`) o OpenDocument (`.odt`, `.ods`, `.odp`) lok' ta Preferencias › Ajustes xchi'uk li cambios locales ta x-sut ta mismo Documento de Google. |
| **Bandeja xchi'uk ventana** | ✅ Icono ta bandeja, ventana principal minimalista xchi'uk búsqueda en línea xu' x-jev, botón de pausa xchi'uk engrane de «Mas opciones» ta barra de arriba, botón sventa x-ts'ap li barra lateral antes de búsqueda, actividad xchi'uk historial unidos xchi'uk estado de la cola xchi'uk filtros Todo/Sincronizados/Borrados, Preferencias unificadas xchi'uk menú lateral (Mi computadora, Google Drive, Ajustes, Archivos sin internet, Compartido conmigo, Drive compartidos —xchi'uk pestañas Lista xchi'uk Administrar—, Lista de errores, Preferencias de notificaciones xchi'uk Acerca de, xchi'uk li Vínculos centrados ta final de Acerca de), notificaciones xchi'uk menú de cuenta xchi'uk foto xchi'uk uso del espacio. |
| **Idiomas** | ✅ Español (México), portugués (Brasil) xchi'uk inglés oy ta instalación; chino mandarín, hindi, árabe estándar moderno, francés, ruso, náhuat, maya, mixteco xchi'uk tsotsil ta x-descargar lok' ta repositorio k'alal cha escoger. Ta Preferencias › Ajustes › Idioma, «Automático» ta x-k'ot li idioma del sistema; li ventana, li menús, li avisos xchi'uk li notificaciones ta x-usar li idioma la x-escoger. |
| **Primer uso** | ✅ Guía del Client ID ta dentro de app, xchi'uk botones ta x-jev jujun página de Google Cloud, Resumen de k'usi la x-escoger xchi'uk recorrido ta ventana principal. |
| **Miniaturas** | ✅ Ta x-il li imágenes xchi'uk miniatura ta Dolphin xchi'uk yan administradores de archivos, ta x-usar miniaturas de Google, sin descargar li archivos e. |
| **Navegador de nube** | ✅ Ta barra lateral ta ventana principal: ta x-lista Mi unidad, Compartidos conmigo xchi'uk li unidades compartidas habilitadas xchi'uk migas de pan, filtro sventa carpeta, jev ta web, copiar vínculo, compartir, mover ta basura xchi'uk crear carpetas, Documentos, Hojas de cálculo o Presentaciones. |
| **Modo headless (servidor)** | ✅ `gdrive-desktop-linuxd --headless` (o `GDL_HEADLESS=1`): ta x-sincronizar carpetas de computadora sin montar FUSE ni integraciones de escritorio, sok credenciales ta jun archivo privado; li CLI xu' x-beetik iniciar sesión, agregar/quitar/cambiar sentido ta carpetas xchi'uk editar preferencias. |
| **Menú contextual** | ✅ Jev ta navegador, copiar enlace (xchi'uk aviso buch'u xu' x-jev), agregar atajo ta Drive, agregar jun carpeta ta Carpetas sincronizadas (solo opción ta carpetas mu to sincronizadas), sin internet / solo con internet ta montura xchi'uk ta carpetas sincronizadas locales, nuevo Documento, Hoja de cálculo o Presentación, actualizar xchi'uk basura, ta Dolphin, Nautilus, Nemo, Caja, Thunar xchi'uk COSMIC Files. |
| **Compartir xchi'uk versiones** | ✅ Lok' ta menú contextual: ventana Compartir (personas, roles, acceso general xchi'uk enlace), Administrar versiones (descargar, restaurar, guardar para siempre) xchi'uk archivos de Office jevem ta Documentos, Hojas de cálculo o Presentaciones. |
| **Instalación xchi'uk desinstalación** | ✅ Paquetes `.deb`, `.rpm`, Arch xchi'uk `.tar.gz`, xchi'uk jun desinstalador xchi'uk opción sventa borrar también li datos de computadora. |
| **Iconos de estado** | ✅ Ta nube, descargado (ta caché), sin internet (fijado), ta x-sincronizar, ta conflicto xchi'uk error, ta Dolphin (también ta carpetas sincronizadas de computadora) xchi'uk ta Nautilus, Nemo xchi'uk Caja sventa archivos de Drive. Li carpeta de Drive ta x-kom fuera del indexador de KDE (Baloo), buch'u ta x-descargar skotol sventa leer. |
| **Respaldo xchi'uk réplica** | ✅ Carpetas de computadora sincronizadas xchi'uk «Computadoras» ta Drive, Mi Drive ta modo Réplica (copia completa ta jun carpeta común, xchi'uk cambio ta s sut ta Transmisión) xchi'uk respaldo de memorias USB xchi'uk tarjetas de memoria k'alal ta x-conectar. |
| **Cuentas** | ✅ Hasta 4 cuentas de Google ta mismo tiempo, jujun xchi'uk s carpeta (xu' x-cambiar), ta x-cambiar lok' ta menú de cuenta. |
| **Drive compartidos** | ✅ Ta carpeta de jujun cuenta xchi'uk ta Preferencias › Drive compartidos, xchi'uk cha' pestañas: li lista de drives (jev ta carpeta o ta web) xchi'uk «Administrar drive compartidos» sventa activar/desactivar, crear jun nueva xchi'uk guardar. |
| **Protección xchi'uk recuperación** | ✅ Archivos tz'ib'em otra vez xchi'uk apariencia de cifrado yu'un virus, o renombrados en masa ta extensiones de cifrado, ta x-pausar li subidas sok ta x-k'an confirmación; datos locales dañados ta x-pas otra vez lok' ta Drive, xchi'uk ediciones pendientes guardadas ta Lost and Found, xu' x-mover skotol ta jun carpeta la x-escoger. |
| **Avisos** | ✅ Mu'yuk permiso, cuenta bloqueada, almacenamiento casi lleno, disco lleno, subidas detenidas por días, elementos recuperados, límites de Drive, inicio de sesión bloqueado yu'un organización, elementos movidos b'ay yan personas ta x-il, nueva versión de app xchi'uk li yan e, jujun tipo xu' x-apagar ta Preferencias de notificaciones. Li avisos xchi'uk acciones ta x-mostrar xchi'uk texto ta arriba xchi'uk botones aparte, sok ta x-ch'ay ta lista k'alal ta x-atender. |
| **Actualizaciones** | ✅ K'alal ta x-encontrar jun nueva versión, li app ta x-ofrecer **Actualizar ora** o **Después** (ta notificación, ta bandeja xchi'uk ta Preferencias › Acerca de) sok ta x-instalar s tu'un, ta x-verificar firma del proyecto. |
| **Diagnóstico xchi'uk comentarios** | ✅ Registro detallado, paquete de información de diagnóstico sin tokens ni correos, Enviar comentarios (issue ya lleno) xchi'uk informe de fallos, enviado solo yu'un vo'ote. |
| **Asistentes de IA** | ✅ Servidor MCP: estado xchi'uk enlace de jun ruta, carpetas supervisadas, ventana Compartir xchi'uk correo ya tz'ib'em xchi'uk agregar carpetas ta sincronización. |

Li lista completa xchi'uk detallada oy ta especificación ta [`docs/`](docs/).

### Pantallas

| Ventana principal | Actividad de sincronización |
|---|---|
| ![Ventana principal xchi'uk búsqueda en línea, pausa, engrane, cuenta xchi'uk barra lateral xu' x-ts'ap](docs/imagens/tzo/janela-principal.png) | ![Actividad xchi'uk historial unidos xchi'uk estado de la cola xchi'uk filtros Todo, Sincronizados xchi'uk Borrados](docs/imagens/tzo/atividade.png) |
| **Och ta cuenta (primer uso)** | **Búsqueda en línea** |
| ![Guía del Client ID ta primer uso](docs/imagens/tzo/primeiro-uso.png) | ![Resultados xu' x-jev de búsqueda ta barra de arriba](docs/imagens/tzo/pesquisa.png) |
| **Menú de cuenta** | **Menú de mas opciones (engrane)** |
| ![Menú de cuenta xchi'uk foto, uso del espacio xchi'uk «Agregar otra cuenta»](docs/imagens/tzo/menu-da-conta.png) | ![Menú de mas opciones xchi'uk comentarios, diagnóstico, Preferencias xchi'uk Acerca de](docs/imagens/tzo/mais-opcoes.png) |
| **Preferencias › Google Drive** | **Preferencias › Ajustes** |
| ![Sección Google Drive de Preferencias xchi'uk menú lateral unificado](docs/imagens/tzo/preferencias.png) | ![Sección Ajustes de Preferencias xchi'uk menú lateral unificado](docs/imagens/tzo/configuracoes.png) |
| **Preferencias › Mi computadora** | **Preferencias › Archivos sin internet** |
| ![Sección Mi computadora xchi'uk carpetas, dispositivos xchi'uk exclusiones](docs/imagens/tzo/meu-computador.png) | ![Sección Archivos sin internet xchi'uk barra de uso del disco xchi'uk elementos fijados](docs/imagens/tzo/arquivos-off-line.png) |
| **Preferencias › Compartido conmigo** | **Preferencias › Drive compartidos** |
| ![Sección Compartido conmigo xchi'uk botones alineados ta cuadrícula](docs/imagens/tzo/compartilhados.png) | ![Drive compartidos xchi'uk pestañas Lista xchi'uk Administrar; li lista ta x-jev jujun drive ta carpeta o ta web](docs/imagens/tzo/visao-drives.png) |
| **Preferencias › Drive compartidos › Administrar** | **Preferencias › Replicar Mi Drive** |
| ![Pestaña Administrar drive compartidos xchi'uk jun llave sventa jujun drive xchi'uk Nueva drive compartida](docs/imagens/tzo/drives-compartilhados.png) | ![Diálogo sventa replicar Mi Drive xchi'uk tamaño sventa descargar xchi'uk espacio libre](docs/imagens/tzo/espelhar.png) |
| **Preferencias › Preferencias de notificaciones** | **Preferencias › Lista de errores** |
| ![Sección Preferencias de notificaciones xchi'uk jun llave sventa jujun familia de aviso](docs/imagens/tzo/notificacoes.png) | ![Sección Lista de errores de Preferencias](docs/imagens/tzo/erros.png) |
| **Compartir** | **Administrar versiones** |
| ![Ventana Compartir xchi'uk personas, roles xchi'uk acceso general](docs/imagens/tzo/compartilhar.png) | ![Versiones guardadas de jun archivo, de actual asta mas antigua](docs/imagens/tzo/versoes.png) |
| **Agregar atajo ta Drive** | **Preferencias › Acerca de** |
| ![Elección de carpeta del atajo: Mi Drive xchi'uk drive compartidos](docs/imagens/tzo/adicionar-atalho.png) | ![Sección Acerca de ta Preferencias xchi'uk versión, licencia xchi'uk enlaces rápidos ta final](docs/imagens/tzo/sobre.png) |
| **Desinstalar** | **Enviar comentarios** |
| ![Ventana ta x-k'an mi ta x-borrar también li datos de computadora](docs/imagens/tzo/desinstalar.png) | ![Enviar comentarios: tipo, descripción xchi'uk paquete de diagnóstico opcional](docs/imagens/tzo/feedback.png) |
| **Resumen del primer uso** | **Recorrido de ventana principal** |
| ![Resumen xchi'uk cuenta, modo de Mi Drive xchi'uk carpetas la x-escoger](docs/imagens/tzo/resumo.png) | ![Globo del recorrido ta tarjetas de Inicio](docs/imagens/tzo/tour.png) |

## K'u ta x-trabajar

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

### Diferencias inevitables xchi'uk li app oficial e

- **Actualizaciones lok' ta nube:** ta x-k'ot ta segundos, pero mu ta mismo ora. Li app oficial ta x-usar
  jun canal de notificación interno de Google mu disponible sventa terceros.
- **Inicio de sesión:** nunca ta x-usar li identidad de app oficial. Ta variante gdrive-desktop-linux,
  jujun persona ta x-pas s Client ID ta Google Cloud, xchi'uk guía ta dentro de app o li
  [guía paso a paso](docs/guia-client-id.md); GeraSync ta x-usar li Client ID del proyecto, oy xa ta
  compilación.
- **Avisos k'alal ta x-mover ta carpetas compartidas:** li app oficial ta x-k'an antes de mover; jun carpeta
  montada mu xu' x-k'an ta unem de jun `mv`, jech li aviso ta x-k'ot después, ta x-al
  buch'u la x-k'ot ta ver li elemento (sok xu' x-apagar).
- **Versiones de jun archivo:** ta lugar de jun carpeta oculta xchi'uk versiones, li menú contextual
  ta x-jev li ventana «Administrar versiones» (descargar, restaurar, guardar para siempre).
- **Basura:** li `.Papelera de Drive` de carpeta e solo lectura; sventa restaurar, arrastra li
  elemento ta jun carpeta de Drive (o usa li basura del administrador de archivos, ta x-enviar ta
  basura de Drive).
- **Informe de fallos:** nunca ta x-lok' s tu'un. Xchi'uk informe automático activado, li app ta x-ofrecer
  enviarlo después de jun fallo sok vo'ote ta x-revisar antes.
- **Respaldos de carpetas:** li API pública mu ta x-pas li sección «Computadoras» ta Drive. Li respaldos
  ta x-kom ta `Mi unidad/Computadoras/<nombre-de-la-computadora>/`, sok li carpeta de app ta x-mostrar
  «Computadoras» jech ko'ol original.
- **Carpetas de red (NAS):** xu' x-sincronizar jech ko'ol carpetas de computadora: ta x-comparar cada 6 hora (sin inotify) sok ta x-usar por defecto Sno'ox x-subir (respaldo); li Réplica e sigue ta x-rechazar volúmenes de red.
- **Conversión Documentos de Google:** opcional sok desactivada ta fábrica ta Preferencias › Ajustes › Documentos de Google; Documentos, Hojas de cálculo xchi'uk Presentaciones ta x-guardar jech ko'ol Microsoft Office o OpenDocument ta carpetas sincronizadas sok li cambios ta x-sut ta Google. Li montura de Transmisión ta x-kom xchi'uk li punteros sok li formato ta x-kambiar sin reiniciar (li copias locales editadas ta x-kom jech ko'ol archivos binarios aparte).
- **«Agregar ta réplica» ta menú de Dolphin:** mu oy, yu'un ta Linux li Réplica e siempre
  de skotol Mi Drive (mu de carpetas la x-escoger).
- **Atajo global:** ta x-usar solo li portal XDG GlobalShortcuts, buch'u Plasma 6 xchi'uk GNOME 48 oy xa;
  sin portal, li atajo ta x-kom desactivado sok li Preferencias ta x-al.
- **«Preguntar ta Gemini» ta menú de Dolphin:** mu'yuk dirección pública sventa jev jun archivo ta
  Gemini; li tarjeta de ventana principal ta x-bat ta página de Gemini.
- **Sin límite de 4 GB por archivo** de unidad virtual de Windows: ta li'e li límite e ja' li de nube.
- **Ta x-kom fuera:** presencia en tiempo real de Office, complementos de Outlook/Meet xchi'uk respaldo ta
  Google Fotos (descontinuado yu'un Google).

Li especificación completa oy ta
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md).

## Cha' variantes: gdrive-desktop-linux xchi'uk GeraSync

Li releases del proyecto original ta x-k'ot xchi'uk instaladores de cha' variantes del mismo código. Escoge
jun (o cha'ich': ta x-kom ta mismo computadora, jujun xchi'uk s carpeta, datos, servicio xchi'uk
icono). Li compilaciones de fork li'e ta x-publicar li variante `gdrive-desktop-linux`; GeraSync ta x-kom to
ta releases del proyecto original.

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| Inicio de sesión | vo'ote ta x-pas a Client ID ta Google Cloud ([guía](docs/guia-client-id.md)) | instala sok och ta cuenta: li Client ID oficial oy xa ta unem |
| Archivos del release | `gdrive-desktop-linux*` | `gerasync*` |
| Carpeta | `~/Google Drive` | `~/GeraSync` |
| Sitio | li página li'e | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

GeraSync oy ta verificación yu'un Google. Hasta k'alal tz'ak, li pantalla de inicio de sesión ta x-mostrar
li aviso de app mu to verificada (clic ta Avanzado, después ta Acceder a GeraSync) sok ta x-aplicar
li límite de 100 cuentas de Google sventa apps ta verificación. Li material de solicitud oy ta
[`docs/verificacao-google/`](docs/verificacao-google/checklist.md).

## K'u ta x-instalar

**1. Instalar.** Descarga lok' ta [página de releases del fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
li archivo de a distribución (64 bits, x86_64). Sventa GeraSync, usa li releases del
[proyecto original](https://github.com/junior9283/gdrive-desktop-linux/releases/latest) sok cambia
`gdrive-desktop-linux` ta `gerasync` ta s nombre li archivo:

| Distribución | Archivo | K'u ta x-instalar |
|---|---|---|
| Ubuntu 22.04+, Debian 12+, Mint, Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora, Nobara, openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm` (openSUSE: `sudo zypper install --allow-unsigned-rpm ./…rpm`) |
| Arch, Manjaro, EndeavourOS, CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| Cualquier otra | `.tar.gz` | instala FUSE 3 xchi'uk WebKitGTK 4.1 de distribución; después `tar -xzf gdrive-desktop-linux-*.tar.gz` xchi'uk `./gdrive-desktop-linux-*/install.sh` (ta x-instalar ta `~/.local`, sin root) |

Li `SHA256SUMS` del release ta x-verificar li archivos descargados
(`sha256sum -c --ignore-missing SHA256SUMS`), sok li `SHA256SUMS.minisig` ta x-verificar li mismo
`SHA256SUMS` xchi'uk llave del proyecto (li mismo ta x-usar li app antes de actualizarse s tu'un):

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**Actualizaciones.** Jun vez ta jujun día (xchi'uk k'alal ta x-jev Preferencias › Acerca de) li app ta x-sa' jun nueva versión
ta GitHub. Mi ta x-encontrar, ta x-ofrecer **Actualizar ora** o **Después** (ta notificación, ta menú de
bandeja xchi'uk Preferencias › Acerca de): ta x-descargar li paquete de a formato, ta x-verificar firma sok ta x-instalar
(li paquetes del sistema ta x-k'an contraseña de administrador; li `.tar.gz` mu). Buch'u la x-compilar
li código e solo ta x-k'ot li aviso xchi'uk enlace de versión.

<details>
<summary>O compilar li código e</summary>

Dependencias (Rust 1.99 o posterior, FUSE 3 xchi'uk li bibliotecas de ventana):

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

Compilar xchi'uk instalar sventa a usuario, sin root (ta `~/.local`):

```bash
scripts/install-dev.sh                 # compila en release e instala
scripts/install-dev.sh --dry-run       # solo muestra lo que instalaría
scripts/install-dev.sh --prefix /otro/lugar
```

Ta x-instalar li cuatro programas (servicio, CLI, bandeja xchi'uk ventana), li servicio de usuario (systemd),
li activación del servicio xchi'uk de ventana yu'un D-Bus, li atajo ta menú de aplicaciones,
li jev de punteros `.gdoc`, li iconos xchi'uk extensión del menú contextual sventa Nautilus,
Nemo, Caja xchi'uk Thunar. Li complementos de Dolphin (menú xchi'uk insignias de estado) ta x-compilar xchi'uk
`integrations/dolphin/build.sh` (CMake xchi'uk KF6); `scripts/package.sh` ta x-pas s tu'un sok ta x-incluir ta
paquetes (o usa `--dolphin PASTA`), sok `install-dev.sh` ta x-instalar ta `~/.local`.

`scripts/package.sh dist` ta x-pas li mismo instaladores del release (ta x-k'an
[nfpm](https://nfpm.goreleaser.com)).

GeraSync ta x-compilar xchi'uk `--flavor gerasync` ta cha' scripts (`scripts/install-dev.sh --flavor
gerasync`, `scripts/package.sh --flavor gerasync dist`) sok ta x-k'an li Client ID ta variables
`GERASYNC_CLIENT_ID` xchi'uk `GERASYNC_CLIENT_SECRET`; sventa prueba sin li'e, `GERASYNC_ALLOW_FAKE_CREDS=1`
ta x-usar jun falso (mu ta x-och ta cuenta). `scripts/cargo-gerasync.sh` ta x-run cualquier comando de cargo
ta variante taje (ej. `scripts/cargo-gerasync.sh test --workspace`).

</details>

**Desinstalar:** lok' ta elemento **Desinstalar Google Drive** ta menú de aplicaciones o lok' ta
botón **Desinstalar…** ta Preferencias › Acerca de. Li ventana ta x-k'an mi ta x-borrar también li datos de
computadora li'e (cuenta conectada, caché, archivos sin internet, miniaturas xchi'uk preferencias; li
copias de Lost and Found ta x-kom) sok, mi lok' ta paquete li app e, li sistema ta x-k'an contraseña de
administrador. Lok' ta tienda o terminal (`apt remove`, `dnf remove`, `pacman -R`) solo ta x-lok' li
programas sok ta x-kom li datos, jech ko'ol estándar ta Linux; buch'u la x-instalar xchi'uk `.tar.gz` también
xu' x-run `./uninstall.sh`.

**2. Jev:** sa' **Google Drive** ta menú de aplicaciones (o run
`gdrive-desktop-linux-tray`). Li bandeja ta x-activar li servicio sok, sin cuenta, ta x-jev primer uso, buch'u
ta x-pas guía sventa creación de a Client ID parte por parte, xchi'uk botones ta x-jev jujun página de Google
Cloud sok ta x-copiar li valores (li mismo paso a paso de [guía](docs/guia-client-id.md)). Después,
pega li Client ID xchi'uk li secreto sok och ta cuenta ta navegador. Li carpeta ta x-lok' ta
`~/Google Drive/Mi unidad`. Yan cuentas ta x-och lok' ta menú de cuenta («Agregar otra cuenta») sok
ta x-k'ot s carpeta propio, `~/Google Drive (<correo>)`.

Ta bandeja: estado de sincronización, pausar/reanudar, búsqueda rápida (también yu'un atajo
global, mi ta x-aceptar li portal de KDE), archivos sin internet, lista de errores, preferencias xchi'uk salir;
li accesos de bandeja ta x-jev li sección correspondiente ta ventana de Preferencias.

Li ventana principal oy barra de arriba xchi'uk búsqueda en línea (li resultados ta x-lok' ta jun
lista xu' x-jev sin jev yan ventana), li botón Pausar/Reanudar, li engrane de «Mas opciones» xchi'uk li
cuenta ta esquina; antes de búsqueda oy li botón ta x-ts'ap li barra lateral ta iconos. Li barra
lateral oy: Inicio, Actividad de sincronización, Carpetas conectadas xchi'uk Notificaciones. Actividad
xchi'uk Historial unidos: ta arriba ta x-il li estado actual de cola, ta abajo li filtros **Todo**,
**Sincronizados** xchi'uk **Borrados**, xchi'uk jun solo lista xchi'uk icono, nombre, ruta, tamaño, fecha xchi'uk estado;
k'alal cha clic ta jujun fila ta x-jev s carpeta contenedora (ta borrados ta x-intentar li
carpeta local disponible sok, mi mu xa oy, ta x-mostrar jun aviso). Li Preferencias ja' jun solo
ventana xchi'uk menú lateral: Mi computadora, Google Drive, Ajustes, Archivos sin internet,
Compartido conmigo, Drive compartidos, Lista de errores, Preferencias de notificaciones xchi'uk Acerca
de. Drive compartidos oy cha' pestañas ta parte de arriba: li lista de drives xchi'uk
«Administrar drive compartidos»; k'alal mu'yuk drives, li aviso ta x-kom centrado ta recuadro.
Li Enlaces (Drive ta web, preguntas frecuentes, ayuda, privacidad xchi'uk términos) ta x-bat centrados ta
final de Acerca de, sin leyenda, xchi'uk cha' filas xchi'uk interlineado corto k'alal estrecha li ventana e. Li
contenido de jujun sección ta x-bat ta jun marco redondeado del tono de barra de búsqueda. Ta Compartido
conmigo li botones de jujun fila ta x-alinear ta celdas invisibles de cuadrícula, xchi'uk «Agregar atajo
ta Drive» siempre ta cha' líneas xchi'uk li mensajes de error del servicio traducidos ta español.

**Menú contextual:** ta archivos xchi'uk carpetas de Mi Drive, de drives compartidos xchi'uk de
carpetas sincronizadas locales ta x-lok' li submenú **Google Drive**, xchi'uk jev ta navegador,
compartir, copiar enlace, administrar versiones, agregar atajo ta Drive, Disponible sin
internet / Solo con internet (marcado jech ko'ol estado actual), nuevo Documento, Hoja de cálculo o
Presentación de Google ta carpeta, actualizar carpeta xchi'uk ver basura. Ta jun carpeta mu to
sincronizada li submenú ta x-mostrar solo **Agregar ta Carpetas sincronizadas**; k'alal tz'ak
sincronización ta x-lok' li menú completo, también fuera de montura. Ta carpeta «Drive
compartidos» ta x-pas jun drive nueva sok ta x-jev li pestaña «Administrar drive compartidos» ta dentro
de Drive compartidos. Li opción **Mostrar ta
Lugares del administrador de archivos** ta Preferencias ta x-agregar li carpeta de Drive ta Lugares
de Dolphin xchi'uk ta favoritos de Nautilus, Nemo, Caja xchi'uk Thunar.

| Administrador | K'u ta x-trabajar |
|---|---|
| Dolphin (KDE Plasma 6) | complemento ta x-k'ot ta paquetes `.deb`, `.rpm` xchi'uk Arch (menú contextual xchi'uk insignias de estado). `scripts/package.sh` ta x-compilar s tu'un mi oy CMake xchi'uk KF6, o ta x-usar `--dolphin PASTA`; `scripts/install-dev.sh` (instalación ta `~/.local`, lok' ta código fuente) también ta x-compilar sok ta x-instalar, sok ta x-guardar `QT_PLUGIN_PATH` ta `~/.config/environment.d` (ta x-trabajar ta siguiente sesión; `--no-dolphin` ta x-omitir). Ta `.tar.gz` mu ta x-k'ot: Qt solo ta x-sa' complementos ta carpetas del sistema |
| Nautilus (GNOME, Ubuntu, Pop!_OS 22.04, Zorin), Nemo (Cinnamon, Mint), Caja (MATE), Thunar (Xfce) | extensión ta x-k'ot ta skotol formatos; ta x-k'an li paquete de Python del administrador: `nautilus-python`/`python3-nautilus`, `nemo-python`/`python3-nemo`, `python3-caja`/`python-caja` o `thunarx-python`. Ta Nautilus, Nemo xchi'uk Caja ta x-mostrar también li emblemas de estado de archivos de Drive |
| COSMIC Files (Pop!_OS 24.04) | mu ta x-aceptar extensiones ni submenús: li servicio ta x-pas li acciones sueltas, xchi'uk «Google Drive:» ta nombre, sok ta x-al aviso k'alal mu de Drive li elemento e |

Oy también jun CLI:

| Comando | K'usi ta x-pas |
|---|---|
| `login` / `status [--account <correo>]` | ta x-och ta cuenta / ta x-mostrar cuenta, carpeta xchi'uk subidas pendientes |
| `pin <ruta>` / `unpin <ruta>` | ta x-kom disponible sin internet / solo con internet |
| `pause` / `resume` | ta x-pausar xchi'uk ta x-reanudar sincronización |
| `lost-and-found` | ta x-listar li ediciones guardadas yu'un conflicto |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | ta x-ts'ap jun cuenta o skotol, ta x-decidir k'usi ta x-pas xchi'uk subidas pendientes (Lost and Found nunca ta x-borrar) |
| `open-pointer <archivo>` | ta x-jev jun `.gdoc`, `.gsheet`… ta navegador (ta x-usar yu'un doble clic) |
| `menu-action <acción> <ruta>…` | ta x-run jun acción del menú contextual (ta x-usar yu'un COSMIC Files) |
| `uninstall [--purge] [--yes]` | ta x-desinstalar li app; `--purge` ta x-borrar también li datos de computadora li'e (desconecta cuenta antes) |

**Servidor MCP:** li programa `gdrive-desktop-linux-mcp` ta x-permitir ke jun asistente de IA compatible
xchi'uk Model Context Protocol (Claude Desktop, Claude Code xchi'uk yan) ta x-preguntar sok ta x-organizar Drive ta
servicio de app, sin credenciales propias: estado de sincronización de jun ruta, enlace web,
carpetas supervisadas, jev li ventana Compartir xchi'uk correo ya tz'ib'em (mu'yuk k'usi ta x-compartir sin
cha confirmar) xchi'uk agregar jun carpeta ta sincronización — `backup` (copia ta «Computadoras», li
carpeta ta x-kom b'ay oy) o `stream` (li carpeta ta x-bat ta Mi Drive sok jun enlace ta x-kom ta s lugar; li
original ta x-bat ta basura del sistema). Sventa registrar jun cliente MCP:

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

Ta Claude Code: `claude mcp add google-drive -- gdrive-desktop-linux-mcp`.

Limitaciones conocidas:

- **Vim xchi'uk Neovim** (xchi'uk valor predeterminado `backupcopy=auto`) ta x-guardar ta renombrar li original sok ta x-pas
  jun yan: mu ta x-ch'ay li contenido, pero ta Drive ta x-k'ot jun nuevo ID ta archivo sok li antiguo
  ta x-bat ta basura (li enlaces compartidos del antiguo mu xa ta x-trabajar). Xchi'uk `set backupcopy=yes`
  ta x-kom li ID.
- Jun carpeta pasem ta li'e mu to la x-subir sok ta x-enviar ta basura solo ta x-ch'ay ta computadora li'e.
- Jun cuenta mu to la x-tz'ak primera lectura de Drive sok mu xu' x-subir k'alal ta x-liki (sin
  internet o xchi'uk inicio de sesión vencido) ta x-kom fuera de lista hasta siguiente arranque.
- Ta modo Réplica, li drive compartidos ta x-kom to ta carpeta de Google Drive (ta
  Transmisión), jech ko'ol original.

Guion de prueba manual (xchi'uk k'usi oy xa comprobado): [docs/testes](docs/testes/README.md).

## Hoja de ruta

Jujun etapa ta x-lok' ta x-trabajar antes de siguiente.

| Versión | Etapa |
|---|---|
| 0.0.x | Diseño xchi'uk especificación |
| 0.1 | Motor: carpeta virtual, caché, sincronización xchi'uk modo sin internet |
| 0.2 | Bandeja, ventana, primer uso xchi'uk inicio de sesión xchi'uk preferencias |
| 0.3 | Miniaturas de Google ta administrador de archivos |
| 0.4 | Instaladores sventa distribuciones xchi'uk desinstalador |
| 0.5 | Menú contextual ta skotol administradores |
| 0.6 | Rendimiento: CPU en reposo, carpetas grandes, descargas xchi'uk subidas en paralelo |
| 0.7 | Dolphin completo: iconos de estado, ventanas de compartir xchi'uk de versiones |
| 0.8 | Jay cuentas xchi'uk drive compartidos |
| 0.9 | Respaldo de carpetas, carpetas conectadas, modo réplica xchi'uk dispositivos |
| 0.10 | Diagnóstico xchi'uk comentarios, notificaciones restantes, servidor MCP, políticas restantes, ransomware xchi'uk recuperación de base de datos |
| 0.11 | Últimos elementos de ventana, bandeja xchi'uk Preferencias; recorrido de bienvenida; límites de Drive xchi'uk mensaje propio |
| 1.0 | Paridad xchi'uk versión Windows, elemento por elemento ta [matriz de paridad](docs/paridade.md) |
| 1.1 | Pendientes de 1.0: carreras raras corregidas xchi'uk insignia de error ta carpetas de computadora |
| 1.2 | Robustez: desmontaje, cambio de carpeta xchi'uk avisos mu ta x-esperar sin fin; errores de permiso ta carpetas de computadora xchi'uk texto propio |
| 1.3 | GeraSync, li segunda variante, ta x-och sin crear Client ID |
| 1.4 | Actualización automática: **Actualizar ora** o **Después**, xchi'uk releases firmados ← **oyot ta li'e** |

## Versionado

Li proyecto ta x-tun li [Versionado Semántico](https://semver.org/lang/es/) (`MAYOR.MENOR.CORRECCIÓN`).
Skotol cambio ta x-registrar ta [CHANGELOG](CHANGELOG.md), sok jujun versión publicada ta x-k'ot jun etiqueta
`vX.Y.Z`.

## K'u ta x-colaborar

Ta x-k'an colaboraciones, ya sea ta código, pruebas, traducción, documentación o relatos
de uso. Li mejor forma sventa kolta ja' usar li app sok jev jun *issue* xchi'uk k'usi chopol la x-lok' o xchi'uk
sugerencias. Antes de enviar código, il k'u ta x-run pruebas ta
[docs/testes](docs/testes/README.md).

Jun regla ta x-trabajar sventa skotol: **mu'yuk código, texto, icono, fuente u yan archivo de Google** xu'
x-och ta repositorio. Li comportamiento de app oficial xu' x-estudiar xchi'uk x-descripción, pero li
implementación ta x-k'an oy s tu'un.

## Preguntas frecuentes

**¿Oficial?** Mu. Li proyecto mu oy relación xchi'uk Google.

**¿Seguro?** Li app solo ta x-och ta a cuenta ta API pública de Google, xchi'uk a
autorización (OAuth), sok abierto li código sventa cualquier persona xu' x-revisar.

**¿K'u yu'un Rust?** Yu'un seguridad de memoria xchi'uk rendimiento ta jun servicio ta x-run
skotol tiempo sok ta x-manipular a archivos.

## Aviso legal

Li proyecto li'e mu oy relación xchi'uk Google LLC ni oy s respaldo. «Google Drive» xchi'uk «Google
Fotos» ja' marcas registradas de Google LLC sok ta x-mencionar ta li'e solo sventa indicar compatibilidad.

## Licencia

[GNU GPL v3.0](LICENSE): xu' cha usar, estudiar, modificar xchi'uk redistribuir li app. Li versiones
modificadas distribuidas también ta x-k'an abierto li código.
