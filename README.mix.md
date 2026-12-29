<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="Icono gdrive-desktop-linux" width="128">
</p>

# gdrive-desktop-linux

![Versión](https://img.shields.io/badge/versi%C3%B3n-1.4.31-blue)
![Estado](https://img.shields.io/badge/estado-estable-brightgreen)
![Licencia](https://img.shields.io/badge/licencia-GPL--3.0-green)
![Lenguaje](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**Tu'un:** [Español](README.md) · [Português (Brasil)](README.pt-BR.md) · [English](README.en.md) · [中文（简体）](README.zh-CN.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Русский](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixteco](README.mix.md) · [Tsotsil](README.tzo.md)

Cliente **no oficial** de Google Drive para Linux, escrito nuu Rust, ndi mismo comportamiento,
aspecto te funcionalidades que Google Drive para computadora (versión Windows).

> **Fork:** repositorio ndí (`MusiCrazyJavier/gdrive-desktop-linux`) mantiene código proyecto
> original, documentación de proyecto traducida nuu español te compilaciones ndi traducción `es-MX`,
> integración ndi administradores archivos te correcciones seguridad. Compilaciones publican
> nuu [releases de fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases). Proyecto
> original nuu portugués está nuu
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).

---

## Chi kua yó'o proyecto ndí

Google ofrece Google Drive para computadora solo para Windows te macOS. Nuu Linux, opciones actuales
kúu montar Drive ndi herramientas genéricas línea comandos o usar solo navegador. Ndá'a yó'o ni un
ofrece experiencia app oficial: instalar, iniciar sesión te yó'o un carpeta nuu que archivos viven
nuu nube hasta kua abrir ndo'o, ndi icono nuu bandeja, «Disponible sin conexión» te respaldo
carpetas.

Proyecto ndí kúni llenar hueco ndí ndi un app **nativa Linux**, hecha desde cero.

## Qué sa'a app

<p align="center">
  <img src="docs/imagens/mix/janela-principal.png" alt="Ventana principal: barra superior ndi búsqueda en línea, pausa, engrane te cuenta; barra lateral reducible te tarjetas Inicio" width="720">
</p>

| Área | Estado |
|---|---|
| **Carpeta Drive** | ✅ Ndíi Mi unidad nuu `~/Google Drive/Mi unidad` te unidades compartidas nuu `~/Google Drive/Unidades compartidas` (kua cuenta yó'o un); archivos viven nuu nube te descargan solo kua abrir ndo'o (te solo tramos leídos). Nuu modo Réplica, Mi unidad queda completo nuu un carpeta computadora. |
| **Sin conexión** | ✅ «Disponible sin conexión» nuu archivos te carpetas, te «Solo en línea» para liberar espacio nuu instante; cambios hechos sin internet suben kua regresar conexión. |
| **Sincronización** | ✅ Subida te descarga automáticas, cola que sobrevive reinicios, conflictos guardados nuu Lost and Found, papelera (restaurar kúu arrastrar de vuelta), límites ancho banda te pausa. |
| **Documentos Google** | ✅ Documentos, Hojas cálculo te Presentaciones aparecen nuu carpeta te abren nuu navegador ndi doble clic; nuu carpetas sincronizadas kuvi convertir nuu Microsoft Office (`.docx`, `.xlsx`, `.pptx`) o OpenDocument (`.odt`, `.ods`, `.odp`) de Preferencias › Configuración te cambios locales ku regresar nuu mismo Documento de Google. |
| **Bandeja te ventana** | ✅ Icono nuu bandeja, ventana principal minimalista ndi búsqueda en línea desplegable, botón pausa te engrane «Más opciones» nuu barra superior, botón para reducir barra lateral antes búsqueda, actividad te historial fusionados ndi estado cola te filtros Todo/Sincronizados/Eliminados, Preferencias unificadas ndi menú lateral (Mi computadora, Google Drive, Configuración, Archivos sin conexión, Compartidos ndi sá'a, Unidades compartidas —ndi pestañas Lista te Administrar—, Lista errores, Preferencias notificaciones te Acerca de, ndi Vínculos centrados al final Acerca de), notificaciones te menú cuenta ndi foto te uso espacio. |
| **Idiomas** | ✅ Español (México), portugués (Brasil) te inglés yó'o incluidos nuu instalación; chino mandarín, hindi, árabe estándar moderno, francés, ruso, náhuat, maya, mixteco te tsotsil descargan de repositorio kua elegir ndo'o. Nuu Preferencias › Configuración › Idioma, «Automático» toma idioma sistema; ventana, menús, avisos te notificaciones usan idioma elegido. |
| **Primer uso** | ✅ Guía ID de cliente dentro app, ndi botones que abren cada página Google Cloud, Resumen tu'un elegido te recorrido por ventana principal. |
| **Miniaturas** | ✅ Imágenes ven ndi miniatura nuu Dolphin te otros administradores archivos, usando miniaturas Google, sin descargar archivos. |
| **Navegador de nube** | ✅ Nuu barra lateral ventana principal: muestra Mi unidad, Compartidos ndi sá'a te unidades compartidas habilitadas ndi migas de pan, filtro nuu carpeta, abrir nuu web, copiar vínculo, compartir, mover nuu papelera te crear carpetas, Documentos, Hojas cálculo o Presentaciones. |
| **Modo headless (servidor)** | ✅ `gdrive-desktop-linuxd --headless` (o `GDL_HEADLESS=1`): sincroniza carpetas computadora sin montar FUSE ni integraciones escritorio, ndi credenciales nuu un archivo privado; CLI kuvi iniciar sesión, agregar/quitar/cambiar sentido nuu carpetas te editar preferencias. |
| **Menú contextual** | ✅ Abrir nuu navegador, copiar vínculo (ndi aviso quién kuvi abrir), agregar acceso directo nuu Drive, agregar carpeta nuu Carpetas sincronizadas (única opción nuu carpetas todavía ndá'a sincronizar), sin conexión / solo en línea nuu montura te nuu carpetas sincronizadas locales, Documento, Hoja cálculo o Presentación nuevo, actualizar te papelera, nuu Dolphin, Nautilus, Nemo, Caja, Thunar te COSMIC Files. |
| **Compartir te versiones** | ✅ De menú contextual: ventana Compartir (yiví, roles, acceso general te vínculo), Administrar versiones (descargar, restaurar, guardar para siempre) te archivos Office abiertos nuu Documentos, Hojas cálculo o Presentaciones. |
| **Instalación te desinstalación** | ✅ Paquetes `.deb`, `.rpm`, Arch te `.tar.gz`, te un desinstalador ndi opción borrar también datos computadora. |
| **Iconos estado** | ✅ Nuu nube, descargado (nuu caché), sin conexión (fijado), sincronizando, nuu conflicto te ndi error, nuu Dolphin (también nuu carpetas sincronizadas computadora) te nuu Nautilus, Nemo te Caja para archivos Drive. Carpeta Drive queda fuera indexador KDE (Baloo), que descargaría ndíi para leerlo. |
| **Respaldo te réplica** | ✅ Carpetas computadora sincronizadas ndi «Computadoras» nuu Drive, Mi unidad nuu modo Réplica (copia completo nuu un carpeta común, ndi cambio de vuelta a Transmisión) te respaldo memorias USB te tarjetas memoria kua conectar. |
| **Cuentas** | ✅ Hasta 4 cuentas Google nuu un tiempo, cada un ndi su carpeta (que kuvi cambiar), intercambiadas de menú cuenta. |
| **Unidades compartidas** | ✅ Nuu carpeta cada cuenta te nuu Preferencias › Unidades compartidas, ndi dos pestañas: lista unidades (abrir nuu carpeta o nuu web) te «Administrar unidades compartidas» para activar/desactivar, crear un nueva te guardar. |
| **Protección te recuperación** | ✅ Archivos reescritos ndi apariencia cifrado por virus, o renombrados en masa a extensiones cifrado, pausan subidas te piden confirmación; datos locales dañados se rehacen desde Drive, ndi ediciones pendientes guardadas nuu Lost and Found, que kuvi llevar completo nuu un carpeta elegida. |
| **Avisos** | ✅ Sin permiso, cuenta bloqueada, almacenamiento casi lleno, disco lleno, subidas detenidas por kivi, elementos recuperados, límites Drive, inicio sesión bloqueado por organización, elementos movidos nuu lugar donde otras yiví ven, versión nueva app te demás, cada tipo kuvi desactivar nuu preferencias notificaciones. Avisos ndi acciones muestran ndi texto arriba te botones aparte, te desaparecen de lista en cuanto se atienden. |
| **Actualizaciones** | ✅ Kua encontrar versión nueva, app ofrece **Actualizar nuni** o **Después** (nuu notificación, bandeja te Preferencias › Acerca de) te instala por sí sola, verificando firma proyecto. |
| **Diagnóstico te comentarios** | ✅ Registro detallado, paquete información diagnóstico sin tokens ni correos, Enviar comentarios (issue ya rellenada) te informe fallos, enviado solo por ndo'o. |
| **Asistentes IA** | ✅ Servidor MCP: estado te vínculo de un ruta, carpetas supervisadas, ventana Compartir ndi correo ya escrito te agregar carpetas nuu sincronización. |

Lista completa te detallada yó'o nuu especificación nuu [`docs/`](docs/).

### Pantallas

| Ventana principal | Actividad sincronización |
|---|---|
| ![Ventana principal ndi búsqueda en línea, pausa, engrane, cuenta te barra lateral reducible](docs/imagens/mix/janela-principal.png) | ![Actividad te historial fusionados ndi estado cola te filtros Todo, Sincronizados te Eliminados](docs/imagens/mix/atividade.png) |
| **Iniciar sesión (primer uso)** | **Búsqueda en línea** |
| ![Guía ID de cliente nuu primer uso](docs/imagens/mix/primeiro-uso.png) | ![Resultados desplegables búsqueda nuu barra superior](docs/imagens/mix/pesquisa.png) |
| **Menú cuenta** | **Menú más opciones (engrane)** |
| ![Menú cuenta ndi foto, uso espacio te «Agregar otra cuenta»](docs/imagens/mix/menu-da-conta.png) | ![Menú más opciones ndi comentarios, diagnóstico, Preferencias te Acerca de](docs/imagens/mix/mais-opcoes.png) |
| **Preferencias › Google Drive** | **Preferencias › Configuración** |
| ![Sección Google Drive Preferencias ndi menú lateral unificado](docs/imagens/mix/preferencias.png) | ![Sección Configuración Preferencias ndi menú lateral unificado](docs/imagens/mix/configuracoes.png) |
| **Preferencias › Mi computadora** | **Preferencias › Archivos sin conexión** |
| ![Sección Mi computadora ndi carpetas, dispositivos te exclusiones](docs/imagens/mix/meu-computador.png) | ![Sección Archivos sin conexión ndi barra uso disco te elementos fijados](docs/imagens/mix/arquivos-off-line.png) |
| **Preferencias › Compartidos ndi sá'a** | **Preferencias › Unidades compartidas** |
| ![Sección Compartidos ndi sá'a ndi botones alineados en cuadrícula](docs/imagens/mix/compartilhados.png) | ![Unidades compartidas ndi pestañas Lista te Administrar; lista abre cada unidad nuu carpeta o nuu web](docs/imagens/mix/visao-drives.png) |
| **Preferencias › Unidades compartidas › Administrar** | **Preferencias › Replicar Mi unidad** |
| ![Pestaña Administrar unidades compartidas ndi un llave para cada unidad te Nueva unidad compartida](docs/imagens/mix/drives-compartilhados.png) | ![Diálogo para replicar Mi unidad ndi tamaño a descargar te espacio libre](docs/imagens/mix/espelhar.png) |
| **Preferencias › Preferencias notificaciones** | **Preferencias › Lista errores** |
| ![Sección Preferencias notificaciones ndi un llave por familia aviso](docs/imagens/mix/notificacoes.png) | ![Sección Lista errores Preferencias](docs/imagens/mix/erros.png) |
| **Compartir** | **Administrar versiones** |
| ![Ventana Compartir ndi yiví, roles te acceso general](docs/imagens/mix/compartilhar.png) | ![Versiones guardadas de un archivo, de actual a más vieja](docs/imagens/mix/versoes.png) |
| **Agregar acceso directo nuu Drive** | **Preferencias › Acerca de** |
| ![Elección carpeta acceso directo: Mi unidad te unidades compartidas](docs/imagens/mix/adicionar-atalho.png) | ![Sección Acerca de nuu Preferencias ndi versión, licencia te vínculos rápidos al final](docs/imagens/mix/sobre.png) |
| **Desinstalar** | **Enviar comentarios** |
| ![Ventana que pregunta na también borran datos computadora](docs/imagens/mix/desinstalar.png) | ![Enviar comentarios: tipo, descripción te paquete diagnóstico opcional](docs/imagens/mix/feedback.png) |
| **Resumen primer uso** | **Recorrido ventana principal** |
| ![Resumen ndi cuenta, modo Mi unidad te carpetas elegidas](docs/imagens/mix/resumo.png) | ![Globo recorrido sobre tarjetas Inicio](docs/imagens/mix/tour.png) |

## Kua funciona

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

### Diferencias inevitables ndi app oficial

- **Actualizaciones desde nube:** llegan nuu segundos, pero ndá'a nuu instante. App oficial usa un
  canal notificación interno Google que ndá'a disponible para terceros.
- **Iniciar sesión:** nunca usa identidad app oficial. Nuu variante gdrive-desktop-linux,
  cada yiví crea su propio ID de cliente nuu Google Cloud, ndi guía dentro app o
  [guía paso a paso](docs/guia-client-id.md); GeraSync usa ID de cliente proyecto, incluido nuu
  compilación.
- **Avisos kua mover nuu carpetas compartidas:** app oficial pregunta antes de mover; un carpeta
  montada ndá'a kuvi preguntar nuu medio de un `mv`, así que aviso llega justo después, diciendo
  quién pasó a ver elemento (te kuvi desactivar).
- **Versiones de un archivo:** nuu lugar de un carpeta oculta ndi versiones, menú contextual
  abre ventana «Administrar versiones» (descargar, restaurar, guardar para siempre).
- **Papelera:** `.Papelera de Drive` de carpeta kúu solo lectura; para restaurar, arrastrar
  elemento nuu un carpeta Drive (o usa papelera administrador archivos, que envía nuu
  de Drive).
- **Informe fallos:** nunca sale solo. Ndi informe automático activado, app ofrece
  enviarlo después de un fallo te ndo'o revisas antes.
- **Respaldos carpetas:** API pública ndá'a crea sección «Computadoras» Drive. Respaldos
  quedan nuu `Mi unidad/Computadoras/<nombre-de-la-computadora>/`, te carpeta app muestra
  «Computadoras» como nuu original.
- **Carpetas red (NAS):** kuvi sincronizar como carpetas computadora: se comparan cada 6 hora (sin inotify) te por defecto Solo subir (respaldo); Réplica todavía ndá'a acepta volúmenes red.
- **Conversión Documentos Google:** opcional te desactivada de fábrica nuu Preferencias › Configuración › Documentos Google; Documentos, Hojas cálculo te Presentaciones ku guardar ke Microsoft Office o OpenDocument nuu carpetas sincronizadas te cambios ku regresar nuu Google. Montura de Transmisión conserva punteros te formato se cambia sin reiniciar (copias locales editadas quedan ke archivos binarios aparte).
- **«Agregar a réplica» nuu menú Dolphin:** ndá'a yó'o, chi nuu Linux Réplica kúu siempre
  de Mi unidad completo (ndá'a de carpetas elegidas).
- **Atajo global:** usa solo portal XDG GlobalShortcuts, que Plasma 6 te GNOME 48 ya implementan;
  sin portal, atajo queda desactivado te Preferencias lo dicen.
- **«Preguntar a Gemini» nuu menú Dolphin:** ndá'a yó'o dirección pública para abrir un archivo nuu
  Gemini; tarjeta ventana principal lleva nuu página Gemini.
- **Sin límite 4 GB por archivo** de unidad virtual Windows: ndí límite kúu de
  nube.
- **Quedan fuera:** presencia tiempo real Office, complementos Outlook/Meet te respaldo a
  Google Fotos (descontinuado por Google).

Especificación completa yó'o nuu
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md).

## Dos variantes: gdrive-desktop-linux te GeraSync

Releases proyecto original traen instaladores de dos variantes mismo código. Elegir
un (o ambos: conviven nuu mismo computadora, cada un ndi su propio carpeta, datos, servicio te
icono). Compilaciones fork ndí publican variante `gdrive-desktop-linux`; GeraSync sigue
nuu releases proyecto original.

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| Iniciar sesión | creas tu propio ID de cliente nuu Google Cloud ([guía](docs/guia-client-id.md)) | instala e inicia sesión: ID de cliente oficial viene incluido |
| Archivos release | `gdrive-desktop-linux*` | `gerasync*` |
| Carpeta | `~/Google Drive` | `~/GeraSync` |
| Sitio | página ndí | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

GeraSync yó'o nuu verificación Google. Hasta kua terminar, pantalla iniciar sesión muestra
aviso app ndá'a verificada (clic Avanzado te después Acceder a GeraSync) te aplica
límite 100 cuentas Google para apps nuu verificación. Material solicitud yó'o nuu
[`docs/verificacao-google/`](docs/verificacao-google/checklist.md).

## Kua instalar

**1. Instalar.** Descarga de [página releases fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
archivo de tu distribución (64 bits, x86_64). Para GeraSync, usa releases de
[proyecto original](https://github.com/junior9283/gdrive-desktop-linux/releases/latest) te cambia
`gdrive-desktop-linux` por `gerasync` nuu sivi archivo:

| Distribución | Archivo | Kua instalar |
|---|---|---|
| Ubuntu 22.04+, Debian 12+, Mint, Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora, Nobara, openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm` (openSUSE: `sudo zypper install --allow-unsigned-rpm ./…rpm`) |
| Arch, Manjaro, EndeavourOS, CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| Cualquier otra | `.tar.gz` | instala FUSE 3 te WebKitGTK 4.1 de distribución; después `tar -xzf gdrive-desktop-linux-*.tar.gz` te `./gdrive-desktop-linux-*/install.sh` (instala nuu `~/.local`, sin root) |

`SHA256SUMS` de release verifica archivos descargados
(`sha256sum -c --ignore-missing SHA256SUMS`), te `SHA256SUMS.minisig` verifica mismo
`SHA256SUMS` ndi llave proyecto (mismo que app usa antes de actualizarse sola):

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**Actualizaciones.** Un vez por kivi (te kua abrir Preferencias › Acerca de) app busca versión nueva
nuu GitHub. Na encuentra, ofrece **Actualizar nuni** o **Después** (nuu notificación, menú
bandeja te Preferencias › Acerca de): descarga paquete de tu formato, verifica firma e instala
(paquetes sistema piden contraseña administrador; `.tar.gz` ndá'a). Quien compiló
código solo recibe aviso te enlace versión.

<details>
<summary>O compilar código</summary>

Dependencias (Rust 1.99 o posterior, FUSE 3 te bibliotecas ventana):

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

Compilar e instalar para tu usuario, sin root (nuu `~/.local`):

```bash
scripts/install-dev.sh                 # compila en release e instala
scripts/install-dev.sh --dry-run       # solo muestra lo que instalaría
scripts/install-dev.sh --prefix /otro/lugar
```

Instala cuatro programas (servicio, CLI, bandeja te ventana), servicio usuario (systemd),
activación servicio te ventana por D-Bus, acceso directo nuu menú aplicaciones,
apertura punteros `.gdoc`, iconos te extensión menú contextual para Nautilus,
Nemo, Caja te Thunar. Complementos Dolphin (menú e insignias estado) compilan ndi
`integrations/dolphin/build.sh` (CMake te KF6); `scripts/package.sh` lo sa'a solo te incluye nuu
paquetes (o usa `--dolphin PASTA`), te `install-dev.sh` instala nuu `~/.local`.

`scripts/package.sh dist` genera mismos instaladores release (necesita
[nfpm](https://nfpm.goreleaser.com)).

GeraSync compila ndi `--flavor gerasync` nuu dos scripts (`scripts/install-dev.sh --flavor
gerasync`, `scripts/package.sh --flavor gerasync dist`) te necesita ID de cliente nuu variables
`GERASYNC_CLIENT_ID` te `GERASYNC_CLIENT_SECRET`; para probar sin él, `GERASYNC_ALLOW_FAKE_CREDS=1`
usa un falso (que ndá'a inicia sesión). `scripts/cargo-gerasync.sh` ejecuta cualquier comando cargo
nuu esa variante (p. ej. `scripts/cargo-gerasync.sh test --workspace`).

</details>

**Desinstalar:** de elemento **Desinstalar Google Drive** nuu menú aplicaciones o de
botón **Desinstalar…** nuu Preferencias › Acerca de. Ventana pregunta na también borra datos
computadora ndí (cuenta conectada, caché, archivos sin conexión, miniaturas te preferencias; copias
Lost and Found quedan) te, na app vino de paquete, sistema pide contraseña
administrador. De tienda o terminal (`apt remove`, `dnf remove`, `pacman -R`) solo salen
programas te datos quedan, como estándar nuu Linux; quien instaló ndi `.tar.gz` también
kuvi ejecutar `./uninstall.sh`.

**2. Abrir:** busca **Google Drive** nuu menú aplicaciones (o ejecuta
`gdrive-desktop-linux-tray`). Bandeja enciende servicio te, sin cuenta, abre primer uso, que
guía creación ID de cliente parte por parte, ndi botones que abren cada página Google
Cloud te copian valores (mismo paso a paso de [guía](docs/guia-client-id.md)). Después,
pega ID de cliente te secreto e inicia sesión nuu navegador. Carpeta aparece nuu
`~/Google Drive/Mi unidad`. Otras cuentas entran de menú cuenta («Agregar otra cuenta») te
reciben su propio carpeta, `~/Google Drive (<correo>)`.

Nuu bandeja: estado sincronización, pausar/reanudar, búsqueda rápida (también por atajo
global, na portal KDE lo acepta), archivos sin conexión, lista errores, preferencias te salir;
accesos bandeja abren sección correspondiente ventana Preferencias.

Ventana principal yó'o barra superior ndi búsqueda en línea (resultados aparecen nuu un
lista desplegable sin abrir otra ventana), botón Pausar/Reanudar, engrane «Más opciones» te
cuenta nuu esquina; antes búsqueda yó'o botón que reduce barra lateral a iconos. Barra
lateral queda nuu Inicio, Actividad sincronización, Carpetas conectadas te Notificaciones. Actividad
te Historial fusionados: arriba ve estado actual cola, abajo filtros **Todo**,
**Sincronizados** te **Eliminados**, te un lista único ndi icono, sivi, ruta, tamaño, fecha te estado;
kua clic cualquier fila abre su carpeta contenedora (nuu eliminados intenta
carpeta local disponible te, na ya ndá'a yó'o, muestra aviso). Preferencias kúu un solo
ventana ndi menú lateral: Mi computadora, Google Drive, Configuración, Archivos sin conexión,
Compartidos ndi sá'a, Unidades compartidas, Lista errores, Preferencias notificaciones te Acerca
de. Unidades compartidas yó'o dos pestañas nuu parte superior: lista unidades te
«Administrar unidades compartidas»; kua ndá'a yó'o unidades, aviso queda centrado nuu recuadro.
Vínculos (Drive nuu web, preguntas frecuentes, ayuda, privacidad te términos) van centrados al
final Acerca de, sin leyenda, ndi dos filas e interlineado corto kua ventana estrecha. Contenido
cada sección va nuu un marco redondeado tono barra búsqueda. Nuu Compartidos ndi sá'a
botones cada fila se alinean nuu celdas invisibles cuadrícula, ndi «Agregar acceso
directo nuu Drive» siempre nuu dos líneas te mensajes error servicio traducidos nuu español.

**Menú contextual:** nuu archivos te carpetas Mi unidad, unidades compartidas te
carpetas sincronizadas locales aparece submenú **Google Drive**, ndi abrir nuu navegador,
compartir, copiar vínculo, administrar versiones, agregar acceso directo nuu Drive, Disponible sin
conexión / Solo en línea (marcado según estado actual), Documento, Hoja cálculo o
Presentación Google nuevo nuu carpeta, actualizar carpeta te ver papelera. Nuu un carpeta que
todavía ndá'a sincronizar submenú muestra solo **Agregar a Carpetas sincronizadas**; kua
sincronización termina aparece menú completo, también fuera montura. Nuu carpeta «Unidades
compartidas» crea un unidad nueva te abre pestaña «Administrar unidades compartidas» dentro
de Unidades compartidas. Opción **Mostrar nuu
Lugares administrador archivos** de Preferencias agrega carpeta Drive nuu Lugares
Dolphin te nuu favoritos Nautilus, Nemo, Caja te Thunar.

| Administrador | Kua funciona |
|---|---|
| Dolphin (KDE Plasma 6) | complemento que viene nuu paquetes `.deb`, `.rpm` te Arch (menú contextual te insignias estado). `scripts/package.sh` lo compila automáticamente na yó'o CMake te KF6, o toma `--dolphin PASTA`; `scripts/install-dev.sh` (instalación nuu `~/.local`, desde código fuente) también lo compila e instala, te guarda `QT_PLUGIN_PATH` nuu `~/.config/environment.d` (vale nuu siguiente sesión; `--no-dolphin` lo omite). Nuu `.tar.gz` ndá'a viene: Qt solo busca complementos nuu carpetas sistema |
| Nautilus (GNOME, Ubuntu, Pop!_OS 22.04, Zorin), Nemo (Cinnamon, Mint), Caja (MATE), Thunar (Xfce) | extensión que viene nuu ndíi formatos; necesita paquete Python administrador: `nautilus-python`/`python3-nautilus`, `nemo-python`/`python3-nemo`, `python3-caja`/`python-caja` o `thunarx-python`. Nuu Nautilus, Nemo te Caja muestra también emblemas estado archivos Drive |
| COSMIC Files (Pop!_OS 24.04) | ndá'a acepta extensiones ni submenús: servicio pone acciones sueltas, ndi «Google Drive:» nuu sivi, te avisan kua elemento ndá'a kúu de Drive |

También yó'o un CLI:

| Comando | Qué sa'a |
|---|---|
| `login` / `status [--account <correo>]` | inicia sesión nuu un cuenta / muestra cuenta, carpeta te subidas pendientes |
| `pin <ruta>` / `unpin <ruta>` | deja disponible sin conexión / solo en línea |
| `pause` / `resume` | pausa te reanuda sincronización |
| `lost-and-found` | lista ediciones guardadas por conflicto |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | cierra un cuenta o ndíi, decidiendo qué sa'a ndi subidas pendientes (Lost and Found nunca se borra) |
| `open-pointer <archivo>` | abre un `.gdoc`, `.gsheet`… nuu navegador (usado por doble clic) |
| `menu-action <acción> <ruta>…` | ejecuta un acción menú contextual (usado por COSMIC Files) |
| `uninstall [--purge] [--yes]` | desinstala app; `--purge` borra también datos computadora ndí (desconecta cuenta antes) |

**Servidor MCP:** programa `gdrive-desktop-linux-mcp` permite que un asistente IA compatible
ndi Model Context Protocol (Claude Desktop, Claude Code te otros) consulte te organice Drive por medio
servicio app, sin credenciales propias: estado sincronización de un ruta, vínculo web,
carpetas supervisadas, abrir ventana Compartir ndi correo ya escrito (ndá'a comparte ni un sin
que ndo'o confirmes) te agregar carpeta nuu sincronización — `backup` (copia nuu «Computadoras», carpeta
queda donde está) o `stream` (carpeta va nuu Mi unidad te un vínculo queda nuu su lugar; original va
nuu papelera sistema). Para registrar cliente MCP:

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

Nuun Claude Code: `claude mcp add google-drive -- gdrive-desktop-linux-mcp`.

Limitaciones conocidas:

- **Vim te Neovim** (ndi valor predeterminado `backupcopy=auto`) guardan renombrando original te
  creando otro: contenido ndá'a pierde, pero nuu Drive archivo obtiene ID nuevo te antiguo
  va nuu papelera (vínculos compartidos antiguo dejan servir). Ndi `set backupcopy=yes`
  ID se conserva.
- Un carpeta creada ndí que aún ndá'a subir te se manda nuu papelera desaparece solo de computadora ndí.
- Un cuenta que aún ndá'a terminar primera lectura Drive te ndá'a logra subir nuu arrancar (sin
  internet o ndi inicio sesión vencido) queda fuera lista hasta siguiente arranque.
- Nuu modo Réplica, unidades compartidas siguen nuu carpeta Google Drive (nuu
  Transmisión), como nuu original.

Guion prueba manual (te tu'un ya se comprobó): [docs/testes](docs/testes/README.md).

## Hoja ruta

Cada etapa sale funcionando antes siguiente.

| Versión | Etapa |
|---|---|
| 0.0.x | Diseño te especificación |
| 0.1 | Motor: carpeta virtual, caché, sincronización te modo sin conexión |
| 0.2 | Bandeja, ventana, primer uso ndi iniciar sesión te preferencias |
| 0.3 | Miniaturas Google nuu administrador archivos |
| 0.4 | Instaladores para distribuciones te desinstalador |
| 0.5 | Menú contextual nuu ndíi administradores |
| 0.6 | Rendimiento: CPU nuu reposo, carpetas grandes, descargas te subidas en paralelo |
| 0.7 | Dolphin completo: iconos estado, ventanas compartir te versiones |
| 0.8 | Varias cuentas te unidades compartidas |
| 0.9 | Respaldo carpetas, carpetas conectadas, modo réplica te dispositivos |
| 0.10 | Diagnóstico te comentarios, notificaciones restantes, servidor MCP, políticas restantes, ransomware te recuperación base datos |
| 0.11 | Últimos elementos ventana, bandeja te Preferencias; recorrido bienvenida; límites Drive ndi mensaje propio |
| 1.0 | Paridad ndi versión Windows, elemento por elemento nuu [matriz paridad](docs/paridade.md) |
| 1.1 | Pendientes 1.0: carreras raras corregidas e insignia error nuu carpetas computadora |
| 1.2 | Robustez: desmontaje, cambio carpeta te avisos ndá'a esperan sin fin; errores permiso nuu carpetas computadora ndi texto propio |
| 1.3 | GeraSync, segunda variante, que entra sin crear ID de cliente |
| 1.4 | Actualización automática: **Actualizar nuni** o **Después**, ndi releases firmados ← **estamos ndí** |

## Versionado

Proyecto sigue [Versionado Semántico](https://semver.org/lang/es/) (`MAYOR.MENOR.CORRECCIÓN`).
Ndíi cambio se registra nuu [CHANGELOG](CHANGELOG.md), te cada versión publicada recibe un etiqueta
`vX.Y.Z`.

## Kua contribuir

Contribuciones son bienvenidas, sea nuu código, pruebas, traducción, documentación o relatos
uso. Mejor forma ayudar kúu usar app te abrir un *issue* ndi tu'un ni salir mal o ndi
sugerencias. Antes de mandar código, mira kua ejecutar pruebas nuu
[docs/testes](docs/testes/README.md).

Un regla vale para ndíi: **ningún código, texto, icono, fuente u otro archivo de Google** kuvi
entrar nuu repositorio. Comportamiento app oficial kuvi estudiar te describir, pero
implementación tiene que ser propia.

## Preguntas frecuentes

**¿Kúu oficial?** Ndá'a. Proyecto ndá'a yó'o vínculo ndi Google.

**¿Kúu seguro?** App solo accede nuu cuenta ndo'o por medio API pública Google, ndi
autorización ndo'o (OAuth), te código abierto para que cualquiera lo revise.

**¿Chi Rust?** Por seguridad memoria te rendimiento nuu un servicio que está corriendo
ndíi tiempo te manipula archivos ndo'o.

## Aviso legal

Proyecto ndí ndá'a yó'o vínculo ndi Google LLC ni cuenta ndi su respaldo. «Google Drive» te «Google
Fotos» kúu marcas registradas de Google LLC te se mencionan ndí solo para indicar compatibilidad.

## Licencia

[GNU GPL v3.0](LICENSE): kuvi usar, estudiar, modificar te redistribuir app. Versiones
modificadas distribuidas también deben tener código abierto.
