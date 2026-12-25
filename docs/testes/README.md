# Pruebas

Cómo está organizada la suite, cómo ejecutarla, las trampas conocidas y el registro de los errores que ya
ha detectado.

## Cómo ejecutar

```bash
cargo test --workspace                       # todo (es lo que ejecuta la CI)
cargo test -p gdl-engine                     # un crate
cargo test -p gdl-daemon no_data_loss        # la suite "nunca perder datos"
cargo clippy --workspace --all-targets -- -D warnings
cargo fmt --all --check
node --test 'crates/gdl-ui/ui/tests/*.test.js'   # la lógica de las pantallas (sin ventana)
scripts/e2e.sh                               # la ventana y la bandeja de verdad (de extremo a extremo)
scripts/e2e.sh search                        # solo las de extremo a extremo con "search" en el nombre
integrations/dolphin/build.sh /tmp/dolphin   # el plugin de Dolphin (C++/KF6) y sus pruebas
integrations/gtk/tests/run.sh                # la extensión de Nautilus, Nemo, Caja y Thunar
# las imágenes del README, generadas en Xvfb con el Drive simulado
GDL_SCREENSHOTS=docs/imagens scripts/e2e.sh screenshots
```

Las pruebas de montaje necesitan FUSE 3 (`fusermount3`) y acceso a `/dev/fuse`; las de la bandeja y
la instancia única, del `dbus-daemon` (cada una levanta un bus privado). La prueba de instalación
usa `desktop-file-validate`, si está disponible. Ninguna prueba usa la red, una cuenta de Google, el bus
D-Bus de la sesión, la pantalla de quien la ejecuta ni el navegador.

`scripts/e2e.sh` necesita `WebKitWebDriver` (paquete `webkitgtk6.0` en Fedora,
`webkit2gtk-driver` en Ubuntu), `tauri-driver` (`cargo install tauri-driver --locked`),
`openbox`, `xvfb-run` y `dbus-run-session`; si falta alguno, sale con 77 (se omite). Levanta el
servicio de prueba (`crates/gdl-daemon/examples/e2e-daemon.rs`, Drive simulado con la cuenta ya
conectada), un Xvfb y un bus de sesión propios, y ejecuta `crates/gdl-ui/tests/e2e.rs` en
orden alfabético, una a la vez. No aparece nada en la pantalla.

El plugin de Dolphin (`integrations/dolphin`) se prueba con `tests/run.sh`: `probe` arma el menú del
botón derecho como Dolphin (`KFileItemActions`, Qt sin pantalla) contra un servicio falso en Python
(`fake_service.py`) en un bus propio. La regla de qué elementos aparecen se prueba en el servicio
(`menu.rs` y `dbus_tests.rs`); el plugin solo dibuja la respuesta. La extensión GTK usa el mismo servicio
falso, con módulos falsos en lugar de Nautilus, Nemo, Caja y Thunar (no necesitan estar instalados).
Las acciones de COSMIC Files se prueban en `cosmic.rs` (conserva las del usuario, no las duplica, se elimina al
desinstalar, no toca archivos ilegibles).

## Dónde está cada cosa

| Crate | Qué cubren las pruebas | Base |
|---|---|---|
| `gdl-common` | nombres de Drive para Linux, preferencias y políticas, idiomas, tipos MIME empaquetados | funciones puras |
| `gdl-store` | base de datos SQLite: elementos, inodos, intervalos descargados, cola de subidas, migraciones | base de datos temporal |
| `gdl-drive` | cliente de Drive API y OAuth: paginación, subida multiparte y reanudable, backoff, 401, creación idempotente | `gdl-fake-drive` |
| `gdl-engine` | motor: indexación, cambios, caché en bloques, subidas, conflictos, Lost and Found, sin conexión | `testutil::Env` |
| `gdl-fs` | montaje FUSE real: lectura, escritura, guardar por rename, papelera de Dolphin, punteros | `testutil::Mounted` |
| `gdl-daemon` | servicio completo por D-Bus (incluido el menú del botón derecho) y la suite "nunca perder datos" | `testutil::Harness` |
| `integrations/dolphin` | plugin del menú de Dolphin: elementos, marcas, portapapeles, errores | `tests/run.sh` |
| `integrations/gtk` | extensión de Nautilus, Nemo, Caja y Thunar: gestor por carpeta, submenú, separadores, acciones y errores | módulos falsos de cada gestor y `tests/run.sh` |
| `gdl-cli` | `open-pointer` con un navegador falso en `PATH` | binario compilado |
| `gdl-ipc` | contrato D-Bus, errores tipados y el nombre único (`claim_name`); utilidades de prueba (`p2p_pair`, `PrivateBus`) | bus privado |
| `gdl-tray` | menú e icono por estado, lanzador de la ventana, acceso directo global sin portal, una sola bandeja | funciones puras y bus privado |
| `gdl-ui` (Rust) | puente D-Bus de la ventana, elección de la pantalla por argumentos, idioma, una sola instancia, lista de terceros | bus privado |
| `gdl-ui` (JS) | lógica de cada pantalla (`ui/screens/*/model.js`), formateo, Fluent y claves de los textos | `node --test` |
| `gdl-ui` (e2e) | la ventana y la bandeja de verdad: Inicio, pausar, salir, primer uso, preferencias, Acerca de, búsqueda, errores, sin conexión, menú de la bandeja | `scripts/e2e.sh` |
| `gdl-common/tests/packaging.rs` | `install-dev.sh`: qué instala, las rutas en `Exec`, prefijos rechazados, `.desktop` válidos | prefijo temporal |

### Drive simulado (`gdl-fake-drive`)

Servidor HTTP local con Drive API v3, OAuth con PKCE y fallas inyectables
(`FakeDrive::inject`):

| Falla | Qué ve el cliente |
|---|---|
| `RateLimit403`, `Status`, `QuotaExceeded` | errores de la API en las siguientes llamadas |
| `Offline` | las conexiones se caen hasta `clear_faults` |
| `DropConnectionAfterBytes(n)` | la conexión se cae después de `n` bytes |
| `StallConnectionAfterBytes(n)` | la transferencia se atasca después de `n` bytes (el servicio "muere" a mitad de camino) |
| `LoseCreateResponses { times }` | la creación se realiza, pero la respuesta no llega |
| `DelayThumbs(d)` | cada miniatura (`/thumb`) tarda `d` en responder |
| `DelayUploads(d)` | cada subida de contenido (`/upload/…`) tarda `d`; `max_concurrent_uploads` cuenta las simultáneas |
| `DelayCreates(d)` | cada creación en la API (POST fuera de `/upload/…`, como la de una carpeta) tarda `d` |
| `ThumbStatus(code)` | cada miniatura (`/thumb`) responde el error `code` de la API |

También cuenta peticiones (`requests`, `requests_by_method`) y bytes descargados, que es como las
pruebas demuestran el rendimiento.

### Servicio de prueba (`gdl-daemon::testutil::Harness`)

El servicio completo, con montaje real, sobre el Drive simulado:

- el D-Bus es punto a punto (un par de sockets), y el otro extremo del socket también hace el papel del
  servidor de notificaciones;
- el "navegador" es el comando `true`, y la prueba aprueba el inicio de sesión con una petición HTTP;
- `restart(política)` detiene el servicio (salida normal, que cancela lo que está en curso) y levanta
  otro sobre los mismos datos.

### Suite "nunca perder datos"

`crates/gdl-daemon/src/no_data_loss_tests.rs`:

| Prueba | Situación |
|---|---|
| `kill_during_upload_then_restart_finishes_upload` | el servicio se detiene con una subida de 20 MiB atascada a la mitad; al volver, continúa la misma sesión |
| `network_flaps_during_many_writes_all_arrive` | 200 archivos escritos con la red cayéndose y volviendo; todos llegan, sin copias |
| `disk_full_never_corrupts_existing_cache` | sin espacio, lo que ya estaba en la caché sigue íntegro y lo que faltaba da error (nunca datos incorrectos) |
| `conflict_storm_preserves_every_local_version` | 20 archivos editados aquí y en la nube; las 20 versiones locales van a Lost and Found y la nube queda intacta |

### Servicio de extremo a extremo (`examples/e2e-daemon.rs`)

El servicio real sobre el Drive simulado, con la cuenta conectada, `notas.txt` sin conexión ya
descargado y un "navegador" que anota en `$GDL_E2E_OPENED` lo que le pidieron abrir. `SIGUSR1` llena
el almacenamiento (`QuotaExceeded`) y `SIGUSR2` lo deshace; la confirmación llega en `$GDL_E2E_QUOTA`
(`full`/`free`), y la prueba espera por ella antes de continuar.

Para probar la actualización manualmente, `GDL_RELEASES_URL` apunta la consulta de la última versión a un
release servido en la máquina (el JSON de `/releases/latest` con los paquetes, el `SHA256SUMS` y el
`.minisig` firmados con la clave del proyecto): `systemctl --user set-environment
GDL_RELEASES_URL=http://127.0.0.1:PORTA/latest` y reinicie el servicio.

## Trampas conocidas

- **Un clic en un botón deshabilitado en el e2e se pierde en silencio:** espere el estado que habilita el
  botón (p. ej., `.generate-link` solo vale después de que el servicio devuelva el vínculo de inicio de sesión) antes del
  `click`. Una sola vez, sin reproducirse en 45 rondas, el primer uso apareció en "Entrar en la cuenta"
  antes del clic en la guía; si vuelve, instrumente los eventos del `dispatch` (`window.__eventos`).
- **El límite de bytes de la prueba de saltos depende del kernel:** `seeks_download_little_more_than_what_is_read`
  cuenta lo que el kernel adelanta en la lectura (read-ahead), que varía entre máquinas. El límite era 16
  MiB y la CI de la etiqueta `v1.2.2` descargó 19 MiB una vez (el mismo código pasó en `main` y aquí, 12 de 12);
  subió a 24 MiB, que todavía detecta la regresión real (32 y 62 MiB), pero deja pasar una
  entre 16 y 24 MiB. Si aparece una prueba que necesite menos margen, mida en varias ejecuciones de la
  CI en lugar de ajustar el número, o cuente peticiones al Drive, que dependen menos del kernel.
- **FUSE en la CI:** hay que instalar `fuse3` y liberar `/dev/fuse` (`chmod 666`) antes de las pruebas.
- **Montajes huérfanos:** una prueba que entra en pánico puede dejar un montaje `gdrive-desktop-*`
  en una carpeta temporal. Compruébelo con `mount | grep -c gdrive-desktop`, que debe dar 0. Para limpiar
  los de nombre con espacio, lea la ruta de `/proc/self/mounts` (los espacios vienen como `\040`) y
  use `fusermount3 -u -z`.
- **El servicio se autorreferencia:** `Daemon`, la conexión D-Bus y el objeto publicado forman un ciclo. Quien
  termina llama a `shutdown()` (el `Harness` lo hace en `Drop`); si no, el montaje queda atrás.
- **RELEASE llega después del cierre:** el kernel envía `RELEASE` sin esperar. El registro de la grabación
  ocurre en `FLUSH`, que es síncrono con `close`.
- **FLUSH de descriptores duplicados:** un `fork` (incluso el `fusermount3` de otro montaje)
  copia los descriptores abiertos. El `FLUSH` de esas copias llega antes y al mismo tiempo, por eso el
  registro está serializado por inodo.
- **ENOSPC se convierte en EIO:** por la caché de páginas del kernel, el programa que lee recibe EIO aunque
  FUSE responda ENOSPC. Pruebe el error, no el número.
- **Tiempo inyectable:** `Intervals` y `Backoff` cortos en las pruebas. `UPLOAD_DELAY_MS` (2 s después del
  cierre) es fijo: las subidas de una prueba solo empiezan después de eso.
- **Rendimiento por conteo, no por reloj:** cuente listados, consultas y peticiones. La máquina
  de desarrollo corre con carga alta, y una prueba por tiempo sería inestable.
- **Antes de aumentar un tiempo límite,** ejecute la prueba aislada varias veces y también junto con el
  crate completo. Las pruebas intermitentes de esta suite eran errores, no lentitud.
- **Xvfb sin gestor de ventanas quita el foco al azar** (medido: entre 0,15 y 2,8 s después de
  abrir, incluso en ventanas comunes). La búsqueda se cierra al perder el foco, como en el original; por eso
  `e2e.sh` levanta openbox antes que nada.
- **`cargo build --example` no recompila los programas:** con `-p gdl-ui -p gdl-tray --example …`
  cargo solo compila el ejemplo, y el e2e ejecutaba la bandeja vieja. Los programas y el ejemplo se compilan
  en comandos separados.
- **Texto mediante `innerText`:** el texto del elemento obtenido por WebDriver viene cortado con puntos suspensivos
  cuando el CSS lo corta; las pruebas leen `innerText` por script.
- **`fieldset disabled`** bloquea los controles internos (clave gestionada), pero la propiedad
  `disabled` de cada uno sigue siendo `false`: compruébelo con `matches(':disabled')`.
- **El servicio de extremo a extremo es uno solo para todas las pruebas:** quien cambia el estado (cerrar sesión,
  llenar el almacenamiento, pausar) lo revierte al final, incluso en pánico (`Drop`), y cada prueba prepara su
  propio escenario (la búsqueda lee `notas.txt` para que entre en los recientes) en lugar de depender de la
  prueba anterior.
- **Señal no es confirmación:** después de `SIGUSR1`/`SIGUSR2`, espere el archivo de confirmación; la
  señal llega, pero la falla solo vale cuando el servicio la aplicó.
- **Instancia única y activación por D-Bus:** la ventana activada con `--dbus` solo reserva el nombre y
  espera la solicitud de pantalla; sin eso, la activación abriría una pantalla por sí sola.
- **Plugins de Dolphin en las pruebas:** las sondas corren con Qt `offscreen` en un bus propio; el
  servicio falso (`integrations/testing/fake_service.py`) emite señales por PyGObject, porque
  `gdbus` no existe en el contenedor Debian de la CI. La espera de la sonda es de 3 s (1 s fallaba con la
  máquina ocupada).
- **`purge_during_seeding_leaves_nothing` es probabilística:** ejecuta el borrado contra una
  siembra en curso, así que un verde no prueba la ausencia de la condición de carrera; una falla intermitente en ella
  es un error real, no mala suerte.

## Registro de errores

| Síntoma | Causa | Corrección | Prueba | Lección |
|---|---|---|---|---|
| Carpeta creada aquí aparecía dos veces en Drive | la consulta de cambios traía el elemento antes de terminar la subida; `replace_id` daba UNIQUE y la subida se rehacía | `Store::replace_id` descarta la copia traída por los cambios | `replace_id_drops_the_copy_that_changes_already_brought` | ID temporal e ID real conviven por un instante |
| Copiar un `.gdoc` creaba dos accesos directos (a veces) | `FLUSH` de copias del descriptor, antes y al mismo tiempo | registro serializado por inodo; elemento ya convertido es no-op | `closing_a_duplicated_pointer_descriptor_makes_one_shortcut` | todo `FLUSH` puede llegar duplicado |
| La lectura justo después de `close` llegaba vacía | `RELEASE` es asíncrono | registro en `FLUSH`; la lectura usa el archivo local mientras haya escritor | pruebas de escritura de `gdl-fs` | `close` solo espera `FLUSH` |
| Con la red de vuelta (o después de reiniciar), las subidas esperaban hasta 30 s | el aplazamiento por falta de red no se deshacía | la cola marca `waiting_network`; el regreso de la red y el arranque las liberan | `network_return_wakes_uploads_waiting_for_it`, `restart_wakes_uploads_waiting_for_network` | "intentar después" necesita un disparador, no solo un reloj |
| Una subida iniciada sin red se quedaba 30 s detenida aunque la red ya hubiera vuelto | la consulta veía el regreso antes de que la subida fallara | la subida avisa la falta de red (`report_offline`) y la siguiente consulta buena libera la cola | `upload_reporting_offline_is_woken_by_the_next_good_poll`, `network_flaps_during_many_writes_all_arrive` | dos observadores de la red deben combinar lo que vieron |
| Archivo o carpeta duplicado en Drive cuando la red caía en el momento de la respuesta | la creación no era idempotente: el cliente y la cola repetían el POST | ID reservado (`files.generateIds`) guardado en el job; 409 en la repetición = ya creado | `create_with_reserved_id_is_not_duplicated_when_the_response_is_lost`, `lost_create_response_does_not_duplicate_the_file`, `reserved_id_survives_in_the_queue_between_attempts`, `mkdir_with_lost_response_creates_one_folder` | toda creación que se puede repetir necesita identidad |
| `.crdownload` renombrado al nombre final nunca se subía | `move_item` solo cambiaba el nombre; el estado `LocalOnly` permanecía | el nombre nuevo decide `LocalOnly`/`Dirty` y lo encola | `crdownload_renamed_to_final_name_uploads` | el nombre cambia el destino del archivo, no solo la etiqueta |
| Cerrar sesión borraba Lost and Found | lo pendiente contaba solo la cola | cuenta la cola, las ediciones sin subir y Lost and Found; Lost and Found nunca se borra | `logout_never_deletes_lost_and_found_silently` | "pendiente" es todo lo que no está en Drive |
| Sin internet, abrir o crear una carpeta se bloqueaba 1–2 min | `Offline` reintentaba durante todo el backoff | un reintento rápido; quien espera la red es la cola | `offline_gives_up_after_one_quick_retry` | prueba con el backoff de producción (reloj pausado), no solo con el de prueba |
| Grabación local deshecha por la consulta de cambios | leer y grabar el elemento en llamadas separadas | `Store::modify`: leer, decidir y grabar en una transacción | `local_write_during_apply_changes_is_not_overwritten` | leer-modificar-grabar debe ser atómico |
| Segunda copia en Drive / subida grande mezclada | tipo de subida y sesión fijados al encolar | crear o actualizar se decide en el momento; una grabación nueva reinicia la sesión | `rewrite_during_create_upload_makes_one_drive_file`, `rewrite_after_interrupted_resumable_restarts_session` | el job guarda la intención, el elemento guarda el estado |
| La descarga escribía encima de una edición local | la descarga no miraba el estado del elemento | solo escribe en un elemento `Clean`, con el bloqueo que también adquiere quien edita | `download_never_writes_over_a_local_edit` | dos escritores en el mismo archivo necesitan el mismo bloqueo |
| Disco al mínimo: toda lectura nueva fallaba | sin límite configurado, no se liberaba nada | libera el acceso más antiguo antes de rechazar | `low_disk_frees_the_oldest_cached_item_before_refusing` | — |
| Papelera de Dolphin: un archivo no subido desaparecía, una carpeta daba EACCES | la papelera solo existía para lo que estaba en Drive | papelera local; dentro de la papelera, borrar solo olvida | `trashing_a_file_not_yet_uploaded_can_be_restored`, `emptying_kio_trash_with_folder` | KIO borra el contenido antes que la carpeta |
| `kill_during_upload_then_restart_finishes_upload` fallaba 4 de 10 | la prueba esperaba `Uploading`, que viene antes de los bytes, y a veces eliminaba la falla antes de que la subida se atascara; cuando se atascaba, el Drive simulado retenía el bloqueo de la sesión para siempre y la subida reanudada esperaba | el simulado suelta el bloqueo al leer el cuerpo y la petición nueva reemplaza a la anterior (como en el Drive real); la prueba espera `byte_limit_reached` | `kill_during_upload_then_restart_finishes_upload` (20 de 20 aislada) | la prueba pasaba justo cuando no ejercitaba el caso; espere el hecho, no un estado que viene antes de él |
| La búsqueda se cerraba sola en el e2e | Xvfb sin gestor de ventanas quita el foco al azar, y la búsqueda se cierra al perder el foco (blur) | openbox en `e2e.sh`; el producto sigue cerrándose al perder el foco | `search_finds_by_name_and_opens` | mida antes de poner una salvaguarda en el producto: el defecto era del entorno |
| Inicio mostraba "Almacenamiento lleno" o "Sincronizando 1 elemento" después de otra prueba | la prueba de la cuota no revertía en pánico, y el archivo sin conexión todavía se descargaba | `QuotaFull` revierte en `Drop`; el servicio de prueba descarga `notas.txt` y espera `syncing == 0` antes de liberar | `home_shows_synced_and_activity` | el estado compartido entre pruebas debe devolverse |
| El e2e de la bandeja pasaba con la bandeja rota | `cargo build --example` no recompilaba la bandeja | builds separados en `e2e.sh`; una mutación (sin "Buscar") hace fallar la prueba | `tray_publishes_menu` | una prueba que nunca ha fallado no prueba nada |
| El acceso directo del menú y el inicio automático no encontraban la bandeja fuera de `PATH`; un prefijo con espacio rompía `Exec` | `Exec` con el nombre suelto y la ruta sin comillas | ruta completa entre comillas; el instalador rechaza comillas, barra invertida, acento grave, `$`, `%`, `\|` y `&` | `installs_with_the_paths_of_the_prefix`, `refuses_a_prefix_that_no_exec_line_can_hold`, `autostart_file_follows_preference` | systemd, D-Bus y `.desktop` separan `Exec` por espacios |
| Lo compartido conmigo aparecía en la búsqueda con una ruta inexistente | `path_of` armaba una ruta con cualquier cadena de padres; el simulado ocultaba elementos compartidos que el Drive real lista | `path_of` solo vale si llega a la raíz; la búsqueda filtra lo que no está en Mi unidad; el simulado lista los compartidos | `path_of_only_reaches_the_my_drive_root`, `search_and_recent_skip_items_outside_my_drive` | el simulado debe equivocarse como el Drive real, no a favor de la app |
| EIO al leer un archivo nuevo al final de la subida | entre `replace_id` y el rename de la caché, la base de datos ya tenía el ID nuevo y el archivo solo el nombre viejo | hard link antes de `replace_id`; el nombre viejo se quita después | `read_between_id_swap_and_rename_still_finds_the_content` | cambiar un nombre en dos lugares necesita un instante en que ambos valgan |
| El servicio no arrancaba con `preferences.toml` roto | la capa del usuario se leía con `?` | una capa ilegible vale como vacía, con un aviso | `unreadable_user_file_does_not_stop_the_app` | un archivo que el usuario edita nunca es fatal |
| Aviso "servicio no disponible" atascado; caída no detectada | la ventana solo se enteraba del servicio por llamadas que fallaban; la bandeja solo lo releía con el estado vacío | `NameOwnerChanged` (`gdl_ipc::service_lost`) en el puente y en la bandeja; una llamada correcta marca el servicio activo | `service_down_gives_unavailable`, pruebas de `api.test.js` | el bus avisa cuando desaparece un nombre: escuche |
| La cuenta no arrancaba después de cambiar la caché o el montaje | la preferencia de ruta solo se comprobaba por el tipo | rutas absolutas; caché en una carpeta escribible (probado creando un archivo) | `path_preferences_must_be_usable` | validar al guardar lo que se va a usar en el arranque |
| Cancelar una subida con el archivo abierto rompía el elemento | la cancelación cambiaba el contenido con un descriptor de escritura abierto | marca de escritura (`mark_writing`) desde el primer `open` hasta el último `release`; la cancelación devuelve `in-use` | `cancel_while_open_for_writing_is_refused`, `cancel_waits_for_the_file_to_close` | FUSE y el motor deben avisarse qué está abierto |
| Enter abría el resultado equivocado en la búsqueda | Enter usaba la lista de la pantalla, aún del texto anterior (debounce) | si la lista no corresponde al texto del campo, busca antes de abrir | `shownFor` (JS), e2e `search_enter_right_after_typing_opens_the_new_result` | la lista en pantalla tiene dueño: el texto que la generó |
| La búsqueda sin red se bloqueaba por un minuto | la búsqueda de la API seguía el backoff del cliente | plazo de 2,5 s para la API (`SEARCH_API_WAIT`) | `search_does_not_wait_long_for_a_stuck_network` | una llamada interactiva necesita su propio plazo; prueba de plazo con límite fijo, no derivado de la constante |
| "Problemas comunes" de la guía mostraba `[object HTMLElement]` | `el()` aplana los hijos solo un nivel; `map` devolvía pares `[dt, dd]` dentro de otra lista | `flatMap` | e2e `onboarding_logs_in_with_client_id` cuenta los `.troubles dt` | una prueba unitaria del modelo no ve el DOM: compruebe la pantalla (captura en Xvfb) |
| El e2e del primer uso fallaba 1 de 4 ("sin el vínculo de inicio de sesión") | el clic en "Generar vínculo" llegaba antes del vínculo, con el botón deshabilitado | la prueba espera a que el botón se habilite | `onboarding_logs_in_with_client_id` (30 de 30) | un clic en un elemento deshabilitado no da error: espere el estado |
| Ventana recién instalada: "el servicio no está respondiendo" | el bus de la sesión (dbus-broker) solo lee las carpetas de activación al iniciar; la del servicio era nueva | `install-dev.sh` llama a `ReloadConfig` en el bus de la sesión | `activation_reloads_systemd_and_the_session_bus` | instalar activación D-Bus sin root exige releer la configuración del bus, como el `daemon-reload` de systemd |
| Ventana sin icono en la barra de tareas y en la barra de título (KDE Wayland) | el app_id de la ventana era el nombre del programa (`gdrive-desktop-linux-ui`), sin `.desktop` con ese nombre | `glib::set_prgname(APP_ID)` antes de GTK | e2e `window_class_is_the_desktop_file_id` (falla sin la corrección) | el icono viene del `.desktop` cuyo nombre es el app_id; compruébelo con KWin (`resourceClass`/`desktopFileName`) |
| Las ventanas del e2e se abrían en la sesión real de quien ejecuta las pruebas | `env -u WAYLAND_DISPLAY` no basta: libwayland usa `wayland-0` por defecto | `GDK_BACKEND=x11` en `e2e.sh` | el mismo e2e (`xdotool` solo ve ventanas en Xvfb) | aislar la pantalla exige forzar el backend; compruebe dónde se abrió la ventana, no solo que la prueba pasó |
| El botón de la cuenta solo con la inicial; la foto aparecía solo al abrir el menú | la foto se buscaba apenas al abrir el menú | `accountButton` busca `account_info` (caché de 1 min, una búsqueda en curso compartida) y cambia la inicial por la foto | e2e `account_button_shows_photo_without_click` (falla sin la corrección) | lo que el usuario espera ver siempre no puede depender de un clic |
| Menú de la cuenta fuera de la pantalla en pantalla completa | `popupMenu` se posicionaba una vez, con el ancho inicial (solo el correo electrónico); la tarjeta se ensanchaba después | posición recalculada por `ResizeObserver` en el menú | e2e `account_menu_stays_inside_window` (ventana 1900 px; falla sin la corrección) | el contenido asíncrono cambia el tamaño: volver a posicionar cuando llega |
| Instalado por paquete, la ventana diría "el servicio no está respondiendo" hasta cerrar la sesión | dbus-broker solo lee las carpetas de activación al iniciar, y el paquete (root) no alcanza el bus de cada usuario | `gdl_ipc::ensure_activatable`: si el servicio no está entre los activables, `ReloadConfig` (bandeja, ventana y CLI) | sin prueba automática: el `dbus-daemon` de las pruebas relee las carpetas por su cuenta, así que no lo reproduce; comprobado que es no-op con el servicio ya conocido | `postinst` se ejecuta como root; lo que depende de la sesión del usuario se resuelve al iniciar la app |
| Desinstalado por la tienda/apt, la sesión intentaría abrir la bandeja borrada en cada inicio de sesión | el gestor corre como root y no alcanza el `~/.config/autostart` del usuario | `TryExec` en el `.desktop` del inicio automático | `autostart_file_follows_preference` | lo que queda en la carpeta del usuario debe desactivarse solo cuando el programa desaparece |
| `gdrive-desktop-linuxd --version` montaba "~/Google Drive (1)" y reiniciaba el servicio | el binario no leía opciones, y `Builder::name` de zbus pide el nombre con `AllowReplacement \| ReplaceExisting` | opciones tratadas antes que nada; nombre pedido con `gdl_ipc::claim_name` (solo `DoNotQueue`), y la segunda instancia sale | `tests/cli.rs` (directorio personal vacío, sin bus); `claim_name` cubierto por la bandeja | el valor predeterminado de la biblioteca también es una decisión: revise las flags de quien pide un nombre |
| CPU en reposo en ~2,5 % con un Drive de 610 mil elementos | la consulta periódica con `ORDER BY` y parámetro en lugar del literal (`pin != ?1`) no usaba el índice parcial | literales en las condiciones de los índices parciales, ordenación en Rust, `UNION` en lugar de `OR`; índice `items_edited` | `periodic_queries_do_not_scan_every_item` (pasos de escaneo y plan) | el rendimiento se demuestra contando pasos, no midiendo tiempo |
| Una descarga cancelada a mitad podría retener el tramo reservado | la reserva de tramo en una descarga también debe liberarse al cancelar | `Fetching` suelta la reserva en `Drop` | `canceled_download_releases_its_range` (falla con la liberación desactivada) | toda reserva en memoria necesita un dueño que la suelte en cualquier salida |
| 8 saltos de 256 KiB en un video descargaban 62 MiB (antes eran 32 MiB) | el kernel transforma cada salto en 3 lecturas seguidas; la 2.ª ya disparaba 8 MiB más adelante, y la ventana duplicada disparaba otros 16 MiB en la 3.ª | lectura anticipada solo después de 1 MiB leído en secuencia; la siguiente ventana sale a la mitad de la última pedida | `seeks_download_little_more_than_what_is_read` (montaje real), `sequential_read_prefetches_8_mib_after_a_block` | medir los saltos junto con la velocidad secuencial: optimizar uno empeora el otro |
| Cancelar la subida a veces quitaba el contenido de un archivo abierto para escritura | la marca "abierto para escritura" era un conjunto: el último cierre de una apertura anterior (`RELEASE`, que el kernel envía sin esperar) llegaba después de la nueva apertura y borraba su marca | marcas contadas por inodo (`WritingMark`) | `late_release_keeps_the_mark_of_a_new_open`; encontrado por `cancel_waits_for_the_file_to_close`, que fallaba ~1 de cada 6 rondas de la suite completa | una marca compartida por varias aperturas necesita conteo, no presencia |
| La lectura secuencial hacía una petición de más al Drive con la máquina ocupada (8 en lugar de 7 para 64 MiB) | la lectura anticipada reservaba el tramo dentro de la tarea (`tokio::spawn`); la lectura siguiente llegaba antes y pedía el bloque aparte | el primer tramo se reserva de inmediato, antes de la tarea | `sequential_read_uses_growing_windows` (0 fallas en 4 rondas de la suite completa; antes, 1 de cada 2) | lo que debe estar vigente cuando la función retorna no puede quedar para una tarea |
| `disabled_kind_is_neither_shown_nor_listed` fallaba a veces (aparecía el aviso de Copia1) | el aviso desactivado se decide cuando el servicio procesa el evento; reactivarlo justo después de la copia llegaba antes de ese procesamiento | barrera en la prueba: un aviso activado generado después (grabación con la sincronización pausada), procesado en orden | la misma (15 de 15 aislada) | "la operación volvió" no significa "su evento fue procesado": espere una señal que llegue después |
| Cambiar el acceso general podía dejar el de otro tipo (dominio y vínculo juntos) | el cambio terminaba antes de tiempo al encontrar el primer acceso general | quita todos los de otro tipo antes; el Drive simulado acepta ambos, como el real | `changing_general_access_removes_every_other_kind` | el simulado no puede simplificar lo que el Drive real permite |
| Leer un archivo abierto mientras se subía daba error de E/S después de terminar la subida | el handle de lectura guardaba el ID temporal; al terminar la subida, el contenido y la fila de la base de datos pasan al ID de Drive y el nombre viejo desaparece | el handle guarda también el inodo y, si la lectura falla porque el ID cambió, pasa al nuevo | `open_file_still_reads_after_the_upload_finishes`; encontrado por `create_write_close_uploads_new_file`, que fallaba ~1 de cada 40 rondas (también en la 0.7) | un ID que cambia a lo largo de la vida del elemento no sirve como identidad guardada: guarde el inodo |
| `UNIQUE constraint failed` al cambiar el estado de un elemento | `INSERT OR IGNORE` en el trigger hereda la política de conflicto del comando externo (el upsert) | `ON CONFLICT DO NOTHING` en el trigger | pruebas de `take_state_changes` | en un trigger de SQLite, `OR IGNORE` no vale: prevalece la cláusula de conflicto externa |
| Un solo archivo aparecía como "2 subidas pendientes" (a veces, en `expired_account_does_not_stop_the_others`) | cada grabación cerrada encola una subida más, y `queue_stats` contaba filas de la cola (`COUNT(*)`) | cuenta elementos distintos (`COUNT(DISTINCT item_id)`) | `pending_counts_files_not_jobs` | el número para la persona cuenta archivos, no tareas internas |
| `network_flaps_during_many_writes_all_arrive` fallaba ~1 de cada 25-40 rondas con la CPU cargada (también en la 0.7) | la prueba exigía caudal (la mitad de los 200 en 30 s con la red cayendo cada 300 ms); con la red estable el motor volvía de inmediato (medido) | las oscilaciones duran hasta que sube la mitad o pasan 30 s, sin fallar; después todos deben llegar (hasta 60 s), sin copias e íntegros | la propia prueba, 0 de 30 bajo carga; la cola detenida sigue cubierta por `upload_reporting_offline_is_woken_by_the_next_good_poll` | antes de culpar al código, compare con la versión anterior bajo la misma carga e instrumente lo que estaba detenido |
| Con Unidades compartidas, la consulta de cambios se rompería cada vez que se creara, renombrara o quitara un drive de la cuenta, y la cuenta dejaría de sincronizar | `changes.list` trae entradas `changeType: drive` sin `fileId`, y el campo era obligatorio; el simulado no enviaba ese tipo | `fileId` opcional, `Change::Drive` consulta la lista de Drives (nombre nuevo, drive nuevo, drive que salió) | `drive_changes_come_without_a_file`, `renamed_drive_gets_the_new_name_on_the_next_poll`, `a_drive_taken_away_leaves_the_mount` | el simulado debe enviar todo lo que envía la API real, incluidos los tipos que la app ignora |
| Una unidad compartida ilegible (403/404 al listar) impedía que la cuenta se montara y, después, que sincronizara | `sync_drive_list` propagaba el error de un drive | el drive que falla queda excluido hasta la siguiente consulta | `a_drive_that_cannot_be_read_does_not_stop_the_rest` | en una lista de cosas independientes, la falla de una no puede detener a las demás |
| Desactivar un drive podía olvidar una grabación hecha mientras otro drive se indexaba | comprobar pendientes y olvidar eran pasos separados, con red en medio | `Store::disable_drive` comprueba y olvida en la misma transacción | `disabling_a_drive_checks_and_forgets_at_once` | comprobar y actuar sobre la base de datos en la misma transacción |
| Una cuenta que no arrancó al inicio desaparecía del archivo `accounts` en la siguiente grabación; la segunda cuenta cambiaba de carpeta si la primera salía; la pausa no valía para una cuenta agregada después; la bandeja contaba solo la primera cuenta | la lista en memoria era la única fuente del archivo; "primaria" era la posición en el archivo; la pausa se aplicaba solo a las cuentas existentes; `Status` sin cuenta usaba los números de la primera | las cuentas que no arrancaron quedan guardadas; `\tbeside` en el archivo; pausa del usuario guardada en el servicio y aplicada en el montaje; totales sumados | `an_account_that_did_not_start_stays_saved`, `the_second_account_keeps_its_folder_after_the_first_leaves`, `pause_reaches_an_account_added_later`, `status_of_every_account_adds_the_counts_up` | al pasar de una a muchas, revise cada lugar que asumía "la cuenta" |
| Quien actualizara desde la 0.7 no vería las Unidades compartidas (hallado al instalar la 0.8 en la sesión real) | la lista de Drives solo se consultaba en la primera indexación, en un cambio de drive o al abrir "Administrar"; la base de datos de la 0.7 ya estaba indexada | la primera consulta de cambios del arranque consulta también la lista; si falla, solo va al log y se vuelve a intentar | `the_first_poll_lists_the_drives_of_an_account_indexed_before_them`, `the_first_poll_applies_the_changes_even_without_the_drive_list` | pruebe la actualización desde la base de datos de la versión anterior, no solo la instalación nueva |
| Salir desde la bandeja y volver a abrir desde el menú llevaba al primer uso, con la cuenta conectada (reportado por el usuario; también en la 0.6) | el servicio publica el nombre en el bus y reconecta las cuentas guardadas en paralelo; la bandeja preguntaba el estado antes de que la cuenta arrancara y recibía `signed-out` | estado `starting` ("Conectando a tu cuenta…") mientras hay cuentas guardadas por reconectar; al final, `StatusChanged`, y solo sin ninguna activa pasa a `signed-out` | `status_says_starting_until_the_saved_accounts_reconnect`, `when_no_saved_account_comes_back_status_says_signed_out`, `starting_service_does_not_ask_to_sign_in`, prueba del encabezado en `home.model.test.js` | "todavía no sé" no es "no hay": un estado de arranque necesita nombre propio |
| `many_new_files_upload_in_parallel_after_their_folder` fallaba a veces ("1 subidas juntas"); con red lenta, una carpeta nueva subía los archivos de uno en uno | las cuatro subidas de `upload_loop` corren juntas; las que solo encontraban archivos esperando a la carpeta madre (aplazadas por `PARENT_WAIT_MS`) terminaban, y si la carpeta tardaba más que la espera, la que la creó subía el resto por su cuenta | una subida sin trabajo libre espera mientras otra del equipo (`Crew`) sigue subiendo, y lo intenta de nuevo cuando esta termina | `slow_folder_creation_still_uploads_its_files_in_parallel` (`Fault::DelayCreates`; falla siempre sin la corrección); 30 de 30 aislada y 15 de 15 en el crate bajo carga antes de reproducir | quien trabaja en equipo no se va solo porque ahora no hay nada: lo que uno termina puede liberar trabajo para los demás |
| Una contraseña de proxy con `:` o `@`, o un usuario sin contraseña, se colaba en el paquete de diagnóstico | la regla de credenciales en la dirección exigía `usuario:senha@` sin `:`/`@` en la contraseña | la regla corta todo entre `://` y el último `@` antes de `/` | `diagnostics_scrub_tokens_and_emails` (casos `p@ss:w0rd` y `soutoken@`) | pruebe el filtro de secretos con los caracteres que puede tener la contraseña |
| Informes de fallo legibles por otros usuarios de la máquina | la carpeta `crashes` y los archivos se creaban con los permisos predeterminados (umask) | `create_private_dir` (0700) y el archivo en 0600 | `panic_writes_a_report_and_keeps_twenty` | todo archivo que puede contener una ruta, un nombre o un correo electrónico nace privado |
| A través de MCP, un asistente (o un texto que lo engañe, por inyección de prompt) podía llevar a Drive `~/.ssh`, `~/.gnupg` o cualquier carpeta (hallado por la revisión de seguridad automática del commit) | `add_folder_to_sync` aceptaba cualquier carpeta que el servicio aceptara desde la interfaz | el servidor MCP solo acepta carpetas visibles dentro de la carpeta personal, siguiendo enlaces, en ambos modos | `agent_cannot_add_hidden_or_outside_folders` (falla con la comprobación desactivada) | lo que un agente puede pedir por su cuenta necesita límites más estrictos que lo que hace la persona en la pantalla |
| Base de datos de la cuenta dañada en la tabla `items` (o ilegible): se borraba el contenido de las ediciones que no se habían subido (revisión final de la 0.10) | la recuperación copiaba solo las ediciones leídas y luego borraba toda la caché; si la lectura se interrumpía, las no leídas desaparecían | `edited_items` dice si se leyó todo; sin eso, la caché va a `content-recuperacao-<data>/` en lugar de borrarse; los nombres repetidos se numeran y los IDs que no sirven como nombre se ignoran | `damaged_items_table_keeps_the_cache`, `unreadable_file_keeps_the_cache`, `same_path_edits_are_both_kept_and_bad_ids_skipped` | la prueba de recuperación debe dañar la tabla que importa, no una vecina; borrar datos del usuario solo con la lista completa de lo que le pertenece |
| Después del aviso de actividad sospechosa, reiniciar reanudaba las subidas cifradas; "Reconozco" también deshacía la pausa del usuario y la de la conexión limitada (revisión final de la 0.10) | el motivo `suspicious` quedaba solo en memoria; `recognize_activity` llamaba a `resume()`, que limpia todos los motivos | el motivo se guarda en el kv de la cuenta y se lee al abrir; reconocer deshace solo ese motivo | `suspicious_pause_survives_restart` | un estado que espera una decisión del usuario debe sobrevivir a un reinicio; cada acción deshace solo su propio motivo |
| Dos llamadas `MoveToDrive` para la misma carpeta: deshacer la segunda borraba la copia de la primera (revisión final de la 0.10) | la comprobación de "ya existe" venía antes de crear el destino, y deshacer borraba el destino aunque no lo hubiera creado | el destino se crea (atómicamente) antes del tramo que deshace: solo deshace quien lo creó | `swap_leaves_a_target_it_did_not_create` | quien deshace solo deshace lo que creó; comprobar y crear son un solo paso (`create_dir`) |
| "Restablecer los datos locales" sin red quitaba la cuenta de la lista y perdía las carpetas de la computadora (revisión final de la 0.10) | la base de datos se borraba antes de que la cuenta arrancara de nuevo, y arrancar necesita Drive | antes de borrar, el servicio pregunta a Drive (`about`); sin respuesta, rechaza con un aviso | `reset_local_data_refuses_offline` | una operación que borra y reconstruye comprueba antes las dependencias de la reconstrucción |
| El ejemplo `e2e-daemon` no compilaba (faltaba `updates` en `Config`) y la suite e2e no se había ejecutado desde la comprobación de versiones | `Config` ganó un campo y solo se actualizó el harness de las pruebas unitarias | el ejemplo usa el Drive falso, con la primera consulta después de una hora | suite e2e (`scripts/e2e.sh`) | campo nuevo en `Config`: buscar todos los `Config {` del workspace, incluidos los ejemplos (`cargo build --examples`) |
| `states_inside_a_pair` empezó a fallar siempre en la suite del daemon (`["offline", "syncing", …]`) después de la columna `owned_by_me`; aislada, pasaba | la prueba esperaba que el archivo apareciera en el Drive simulado y ya comprobaba el estado; el par solo marca el archivo como sincronizado después de grabar el elemento (`remember`, luego `put_synced`), y cualquier retraso en ese intervalo aparece | la prueba espera el estado `offline` del archivo (hasta 5 s) antes de comprobar | `states_inside_a_pair` (3 de 3 en la suite completa; el estado llega, así que no era una regresión) | esperar la señal externa (el Drive) y comprobar el estado interno es una condición de carrera: espere la condición que comprueba la prueba |
| `errors_screen_points_to_the_other_account` fallaba en la suite e2e completa ("esperando: la segunda cuenta"); aislada, pasaba | en el Drive simulado, `login_as` vale para un solo inicio de sesión, y `account_menu_switches_and_adds_accounts`, que corre antes, ya lo había consumido: el segundo inicio de sesión volvía a la cuenta principal | la app envía `login_hint` con la cuenta esperada (Google preselecciona la cuenta, también en "Volver a entrar"); el simulado respeta `login_hint` después de la elección explícita, y la prueba pide la cuenta | `auth_url_hints_the_expected_account`, `login_hint_picks_the_account`, e2e en el orden de la suite | un estado de uso único en el simulado hace que una prueba dependa del orden: ejecute el par junto antes de dar la prueba por terminada |
| `account_menu_switches_and_adds_accounts` falló una vez en la suite e2e con "la ventana nueva no apareció" | intermitente: 3/3 aislada y la siguiente suite completa en verde, sin cambios en el código de la ventana | ninguna por ahora | la propia prueba | si vuelve, mida cuánto tarda la ventana nueva en Xvfb antes de aumentar la espera |
| "Mover todo a…" (revisión final de la 0.11): con el destino en otro disco, si el origen no salía completo (subcarpeta sin permiso), la copia completa se borraba y lo que ya había salido del origen desaparecía; los enlaces simbólicos se omitían en la copia y se borraban del origen | la limpieza del destino valía para cualquier error, incluso después de completar la copia; la copia era la de MCP, que omite enlaces | el destino solo se borra si la copia no terminó; la copia de Lost and Found incluye los enlaces y rechaza archivos especiales | `copy_then_remove_keeps_the_copy_when_the_source_resists` | en un intercambio que copia y borra, después de completar la copia el destino nunca se deshace |
| Tour sin cuenta: el globo del paso "navegación" aparecía en la esquina, sin resaltar nada (revisión final de la 0.11) | el tour omitía solo los objetivos inexistentes; sin cuenta, la navegación existe pero está oculta (`hidden`) | cuenta como en pantalla solo lo que tiene caja (`getClientRects`) | `um alvo escondido conta como fora da tela` (node) | "existe en el DOM" no es "aparece": compruebe la caja |
| `relocating_to_another_folder_merges_and_trashes_nothing` fallaba a veces en la suite ("a.txt descargado en la carpeta nueva"; 0.11, 1.0 y la CI de `main` de la 1.0.0) | cambiar la carpeta de lugar solo cancelaba el bucle del par; la pasada en curso terminaba después y volvía a grabar el estado sincronizado que `set_pair_local` había borrado, y el bucle nuevo veía `a.txt` ausente de la carpeta nueva (exclusión local) en lugar de descargarlo | `Runners::stop` devuelve la tarea del bucle; el cambio espera a que termine antes de grabar la ubicación nueva y levantar el bucle nuevo (en segundo plano, sin retener la respuesta D-Bus) | la propia prueba (2 fallas en 8 rondas antes; 0 en 8 después) | cancelar no es detener: quien reutiliza el estado de una tarea espera a que termine |
| `stream_move_undoes_on_failure` (MCP) falló en la suite ("la copia a medias salió"; 1.0 y 1.1, cerca de 1 de cada 20 rondas, solo con la máquina cargada) | deshacer (`remove_dir_all` en el montaje) recibía `ENOTEMPTY`: una consulta de cambios leída antes de que la subcarpeta fuera a la papelera llegaba después y la sacaba de allí; `apply_changes` aplicaba cualquier respuesta sin orden | la app pide la `version` de cada elemento al Drive, guarda la última aplicada (columna `items.version`) y descarta la respuesta más antigua (1.1) | `stale_upsert_does_not_untrash` (determinística), la propia prueba | "esperar la condición" no sirve cuando la condición nunca llega: la falla de un deshacer que no reintenta es del producto; instrumentar (`eprintln` del error ignorado) mostró la causa en una ronda |
| `mute_action_turns_the_kind_off` falló en la CI de `main` de la 1.0.0 (`!resume.enabled`) | la prueba hacía clic en el aviso en cuanto el servidor de notificaciones simulado lo recibía; el servicio solo guarda en el historial el ID dado por el servidor cuando `Notify` responde, y un clic antes de eso no encuentra el aviso | un bloqueo (`showing`) retiene desde el envío del aviso hasta que el ID está en el historial, y el clic lo toma antes de buscar; las pruebas volvieron a hacer clic directamente | `mute_action_turns_the_kind_off`, `encrypted_burst_pauses_and_can_be_recognized`, pruebas de dispositivo | una condición de carrera hallada en la prueba también vale en producción: corregir en el servicio, no solo esperar en la prueba |
| Revisión final de la 1.1: con una terminal detenida dentro de la carpeta de Google Drive, cambiar la caché de lugar dejaba las cuentas desmontadas para siempre (y bloqueaba cerrar sesión e iniciar sesión) | la Tarea 7 cambió la espera por los archivos abiertos por la espera de la sesión FUSE antigua; con desmontaje lazy, la sesión solo termina cuando sale la última referencia, y un directorio actual cuenta | la reapertura volvió a esperar solo los archivos abiertos (sin plazo) y el motor antiguo (plazo de 10 s); la sesión antigua sigue sola | `restart_does_not_wait_for_a_shell_inside_the_mount`, `restart_waits_for_open_files` | la señal "terminó" de un montaje lazy depende de quien está dentro de él, no solo de archivos abiertos: espere lo que importa (las grabaciones), con plazo para el resto |
| Con un programa atascado reteniendo un archivo de la carpeta de Google Drive, cambiar la caché de lugar, cerrar sesión o desinstalar esperaba sin fin (y bloqueaba el inicio de sesión) | la espera por los archivos abiertos no tenía plazo y cada ruta (reabrir, salir, quitar) esperaba de una forma distinta | un solo `settle`, con plazo (`Config::unmount_limit`, 60 s) y un aviso en el log de lo que quedó; salir/restablecer/desinstalar esperan los archivos antes de borrar la caché | `restart_gives_up_waiting_after_the_limit`, `sign_out_waits_for_open_files_then_gives_up`, `sign_out_does_not_wait_when_nothing_is_open` | toda espera por algo fuera de nuestro control tiene plazo y deja el motivo en el log |
| Mover de lugar una carpeta de la computadora con una subida atascada dejaba el movimiento (y el bloqueo de "un movimiento a la vez") atascados para siempre | la tarea del movimiento esperaba la pasada antigua sin plazo y sin mirar si la cuenta se detuvo | `select!` entre la pasada antigua, la detención de la cuenta y el plazo; el par queda en el lugar antiguo | `relocation_gives_up_when_the_old_pass_never_ends` | quien espera otra tarea también escucha la cancelación y el reloj |
| Un servidor de notificaciones lento retrasaba los avisos siguientes y el clic en cualquiera de ellos | el bloqueo `showing` quedaba retenido durante el envío de cada aviso | contador de avisos en camino (`watch`) que el clic espera como máximo 2 s; los envíos no se esperan entre sí | `slow_notification_does_not_block_the_next_one`, `click_waits_at_most_two_seconds_for_a_slow_server` | un bloqueo retenido durante una llamada externa serializa lo que no lo necesita |
| Un archivo ilegible en una carpeta de la computadora aparecía como "Otros errores" | el texto de "sin permiso" habla de Lost and Found, y la categoría se ocultaba en `unknown` | categoría propia `local-no-permission` con texto propio | `folder_failures_never_speak_of_lost_and_found`, `errors.model.test.js` | ocultar la categoría pierde información; un texto que no sirve pide una categoría, no un disfraz |
| El desmontaje de la carpeta al abandonar la cuenta dependía del orden de los campos de `Account` | nada protegía el orden | comentario en la struct y una prueba que mira `/proc/self/mountinfo` | `signing_out_unmounts_the_drive_folder` | un orden de drop implícito merece una prueba, incluso sin un `Drop` explícito |
| Un elemento borrado en Drive podía reaparecer en la base de datos (y en la carpeta) cuando la respuesta de una operación del montaje (renombrar, mover, papelera), leída antes de la eliminación, se aplicaba después | la respuesta se grababa como un elemento nuevo cuando la fila ya no existía, y Drive no envía `version` en la eliminación para que la guarda de versión pueda comparar | las operaciones sobre un elemento conocido se graban con `apply_known`/`applied_known`: sin la fila, no lo recrean (`NotFound`); solo la consulta periódica y las creaciones insertan | `operation_response_does_not_recreate_a_removed_item`, `operation_response_updates_a_known_item` | la condición de carrera estaba en el origen de la respuesta (la operación), no en el reloj: nada de lápidas con plazo, que ocultarían el elemento que vuelve con la misma versión |
| El icono de la bandeja quedaba animado ("sincronizando") para siempre después de terminar la última subida o descarga (reportado por el usuario) | la bandeja solo relee el estado con `StatusChanged`, y el servicio solo lo emitía al pausar, al estar sin conexión, al iniciar sesión y en algunas acciones: el final de la cola de subidas y de los fijados no pasaba por un evento | el bucle periódico de los estados (`forward_states`) compara el resumen mostrado (sin la hora de la última sincronización ni la estimación) y emite `StatusChanged` cuando cambia | `status_changed_is_signaled_when_the_last_upload_ends` (una "bandeja" que solo relee por señal) | quien solo se actualiza por señal exige que todo camino que cambia el estado la emita; la prueba debe imitar al consumidor, no solo leer el estado |
| Un lote de movimientos (`mv` de muchos archivos, hecho por otra sesión) dejaba las carpetas implicadas sin responder durante varios segundos en Dolphin, vacías o con candado, hasta cerrar y abrir de nuevo (reportado por el usuario; reproducido en su carpeta: 16 `mv` en paralelo, listado de hasta 9,6 s y `ENOENT` en archivos recién listados) | cada `rename` esperaba a la red (~1 s) antes de volver, y el kernel retiene las dos carpetas durante el `rename` entre carpetas: los movimientos avanzaban de uno en uno y quien listaba esas carpetas quedaba en la cola | la ubicación nueva vale en la base de datos de inmediato y se avisa a Drive en segundo plano (`moves.rs`); la petición queda en la tabla `pending_moves` hasta que Drive lo confirma, ninguna respuesta de Drive lo deshace antes (`apply_changes`), si lo rechazan vuelve y avisa, y el arranque lo retoma; solo para elementos editables que ya están en Drive | `a_batch_of_moves_does_not_stall_the_folders` (6,6 s antes, <2 s después), `move_returns_before_the_drive_answers`, `poll_does_not_undo_a_pending_move`, `a_second_move_while_pending_wins`, `refused_move_goes_back`, `a_passing_error_is_retried_not_undone`, `pending_move_resumes_after_a_restart`, `a_refusal_never_drops_a_newer_request`, `a_synchronous_path_waits_for_the_pending_move` (el camino que habla con Drive de inmediato, como el que avisa de exposición, espera la petición pendiente del mismo elemento; `a_move_with_a_warning_after_a_pending_move_is_not_undone` cubre la combinación, pero no el entrelazamiento) | una operación que el kernel hace con la carpeta bloqueada no puede esperar a la red; y lo que se muestra antes de confirmar debe estar en la base de datos, para sobrevivir a una caída |
| Revisión final de la 1.1: "Reanudar" en el aviso "guardado durante la pausa" deshacía la pausa por actividad sospechosa de la propia cuenta | los dos avisos usaban la misma clave `resume`, y esa clave llamaba a `resume()`, que limpia todos los motivos | la clave `allow-sync` es solo del aviso de actividad sospechosa; `resume` mantiene la sospecha | `resume_from_another_note_keeps_the_suspicious_pause` | una acción que deshace una protección tiene clave propia, nunca la genérica |
| `first_listing_of_a_photo_folder_has_the_thumbnails` falló 2 veces en 22 rondas de la suite del daemon (1.0.0) | el listado espera las miniaturas solo hasta `THUMB_WAIT` (1,5 s) y continúa sin ellas; con la máquina cargada, el plazo vencía y la prueba exigía las 6 guardadas | la prueba acepta las 6 guardadas o que el listado haya esperado todo el plazo; en ambos casos, ningún byte de foto descargado (1.1) | la propia prueba | una prueba de garantía con plazo comprueba el plazo, no solo el caso rápido |
| Una edición de contenido de un Documento Google le quitaba la extensión `.gdoc` al nombre local (y con la conversión activada la Réplica volvía a escribir el puntero sin extensión) | `merge` tomaba el `local_name` crudo de `item_from_remote`, y `resolve` solo recalculaba nombres cuando cambiaban el nombre remoto, la papelera o la carpeta | `merge` conserva `old.local_name` si no cambian el nombre remoto ni el tipo, y `resolve` recalcula los nombres de la carpeta también al cambiar el tipo | `google_doc_edit_keeps_its_local_pointer_name`, `mirror_converts_google_docs_and_removes_stale_pointers` | un nombre local derivado (extensión del puntero y desempate por carpeta) se conserva en toda edición que no cambie el nombre ni el tipo |
| El segundo guardado seguido en Preferencias podía no aplicarse (falló el e2e `docs_conversion_preference_is_saved_in_settings` en CI) | el aviso `preferences-changed` del primer guardado llamaba a `loadPrefs`, que sobrescribía `form.edited` con los valores leídos si la respuesta llegaba después de cambiar otro campo | `loadPrefs` no aplica el resultado si `pending()` ya tiene cambios | `docs_conversion_preference_is_saved_in_settings` | una respuesta asíncrona de lectura no puede borrar una edición empezada después del pedido |
| En el navegador de nube, un elemento renombrado en Drive (por ejemplo, un Documento Google recién creado) seguía con el nombre por defecto en Recientes y al pulsar Actualizar (reportado por el usuario) | Actualizar solo releía el banco local sin consultar cambios de Drive, y Recientes guardaba el nombre del momento de la creación u apertura | nueva llamada D-Bus `CloudRefresh` que ejecuta la consulta de cambios antes de listar; `CloudEntries` devuelve los metadatos actuales de los IDs recientes y la UI los mezcla por ID al abrir o actualizar | `cloud_refresh_reads_renamed_items_and_entries_updates_recent`, `cloud.model.test.js` y e2e `cloud_browser_navigates_filters_creates_and_deletes` | un nombre copiado a un almacén local (recientes) necesita reconciliarse con la fuente que cambia; y un botón "Actualizar" debe consultar la nube, no solo releer la última copia |
| En el navegador de nube, crear una carpeta, Documento, Hoja de cálculo o Presentación parecía no hacer nada (reportado por el usuario) | tras crear, solo se recargaba la lista y un aviso breve aparecía; el elemento nuevo podía quedar fuera de la vista y los documentos no se abrían | menú **Nuevo** en la cabecera; los documentos se abren en el navegador al crearse, la carpeta nueva queda destacada en la lista y todo lo creado o abierto se guarda en **Recientes** al inicio, persistente por cuenta y limpiado al enviar a la papelera | e2e `cloud_browser_navigates_filters_creates_and_deletes` (nuevo documento abierto, carpeta destacada y recientes sin el elemento eliminado) | una acción de creación debe llevar a la persona al resultado o dejarlo visible donde no desaparezca |

## Prueba manual con una cuenta real

Guion de la 0.1 en Nobara, con el Client ID del dueño del proyecto. **Situación: pendiente.**

1. [ ] `gdrive-desktop-linux login` y la carpeta `~/Google Drive` montada.
2. [ ] Abrir archivos en Dolphin (miniaturas y lectura bajo demanda).
3. [ ] Editar un documento en LibreOffice y guardar (guardar por rename).
4. [ ] Mover a la papelera desde Dolphin y comprobar la papelera de Drive.
5. [ ] `gdrive-desktop-linux pin` en una carpeta y comprobar lo disponible sin conexión.
6. [ ] Desconectar el cable de red, editar, volver a conectarlo y ver la subida.
7. [ ] Reiniciar la computadora y ver la cuenta reconectarse.

La carpeta de `rclone@GoogleDrive.service` (`~/GoogleDrive`) no entra en conflicto con `~/Google Drive`.

Guion de la 0.2 en Plasma (Nobara). **Situación: pendiente.**

1. [ ] `scripts/install-dev.sh` y "Google Drive" en el menú de aplicaciones.
2. [ ] Bandeja en el panel de Plasma: icono por estado, tooltip, menú y la animación al sincronizar.
3. [ ] Primer uso con el Client ID real: inicio de sesión en el navegador, "Generar vínculo" y la carpeta montada.
4. [ ] Acceso directo global de la búsqueda: KDE pide la confirmación y el acceso directo abre la búsqueda.
5. [ ] Notificaciones con acción (Lost and Found, subida cancelada) y "no mostrar de nuevo".
6. [ ] Preferencias: límite de ancho de banda, proxy, caché, inicio automático y Lugares de Dolphin.
7. [ ] Abrir una segunda bandeja: muestra la ventana principal y sale.
8. [ ] Servicio detenido: la bandeja muestra "Iniciar el servicio", y la ventana, el aviso.
9. [ ] Reiniciar la sesión: la bandeja vuelve sola (inicio automático).

Guion de la 0.3 en Plasma (Nobara). **Situación: pendiente.**

1. [ ] Abrir en Dolphin una carpeta de fotos nunca abierta: aparecen las miniaturas y la caché de
   contenido no crece (compruébelo en la tabla `ranges` del `metadata.db` de la cuenta, o en el tamaño de
   `content/`, antes y después). Cerrar sesión borra las miniaturas guardadas.
2. [ ] Comprobar los PNG guardados en `~/.cache/thumbnails/{normal,large,x-large}` (uno por
   tamaño, con fecha actual; `xx-large` no se guarda). El nombre es el MD5 de la URI `file://` del
   archivo en el montaje.
3. [ ] Buscar fallas de miniaturas en el journal:
   `journalctl --user -u gdrive-desktop-linuxd | grep -i miniatura`. Solo aparecen las de la limpieza al cerrar
   la sesión (`warn`): el servicio registra desde `info` hacia arriba, y las de listado,
   descarga y grabación son `debug`. Ningún mensaje puede mostrar el `thumbnailLink` completo
   (como máximo el host o el ID del archivo).
