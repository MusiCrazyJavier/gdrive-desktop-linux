<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="Icono de gdrive-desktop-linux" width="128">
</p>

# gdrive-desktop-linux

![Versión](https://img.shields.io/badge/versi%C3%B3n-1.4.34-blue)
![Estado](https://img.shields.io/badge/estado-estable-brightgreen)
![Licencia](https://img.shields.io/badge/licencia-GPL--3.0-green)
![Lenguaje](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**Tlahtolli:** [Español](README.md) · [Português (Brasil)](README.pt-BR.md) · [English](README.en.md) · [中文（简体）](README.zh-CN.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Русский](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixteco](README.mix.md) · [Tsotsil](README.tzo.md)

Cliente **amo oficial** de Google Drive para Linux, ohcuiloc ica Rust, ica in mismo comportamiento,
aspecto huan funcionalidades quen Google Drive para computadora (versión Windows).

> **Fork:** inin repositorio (`MusiCrazyJavier/gdrive-desktop-linux`) quipiali in código de proyecto
> original, idocumentación otlahtolcuepaloc itech español huan compilaciones ica in traducción `es-MX`, in
> integración ica gestores de archivos huan in correcciones de seguridad. In compilaciones mopublicaroa
> itech in [releases de fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases). In
> proyecto original itech portugués catqui itech
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).

---

## Tlein ipampa onca inin proyecto

Google quitemaca Google Drive para computadora san para Windows huan macOS. Itech Linux, in opciones
axcan catqui yeh montar Drive ica herramientas genéricas de línea de comandos noso usar san in navegador.
Nion ce amo quitemaca in experiencia de app oficial: instalar, calaki huan quipia ce carpeta canin
in archivos nemih itech in nube hasta ihcuac tiquintlapohua, ica icono itech in bandeja, «Disponible sin
conexión» huan respaldo de carpetas.

Inin proyecto quinequi quitzontequiltia inon hueco ica ce app **nativa de Linux**, ochihualoc desde cero.

## Tlein quichihua in app

<p align="center">
  <img src="docs/imagens/nah/janela-principal.png" alt="Ventana principal: barra superior ica búsqueda en línea, pausa, engrane huan cuenta; barra lateral huel motzatzacti huan tarjetas de Inicio" width="720">
</p>

| Tlamantli | Estado |
|---|---|
| **Carpeta de Drive** | ✅ Nochi Mi unidad itech `~/Google Drive/Mi unidad` huan in unidades compartidas itech `~/Google Drive/Unidades compartidas` (ihcuac in cuenta quipia ce); in archivos nemih itech in nube huan mocdescargaroa san ihcuac tiquintlapohua (huan san in tramos tlapohualo). Itech modo Réplica, Mi unidad mocahua completo itech ce carpeta de computadora. |
| **Amo ica conexión** | ✅ «Disponible sin conexión» itech archivos huan carpetas, huan «Solo en línea» para ticchihua espacio cehcan; in cambios ochihualoqueh amo ica internet mosubir ihcuac mocuepa in conexión. |
| **Sincronización** | ✅ Subida huan descarga automáticas, cola in mocahua ocsepa ihcuac mopehualti, conflictos oguardaroc itech Lost and Found, papelera (restaurar yeh in huicaro ocsepa), límites de ancho de banda huan pausa. |
| **Documentos de Google** | ✅ Documentos, Hojas de cálculo huan Presentaciones monextiah itech in carpeta huan motlapohuah itech in navegador ica doble clic; itech in carpetas sincronizadas huel motlahtlaliah itech Microsoft Office (`.docx`, `.xlsx`, `.pptx`) noso OpenDocument (`.odt`, `.ods`, `.odp`) desde Preferencias › Configuración huan in cambios locales mocuepah itech in mismo Documento de Google. |
| **Bandeja huan ventana** | ✅ Icono itech in bandeja, ventana principal minimalista ica búsqueda en línea desplegable, botón de pausa huan engrane de «Más opciones» itech in barra superior, botón para motzatzactiz in barra lateral achto de búsqueda, actividad huan historial omonexiltitoc ica estado de cola huan filtros Todo/Sincronizados/Eliminados, Preferencias unificadas ica menú lateral (Mi computadora, Google Drive, Configuración, Archivos sin conexión, Compartidos conmigo, Unidades compartidas —ica pestañas Lista huan Administrar—, Lista de errores, Preferencias de notificaciones huan Acerca de, ica in Vínculos centrados itech in parte inferior de Acerca de), notificaciones huan menú de cuenta ica foto huan uso de espacio. |
| **Tlahtolli** | ✅ Español (México), portugués (Brasil) huan inglés catqui itech in instalación; chino mandarín, hindi, árabe estándar moderno, francés, ruso, náhuat, maya, mixteco huan tsotsil mocdescargaroa de repositorio ihcuac ticpehpena. Itech Preferencias › Configuración › Idioma, «Automático» quicui in idioma de sistema; in ventana, in menús, in avisos huan in notificaciones quitequitia in idioma otichpehpena. |
| **Achto uso** | ✅ Guía de Client ID itech in app, ica botones in quitlapohuah nochi página de Google Cloud, Resumen de tlein otichpehpena huan tour ic in ventana principal. |
| **Miniaturas** | ✅ In imágenes monextiah ica miniatura itech Dolphin huan occequeh administradores de archivos, quintequitiah in miniaturas de Google, amo quidescargaroa in archivos. |
| **Navegador de nube** | ✅ Itech in barra lateral de in ventana principal: monextia Mi unidad, Compartidos conmigo huan in unidades compartidas habilitadas ica migas de pan, filtro por carpeta, xictlapi itech web, xiccopiaro vínculo, compartir, xicmovero itech papelera huan xicchihua carpetas, Documentos, Hojas de cálculo noso Presentaciones. |
| **Modo headless (servidor)** | ✅ `gdrive-desktop-linuxd --headless` (noso `GDL_HEADLESS=1`): quichihua sincronización de carpetas de computadora sin montar FUSE nion integraciones de escritorio, ica credenciales itech ce archivo privado; in CLI huel quichihua iniciar sesión, agregar/quitar/cambiar sentido itech carpetas huan editar preferencias. |
| **Menú contextual** | ✅ Xictlapi itech navegador, xiccopiaro vínculo (ica aviso de aquin huel quitlapohua), xictlali acceso directo itech Drive, xictlali ce carpeta itech Carpetas Sincronizadas (san ce opción itech carpetas amo oc sincronizadas), sin conexión / solo en línea itech montura huan itech carpetas sincronizadas locales, yancuic Documento, Hoja de cálculo noso Presentación, xicactualiza huan papelera, itech Dolphin, Nautilus, Nemo, Caja, Thunar huan COSMIC Files. |
| **Compartir huan versiones** | ✅ Desde menú contextual: ventana Compartir (tlacah, roles, acceso general huan vínculo), Administrar versiones (descargar, restaurar, piali para nochipa) huan archivos de Office motlapohuah itech Documentos, Hojas de cálculo noso Presentaciones. |
| **Instalación huan desinstalación** | ✅ Paquetes `.deb`, `.rpm`, Arch huan `.tar.gz`, huan ce desinstalador ica in opción de quipopoloz nochi datos de computadora. |
| **Iconos de estado** | ✅ Itech nube, odescargaroc (itech caché), sin conexión (otlaliloc), mocchihua sincronización, itech conflicto huan ica error, itech Dolphin (nion itech carpetas sincronizadas de computadora) huan itech Nautilus, Nemo huan Caja para archivos de Drive. In carpeta de Drive mocahua fuera de indexador de KDE (Baloo), in quidescargarizquia nochi para quileer. |
| **Respaldo huan réplica** | ✅ Carpetas de computadora sincronizadas ica «Computadoras» itech Drive, Mi unidad itech modo Réplica (copia completo itech ce carpeta común, ica in cambio ocsepa itech Transmisión) huan respaldo de memorias USB huan tarjetas de memoria ihcuac moconexaroa. |
| **Cuentas** | ✅ Hasta 4 cuentas de Google cehcan, nochi ce ica icarpeta (huel mocpatla), huel mocpatlah ica menú de cuenta. |
| **Unidades compartidas** | ✅ Itech carpeta de nochi cuenta huan itech Preferencias › Unidades compartidas, ica ome pestañas: in lista de unidades (tlapi itech carpeta noso itech web) huan «Administrar unidades compartidas» para pehualti/tzatzacti, chihua yancuic huan guardaro. |
| **Protección huan recuperación** | ✅ Archivos oquihcuiloc ocsepa ica apariencia de cifrado ica ce virus, noso orenombraroc miac itech extensiones de cifrado, quicahuah subidas huan quinequih confirmación; datos locales odañaroc mocchihuah ocsepa desde Drive, ica ediciones pendientes oguardaroc itech Lost and Found, in huel moicuiliz completo itech ce carpeta otichpehpena. |
| **Avisos** | ✅ Amo onca permiso, cuenta tzatzactoc, almacenamiento casi tentoc, disco tentoc, subidas mocauhtoqueh miac días, elementos orecuperaroc, límites de Drive, inicio de sesión otzatzacloc ica organización, elementos omovero canin occequeh tlacah quittah, yancuic versión de app huan in occequeh, nochi tipo huel motzatzactiz itech preferencias de notificaciones. In avisos ica acciones monextiah ica texto itech arriba huan botones aparte, huan mopolohuah de lista ihcuac mocchihuah. |
| **Actualizaciones** | ✅ Ihcuac quinextia ce yancuic versión, in app quitemaca **Actualizar ahora** noso **Después** (itech notificación, bandeja huan Preferencias › Acerca de) huan moinstalar yeh san, quihuelitilia in firma de proyecto. |
| **Diagnóstico huan comentarios** | ✅ Registro detallado, paquete de información de diagnóstico amo ica tokens nion correos, Xictitlani comentarios (issue ya tzintoc) huan reporte de fallos, otititlaniz san tehuatl. |
| **Asistentes de IA** | ✅ Servidor MCP: estado huan vínculo de ce ruta, carpetas supervisadas, ventana Compartir ica correo ya ohcuiloc huan tlali carpetas itech sincronización. |

In lista completo huan detallado catqui itech especificación itech [`docs/`](docs/).

### Pantallas

| Ventana principal | Actividad de sincronización |
|---|---|
| ![Ventana principal ica búsqueda en línea, pausa, engrane, cuenta huan barra lateral huel motzatzacti](docs/imagens/nah/janela-principal.png) | ![Actividad huan historial omonexiltitoc ica estado de cola huan filtros Mochi, Sincronizados huan Opopolohqueh](docs/imagens/nah/atividade.png) |
| **Inicio de sesión (achto uso)** | **Búsqueda en línea** |
| ![Guía de Client ID itech achto uso](docs/imagens/nah/primeiro-uso.png) | ![Resultados desplegables de búsqueda itech barra superior](docs/imagens/nah/pesquisa.png) |
| **Menú de cuenta** | **Menú de oc miac opciones (engrane)** |
| ![Menú de cuenta ica foto, uso de espacio huan «Agregar otra cuenta»](docs/imagens/nah/menu-da-conta.png) | ![Menú de oc miac opciones ica comentarios, diagnóstico, Preferencias huan Acerca de](docs/imagens/nah/mais-opcoes.png) |
| **Preferencias › Google Drive** | **Preferencias › Configuración** |
| ![Sección Google Drive de Preferencias ica menú lateral unificado](docs/imagens/nah/preferencias.png) | ![Sección Configuración de Preferencias ica menú lateral unificado](docs/imagens/nah/configuracoes.png) |
| **Preferencias › Mi computadora** | **Preferencias › Archivos sin conexión** |
| ![Sección Mi computadora ica carpetas, dispositivos huan exclusiones](docs/imagens/nah/meu-computador.png) | ![Sección Archivos sin conexión ica barra de uso de disco huan elementos otlaliloc](docs/imagens/nah/arquivos-off-line.png) |
| **Preferencias › Compartidos conmigo** | **Preferencias › Unidades compartidas** |
| ![Sección Compartidos conmigo ica botones oalinearoc itech cuadrícula](docs/imagens/nah/compartilhados.png) | ![Unidades compartidas ica pestañas Lista huan Administrar; in lista quitlapohua nochi unidad itech carpeta noso itech web](docs/imagens/nah/visao-drives.png) |
| **Preferencias › Unidades compartidas › Administrar** | **Preferencias › Replicar Mi unidad** |
| ![Pestaña Administrar unidades compartidas ica ce llave para nochi unidad huan Nueva unidad compartida](docs/imagens/nah/drives-compartilhados.png) | ![Diálogo para replicar Mi unidad ica tamaño para descargar huan espacio libre](docs/imagens/nah/espelhar.png) |
| **Preferencias › Preferencias de notificaciones** | **Preferencias › Lista de errores** |
| ![Sección Preferencias de notificaciones ica ce llave para nochi familia de aviso](docs/imagens/nah/notificacoes.png) | ![Sección Lista de errores de Preferencias](docs/imagens/nah/erros.png) |
| **Compartir** | **Administrar versiones** |
| ![Ventana Compartir ica tlacah, roles huan acceso general](docs/imagens/nah/compartilhar.png) | ![Versiones oguardaroc de ce archivo, de actual hasta más antigua](docs/imagens/nah/versoes.png) |
| **Xictlali acceso directo itech Drive** | **Preferencias › Acerca de** |
| ![Elección de carpeta de acceso directo: Mi unidad huan unidades compartidas](docs/imagens/nah/adicionar-atalho.png) | ![Sección Acerca de itech Preferencias ica versión, licencia huan vínculos rápidos itech tzonteco](docs/imagens/nah/sobre.png) |
| **Xicdesinstalar** | **Xictitlani comentarios** |
| ![Ventana in tlahtlani intla nion mopopolohuah datos de computadora](docs/imagens/nah/desinstalar.png) | ![Xictitlani comentarios: tipo, descripción huan paquete de diagnóstico opcional](docs/imagens/nah/feedback.png) |
| **Resumen de achto uso** | **Recorrido de ventana principal** |
| ![Resumen ica cuenta, modo de Mi unidad huan carpetas otichpehpena](docs/imagens/nah/resumo.png) | ![Globo de recorrido ipan tarjetas de Inicio](docs/imagens/nah/tour.png) |

## Quen mochihua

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

### Diferencias inevitables ica in app oficial

- **Actualizaciones desde nube:** ahcih ipan segundos, pero amo cehcan. In app oficial quitequitia ce
  canal de notificación interno de Google amo catqui para terceros.
- **Inicio de sesión:** nion ce vez quitequitia in identidad de app oficial. Itech variante gdrive-desktop-linux,
  nochi tlacatl quichihua i propio Client ID itech Google Cloud, ica in guía itech in app noso in
  [guía paso a paso](docs/guia-client-id.md); GeraSync quitequitia in Client ID de proyecto, incluido itech
  in compilación.
- **Avisos ihcuac ticmoveroa itech carpetas compartidas:** in app oficial tlahtlani achto de movero; ce carpeta
  montada amo huel tlahtlaniz ipan in tlahco de ce `mv`, ipampa in aviso ahci niman satepan, quitohua
  aquin opano quitta in elemento (huan huel motzatzactiz).
- **Versiones de ce archivo:** itech lugar de ce carpeta oculta ica in versiones, in menú contextual
  tlapohua in ventana «Administrar versiones» (descargar, restaurar, piali para nochipa).
- **Papelera:** in `.Papelera de Drive` de carpeta san para leer; para restaurar, huica in
  elemento itech ce carpeta de Drive (noso xictequitiz papelera de administrador de archivos, in quihuica itech
  in de Drive).
- **Reporte de fallos:** amo quiz san. Ica reporte automático pehualtih, in app quitemaca
  tititlaniz satepan ce fallo huan tehuatl tiquitta achto.
- **Respaldos de carpetas:** in API pública amo quichihua in sección «Computadoras» de Drive. In respaldos
  mocahuah itech `Mi unidad/Computadoras/<nombre-de-la-computadora>/`, huan in carpeta de app quinextia
  «Computadoras» quen itech original.
- **Carpetas de red (NAS):** huel mocchihuah sincronización quen carpetas de computadora; moccompararoa cada 6 h (amo ica inotify) huan, por defecto, motlahtlania Solo subir (respaldo). In Réplica oc amo quicnelia volúmenes de red.
- **Conversión de Documentos de Google:** opcional huan tzatzactoc de fábrica itech Preferencias › Configuración › Documentos de Google; Documentos, Hojas de cálculo huan Presentaciones mocgravaroa quen Microsoft Office noso OpenDocument itech in carpetas sincronizadas huan in cambios mocuepah itech Google. In montura de Transmisión quipia in punteros huan in formato motlahtlalia amo ica reiniciar (in copias locales oeditá mocahuah quen archivos binarios aparte).
- **«Agregar a la réplica» itech menú de Dolphin:** amo catqui, ipampa itech Linux in Réplica nochipa yeh
  de Mi unidad completo (amo de carpetas otichpehpena).
- **Atajo global:** quitequitia san in portal XDG GlobalShortcuts, in Plasma 6 huan GNOME 48 ya quichihuah;
  amo ica in portal, in atajo mocahua tzatzactoc huan in Preferencias quitohuah.
- **«Preguntar a Gemini» itech menú de Dolphin:** amo onca dirección pública para tlapohua ce archivo itech
  Gemini; in tarjeta de ventana principal huica itech página de Gemini.
- **Amo ica in límite de 4 GB para ce archivo** de unidad virtual de Windows: nican in límite yeh in de
  nube.
- **Mocahuah fuera:** presencia itech tiempo real de Office, complementos de Outlook/Meet huan respaldo itech
  Google Fotos (odescontinuaro ica Google).

In especificación completo catqui itech
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md).

## Ome variantes: gdrive-desktop-linux huan GeraSync

In releases de proyecto original quihuicah instaladores de ome variantes de mismo código. Xicpehpena
ce (noso inome: monemih itech in mismo computadora, nochi ce ica i propia carpeta, datos, servicio huan
icono). In compilaciones de inin fork quipublicaroa in variante `gdrive-desktop-linux`; GeraSync oc catqui
itech releases de proyecto original.

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| Inicio de sesión | ticchihua mo propio Client ID itech Google Cloud ([guía](docs/guia-client-id.md)) | xicinstalar huan xicalaki: in Client ID oficial catqui incluido |
| Archivos de release | `gdrive-desktop-linux*` | `gerasync*` |
| Carpeta | `~/Google Drive` | `~/GeraSync` |
| Sitio | inin página | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

GeraSync catqui itech verificación ica Google. Hasta ihcuac tlanquiz, in pantalla de inicio de sesión quinextia
in aviso de app amo overificaroc (xictzatzacti Avanzado huan satepan Acceder a GeraSync) huan quiaplicaroa in
límite de 100 cuentas de Google para apps itech verificación. In material de solicitud catqui itech
[`docs/verificacao-google/`](docs/verificacao-google/checklist.md).

## Quen moinstalar

**1. Instalar.** Xicdescargaro de [página de releases de fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
in archivo de modistribución (64 bits, x86_64). Para GeraSync, xictequitiz releases de
[proyecto original](https://github.com/junior9283/gdrive-desktop-linux/releases/latest) huan xicpatla
`gdrive-desktop-linux` ica `gerasync` itech in itoca de archivo:

| Distribución | Archivo | Quen moinstalar |
|---|---|---|
| Ubuntu 22.04+, Debian 12+, Mint, Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora, Nobara, openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm` (openSUSE: `sudo zypper install --allow-unsigned-rpm ./…rpm`) |
| Arch, Manjaro, EndeavourOS, CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| Occe nochi | `.tar.gz` | xicinstalar FUSE 3 huan WebKitGTK 4.1 de distribución; satepan `tar -xzf gdrive-desktop-linux-*.tar.gz` huan `./gdrive-desktop-linux-*/install.sh` (moinstalar itech `~/.local`, amo ica root) |

In `SHA256SUMS` de release quiverificaroa in archivos odescargaroc
(`sha256sum -c --ignore-missing SHA256SUMS`), huan in `SHA256SUMS.minisig` quiverifica in mismo
`SHA256SUMS` ica in clave de proyecto (in mismo in app quitequitia achto de mocactualizar san):

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**Actualizaciones.** Ce vez ipan in día (huan ihcuac tictlapohua Preferencias › Acerca de) in app quitemohua ce yancuic versión
itech GitHub. Intla quiajtia, quitemaca **Actualizar ahora** noso **Después** (itech notificación, menú de
bandeja huan Preferencias › Acerca de): quidescargaroa in paquete de moformato, quiverifica in firma huan quinstalaroa
(in paquetes de sistema quinequih contraseña de administrador; in `.tar.gz` amo). Aquin ocompilaro in
código san quicui in aviso huan in enlace de versión.

<details>
<summary>Noso xicompilar in código</summary>

Dependencias (Rust 1.99 noso satepan, FUSE 3 huan in bibliotecas de ventana):

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

Xicompilar huan xicinstalar para mo usuario, amo ica root (itech `~/.local`):

```bash
scripts/install-dev.sh                 # compila en release e instala
scripts/install-dev.sh --dry-run       # solo muestra lo que instalaría
scripts/install-dev.sh --prefix /otro/lugar
```

Quinstalaroa in cuatro programas (servicio, CLI, bandeja huan ventana), in servicio de usuario (systemd),
in activación de servicio huan de ventana ica D-Bus, in acceso directo itech menú de aplicaciones,
in tlapohua de punteros `.gdoc`, in iconos huan in extensión de menú contextual para Nautilus,
Nemo, Caja huan Thunar. In complementos de Dolphin (menú huan insignias de estado) mocombilaroa ica
`integrations/dolphin/build.sh` (CMake huan KF6); `scripts/package.sh` quichihua san huan quintlalia itech
paquetes (noso xictequitiz `--dolphin PASTA`), huan `install-dev.sh` quintlalia itech `~/.local`.

`scripts/package.sh dist` quichihua in mismo instaladores de release (quinequi
[nfpm](https://nfpm.goreleaser.com)).

GeraSync mocombilaroa ica `--flavor gerasync` itech inome scripts (`scripts/install-dev.sh --flavor
gerasync`, `scripts/package.sh --flavor gerasync dist`) huan quinequi in Client ID itech variables
`GERASYNC_CLIENT_ID` huan `GERASYNC_CLIENT_SECRET`; para ticchihuaz prueba amo ica yeh, `GERASYNC_ALLOW_FAKE_CREDS=1`
quitequitia ce falso (amo calaki). `scripts/cargo-gerasync.sh` quichihua nochi comando de cargo
itech inon variante (p. ej. `scripts/cargo-gerasync.sh test --workspace`).

</details>

**Xicdesinstalar:** desde elemento **Desinstalar Google Drive** de menú de aplicaciones noso desde
botón **Desinstalar…** itech Preferencias › Acerca de. In ventana tlahtlani intla nion quipopoloa datos de
inin computadora (cuenta conectada, caché, archivos sin conexión, miniaturas huan preferencias; in
copias de Lost and Found mocahuah) huan, intla in app oualla ipan paquete, in sistema tlahtlani contraseña de
administrador. Desde tienda noso terminal (`apt remove`, `dnf remove`, `pacman -R`) san quizah in
programas huan in datos mocahuah, quen yeh estándar itech Linux; aquin oinstalaro ica `.tar.gz` nion
huel quichihuaz `./uninstall.sh`.

**2. Xictlapi:** xictemohua **Google Drive** itech menú de aplicaciones (noso xicchihua
`gdrive-desktop-linux-tray`). In bandeja quipehualtia in servicio huan, amo ica cuenta, quitlapohua in achto uso, in quinextia quen mochihua mo Client ID parte por parte, ica botones in quitlapohuah nochi página de Google
Cloud huan quicopiaroah in valores (in mismo paso a paso de [guía](docs/guia-client-id.md)). Satepan,
xictlali in Client ID huan in secreto huan xicalaki itech navegador. In carpeta monextia itech
`~/Google Drive/Mi unidad`. Occequeh cuentas calaquih desde menú de cuenta («Agregar otra cuenta») huan
quicui nochi ce i propia carpeta, `~/Google Drive (<correo>)`.

Itech bandeja: estado de sincronización, pausar/reanudar, búsqueda rápida (nion ica atajo
global, intla portal de KDE quicnelia), archivos sin conexión, lista de errores, preferencias huan salir;
in accesos de bandeja quitlapohuah in sección correspondiente de ventana de Preferencias.

In ventana principal quipia ce barra superior ica in búsqueda en línea (in resultados monextiah itech ce
lista desplegable amo ica tlapohua occe ventana), in botón Pausar/Reanudar, in engrane de «Más opciones» huan in
cuenta itech in esquina; achto de búsqueda catqui in botón in tzatzactia in barra lateral hasta iconos. In barra
lateral mocahua ic Inicio, Actividad de sincronización, Carpetas conectadas huan Notificaciones. Actividad
huan Historial omonexiltitoc: itech arriba motta in estado actual de cola, itech abajo in filtros **Todo**,
**Sincronizados** huan **Eliminados**, huan ce lista única ica icono, itoca, ruta, tamaño, fecha huan estado;
ihcuac ticclic itech nochi fila motlapohua icarpeta contenedora (itech opopolohqueh mocchihua prueba ica
carpeta local catqui huan, intla amo oc catqui, monextia ce aviso). In Preferencias yeh san ce
ventana ica menú lateral: Mi computadora, Google Drive, Configuración, Archivos sin conexión,
Compartidos conmigo, Unidades compartidas, Lista de errores, Preferencias de notificaciones huan Acerca
de. Unidades compartidas quipia ome pestañas itech parte superior: in lista de unidades huan
«Administrar unidades compartidas»; ihcuac amo onca unidades, in aviso mocahua centrado itech recuadro.
In Vínculos (Drive itech web, preguntas frecuentes, ayuda, privacidad huan términos) yah centrados itech
tzonteco de Acerca de, amo ica leyenda, ica ome filas huan interlineado corto ihcuac in ventana yeh estrecha. In
contenido de nochi sección catqui itech ce marco redondeado de tono de barra de búsqueda. Itech Compartidos
conmigo in botones de nochi fila moalinearoa itech celdas invisibles de cuadrícula, ica «Agregar acceso
directo a Drive» nochipa ipan ome líneas huan in mensajes de error de servicio otlahtolcuepaloc itech español.

**Menú contextual:** itech archivos huan carpetas de Mi unidad, de unidades compartidas huan de
carpetas sincronizadas locales monextia in submenú **Google Drive**, ica tlapohua itech navegador,
compartir, copiaro vínculo, administrar versiones, tlali acceso directo itech Drive, Disponible sin
conexión / Solo en línea (omarcaroc según estado actual), yancuic Documento, Hoja de cálculo noso
Presentación de Google itech carpeta, actualizar carpeta huan quitta papelera. Itech ce carpeta amo oc
sincronizada in submenú quinextia san **Agregar a Carpetas Sincronizadas**; ihcuac
sincronización tlanquiz monextia in menú completo, nion fuera de montura. Itech carpeta «Unidades
compartidas» quichihua ce yancuic unidad huan quitlapohua in pestaña «Administrar unidades compartidas» itech
Unidades compartidas. In opción **Mostrar en
los Lugares del administrador de archivos** de Preferencias quintlalia in carpeta de Drive itech Lugares
de Dolphin huan itech favoritos de Nautilus, Nemo, Caja huan Thunar.

| Administrador | Quen tequiti |
|---|---|
| Dolphin (KDE Plasma 6) | complemento in oualla itech paquetes `.deb`, `.rpm` huan Arch (in menú contextual huan in insignias de estado). `scripts/package.sh` quicompilaroa automáticamente intla catqui CMake huan KF6, noso quicui `--dolphin PASTA`; `scripts/install-dev.sh` (instalación itech `~/.local`, desde código fuente) nion quicompilaroa huan quintlalia, huan quiguardaroa `QT_PLUGIN_PATH` itech `~/.config/environment.d` (huel quitequiti itech siguiente sesión; `--no-dolphin` amo quicui). Itech `.tar.gz` amo oualla: Qt san quitemohua complementos itech carpetas de sistema |
| Nautilus (GNOME, Ubuntu, Pop!_OS 22.04, Zorin), Nemo (Cinnamon, Mint), Caja (MATE), Thunar (Xfce) | extensión in oualla itech nochi formatos; quinequi in paquete de Python de administrador: `nautilus-python`/`python3-nautilus`, `nemo-python`/`python3-nemo`, `python3-caja`/`python-caja` noso `thunarx-python`. Itech Nautilus, Nemo huan Caja quinextia nion in emblemas de estado de archivos de Drive |
| COSMIC Files (Pop!_OS 24.04) | amo quicnelia extensiones nion submenús: in servicio quintlalia in acciones sueltas, ica «Google Drive:» itech itoca, huan quiavisaroa ihcuac in elemento amo yeh de Drive |

Nion catqui ce CLI:

| Comando | Tlein quichihua |
|---|---|
| `login` / `status [--account <correo>]` | calaki itech ce cuenta / quinextia cuenta, carpeta huan subidas pendientes |
| `pin <ruta>` / `unpin <ruta>` | quicahua disponible sin conexión / solo en línea |
| `pause` / `resume` | quicahua huan quipehualtia ocsepa in sincronización |
| `lost-and-found` | quinextia in ediciones oguardaroc ipampa conflicto |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | quitzatzactia ce cuenta noso nochi, quipehpena tlein mochihuaz ica subidas pendientes (Lost and Found amo popoloz) |
| `open-pointer <archivo>` | quitlapohua ce `.gdoc`, `.gsheet`… itech navegador (quitequitia doble clic) |
| `menu-action <acción> <ruta>…` | quichihua ce acción de menú contextual (quitequitia COSMIC Files) |
| `uninstall [--purge] [--yes]` | quidesinstalaroa in app; `--purge` quipopoloa nion datos de inin computadora (achto desconecta cuenta) |

**Servidor MCP:** in programa `gdrive-desktop-linux-mcp` quicahuilia ce asistente de IA compatible
ica Model Context Protocol (Claude Desktop, Claude Code huan occequeh) quitemohuaz huan quitlaliz orden itech Drive ica
servicio de app, amo ica credenciales propias: estado de sincronización de ce ruta, vínculo web,
carpetas supervisadas, tlapohua in ventana Compartir ica correo ya ohcuiloc (amo tle moccomparti ihcuac amo
ticonfirmaroa) huan tlali ce carpeta itech sincronización — `backup` (copia itech «Computadoras», in
carpeta mocahua canin catqui) noso `stream` (in carpeta yauh itech Mi unidad huan ce vínculo mocahua itech ilugar; in
original yauh itech papelera de sistema). Para registrar ce cliente MCP:

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

Itech Claude Code: `claude mcp add google-drive -- gdrive-desktop-linux-mcp`.

Limitaciones ya machiloc:

- **Vim huan Neovim** (ica in valor por defecto `backupcopy=auto`) quiguardaroa ica quipatla itoca original huan
  quichihua ce occe: in contenido amo popoloz, pero itech Drive in archivo quiajtia ce yancuic ID huan in antiguo
  yauh itech papelera (in vínculos ocompartir ica antiguo amo oc tequitizqueh). Ica `set backupcopy=yes`
  in ID mocahuaz.
- Ce carpeta ochihualoc nican amo oc osubi huan motitlania itech papelera popoloz san de inin
  computadora.
- Ce cuenta amo oc otlanqui in achto lectura de Drive huan amo huel quisubir ihcuac mopehualtia (amo ica
  internet noso ica inicio de sesión otlahuic) mocahua fuera de lista hasta siguiente arranque.
- Itech modo Réplica, in unidades compartidas oc catquih itech carpeta de Google Drive (itech
  Transmisión), quen itech original.

Guion de prueba manual (huan tlein ya ocomprobaroc): [docs/testes](docs/testes/README.md).

## Amatl de ohtli

Nochi etapa quiz tequititoc achto de siguiente.

| Versión | Etapa |
|---|---|
| 0.0.x | Diseño huan especificación |
| 0.1 | Motor: carpeta virtual, caché, sincronización huan modo sin conexión |
| 0.2 | Bandeja, ventana, achto uso ica inicio de sesión huan preferencias |
| 0.3 | Miniaturas de Google itech administrador de archivos |
| 0.4 | Instaladores para distribuciones huan desinstalador |
| 0.5 | Menú contextual itech nochi administradores |
| 0.6 | Rendimiento: CPU mocauhtoc, carpetas grandes, descargas huan subidas ipan paralelo |
| 0.7 | Dolphin completo: iconos de estado, ventanas de compartir huan de versiones |
| 0.8 | Varias cuentas huan unidades compartidas |
| 0.9 | Respaldo de carpetas, carpetas conectadas, modo réplica huan dispositivos |
| 0.10 | Diagnóstico huan comentarios, notificaciones restantes, servidor MCP, políticas restantes, ransomware huan recuperación de base de datos |
| 0.11 | Últimos elementos de ventana, bandeja huan Preferencias; recorrido de bienvenida; límites de Drive ica mensaje propio |
| 1.0 | Paridad ica versión Windows, elemento por elemento itech [matriz de paridad](docs/paridade.md) |
| 1.1 | Pendientes de 1.0: carreras raras ocoregiraro huan insignia de error itech carpetas de computadora |
| 1.2 | Robustez: in desmontaje, in cambio de carpeta huan in avisos amo quichiyah amo tlamiz; errores de permiso itech carpetas de computadora ica texto propio |
| 1.3 | GeraSync, in ome variante, in calaqui amo ica chihua Client ID |
| 1.4 | Actualización automática: **Actualizar ahora** noso **Después**, ica releases ofirmaroc ← **nican catqui** |

## Versionado

In proyecto quisegui in [Versionado Semántico](https://semver.org/lang/es/) (`MAYOR.MENOR.CORRECCIÓN`).
Mochi cambio motlachuiloa itech [CHANGELOG](CHANGELOG.md), huan nochi versión opublicaroc quicui ce etiqueta
`vX.Y.Z`.

## Quen ticoncontribuiroa

In contribuciones omocneliah, ya sea itech código, pruebas, traducción, documentación noso relatos
de uso. In mejor forma de palehuia yeh quitequitia in app huan ticlapohua ce *issue* ica tlein amo omochiuh yec noso ica
sugerencias. Achto de tititlaniz código, xiquitta quen mochihua pruebas itech
[docs/testes](docs/testes/README.md).

Ce regla quitequiti para nochi: **nion ce código, texto, icono, fuente noso occe archivo de Google** huel
calaqui itech repositorio. In comportamiento de app oficial huel moestudiaroa huan motlahtoa, pero in
implementación quipia yeh propia.

## Tlahtlaniliztin nochipa

**¿Yeh oficial?** Amo. In proyecto amo quipia vínculo ica Google.

**¿Yeh seguro?** In app san calaqui itech mocuenta ica API pública de Google, ica mo
autorización (OAuth), huan in código abierto para aquin huel quittaz.

**¿Tlein ipampa Rust?** Ipampa seguridad de memoria huan rendimiento itech ce servicio in itztoc nochipa huan quinmanejaroa moarchivos.

## Aviso legal

Inin proyecto amo quipia vínculo ica Google LLC nion quipia i respaldo. «Google Drive» huan «Google
Fotos» yeh marcas registradas de Google LLC huan motenehuah nican san para quinextiz compatibilidad.

## Licencia

[GNU GPL v3.0](LICENSE): huel tictequitiz, ticestudiaroa, ticpatlaz huan ticredistribuiroz in app. In versiones
omodificaroc otemacazqueh nion quipiazqueh in código abierto.
