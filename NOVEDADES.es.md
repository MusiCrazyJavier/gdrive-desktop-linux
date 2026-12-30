# Novedades

## [1.4.34] - 2026-12-30

### Almacenamiento

- **Progreso al vaciar la papelera**: barra cian con brillo y la leyenda **Vaciando papelera…**
  durante el vaciado; la lista se atenúa y las acciones de la papelera se bloquean para evitar
  operaciones simultáneas.
- **Continúa al cambiar de sección**: el estado del vaciado vive en el módulo; al volver a
  **Almacenamiento** la barra sigue visible hasta terminar.
- **Aviso único al finalizar**: al terminar, quita los elementos de la lista, actualiza y muestra
  el aviso **Papelera vaciada** aunque el usuario esté en otra sección; si falla, oculta la barra
  y muestra el error.
- **Traducciones**: nueva leyenda traducida en los 12 idiomas.

## [1.4.33] - 2026-12-30

### Correcciones

- **Almacenamiento sin pantalla en blanco**: la sección aparece de inmediato con el aviso
  **Cargando…** y, si la consulta tarda más de lo normal, avisa de que está tardando más.
- **Confirmación inmediata al vaciar la papelera**: el diálogo con el código aleatorio de
  4 dígitos se abre al instante; no se borra nada antes de escribir el código y confirmar.
- **Lista de la papelera actualizada al instante**: eliminar permanentemente, restaurar y vaciar
  quitan los elementos de la lista de inmediato, sin esperar a que la listación de Drive refleje
  el cambio.
- **Manejo de errores**: si la carga inicial falla, la papelera también muestra el aviso de error
  en lugar de quedarse cargando.

## [1.4.32] - 2026-12-30

### Almacenamiento

- **Preferencias › Almacenamiento**: nueva sección con la cuota de la cuenta (archivos de Drive,
  papelera, otros servicios de Google y espacio libre), la papelera de Mi unidad (restaurar,
  eliminar permanentemente y vaciar) y los archivos más pesados de Drive.
- **Protección contra eliminaciones accidentales**: eliminar permanentemente y vaciar la papelera
  exigen escribir un código aleatorio de 4 dígitos y muestran antes el nombre/tamaño del elemento
  o la cantidad/tamaño de la papelera; la papelera se vuelve a leer antes de confirmar el vaciado.
- **Vista previa sin descargar el archivo**: usa la miniatura generada por Google (PNG, JPEG, GIF
  o WebP) y no descarga el contenido; si no hay miniatura, la interfaz lo avisa.
- **Archivos más pesados**: lista opcional con abrir en Drive, mover a la papelera y
  previsualizar. El menú de la cuenta y el aviso de almacenamiento lleno abren la nueva sección.
- **Auditoría**: IDs de elementos validados en las llamadas D-Bus de almacenamiento, papelera
  paginada en la interfaz, tipo real de las miniaturas detectado por los bytes y totales
  autoritativos de papelera.
- **Traducciones y documentación**: textos nuevos en los 12 idiomas; ayuda, paridad y pruebas de
  Drive, D-Bus, UI y e2e actualizadas.

## [1.4.31] - 2026-12-29

### Interfaz

- **Menús desplegables**: un segundo clic en el mismo botón (Más opciones, cuenta del usuario y
  menús de fila) cierra el menú en lugar de reabrirlo.
- **Más opciones más limpio**: se quitaron las entradas que ya cubre la ventana de Preferencias
  (archivos sin conexión, lista de errores, preferencias de notificaciones, administrar unidades
  compartidas y desconectar cuenta); **Acerca de** se mantiene como acceso directo.
- **Pausa/Reanudar con iconos**: el botón de la barra superior usa los iconos de pausa y play en
  lugar de texto, conserva el nombre accesible y muestra un arco animado alrededor mientras hay
  archivos sincronizándose.
- **Exclusiones desde el menú contextual**: en una subcarpeta de una carpeta sincronizada, el
  administrador de archivos ofrece **Agregar carpeta a exclusiones**, que la añade a
  `ExcludedFolders` al instante. Textos traducidos en los 12 idiomas y documentación actualizada.

### Dependencias

- `cargo update`: `bitflags 2.13.3` y `zocket 0.2.3`.

## [1.4.30] - 2026-12-28

### Protección contra borrados masivos

- **Ventana de gracia en las eliminaciones locales**: antes de mandar un camino a la papelera de
  Drive, la carpeta espera 2 minutos. Si el mismo camino vuelve en ese intervalo, el contenido
  nuevo actualiza el mismo elemento de Drive (con las comprobaciones normales de tamaño y MD5) en
  vez de borrar y crear otro; si no vuelve, se aplica la política de la carpeta.
- **Política por carpeta**: en el menú ⋮ de cada carpeta sincronizada se puede elegir **Mover a la
  papelera de Drive** (predeterminada) o **Conservar en Drive**, que mantiene la copia remota
  cuando el archivo desaparece de la computadora y la reconcilia si el camino vuelve.
- **Aviso de borrado masivo con opciones y pausa**: los umbrales son más sensibles (más de 1000,
  al menos 10 y la mitad o más, o al menos 50 y más de un cuarto). El aviso ofrece **Mover a la
  papelera**, **Conservar en Drive** y **Pausar**; **Pausar/Reanudar sincronización** también está
  en el menú ⋮ de cada carpeta, sin tocar los archivos de ninguno de los dos lados.
- **Preset de reglas de exclusión**: el botón **Agregar carpetas generadas comunes** añade
  `node_modules/`, `dist/`, `build/`, `target/`, `.next/`, `__pycache__/`, `.venv/`, `coverage/`
  y `.cache/`.
- **Traducciones y documentación**: los textos nuevos se tradujeron en los 12 idiomas; se
  actualizaron la ayuda, la paridad y las pruebas de store, sincronización, D-Bus, UI y e2e.

### Dependencias

- `cargo update` a las versiones más recientes compatibles con Rust 1.99: `async-trait 0.1.95`,
  `cc 1.16.0`, `flate2 1.2.0`, `proc-macro2 1.0.113`, `syn 3.0.12`, `thiserror 2.0.27`,
  `tokio 1.55.1`, `zbus 5.19.1`/`6.9.0`, `zbus_macros`, `wasm-bindgen`/`web-sys 0.3.108` y
  otros 20 paquetes del lockfile.

## [1.4.29] - 2026-12-24

### Correcciones

- **Nombres actualizados en el navegador de nube**: al renombrar en la web un Documento, Hoja de
  cálculo, Presentación o carpeta, pulsar **Actualizar** consulta los cambios de Drive antes de
  recargar la carpeta y muestra el nombre nuevo. **Recientes** reconcilia sus entradas con los
  metadatos actuales por ID, por lo que deja de mostrar el nombre por defecto.
- **Pruebas**: nueva cobertura D-Bus de `CloudRefresh`/`CloudEntries`, unitaria JS de la
  reconciliación de recientes y e2e pulsando **Actualizar**.

## [1.4.28] - 2026-12-24

### Interfaz

- **Navegador de nube reorganizado**: en la cabecera, el selector de ubicación queda junto a
  **Navegador de la nube**, compacto y con el mismo estilo redondeado del buscador; el filtro de
  la carpeta abierta lo sigue con el mismo tamaño. Las migas de pan siguen permitiendo volver a
  cualquier carpeta anterior.
- **Menú Nuevo**: los botones separados de creación se sustituyen por un solo botón **Nuevo** que
  despliega **Documento de Google**, **Hoja de cálculo de Google**, **Presentación de Google** y
  **Nueva carpeta**.
- **Creación visible y Recientes**: al crear un Documento, una Hoja de cálculo o una Presentación
  el elemento se abre en el navegador; la carpeta nueva queda destacada en la lista. Lo creado o
  abierto se guarda en el apartado **Recientes** al inicio de la vista, persistente por cuenta, y
  se quita al enviar el elemento a la papelera.
- **Traducciones y documentación**: las claves nuevas y actualizadas se tradujeron en los 12
  idiomas; se actualizaron la ayuda, la matriz de paridad, los README y el registro de pruebas.

## [1.4.27] - 2026-12-24

### Novedades

- **Reglas de exclusión al estilo `.gitignore`**: nueva preferencia `IgnoreRules`, editada en
  Preferencias › Mi computadora, con `#` para comentarios, `!` para excepciones, `/` anclado o de
  carpeta, `*`, `?`, `[abc]` y `**`. Lo que coincide queda fuera de ambos lados: no se sube, no se
  baja y no se borra; las `ExcludedFolders` siguen teniendo precedencia y mandan a la papelera lo
  que ya estaba en Drive.
- **Sincronización selectiva y en un solo sentido**: las carpetas de la computadora se pueden
  enlazar a una carpeta elegida en Drive (con navegador de carpetas), en `two-way`, `upload-only` o
  `download-only`; el sentido se cambia al momento desde el menú ⋮ de cada carpeta, sin reiniciar,
  y la interfaz lo muestra en la fila.
- **Carpetas de red (NAS)**: los volúmenes de red/FUSE se aceptan como carpetas de la computadora,
  con aviso en el configurador y propuesta por defecto **Solo subir (respaldo)**. Sin inotify, se
  comparan cada 6 horas (o al pulsar Actualizar), con la primera comparación al agregarlas. La
  Réplica sigue rechazando volúmenes de red.
- **Caché cooperativa en la red local**: descubrimiento UDP y transferencia autenticada y cifrada
  (HMAC-SHA256 y ChaCha20-Poly1305) entre equipos de la misma cuenta, con la clave guardada en las
  `appProperties` privadas de la carpeta de apoyo de este computador. Incluye las preferencias
  `LanDownload` y `LanSharing`, oferta de archivos completos y rangos parciales, verificación MD5
  con vuelta a Drive, panel con equipos conectados y bytes transferidos, y **Regenerar clave** con
  actualización automática en los demás equipos.
- **Conversión de Documentos de Google**: nueva preferencia `DocsConversion` en Preferencias ›
  Configuración para guardar Documentos, Hojas de cálculo y Presentaciones de Google como Microsoft
  Office (`.docx`, `.xlsx`, `.pptx`) u OpenDocument (`.odt`, `.ods`, `.odp`) en las carpetas
  sincronizadas. Las ediciones locales vuelven convertidas al mismo elemento de Drive; revisión
  remota separada, colisiones de nombre, conflictos binarios, renombrado en ambos lados y
  cambio/desactivación de formato sin perder ediciones. Se aplica al momento, sin reiniciar.
- **Navegador de nube**: nueva vista lateral con Mi unidad, Compartidos conmigo y unidades
  compartidas habilitadas, migas de pan, filtro por carpeta, abrir en la web, copiar vínculo,
  compartir, mover a la papelera y crear carpeta/Documentos/Hojas de cálculo/Presentaciones.
- **Modo headless para servidores**: `gdrive-desktop-linuxd --headless` (o `GDL_HEADLESS=1`)
  sincroniza carpetas de la computadora sin montar FUSE ni integraciones de escritorio, con
  credenciales en archivo privado `0600` en lugar del chaveiro del sistema. La CLI añade `folders`,
  `add-folder`, `remove-folder`, `set-folder-direction`, `preferences` y `set-preference`.
- **Traducciones y documentación**: todas las claves nuevas de `ui.ftl` y `main.ftl` se tradujeron
  en los 12 idiomas; ayuda, paridad y READMEs actualizados, incluido el `README.nah.md` que
  faltaba.

### Correcciones

- **`**` solo en las reglas de exclusión** no coincidía con ningún camino; ahora coincide con
  cualquier nombre y profundidad (`**/` sigue valiendo solo para carpetas).
- **Edición de un Documento de Google** perdía la extensión `.gdoc` del nombre local en la base
  (y la Réplica volvía a escribir el puntero sin extensión); el nombre derivado ahora se conserva.
- **Preferencias**: una respuesta tardía de `preferences` podía sobrescribir un campo cambiado
  mientras volvía la lectura; ahora no se aplica sobre ediciones pendientes.
- **Pruebas sintéticas**: fuzz determinista de `IgnoreRules`, propiedad de cobertura de rangos de
  `SharedFile::covers`, anuncios UDP aleatorios y apretones de manos malformados en el servidor LAN.

## [1.4.26] - 2026-12-24

### Interfaz

- **Selector de idioma en Preferencias › Configuración**: nueva opción **Idioma** justo debajo de
  **Tema**, con «Automático (idioma del sistema)» y todos los idiomas ofrecidos. Español (México),
  portugués (Brasil) e inglés siguen incluidos en el paquete; chino (simplificado), hindi, árabe
  estándar moderno, francés, ruso, náhuat, maya, mixteco y tsotsil se descargan del repositorio del
  proyecto la primera vez que se eligen y quedan guardados en `<data_dir>/locales/<código>`. La
  ventana, los menús, los avisos y las notificaciones cambian al idioma nuevo al guardar; los
  nombres de las carpetas virtuales de la montura toman el idioma nuevo tras reiniciar el servicio.
- **Avisos y notificaciones en el idioma elegido**: se tradujeron `main.ftl`, `ui.ftl` y
  `gerasync.ftl` de los nueve idiomas nuevos, y la comprobación del repositorio verifica claves,
  variables, plurales y la sintaxis Fluent de todos contra el inglés. La descarga se limita a
  512 KiB por archivo, se valida con el analizador de Fluent y se guarda de forma atómica; una
  actualización fallida conserva el idioma ya guardado, y sin red la ventana avisa con
  `err-locale-download` cuando hace falta descargarlo.
- **Ventana, bandeja y servicio sincronizados**: la ventana recibe del servicio los textos completos
  del idioma efectivo (sin leer la misma carpeta de datos), los títulos de las ventanas abiertas y
  los errores de la conexión se actualizan junto, y la bandeja relee el idioma cuando cambian las
  preferencias.
- **README y capturas en todos los idiomas**: la cabecera de `README.md` añade enlaces a los README
  en portugués (Brasil), inglés, chino, hindi, árabe, francés, ruso, náhuat, maya, mixteco y tsotsil,
  cada uno con sus 24 capturas de la interfaz en su idioma en `docs/imagens/<código>/`. La página de
  ayuda en español describe el selector de idioma.

## [1.4.25] - 2026-12-23

### Seguridad, correcciones y rendimiento

- **Papelera sin sobrescribir**: enviar un archivo a la papelera usaba `rename` por encima de un
  posible archivo huérfano en `files/` con el mismo nombre. Ahora el movimiento usa
  `RENAME_NOREPLACE` (con comprobación previa en sistemas de archivos que no conocen esa opción),
  cerrando además la ventana en la que un fallo al escribir `.trashinfo` dejaba la entrada atrás.
- **Insignias de Dolphin sin leer fuera del búfer**: `getxattr("user.gdl.state")` copiaba el tamaño
  devuelto por el kernel aunque superara el búfer de 16 bytes. Los valores demasiado grandes o
  ilegibles se descartan en vez de leer memoria más allá del búfer.
- **CSP más estricta en la ventana**: además de `default-src 'self'`, la política bloquea
  `object-src`, `base-uri`, `frame-ancestors` y `form-action` (`'none'`).
- **Errores D-Bus de zbus 6**: el servicio ausente y `NoReply` ahora se reconocen en
  `zbus::fdo::Error` (`ServiceUnknown`, `NameHasNoOwner`, `UnknownObject`, `NoReply`), así la CLI,
  la ventana, la bandeja y el menú siguen abriendo la ventana o avisando como antes.
- **Hexadecimal sin una asignación por byte**: los hashes e IDs usan un codificador único
  (`gdl_common::hex`) en lugar de repetir `format!("{b:02x}")`.

### Dependencias

- **zbus 5.19 → 6.8** (con `zbus_macros`, `zbus_utils`, `zgvariant`, `zocket`, `zruntime`),
  **ashpd 0.13.13 → 0.14.3**, **oo7 0.6 → 0.7.3**, **fuser 0.18 → 0.23**,
  **rusqlite 0.41 → 0.44** (SQLite empaquetado 3.55.0), **minisign 0.10 → 0.11**,
  **notify 8.2 → 9.0.1**, **rand 0.9 → 0.10.5**, **base64 0.22 → 0.23.1** y
  **walkdir 2.5 → 3.1.1**, con los ajustes de API correspondientes.
- **chrono sustituido por time 0.3.55** (formato/lectura RFC 3339 y fecha local), eliminando el
  aviso de mantenimiento de `chrono`; `cargo audit` sigue sin vulnerabilidades. Solo quedan los tres
  avisos de mantenimiento de `zbus_names`/`zvariant`/`zvariant_derive` 5 que trae
  transitivamente **ksni 0.3.9** (el `ksni` de upstream ya migró a zbus 6, pero aún no tiene
  release en crates.io).
- Actualizaciones menores del lockfile: `cipher 0.5.3`, `nix 0.32.0`, `pxfm 0.2.3`,
  `rtoolbox 0.0.7`, `rustix 1.1.7`, `thiserror 2.0.24`, `uuid 1.30.0`, `zune-core 0.5.6` y
  `zune-jpeg 0.5.19`.

### Terceros

- `scripts/update-sprite.sh` ahora fija el commit
  `10ecc14790612ca8fd164e3f4ffe9c16fc50d5b7` de Material Symbols en lugar de descargar de
  `master`, y conserva los símbolos propios en `icons/custom-symbols.svg` (el sprite regenerado
  quedó idéntico).
- **Inter 4.1** sigue siendo la última versión; el `InterVariable.woff2` del repositorio coincide
  con el archivo oficial del release (`sha256 693b77d4…429a8e3`). Licencias actualizadas en
  `crates/gdl-ui/ui/third-party/LICENSES.md`.

## [1.4.24] - 2026-12-21

### Interfaz

- **Unidades compartidas en una sola sección**: la lista y «Administrar unidades compartidas» ahora
  son dos pestañas en la parte superior de la misma sección, cada una con la mitad del ancho. La
  pestaña no seleccionada usa un tono un poco más oscuro y la seleccionada se funde con el cuadro,
  sin línea de corte; la entrada «Administrar unidades compartidas» salió del menú lateral y el botón
  que solo llevaba a la otra pantalla salió de la lista. Cuando la cuenta no tiene unidades, el aviso
  queda centrado en el recuadro.
- **Acerca de**: los vínculos quedaron centrados en la parte inferior del recuadro, sin la leyenda
  «Vínculos rápidos»; en ventanas estrechas, cuando pasan a dos filas, el interlineado es mucho más
  corto.
- **Errores internos en español**: los mensajes técnicos de Drive/motor (como «sin permiso para
  realizar esta acción en Drive») ahora pasan por la traducción de la app antes de mostrarse en los
  avisos de la ventana, la lista de errores y las notificaciones; en es-MX aparecen en español, y
  pt-BR/en siguen en su idioma.
- **Capturas del README en español**: `docs/imagens` se regeneró con la interfaz en es-MX (el script
  e2e usa es-MX cuando `GDL_SCREENSHOTS` está definido) y el README describe las pestañas de
  Unidades compartidas y los vínculos al final de Acerca de.

## [1.4.23] - 2026-12-21

### Interfaz

- **Notificaciones sin botones encimados**: cada aviso muestra el texto y la hora arriba y las
  acciones en una fila propia debajo, con botones tonales que dejan claro que se pueden pulsar. Los
  avisos que piden atención (actividad sospechosa, sincronización en pausa, cuenta por volver a
  iniciar sesión, etc.) desaparecen de la lista y del historial en cuanto se atiende la acción,
  también con «No volver a mostrar» y al pulsar la notificación del escritorio; reconocer/permitir
  la actividad y reanudar la sincronización también limpian los avisos correspondientes aunque la
  acción venga de Inicio o de la barra superior.
- **Acerca de al final de Preferencias**: la pantalla «Acerca de» pasó a ser la última sección de
  la ventana de Preferencias y los «Vínculos rápidos» (Google Drive en la web, preguntas
  frecuentes, ayuda, privacidad y términos) quedaron al final de ella. Los accesos anteriores
  (engrane, bandeja, CLI `--open about`) abren Preferencias › Acerca de, y la sección separada de
  vínculos ya no existe.

### Dependencias y terceros

- `cargo update`: `dom_query` 0.30.0 → 0.30.1, `ordered-stream` 0.2.0 → 0.2.1, `plist` 1.10.5 →
  1.11.0 y `tokio` 1.54.2 → 1.55.0 (Rust 1.99). `cargo audit` sin vulnerabilidades; solo los avisos
  de mantenimiento ya conocidos de `chrono`/`zbus`.
- Revisados los programas de terceros del front-end antes del PR: Inter 4.1 (OFL-1.1) y Material
  Symbols (Apache-2.0), con las licencias completas en `crates/gdl-ui/ui/third-party/`.

## [1.4.22] - 2026-12-20

### Interfaz

- **Compartidos conmigo alineados en ventanas pequeñas**: las filas ahora usan celdas invisibles de
  cuadrícula (nombre flexible y dos columnas fijas para los botones), así los botones quedan en la
  misma posición en todas las filas aunque la ventana se encoja. El botón «Agregar acceso directo a
  Drive» queda siempre en dos líneas, con interlineado corto.
- **Barra de uso del disco visible**: en «Archivos sin conexión» la barra volvió a contrastar con el
  cuadro de Preferencias (carril y parte libre con tono propio y borde) y las partes pequeñas
  mayores que cero siguen apareciendo aunque el porcentaje redondee a 0%. Los botones de esa sección
  también se acomodan en varias líneas en ventanas estrechas.
- **Menú «Más opciones» dentro de la ventana**: el menú ahora limita su altura a la ventana y se
  desplaza por dentro cuando no cabe, en vez de cortar los últimos elementos.
- **README con las capturas nuevas**: las imágenes en `docs/imagens` se regeneraron con la interfaz
  actual (Preferencias unificadas, búsqueda en línea, actividad/historial, Compartidos conmigo en
  cuadrícula y barra de uso visible), y el texto describe las pantallas y el menú contextual actuales.

### Dependencias

- `cargo update` (compatible con Rust 1.99): `libc` 0.2.191 → 0.2.192 y `smallvec` 1.16.6 →
  1.16.7. `cargo audit` sin vulnerabilidades (solo los avisos de mantenimiento ya conocidos de
  `chrono`/`zbus`).

## [1.4.21] - 2026-12-20

### Interfaz

- **Icono de engrane en lugar de los tres puntos**: el botón «Más opciones» de la barra superior
  ahora usa el engrane, más claro para abrir Preferencias y el resto de opciones.

## [1.4.20] - 2026-12-20

### Interfaz

- **Botón para reducir la barra lateral en la esquina de la barra superior**: salió de la parte de
  arriba del menú lateral (donde dejaba un espacio en blanco) y quedó antes de la barra de búsqueda,
  junto a Pausar y la cuenta.

## [1.4.19] - 2026-12-20

### Interfaz

- **Ventana principal más cercana al cliente oficial**: la barra superior tiene la búsqueda, el
  botón Pausar/Reanudar justo después, «Más opciones» y la cuenta en la esquina; el recuadro del
  estado de sincronización salió de Inicio y pasó al inicio de Actividad.
- **Búsqueda en línea**: al escribir en la barra superior se muestran los archivos de Drive en una
  lista desplegable en la misma ventana (recientes cuando está vacía, flechas y Enter para abrir),
  sin abrir otra ventana.
- **Actividad e Historial fusionados**: una lista única con filtros **Todo**, **Sincronizados** y
  **Eliminados**, estado actual de la cola arriba, icono, tamaño, fecha, estado y menú por fila.
  Clic en cualquier archivo abre su carpeta contenedora; en los eliminados, el servicio prefiere la
  carpeta local del historial y, si ya no existe, intenta la carpeta disponible en la montura o
  avisa en la ventana.
- **Barra lateral reducible**: el botón de dos rectángulos deja solo iconos de Inicio, Actividad,
  Carpetas conectadas y Notificaciones (sin Historial); el estado se recuerda en la ventana.
- **Preferencias unificadas**: una sola ventana con menú lateral reúne Mi computadora, Google Drive,
  Configuración, Archivos sin conexión, Compartidos conmigo, Unidades compartidas, Lista de errores,
  Preferencias de notificaciones, Administrar unidades compartidas y Vínculos rápidos. Las ventanas
  antiguas y los accesos de la bandeja, los menús y la CLI redirigen a la sección correspondiente.
- **Marco del contenido**: Inicio, las demás secciones y el cuerpo de Preferencias usan el mismo tono
  que la barra de búsqueda y esquinas redondeadas, separados del fondo y del menú lateral.

### Corregido

- **Menú «Google Drive» fuera de la montura y en carpetas sincronizadas**: los archivos y subcarpetas
  de carpetas sincronizadas de la computadora ahora tienen el menú completo (incluido **Disponible
  sin conexión**); una carpeta aún no sincronizada muestra solo **Agregar a Carpetas Sincronizadas**
  y el menú completo aparece en cuanto termina la sincronización.
- **Carpeta del elemento eliminado**: el nuevo método `OpenHistoryFolder` valida la ruta en el
  historial de la cuenta, abre la carpeta local cuando todavía existe o la carpeta disponible en la
  montura, y avisa cuando ninguna está disponible.

## [1.4.18] - 2026-12-20

### Seguridad / independencia

- **Documentación y consentimiento OAuth en el fork**: la guía del Client ID, la página inicial,
  la privacidad y los términos ahora usan GitHub Pages del fork
  (`https://musicrazyjavier.github.io/gdrive-desktop-linux/`), sin depender del sitio del proyecto
  original. La sincronización desde upstream sigue como PR revisable, pero si upstream desaparece
  el workflow termina sin fallar; el seguimiento del proyecto original continúa disponible por PR.

## [1.4.17] - 2026-12-19

### Seguridad

- **Publicación del fork aislada**: el flujo de release solo se ejecuta en el repositorio del fork
  en todos sus jobs, el secreto de firma se movió al entorno protegido `release` (restringido a
  etiquetas `v*`), se retiró del fork el flujo original `release.yml` del proyecto y la
  sincronización automática con upstream también quedó limitada al fork.
- **Endurecimiento del repositorio**: las acciones exigen fijación por SHA, `main` y las etiquetas
  `v*` tienen reglas contra borrado/reescritura, y los metadatos del paquete y de Cargo apuntan al
  fork.

## [1.4.16] - 2026-12-18

### Añadido

- **Carpetas eliminadas por fuera desaparecen de las listas**: el servicio comprueba de vez en
  cuando que las carpetas conectadas y las subcarpetas excluidas sigan existiendo. Si la carpeta
  sincronizada se borró en la computadora, el par se quita (los archivos de Drive se conservan), la
  carpeta desaparece de «Carpetas conectadas» y las exclusiones que estaban dentro también; si
  solo se borró una subcarpeta excluida, sale de `ExcludedFolders`. Preferencias y Carpetas
  conectadas se actualizan solas.

### Corregido

- **Caja alrededor de «Agregar carpeta excluida»**: la ventana principal no cargaba el CSS que
  quita el borde predeterminado del `fieldset`; el estilo pasó a la base común y la caja dejó de
  verse.

### Dependencias

- `Cargo.lock` actualizado (`cargo update`, 151 paquetes): correcciones de seguridad y versiones
  nuevas compatibles de Tauri 2.13.1, GTK 0.19, GLib 0.22.11, tokio, rustls, serde (salió la
  versión yanked), toml, ksni, entre otras; `cargo audit` sin vulnerabilidades ni crates yanked.

## [1.4.15] - 2026-12-17

### Corregido

- **La bandeja y la ventana se cierran y reabren solas tras actualizar**: ambas comprueban la
  versión del servicio en cada tic del reloj, aunque el estado no cambie o falle; al detectar el
  programa nuevo, la bandeja se sustituye y la ventana se cierra y reabre las pantallas que
  estaban abiertas. Ya no queda una instancia vieja atascada abriendo el primer uso después de
  actualizar.

## [1.4.14] - 2026-12-17

### Corregido

- **Bandeja atascada tras actualizar (el primer uso se reabría solo)**: la bandeja anterior no
  podía leer el `Status` con el campo nuevo y mostraba «servicio sin conexión»; al hacer clic se
  abría el primer uso y volvía a abrirse cada vez que se cerraba. `Status` vuelve a ser compatible
  con versiones anteriores, la bandeja comprueba la versión del servicio aunque falle el estado y,
  sin servicio, el clic intenta iniciar el servicio en vez de abrir el primer uso.
- **Lista de archivos retenidos**: los archivos retenidos por la vigilancia de actividad
  sospechosa vuelven a aparecer en la lista de errores, en su propio grupo («Archivos retenidos»),
  sin contar como errores en el estado; abren la carpeta, se pueden reintentar y desaparecen al
  reanudar la sincronización.

## [1.4.13] - 2026-12-17

### Corregido

- **Actividad sospechosa fuera de la notificación**: los tres botones (**Revisar**, **Reconozco
  esta actividad** y **Permitir la sincronización**) ahora también están en la tarjeta de Inicio y
  en la lista de errores, con las etiquetas completas. El aviso guarda todas sus acciones en el
  historial y la ventana puede ejecutarlas (antes solo funcionaba la acción principal).
- **«Revisar» útil**: el botón del aviso abre la lista de errores en vez de solo abrir Inicio.
- **Reanudar de verdad**: reanudar desde el encabezado, reconocer la actividad o permitir la
  sincronización despiertan al instante las carpetas de la computadora, sin esperar la comparación
  periódica de una hora.
- **Sin errores masivos de envío retenido**: los archivos retenidos por la vigilancia de actividad
  sospechosa ya no llenan la lista de errores; la pausa se muestra en su tarjeta y los envíos
  siguen cuando termina. La lista de errores también se actualiza sola cuando cambia una
  comparación.

## [1.4.12] - 2026-12-17

### Corregido

- **Actualización sin abrir el primer uso por error**: mientras el servicio se reinicia o apaga
  durante una actualización, el estado sigue siendo «conectando» y no «sin cuenta»; la bandeja ya
  no abre el recorrido de bienvenida en ese instante.

## [1.4.11] - 2026-12-17

### Corregido

- **Resumen del primer uso**: la pantalla final ahora muestra también las **subcarpetas excluidas**
  elegidas antes de sincronizar (o «Ninguna» si no hay), además de las carpetas de la computadora.

## [1.4.10] - 2026-12-17

### Añadido

- **Subcarpetas excluidas antes de la primera sincronización**: en el primer uso, el paso
  **Carpetas de la computadora** permite agregar carpetas excluidas antes de continuar. Se guardan
  en `ExcludedFolders` antes de agregar las carpetas elegidas, así que el primer escaneo ya las
  omite y nunca se suben a Drive ni se envían después a la papelera.

### Corregido

- **Primera lectura del Drive (issue #6)**: al iniciar sesión por primera vez o agregar una cuenta,
  la app muestra **Leyendo tu Drive por primera vez…** con la cantidad de elementos leídos en el
  primer uso, la bandeja, la ventana principal y `status`/CLI, en lugar de aparecer como «Ninguna
  cuenta conectada» mientras indexa.

## [1.4.9] - 2026-12-15

### Corregido

- **Seguridad (CodeQL)**: los avisos `js/unvalidated-dynamic-method-call` de las pantallas de
  inicio y preferencias quedaron cerrados. El despacho de acciones y pestañas usa comparaciones
  fijas en vez de buscar funciones por el argumento de la ventana.

## [1.4.8] - 2026-12-15

### Corregido

- **Seguridad de dependencias**: actualización de Tauri 2.12 a 2.13.1 y de la pila GTK/GLib a
  0.19/0.22 (`webkit2gtk` 3.1), que corrige el aviso moderado **GHSA-wrw7-89jp-8q8g** de
  `glib::VariantStrIter` (afectaba a `glib` < 0.20.0). La app ya no incluye `glib` 0.18.5.

## [1.4.7] - 2026-12-15

### Corregido

- **Emblema de carpetas excluidas**: las subcarpetas dentro de una carpeta sincronizada que están
  en **Carpetas excluidas de la sincronización** ya no muestran el emblema de sincronizada en el
  administrador de archivos. Siguen intactas en la computadora y fuera de Google Drive, como
  corresponde.

## [1.4.6] - 2026-12-15

### Añadido

- **Historial de archivos**: nueva pantalla **Historial** en la ventana principal, con dos pestañas:
  **Sincronizados** (últimos 50 archivos subidos o descargados) y **Eliminados** (últimos 50
  movidos a la papelera de Drive o de la computadora). Cada fila muestra el icono del tipo de
  archivo al inicio, el nombre, la ruta, el tamaño y la hora. Incluye la carpeta de Drive y las
  carpetas sincronizadas de la computadora (`Documentos`, `Imágenes`, etc.), se guarda por cuenta y
  sobrevive al reinicio de la app.

## [1.4.5] - 2026-12-14

### Añadido

- **Carpetas excluidas de la sincronización (`ExcludedFolders`)**: en **Preferencias › Mi computadora**
  y en **Carpetas conectadas** se pueden elegir subcarpetas dentro de las carpetas sincronizadas que
  no deben subirse ni descargarse. Los archivos locales quedan intactos; si la carpeta ya estaba en
  Drive, se mueve a la papelera de Drive (recuperable 30 días). Quitar la exclusión vuelve a
  sincronizar la carpeta. El ajuste se aplica sin reiniciar y no dispara la confirmación de borrado
  masivo. Se recupera la clave `ExcludedFolders` que venía del fork anterior.

### Corregido

- **Seguridad de la ventana**: se evita el despacho dinámico de métodos por `Object.prototype` en
  las pantallas de inicio y de preferencias (`ARG_ACTIONS` y `TABS` ahora son `Map`), corrigiendo
  dos avisos `High` de CodeQL.

## [1.4.4] - 2026-12-14

### Añadido

- **Español (México)**: la ventana, las notificaciones, la bandeja, la CLI, el menú contextual y
  los nombres de las carpetas del montaje siguen `LANG`/`LC_ALL` cuando el sistema está en español
  (`es`), como ya pasaba con portugués (Brasil). Las traducciones están en `locales/es-MX/`
  (`main.ftl`, `ui.ftl` y `gerasync.ftl`).
- **Otros administradores de archivos**: la carpeta de Drive también aparece en los favoritos de
  los administradores GTK (Nautilus, Nemo, Caja y Thunar) y los archivos del montaje muestran
  insignias de estado en Nautilus, Nemo y Caja, además de Dolphin.
- **Actualizaciones propias del fork**: la app consulta y verifica las releases firmadas de
  `MusiCrazyJavier/gdrive-desktop-linux` con una clave minisign propia.

### Corregido

- **Inicio**: las tarjetas alinean título, texto y botón en franjas comunes (`subgrid`), con los
  botones centrados, aunque el texto ocupe varias líneas.
- **Archivos sin conexión, unidades compartidas y carpetas conectadas**: el botón de acción queda
  separado del texto y de la lista, en vez de pegado a ellos.
- **Lugares de Dolphin**: un marcador antiguo de Google Drive actualiza el icono al identificador
  actual de la app en vez de guardar un nombre de icono que ya no existe.
- **Empaquetado**: `scripts/package.sh` compila e incluye los complementos de Dolphin por defecto
  cuando no recibe `--dolphin`; los archivos `.desktop` tienen textos en español.
- **Sincronización de carpetas**: un conflicto en modo respaldo ya no sobrescribe la versión de
  Drive tras una edición local posterior; las descargas y subidas comprueban tamaño y md5; los
  renombrados locales pasan por la vigilancia de actividad sospechosa; se rechazan carpetas que
  contengan o estén dentro de la caché, configuración, estado o miniaturas de la app.
- **MCP/D-Bus**: mover una carpeta a Drive (`MoveToDrive`) valida en el servicio que sea visible
  dentro de la carpeta personal, y no solo en el cliente MCP.
- **CLI**: `open-pointer` rechaza punteros de más de 64 KiB antes de leerlos.
- **Seguridad**: dependencias actualizadas (`serde_json` 1.0.157, `url` 2.5.9, `cookie` 0.18.4 y
  `rustix` 1.1.6); acciones de terceros fijadas a SHA en los workflows y secretos de GeraSync
  limitados al paso de empaquetado.
