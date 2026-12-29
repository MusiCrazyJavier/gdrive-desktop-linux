<p align="center">
  <img src="assets/icons/hicolor/128x128/apps/io.github.junior9283.GDriveDesktopLinux.png" alt="Icono ti' gdrive-desktop-linux" width="128">
</p>

# gdrive-desktop-linux

![Versión](https://img.shields.io/badge/versi%C3%B3n-1.4.31-blue)
![Estado](https://img.shields.io/badge/estado-estable-brightgreen)
![Licencia](https://img.shields.io/badge/licencia-GPL--3.0-green)
![Lenguaje](https://img.shields.io/badge/Rust-%E2%9C%93-b7410e)
[![CI](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/MusiCrazyJavier/gdrive-desktop-linux?label=release)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/MusiCrazyJavier/gdrive-desktop-linux/total?label=downloads)](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases)

**T'aan'obo':** [Español](README.md) · [Português (Brasil)](README.pt-BR.md) · [English](README.en.md) · [中文（简体）](README.zh-CN.md) · [हिन्दी](README.hi.md) · [العربية](README.ar.md) · [Français](README.fr.md) · [Русский](README.ru.md) · [Náhuat](README.nah.md) · [Maya](README.yua.md) · [Mixteco](README.mix.md) · [Tsotsil](README.tzo.md)

Cliente **no oficial** ti' Google Drive yo'olal Linux, ts'íiba'an ich Rust, yéetel le mismo comportamiento,
aspecto yéetel funcionalidades bix Google Drive para computadora (versión Windows).

> **Fork:** le repositorio'a' (`MusiCrazyJavier/gdrive-desktop-linux`) ku mantener le código ti' le proyecto
> original, u documentación traducida ti' español yéetel compilacion'obo' yéetel le traducción `es-MX`, le
> integración yéetel gestor'obo' de archivo'obo' yéetel le correccion'obo' de seguridad. Le compilacion'obo' ku publicar
> ich le [releases ti' le fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases). Le
> proyecto original ich portugués yaan ti'
> [`junior9283/gdrive-desktop-linux`](https://github.com/junior9283/gdrive-desktop-linux).

---

## Ba'ax yo'olal yaan le proyecto'a

Google ku ts'áik Google Drive para computadora chéen yo'olal Windows yéetel macOS. Ich Linux, le opcion'obo'
actuales'o' leti'ob u montar Drive yéetel herramienta'obo' genéricas de línea de comandos wala' u usar chéen le navegador.
Mix jump'éel ku ts'áik le experiencia ti' le app oficial: instalar, iniciar sesión yéetel u yantal jump'éel carpeta tu'ux
le archivo'obo' kuxlajo'ob ich le nube asta ku je'elo'ob, yéetel icono ich le bandeja, «Disponible sin conexión»
yéetel respaldo de carpeta'obo'.

Le proyecto'a' táak u chuupik le espacio'o' yéetel jump'éel app **nativa ti' Linux**, beeta'an desde cero.

## Ba'ax ku beetik le app'o'

<p align="center">
  <img src="docs/imagens/yua/janela-principal.png" alt="Ventana principal: barra superior yéetel búsqueda en línea, pausa, engrane yéetel cuenta; barra lateral reducible yéetel tarjeta'obo' ti' Inicio" width="720">
</p>

| Área | Estado |
|---|---|
| **Carpeta de Drive** | ✅ Tuláakal Mi unidad ti' `~/Google Drive/Mi unidad` yéetel le unidad'obo' compartido'obo' ti' `~/Google Drive/Unidades compartidas` (ken u yantal ti' le cuenta'o'); le archivo'obo' kuxlajo'ob ich le nube yéetel ku descargar chéen ken a je'elo'ob (yéetel chéen le tramo'obo' xooka'ano'ob). Ich le modo Réplica, Mi unidad p'áatal completa ich jump'éel carpeta ti' le computadora'o'. |
| **Sin conexión** | ✅ «Disponible offline» ti' archivo'obo' yéetel carpeta'obo', yéetel «Chéen online» yo'olal u liberar espacio ti' le instante; le cambios beeta'an sin internet ku subir ken suunak le conexión'o'. |
| **Sincronización** | ✅ Subida yéetel descarga automática'obo', cola ku sobrevivir reinicio'obo', conflicto'obo' guardado'obo' ich Lost and Found, papelera (restaurar leti' u arrastrar ti' suut), límite'obo' de ancho de banda yéetel pausa. |
| **Documento'obo' de Google** | ✅ Documento'obo', Hoja'obo' de cálculo yéetel Presentacion'obo' ku ye'esik ich le carpeta'o' yéetel ku je'el ich le navegador yéetel doble clic; ich le carpeta'obo' sincronizadas je'el u convertir ti' Microsoft Office (`.docx`, `.xlsx`, `.pptx`) wala' OpenDocument (`.odt`, `.ods`, `.odp`) ti' Preferencias › Configuración yéetel le cambio'obo' locales ku suun ti' le mismo Documento de Google. |
| **Bandeja yéetel ventana** | ✅ Icono ich le bandeja, ventana principal minimalista yéetel búsqueda en línea desplegable, botón de pausa yéetel engrane de «Ya'ab opciones» ich le barra superior, botón yo'olal u reducir le barra lateral antes ti' le búsqueda, actividad yéetel historial fusionado'obo' yéetel estado ti' le cola yéetel filtro'obo' Tuláakal/Sincronizado'obo'/Eliminado'obo', Preferencias unificado'obo' yéetel menú lateral (In computadora, Google Drive, Configuración, Archivo'obo' sin conexión, Compartido'obo' tin wéetel, Unidad'obo' compartido'obo' —yéetel pestaña'obo' Lista yéetel Controlar—, Lista de error'obo', Preferencias de notificacion'obo' yéetel Yóokol, yéetel le Vínculo'obo' centrado'obo' ti' le ts'ook Yóokol), notificacion'obo' yéetel menú ti' le cuenta yéetel foto yéetel uso ti' le espacio. |
| **T'aan'obo'** | ✅ Español (México), portugués (Brasil) yéetel inglés yaan ichil le instalación; chino mandarín, hindi, árabe estándar moderno, francés, ruso, náhuat, maya, mixteco yéetel tsotsil ku descargar ti' le repositorio ken elige'elo'ob. Ich Preferencias › Configuración › T'aan, «Automático» ku ch'aik le t'aan ti' le sistema'o'; le ventana, le menú'obo', le aviso'obo' yéetel le notificacion'obo' ku usar le t'aan elige'an'o'. |
| **Yáax uso** | ✅ Guía ti' le Client ID ichil le app'o', yéetel botón'obo' ku je'el cada página ti' Google Cloud, Resumen ti' le ba'ax elige'an yéetel recorrido ti' le ventana principal. |
| **Miniatura'obo'** | ✅ Le imagen'obo' ku yilchaja'al yéetel miniatura ich Dolphin yéetel ula'ak administrador'obo' de archivo'obo', ku usar le miniatura'obo' ti' Google, sin descargar le archivo'obo'. |
| **Navegador de nube** | ✅ Ich le barra lateral ti' le ventana principal: ku ye'esik Mi unidad, Compartido'obo' tin wéetel yéetel le unidad'obo' compartido'obo' habilitada'obo' yéetel migas de pan, filtro por carpeta, ku je'el ich le web, copiar vínculo, compartir, mover ti' le papelera yéetel beet carpeta'obo', Documento'obo', Hoja'obo' de cálculo wala' Presentacion'obo'. |
| **Modo headless (servidor)** | ✅ `gdrive-desktop-linuxd --headless` (wala' `GDL_HEADLESS=1`): ku sincronizar carpeta'obo' ti' le computadora'o' sin montar FUSE nion integraciones de escritorio, yéetel credencial'obo' ich jump'éel archivo privado; le CLI ku je'el u iniciar sesión, agregar/quitar/cambiar sentido ti' carpeta'obo' yéetel u editar preferencias. |
| **Menú contextual** | ✅ Je' ich navegador, copiar vínculo (yéetel aviso ti' máax je'el u je'el), ts'áa acceso directo ti' Drive, ts'áa jump'éel carpeta ti' Carpeta'obo' Sincronizado'obo' (chéen opción ti' carpeta'obo' ma' ts'o'ok u sincronizar), sin conexión / chéen online ich le montura yéetel ich le carpeta'obo' sincronizado'obo' locales, túumben Documento, Hoja de cálculo wala' Presentación, actualizar yéetel papelera, ich Dolphin, Nautilus, Nemo, Caja, Thunar yéetel COSMIC Files. |
| **Compartir yéetel versiones** | ✅ Ti' le menú contextual: ventana Compartir (máako'ob, rol'obo', acceso general yéetel vínculo), Controlar versiones (descargar, restaurar, conservar para siempre) yéetel archivo'obo' de Office je'ek'obo' ich Documento'obo', Hoja'obo' de cálculo wala' Presentacion'obo'. |
| **Instalación yéetel desinstalación** | ✅ Paquete'obo' `.deb`, `.rpm`, Arch yéetel `.tar.gz`, yéetel jump'éel desinstalador yéetel le opción u eliminar xan le datos ti' le computadora'o'. |
| **Icono'obo' de estado** | ✅ Ich le nube, descargado (ich caché), sin conexión (fijado), sincronizando, ich conflicto yéetel yéetel error, ich Dolphin (xan ich le carpeta'obo' sincronizado'obo' ti' le computadora'o') yéetel ich Nautilus, Nemo yéetel Caja yo'olal le archivo'obo' ti' Drive. Le carpeta de Drive p'áatal fuera ti' le indexador ti' KDE (Baloo), ken u descargar tuláakal yo'olal u xookik. |
| **Respaldo yéetel réplica** | ✅ Carpeta'obo' ti' le computadora'o' sincronizado'obo' yéetel «Computers» ich Drive, Mi unidad ich modo Réplica (copia completa ich jump'éel carpeta común, yéetel le cambio ti' suut ti' Transmisión) yéetel respaldo de memoria'obo' USB yéetel tarjeta'obo' de memoria ken u conectar. |
| **Cuenta'obo'** | ✅ Hasta 4 cuentas de Google ti' le mismo k'iin, cada jump'éel yéetel u carpeta (je'el u cambiar), ku intercambiar ti' le menú ti' le cuenta'o'. |
| **Unidad'obo' compartido'obo'** | ✅ Ich le carpeta ti' cada cuenta yéetel ich Preferencias › Unidad'obo' compartido'obo', yéetel ka'ap'éel pestaña'obo': le lista de unidad'obo' (je' ich carpeta wala' ti' web) yéetel «Controlar unidad'obo' compartido'obo'» yo'olal activar/desactivar, beet jump'éel túumben yéetel guardar. |
| **Protección yéetel recuperación** | ✅ Archivo'obo' ts'íiba'an xan yéetel apariencia de cifrado tumen jump'éel virus, wala' cambiar k'aaba' en masa ti' extensión'obo' de cifrado, ku pausar le subidas yéetel ku k'áatik confirmación; datos locales dañado'obo' ku beeta'al xan desde Drive, yéetel le edicion'obo' pendientes guardado'obo' ich Lost and Found, je'el u bisik tuláakal ti' jump'éel carpeta elige'an. |
| **Aviso'obo'** | ✅ Sin permiso, cuenta bloqueada, almacenamiento óoli' chuup, disco chuup, subidas detenida'obo' por k'iino'obo', elemento'obo' recuperado'obo', límite'obo' de Drive, inicio de sesión bloqueado tumen le organización, elemento'obo' mover'obo' tu'ux ula'ak máako'ob ku yilolo'ob, túumben versión ti' le app yéetel le ula'ak'obo', cada tipo je'el u desactivar ich le preferencias de notificacion'obo'. Le aviso'obo' yéetel accion'obo' ku ye'esik yéetel le texto arriba yéetel le botón'obo' aparte, yéetel ku saatal ti' le lista ken u atender. |
| **Actualizacion'obo'** | ✅ Ken u tar jump'éel túumben versión, le app ku ofrecer **Actualizar bejla'** wala' **Más adelante** (ich le notificación, le bandeja yéetel Preferencias › Yóokol) yéetel ku instalar tumen, ku verificar le firma ti' le proyecto. |
| **Diagnóstico yéetel comentario'obo'** | ✅ Registro detallado, paquete de información de diagnóstico sin token'obo' mix correo'obo', Enviar comentario'obo' (issue ya rellena'an) yéetel informe de fallo'obo', envía'an chéen tumen ta'. |
| **Asistente'obo' de IA** | ✅ Servidor MCP: estado yéetel vínculo ti' jump'éel ruta, carpeta'obo' supervisada'obo', ventana Compartir yéetel le correo ya ts'íiba'an yéetel ts'áa carpeta'obo' ti' le sincronización. |

Le lista completa yéetel detallada yaan ich le especificación ich [`docs/`](docs/).

### Pantalla'obo'

| Ventana principal | Actividad de sincronización |
|---|---|
| ![Ventana principal yéetel búsqueda en línea, pausa, engrane, cuenta yéetel barra lateral reducible](docs/imagens/yua/janela-principal.png) | ![Actividad yéetel historial fusionado'obo' yéetel estado ti' le cola yéetel filtro'obo' Tuláakal, Sincronizado'obo' yéetel Eliminado'obo'](docs/imagens/yua/atividade.png) |
| **Inicio de sesión (yáax uso)** | **Búsqueda en línea** |
| ![Guía ti' le Client ID ti' le yáax uso](docs/imagens/yua/primeiro-uso.png) | ![Resultado'obo' desplegable'obo' ti' le búsqueda ich le barra superior](docs/imagens/yua/pesquisa.png) |
| **Menú ti' le cuenta** | **Menú ti' ya'ab opciones (engrane)** |
| ![Menú ti' le cuenta yéetel le foto, le uso ti' le espacio yéetel «Ts'áa ula'ak cuenta»](docs/imagens/yua/menu-da-conta.png) | ![Menú ti' ya'ab opciones yéetel comentarios, diagnóstico, Preferencias yéetel Acerca de](docs/imagens/yua/mais-opcoes.png) |
| **Preferencias › Google Drive** | **Preferencias › Configuración** |
| ![Sección Google Drive ti' le Preferencias yéetel le menú lateral unificado](docs/imagens/yua/preferencias.png) | ![Sección Configuración ti' le Preferencias yéetel le menú lateral unificado](docs/imagens/yua/configuracoes.png) |
| **Preferencias › In computadora** | **Preferencias › Archivo'obo' sin conexión** |
| ![Sección In computadora yéetel carpeta'obo', dispositivo'obo' yéetel exclusión'obo'](docs/imagens/yua/meu-computador.png) | ![Sección Archivo'obo' sin conexión yéetel le barra de uso ti' le disco yéetel le elemento'obo' fijado'obo'](docs/imagens/yua/arquivos-off-line.png) |
| **Preferencias › Compartido'obo' tin wéetel** | **Preferencias › Unidad'obo' compartido'obo'** |
| ![Sección Compartido'obo' tin wéetel yéetel le botón'obo' alineado'obo' ich cuadrícula](docs/imagens/yua/compartilhados.png) | ![Unidad'obo' compartido'obo' yéetel le pestaña'obo' Lista yéetel Controlar; le lista ku je'el cada unidad ich carpeta wala' ti' web](docs/imagens/yua/visao-drives.png) |
| **Preferencias › Unidad'obo' compartido'obo' › Controlar** | **Preferencias › Replicar Mi unidad** |
| ![Pestaña Controlar unidad'obo' compartido'obo' yéetel jump'éel llave ti' cada unidad yéetel Túumben unidad compartida](docs/imagens/yua/drives-compartilhados.png) | ![Diálogo yo'olal u replicar Mi unidad yéetel le tamaño ken u descargar yéetel le espacio libre](docs/imagens/yua/espelhar.png) |
| **Preferencias › Preferencias de notificacion'obo'** | **Preferencias › Lista de error'obo'** |
| ![Sección Preferencias de notificacion'obo' yéetel jump'éel llave ti' cada familia de aviso](docs/imagens/yua/notificacoes.png) | ![Sección Lista de error'obo' ti' le Preferencias](docs/imagens/yua/erros.png) |
| **Compartir** | **Controlar versiones** |
| ![Ventana Compartir yéetel le máako'ob, le rol'obo' yéetel le acceso general](docs/imagens/yua/compartilhar.png) | ![Version'obo' guardado'obo' ti' jump'éel archivo, ti' le actual asta le más antigua](docs/imagens/yua/versoes.png) |
| **Ts'áa acceso directo ti' Drive** | **Preferencias › Yóokol** |
| ![Elección ti' le carpeta ti' le acceso directo: Mi unidad yéetel le unidad'obo' compartido'obo'](docs/imagens/yua/adicionar-atalho.png) | ![Sección Yóokol ich Preferencias yéetel le versión, le licencia yéetel le vínculo'obo' rápidos ti' le ts'ook](docs/imagens/yua/sobre.png) |
| **Desinstalar** | **Enviar comentario'obo'** |
| ![Ventana ku k'áatik wa xan ku eliminar le datos ti' le computadora'o'](docs/imagens/yua/desinstalar.png) | ![Enviar comentario'obo': le tipo, le descripción yéetel le paquete de diagnóstico opcional](docs/imagens/yua/feedback.png) |
| **Resumen ti' le yáax uso** | **Recorrido ti' le ventana principal** |
| ![Resumen yéetel le cuenta, le modo ti' Mi unidad yéetel le carpeta'obo' elige'an'obo'](docs/imagens/yua/resumo.png) | ![Globo ti' le recorrido yóokol le tarjeta'obo' ti' Inicio](docs/imagens/yua/tour.png) |

## Bix ku funcionar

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

### Le diferencias ineludibles yóokol le app oficial'o'

- **Actualizacion'obo' desde le nube:** ku alcanzar ich segundo'obo', pero ma' ti' le instante. Le app oficial ku usar
  jump'éel canal de notificación interno ti' Google ma' disponible yo'olal tercero'obo'.
- **Inicio de sesión:** mix k'iin ku usar le identidad ti' le app oficial. Ich le variante gdrive-desktop-linux,
  cada máak ku beet u propio Client ID ich Google Cloud, yéetel le guía ichil le app wala' le
  [guía paso a paso](docs/guia-client-id.md); GeraSync ku usar le Client ID ti' le proyecto, incluido ich
  le compilación.
- **Aviso'obo' ken u mover ti' carpeta'obo' compartido'obo':** le app oficial ku k'áatik antes u mover; jump'éel carpeta
  montada ma' je'el u k'áatik ichil jump'éel `mv`, tumen le aviso'o' ku alcanzar justo después, ku ya'al
  máax bin u yil le elemento'o' (yéetel je'el u desactivar).
- **Version'obo' ti' jump'éel archivo:** ti' lugar ti' jump'éel carpeta oculta yéetel le version'obo', le menú contextual
  ku je'el le ventana «Controlar versiones» (descargar, restaurar, conservar para siempre).
- **Papelera:** le `.Papelera de Drive` ti' le carpeta'o' chéen lectura; yo'olal u restaurar, arrastra le
  elemento'o' ti' jump'éel carpeta de Drive (wala' usar le papelera ti' le administrador de archivo'obo', ku enviar
  ti' le ti' Drive).
- **Informe de fallo'obo':** mix k'iin ku jóok'ol tumen. Yéetel le informe automático activado, le app ku ofrecer
  u enviar después jump'éel fallo yéetel ta' a revisar antes.
- **Respaldo'obo' de carpeta'obo':** le API pública ma' ku beetik le sección «Computers» ti' Drive. Le respaldo'obo'
  p'áatalo'ob ich `Mi unidad/Computers/<nombre-de-la-computadora>/`, yéetel le carpeta ti' le app ku ye'esik
  «Computers» bix ich le original.
- **Carpeta'obo' de red (NAS):** je'el u sincronizar bix carpeta'obo' ti' le computadora'o': ku comparar cada 6 hora (sin inotify) yéetel por defecto Chen u subir (respaldo); le Réplica sigue ku rechazar volumen'obo' de red.
- **Conversión Documento'obo' de Google:** opcional yéetel desactivada de fábrica ti' Preferencias › Configuración › Documento'obo' de Google; Documento'obo', Hoja'obo' de cálculo yéetel Presentacion'obo' ku guardar bey Microsoft Office wala' OpenDocument ich le carpeta'obo' sincronizadas yéetel le cambio'obo' ku suun ti' Google. Le montura ti' Transmisión ku conservar le pointer'obo' yéetel le formato ku k'aaxal sin reiniciar (le copia'obo' locales editadas ku p'áatal bey archivo'obo' binarios aparte).
- **«Ts'áa ti' le réplica» ich le menú ti' Dolphin:** ma' yaan, tumen ich Linux le Réplica siempre leti' tuláakal
  Mi unidad (ma' ti' carpeta'obo' elige'an'obo').
- **Atajo global:** ku usar chéen le portal XDG GlobalShortcuts, Plasma 6 yéetel GNOME 48 ts'o'ok u implementar;
  sin le portal'o', le atajo p'áatal desactivado yéetel le Preferencias ku ya'al.
- **«K'áatik ti' Gemini» ich le menú ti' Dolphin:** ma' yaan dirección pública yo'olal u je'el jump'éel archivo ich
  Gemini; le tarjeta ti' le ventana principal ku bisik ti' le página ti' Gemini.
- **Sin le límite de 4 GB ti' cada archivo** ti' le unidad virtual ti' Windows: te' le límite'o' leti' le ti' le
  nube.
- **P'áatalo'ob fuera:** presencia ti' tiempo real ti' Office, complemento'obo' ti' Outlook/Meet yéetel respaldo ti'
  Google Fotos (descontinuado tumen Google).

Le especificación completa yaan ti'
[`docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md`](docs/superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md).

## Ka'atúul variante'obo': gdrive-desktop-linux yéetel GeraSync

Le releases ti' le proyecto original ku bisik le instalador'obo' ti' ka'atúul variante'obo' ti' le mismo código. Elige
jump'éel (wala' le ka'atúulo': ku convivir ti' le mismo computadora, cada jump'éel yéetel u propio carpeta, datos, servicio yéetel
icono). Le compilacion'obo' ti' le fork'a' ku publicar le variante `gdrive-desktop-linux`; GeraSync p'áatal
ich le releases ti' le proyecto original.

| | **gdrive-desktop-linux** | **GeraSync** |
|---|---|---|
| Inicio de sesión | ku beet a propio Client ID ich Google Cloud ([guía](docs/guia-client-id.md)) | instalar yéetel iniciar sesión: le Client ID oficial ku taal incluido |
| Archivo'obo' ti' le release | `gdrive-desktop-linux*` | `gerasync*` |
| Carpeta | `~/Google Drive` | `~/GeraSync` |
| Sitio | le página'a' | [gerasync.solusapp.net](https://gerasync.solusapp.net/) |

GeraSync yaan ti' verificación tumen Google. Asta u ts'o'okole', le pantalla de inicio de sesión ku ye'esik
le aviso de app no verificada (p'ustik Avanzado yéetel ts'o'okole' Acceder a GeraSync) yéetel ku aplicar le
límite de 100 cuentas Google yo'olal app'obo' ti' verificación. Le material ti' le solicitud yaan ti'
[`docs/verificacao-google/`](docs/verificacao-google/checklist.md).

## Bix u instalar

**1. Instalar.** Descargar ti' le [página de releases ti' le fork](https://github.com/MusiCrazyJavier/gdrive-desktop-linux/releases/latest)
le archivo ti' a distribución (64 bits, x86_64). Yo'olal GeraSync, usar le releases ti' le
[proyecto original](https://github.com/junior9283/gdrive-desktop-linux/releases/latest) yéetel cambiar
`gdrive-desktop-linux` tumen `gerasync` ich le k'aaba' ti' le archivo:

| Distribución | Archivo | Bix u instalar |
|---|---|---|
| Ubuntu 22.04+, Debian 12+, Mint, Pop!_OS | `.deb` | `sudo apt install ./gdrive-desktop-linux_*.deb` |
| Fedora, Nobara, openSUSE | `.rpm` | `sudo dnf install ./gdrive-desktop-linux-*.rpm` (openSUSE: `sudo zypper install --allow-unsigned-rpm ./…rpm`) |
| Arch, Manjaro, EndeavourOS, CachyOS | `.pkg.tar.zst` | `sudo pacman -U ./gdrive-desktop-linux-*.pkg.tar.zst` |
| Ula'ak | `.tar.gz` | instalar FUSE 3 yéetel WebKitGTK 4.1 ti' le distribución; ts'o'okole' `tar -xzf gdrive-desktop-linux-*.tar.gz` yéetel `./gdrive-desktop-linux-*/install.sh` (ku instalar ich `~/.local`, sin root) |

Le `SHA256SUMS` ti' le release ku verificar le archivo'obo' descargado'obo'
(`sha256sum -c --ignore-missing SHA256SUMS`), yéetel le `SHA256SUMS.minisig` ku verificar le `SHA256SUMS` mismo
yéetel le llave ti' le proyecto (le mismo ku usar le app antes u actualizar tumen):

```bash
minisign -Vm SHA256SUMS -P RWSng4WRLLYchbPzxW1yOVFLdoN0ZBk/PGbzVnNqrHhe29e2b8dFJIYq
```

**Actualizacion'obo'.** Jump'éel vuelta ti' cada k'iin (yéetel ken u je'el Preferencias › Yóokol) le app ku k'áatik jump'éel túumben versión
ich GitHub. Wa ku tar, ku ofrecer **Actualizar bejla'** wala' **Más adelante** (ich le notificación, le menú ti'
le bandeja yéetel Preferencias › Yóokol): ku descargar le paquete ti' a formato, ku verificar le firma yéetel ku instalar
(le paquete'obo' ti' le sistema ku k'áatik le contraseña del administrador; le `.tar.gz` ma'). Máax ts'íiba'an le
código'o' chéen ku ch'aik le aviso yéetel le enlace ti' le versión.

<details>
<summary>Wala' compilar le código'o'</summary>

Dependencia'obo' (Rust 1.99 wala' posterior, FUSE 3 yéetel le biblioteca'obo' ti' le ventana):

```bash
# Fedora/Nobara
sudo dnf install fuse3 webkit2gtk4.1-devel libsoup3-devel librsvg2-devel dbus-devel
# Debian/Ubuntu
sudo apt install fuse3 libwebkit2gtk-4.1-dev librsvg2-dev libdbus-1-dev build-essential
```

Compilar yéetel instalar yo'olal a usuario, sin root (ich `~/.local`):

```bash
scripts/install-dev.sh                 # compila en release e instala
scripts/install-dev.sh --dry-run       # solo muestra lo que instalaría
scripts/install-dev.sh --prefix /otro/lugar
```

Ku instalar le cuatro programa'obo' (servicio, CLI, bandeja yéetel ventana), le servicio ti' usuario (systemd),
le activación ti' le servicio yéetel ti' le ventana tumen D-Bus, le acceso directo ich le menú de aplicacion'obo',
le je'el ti' le pointer'obo' `.gdoc`, le icono'obo' yéetel le extensión ti' le menú contextual yo'olal Nautilus,
Nemo, Caja yéetel Thunar. Le complemento'obo' ti' Dolphin (menú yéetel insignia'obo' de estado) ku compilar yéetel
`integrations/dolphin/build.sh` (CMake yéetel KF6); `scripts/package.sh` ku beetik tumen yéetel ku incluir ich le
paquete'obo' (wala' ku usar `--dolphin PASTA`), yéetel `install-dev.sh` ku instalar ich `~/.local`.

`scripts/package.sh dist` ku generar le mismo instalador'obo' ti' le release (k'a'abéet
[nfpm](https://nfpm.goreleaser.com)).

GeraSync ku compilar yéetel `--flavor gerasync` ich le ka'ap'éel script'obo' (`scripts/install-dev.sh --flavor
gerasync`, `scripts/package.sh --flavor gerasync dist`) yéetel k'a'abéet le Client ID ich le variable'obo'
`GERASYNC_CLIENT_ID` yéetel `GERASYNC_CLIENT_SECRET`; yo'olal u probar sin leti', `GERASYNC_ALLOW_FAKE_CREDS=1`
ku usar jump'éel falso (ma' ku iniciar sesión). `scripts/cargo-gerasync.sh` ku ejecutar cualquiera comando de cargo
ich le variante'o' (p. ej. `scripts/cargo-gerasync.sh test --workspace`).

</details>

**Desinstalar:** ti' le elemento **Desinstalar Google Drive** ti' le menú de aplicacion'obo' wala' ti' le
botón **Desinstalar…** ich Preferencias › Yóokol. Le ventana ku k'áatik wa xan ku eliminar le datos ti'
le computadora'a' (cuenta conectada, caché, archivo'obo' sin conexión, miniatura'obo' yéetel preferencias; le
copia'obo' ti' Lost and Found p'áatalo'ob) yéetel, wa taal le app'o' ti' jump'éel paquete, le sistema ku k'áatik le contraseña
del administrador. Ti' le tienda wala' ti' le terminal (`apt remove`, `dnf remove`, `pacman -R`) chéen ku jóok'ol le
programa'obo' yéetel le datos p'áatalo'ob, bix estándar ich Linux; máax instaló tumen `.tar.gz` je'el xan u ejecutar
`./uninstall.sh`.

**2. Abrir:** k'áatik **Google Drive** ich le menú de aplicacion'obo' (wala' ejecutar
`gdrive-desktop-linux-tray`). Le bandeja ku encender le servicio yéetel, sin cuenta, ku je'el le yáax uso, ku guiar
le creación ti' a Client ID parte por parte, yéetel botón'obo' ku je'el cada página ti' Google Cloud yéetel ku copiar le valor'obo'
(le mismo paso a paso ti' le [guía](docs/guia-client-id.md)). Ts'o'okole', pegar le Client ID yéetel le secreto e iniciar sesión ich le navegador. Le carpeta ku ye'esik ti'
`~/Google Drive/Mi unidad`. Ula'ak cuenta'obo' ku okol ti' le menú ti' le cuenta («Ts'áa ula'ak cuenta») yéetel
ku ch'aik u propio carpeta, `~/Google Drive (<correo>)`.

Ich le bandeja: estado ti' le sincronización, pausar/reanudar, búsqueda rápida (xan tumen le atajo
global, wa ku aceptar le portal ti' KDE), archivo'obo' sin conexión, lista de error'obo', preferencias yéetel salir;
le acceso'obo' ti' le bandeja ku je'el le sección correspondiente ti' le ventana de Preferencias.

Le ventana principal yaan jump'éel barra superior yéetel le búsqueda en línea (le resultado'obo' ku ye'esik ich jump'éel
lista desplegable sin u je'el ula'ak ventana), le botón Pausar/Reanudar, le engrane ti' «Ya'ab opciones» yéetel le
cuenta ti' le esquina; antes ti' le búsqueda yaan le botón ku reducir le barra lateral ti' icono'obo'. Le barra
lateral p'áatal yéetel Inicio, Actividad de sincronización, Carpeta'obo' conectada'obo' yéetel Notificacion'obo'. Actividad
yéetel Historial fusionado'obo': arriba ku yilchaja'al le estado actual ti' le cola, abajo le filtro'obo' **Tuláakal**,
**Sincronizado'obo'** yéetel **Eliminado'obo'**, yéetel jump'éel lista única yéetel icono, k'aaba', ruta, tamaño, fecha yéetel estado;
ken p'ustik cualquiera fila ku je'el u carpeta contenedora (ich le eliminado'obo' ku intentar le carpeta local disponible
yéetel, wa ma' chéen u yantal, ku ye'esik jump'éel aviso). Le Preferencias leti'ob jump'éel chéen ventana yéetel menú lateral: In computadora, Google Drive, Configuración, Archivo'obo' sin conexión,
Compartido'obo' tin wéetel, Unidad'obo' compartido'obo', Lista de error'obo', Preferencias de notificacion'obo' yéetel Yóokol. Unidad'obo' compartido'obo' yaan
ka'ap'éel pestaña'obo' ti' le parte superior: le lista de unidad'obo' yéetel «Controlar unidad'obo' compartido'obo'»; ken ma' yaan
unidad'obo', le aviso p'áatal centrado ich le recuadro'o'. Le Vínculo'obo' (Drive ti' le web, pregunta'obo' ku k'áatal ya'ab, ayuda, privacidad yéetel
término'obo') ku bin centrado'obo' ti' le ts'ook Yóokol, sin leyenda, yéetel ka'ap'éel fila yéetel interlineado corto ken estrecho le ventana'o'. Le
contenido ti' cada sección ku bin ich jump'éel marco redondeado ti' le tono ti' le barra de búsqueda. Ich Compartido'obo'
tin wéetel le botón'obo' ti' cada fila ku alinear ich celda'obo' invisibles ti' cuadrícula, yéetel «Ts'áa acceso
directo ti' Drive» siempre ti' ka'ap'éel línea yéetel le mensaje'obo' de error ti' le servicio traducido'obo' ti' español.

**Menú contextual:** ich le archivo'obo' yéetel carpeta'obo' ti' Mi unidad, ti' le unidad'obo' compartido'obo' yéetel ti'
carpeta'obo' sincronizado'obo' locales ku ye'esik le submenú **Google Drive**, yéetel je' ich navegador,
compartir, copiar vínculo, controlar versiones, ts'áa acceso directo ti' Drive, Disponible sin
conexión / Chéen online (marcado según le estado actual), túumben Documento, Hoja de cálculo wala'
Presentación de Google ich le carpeta, actualizar le carpeta yéetel u yil le papelera. Ich jump'éel carpeta ma' ts'o'ok u sincronizar
le submenú ku ye'esik chéen **Ts'áa ti' Carpeta'obo' Sincronizado'obo'**; ken u ts'o'okole' le sincronización ku ye'esik le menú completo, xan fuera ti' le montura. Ich le carpeta «Unidades
compartidas» ku beet jump'éel túumben unidad yéetel ku je'el le pestaña «Controlar unidad'obo' compartido'obo'» ichil
Unidad'obo' compartido'obo'. Le opción **Ye'esis ich
Lugares ti' le administrador de archivo'obo'** ti' Preferencias ku ts'áik le carpeta de Drive ti' le Lugares
ti' Dolphin yéetel ti' le favorito'obo' ti' Nautilus, Nemo, Caja yéetel Thunar.

| Administrador | Bix ku funcionar |
|---|---|
| Dolphin (KDE Plasma 6) | complemento ku taal ich le paquete'obo' `.deb`, `.rpm` yéetel Arch (le menú contextual yéetel le insignia'obo' de estado). `scripts/package.sh` ku compilar automáticamente wa yaan CMake yéetel KF6, wala' ku ch'aik `--dolphin PASTA`; `scripts/install-dev.sh` (instalación ich `~/.local`, ti' le código fuente) xan ku compilar yéetel ku instalar, yéetel ku guardar `QT_PLUGIN_PATH` ich `~/.config/environment.d` (ku valer ti' le próximo sesión; `--no-dolphin` ku omitir). Ich le `.tar.gz` ma' ku taal: Qt chéen ku k'áatik complemento'obo' ich le carpeta'obo' ti' le sistema |
| Nautilus (GNOME, Ubuntu, Pop!_OS 22.04, Zorin), Nemo (Cinnamon, Mint), Caja (MATE), Thunar (Xfce) | extensión ku taal ich tuláakal formato'obo'; k'a'abéet le paquete de Python ti' le administrador: `nautilus-python`/`python3-nautilus`, `nemo-python`/`python3-nemo`, `python3-caja`/`python-caja` wala' `thunarx-python`. Ich Nautilus, Nemo yéetel Caja ku ye'esik xan le emblema'obo' de estado ti' le archivo'obo' ti' Drive |
| COSMIC Files (Pop!_OS 24.04) | ma' ku aceptar extensión'obo' mix submenú'obo': le servicio ku ts'áik le accion'obo' sueltas, yéetel «Google Drive:» ich le k'aaba', yéetel ku avisar ken ma' ti' Drive le elemento'o' |

Yaan xan jump'éel CLI:

| Comando | Ba'ax ku beetik |
|---|---|
| `login` / `status [--account <correo>]` | iniciar sesión ich jump'éel cuenta / ku ye'esik cuenta, carpeta yéetel subidas pendientes |
| `pin <ruta>` / `unpin <ruta>` | ku p'áatik disponible sin conexión / chéen online |
| `pause` / `resume` | ku pausar yéetel ku reanudar le sincronización |
| `lost-and-found` | ku listar le edicion'obo' guardado'obo' tumen conflicto |
| `logout [--account <correo> \| --all] [--finish \| --move <carpeta> \| --discard]` | ku ts'ap jump'éel cuenta wala' tuláakal, ku decidir ba'ax ken u beet yéetel le subidas pendientes (Lost and Found mix k'iin ku eliminar) |
| `open-pointer <archivo>` | ku je'el jump'éel `.gdoc`, `.gsheet`… ich le navegador (ku usar tumen le doble clic) |
| `menu-action <acción> <ruta>…` | ku ejecutar jump'éel acción ti' le menú contextual (ku usar tumen COSMIC Files) |
| `uninstall [--purge] [--yes]` | ku desinstalar le app; `--purge` ku eliminar xan le datos ti' le computadora'a' (ku desconectar le cuenta antes) |

**Servidor MCP:** le programa `gdrive-desktop-linux-mcp` ku permitir jump'éel asistente de IA compatible
yéetel Model Context Protocol (Claude Desktop, Claude Code yéetel ula'ak'obo') u consultar yéetel u organizar Drive tumen
le servicio ti' le app, sin credenciales propias: estado de sincronización ti' jump'éel ruta, vínculo web,
carpeta'obo' supervisada'obo', u je'el le ventana Compartir yéetel jump'éel correo ya ts'íiba'an (mixba'al ku compartir sin
a confirmar) yéetel u ts'áa jump'éel carpeta ti' le sincronización — `backup` (copia ich «Computers», le
carpeta p'áatal tu'ux yaan) wala' `stream` (le carpeta ku bin ti' Mi unidad yéetel jump'éel vínculo p'áatal ti' u lugar; le
original ku bin ti' le papelera ti' le sistema). Yo'olal u registrar jump'éel cliente MCP:

```json
{
  "mcpServers": {
    "google-drive": { "command": "gdrive-desktop-linux-mcp" }
  }
}
```

Ich Claude Code: `claude mcp add google-drive -- gdrive-desktop-linux-mcp`.

Limitacion'obo' conocidas:

- **Vim yéetel Neovim** (yéetel le valor predeterminado `backupcopy=auto`) ku guardar ku cambiar k'aaba' le original yéetel
  ku beet ula'ak: le contenido ma' ku saatal, pero ich Drive le archivo ku ch'aik jump'éel túumben ID yéetel le antiguo
  ku bin ti' papelera (le vínculo'obo' compartido'obo' ti' le antiguo ku p'áatal u servir). Yéetel `set backupcopy=yes`
  le ID ku conservar.
- Jump'éel carpeta beeta'an te' ma' ts'o'ok u subir yéetel ku enviar ti' papelera ku saatal chéen ti' le
  computadora'a'.
- Jump'éel cuenta ma' ts'o'ok u ts'o'oksik le yáax lectura ti' Drive yéetel ma' je'el u subir ken u káajal (sin
  internet wala' yéetel le inicio de sesión vencido) p'áatal fuera ti' le lista asta le siguiente arranque.
- Ich le modo Réplica, le unidad'obo' compartido'obo' p'áatalo'ob ich le carpeta Google Drive (ich
  Transmisión), bix ich le original.

Guion de prueba manual (yéetel le ba'ax ts'o'ok u comprobar): [docs/testes](docs/testes/README.md).

## Hoja de ruta

Cada etapa ku jóok'ol funcionando antes ti' le siguiente.

| Versión | Etapa |
|---|---|
| 0.0.x | Diseño yéetel especificación |
| 0.1 | Motor: carpeta virtual, caché, sincronización yéetel modo sin conexión |
| 0.2 | Bandeja, ventana, yáax uso yéetel inicio de sesión yéetel preferencias |
| 0.3 | Miniatura'obo' ti' Google ich le administrador de archivo'obo' |
| 0.4 | Instalador'obo' yo'olal le distribución'obo' yéetel desinstalador |
| 0.5 | Menú contextual ich tuláakal administrador'obo' |
| 0.6 | Rendimiento: CPU en reposo, carpeta'obo' grandes, descarga'obo' yéetel subida'obo' en paralelo |
| 0.7 | Dolphin completo: icono'obo' de estado, ventana'obo' de compartir yéetel de versiones |
| 0.8 | Ya'ab cuentas yéetel unidad'obo' compartido'obo' |
| 0.9 | Respaldo de carpeta'obo', carpeta'obo' conectada'obo', modo réplica yéetel dispositivo'obo' |
| 0.10 | Diagnóstico yéetel comentario'obo', notificacion'obo' restantes, servidor MCP, política'obo' restantes, ransomware yéetel recuperación ti' le base de datos |
| 0.11 | Último'obo' elemento'obo' ti' le ventana, le bandeja yéetel le Preferencias; recorrido de bienvenida; límite'obo' de Drive yéetel mensaje propio |
| 1.0 | Paridad yéetel le versión Windows, elemento por elemento ich le [matriz de paridad](docs/paridade.md) |
| 1.1 | Pendiente'obo' ti' le 1.0: carrera'obo' raras correccida'obo' yéetel insignia de error ich le carpeta'obo' ti' le computadora'o' |
| 1.2 | Robustez: le desmontaje, le cambio de carpeta yéetel le aviso'obo' ma' ku páahtal sin fin; error'obo' de permiso ich le carpeta'obo' ti' le computadora'o' yéetel texto propio |
| 1.3 | GeraSync, le ka'ap'éel variante, ku okol sin u beetik Client ID |
| 1.4 | Actualización automática: **Actualizar bejla'** wala' **Más adelante**, yéetel releases firmado'obo' ← **yaan k te'** |

## Versionado

Le proyecto ku seguir le [Versionado Semántico](https://semver.org/lang/es/) (`MAYOR.MENOR.CORRECCIÓN`).
Tuláakal cambio ku registrar ich le [CHANGELOG](CHANGELOG.md), yéetel cada versión publicada ku ch'aik jump'éel etiqueta
`vX.Y.Z`.

## Bix u contribuir

Le contribucion'obo' ku bienvenida, ya sea ich código, prueba'obo', traducción, documentación wala' relato'obo'
de uso. Le mejor manera ti' u yáantik leti' u usar le app yéetel u je'el jump'éel *issue* yéetel le ba'ax ma' funcionar wala' yéetel
sugerencia'obo'. Antes u enviar código, il bix u ejecutar le prueba'obo' ich
[docs/testes](docs/testes/README.md).

Jump'éel regla ku valer yo'olal tuláakal: **mix jump'éel código, texto, icono, fuente wala' ula'ak archivo ti' Google** je'el u okol ich le repositorio. Le comportamiento ti' le app oficial je'el u estudiar yéetel u describir, pero le
implementación k'a'an u ser propio.

## Pregunta'obo' ku k'áatal ya'ab

**¿Oficial?** Ma'. Le proyecto'a' ma' yaan vínculo yéetel Google.

**¿Seguro?** Le app chéen ku acceder ti' a cuenta tumen le API pública ti' Google, yéetel a
autorización (OAuth), yéetel le código abierto yo'olal máax je'el u revisar.

**¿Ba'ax yo'olal Rust?** Yo'olal le seguridad de memoria yéetel le rendimiento ti' jump'éel servicio táan u correr
todo le tiempo yéetel ku manipular a archivo'obo'.

## Aviso legal

Le proyecto'a' ma' yaan vínculo yéetel Google LLC mix yaan u respaldo. «Google Drive» yéetel «Google
Fotos» leti'ob marca'obo' registrada'obo' ti' Google LLC yéetel ku mencionar te' chéen yo'olal u indicar compatibilidad.

## Licencia

[GNU GPL v3.0](LICENSE): je'el a usar, estudiar, modificar yéetel redistribuir le app. Le version'obo'
modifica'obo' distribuidas xan k'a'an u yantal le código abierto.
