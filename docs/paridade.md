# Matriz de paridad

Situación de cada elemento del catálogo de la [especificación](superpowers/specs/2026-10-25-gdrive-desktop-linux-design.md)
(sección 6) en el código, verificada de nuevo para la versión 1.0.0 (28/10/2026). La 1.0 sale cuando todos los elementos estén
**HECHO** o registrados en "Diferencias inevitables" en el README como riesgo aceptado.

Leyenda: **HECHO**, **PARCIAL** (existe, pero incompleto), **FALTA**.

| Secciones | HECHO | PARCIAL | FALTA |
|---|---|---|---|
| 6.1–6.6 (cuentas, carpeta, caché, sincronización, respaldo, Unidades compartidas) | 70 | 0 | 1 |
| 6.7–6.11 (ventana principal, bandeja, búsqueda, Preferencias, primer uso) | 79 | 0 | 1 |
| 6.12–6.17 (Dolphin, compartir y versiones, notificaciones, diagnóstico, políticas, MCP) | 72 | 0 | 2 |

Los tres elementos en FALTA (atajo global por KGlobalAccel, "Agregar a la réplica" y
"Preguntar a Gemini" en Dolphin) están en "Diferencias inevitables" en el README.

Los paquetes `.deb` y `.rpm` exigidos por la 1.0 ya salen en cada lanzamiento (`packaging/nfpm.yaml`,
`.github/workflows/release.yml`).

## Plan hasta la 1.0

| Versión | Entrega |
|---|---|
| 0.7 | Dolphin completo: iconos de estado, submenú completo (abrir en Docs/Hojas de cálculo/Presentaciones, copiar vínculo indicando el tipo de acceso), ventanas "Compartir" y "Administrar versiones", exclusión de Baloo ✅ |
| 0.8 | Varias cuentas (hasta 4), un montaje por cuenta, `DisableAddAccount`; Unidades compartidas en el montaje, "Administrar unidades compartidas" y crear unidad; "Agregar acceso directo" en el menú, eligiendo la ubicación ✅ |
| 0.9 | Respaldo de carpetas ("Mi computadora"), carpetas conectadas y "Computadoras", modo Réplica con cambio entre modos, dispositivos extraíbles ✅ (NAS queda como diferencia) |
| 0.10 | Diagnóstico, registro detallado y comentarios; notificaciones restantes y aviso de nueva versión; servidor MCP; políticas restantes; ransomware y recuperación de la base de datos ✅ |
| 0.11 | Últimos elementos de la ventana, de la bandeja y de las Preferencias; recorrido de bienvenida; límites de Drive con mensaje propio ✅ |
| 1.0 | Matriz completa verificada, "Diferencias inevitables" en el README ✅ |


Leyenda: HECHO, PARCIAL, FALTA. Rutas relativas a `crates/`. Resumen general: hasta 4 cuentas, cada una con su propio montaje (Mi unidad y Unidades compartidas); modo Transmisión o Réplica, carpetas de la computadora en "Computadoras" y respaldo de dispositivos.

### 6.1 Cuentas e inicio de sesión

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Inicio de sesión mediante el navegador (xdg-open), loopback, PKCE | HECHO | `gdl-drive/src/oauth.rs` (`LoginFlow::start`, PKCE S256, 127.0.0.1); `gdl-common/src/browser.rs` (xdg-open) |
| Tiempo límite de 5 min | HECHO | `daemon.rs` `LOGIN_TIMEOUT = 300 s`; `LoginError::Timeout` |
| Botón "Generar vínculo" | HECHO | `locales/pt-BR/ui.ftl` `onboarding-generate-link`; `oauth.rs` `auth_url` |
| Página de resultado propia | HECHO | `oauth.rs` `result_page` (login-success/login-failure) |
| Hasta 4 cuentas simultáneas | HECHO | `daemon/accounts.rs` (`MAX_ACCOUNTS = 4`), un montaje por cuenta (`<pasta> (<e-mail>)` a partir de la segunda); pruebas `second_account_mounts_beside_the_first`, `fifth_account_is_refused` |
| Agregar, alternar, reautenticar, desconectar una/todas | HECHO | `home/account.js` (lista de cuentas, cambiar, "Agregar otra cuenta", "Iniciar sesión de nuevo"), `more.js` "Desconectar todas las cuentas" (`LogoutAll`); pruebas `signing_in_again_resumes_the_queue`, `logout_of_one_keeps_the_other_mounted` |
| Errores con mensaje propio | HECHO | Timeout, Denied, sin refresh token, "Sin conexión", cuenta ya conectada, máximo alcanzado, otra cuenta en "iniciar sesión de nuevo", `DisableAddAccount`, organización que bloquea la app (`admin_policy_enforced`, `org_internal`) y cuenta desactivada (`onboarding-login-failed-*`); todo error llega a la pantalla mediante un motivo estable (`LoginError::reason`, prueba `login_errors_have_reasons`), nunca mediante el texto de Rust; vínculo para crear una cuenta de Google en el paso de inicio de sesión; "¿El inicio de sesión está tardando?" después de 60 s, con "Generar vínculo de nuevo" y los problemas comunes (`gdl-drive/src/oauth.rs`, `onboarding.js`) |
| Refresh token en Secret Service | HECHO | `gdl-drive/src/token_store.rs` (llavero del sistema) |
| Flujo de desconexión (conteo, 3 opciones, confirmación, aviso sin conexión, progreso) | HECHO | `ui/screens/home/disconnect.js` (finish/move/discard con checkbox de confirmación, `disconnect-offline-warning`, `disconnect-progress`); `daemon.rs:logout` |
| Política `AllowedAccountsPattern` | HECHO | `daemon.rs` `allowed()`; prueba en `dbus_tests.rs` |
| Política `DisableAddAccount` | HECHO | `begin_login` rechaza `add-account-disabled` con una cuenta conectada; el menú oculta "Agregar otra cuenta" (`can_add_account`); prueba `disable_add_account_keeps_only_the_first` |

### 6.2 Carpeta de Drive: Transmisión y Réplica

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Transmisión: montaje FUSE por cuenta | HECHO | `gdl-fs/src/fs.rs`, un montaje por cuenta (`engine_at` encuentra la cuenta por la ruta) |
| Ubicación predeterminada y `DefaultMountPoint`, aviso/alternativa si está ocupada | HECHO | `gdl-daemon/src/mount.rs` (`choose`), `daemon.rs` (`mount-moved`), prueba `busy_mount_point_falls_back_to_numbered_folder`; la carpeta de cada cuenta cambia en Preferencias › Google Drive (`SetMountPoint`, prueba `mount_point_per_account`) |
| Contenido del montaje | HECHO | `gdl-fs/src/layout.rs`: Mi unidad (fuera de ella en Réplica), Unidades compartidas (solo con alguna unidad, prueba `shared_drives_folder_only_when_there_are_drives`), Computadoras, papelera, Lost and Found, Subidas canceladas, `.shortcut-targets-by-id` |
| Nombres según el idioma / `DisableLocalizedVirtualFolders` | HECHO | Nombres mediante i18n (`Layout::new`); con la política, `daemon.rs` usa los nombres en inglés |
| "Ubicaciones" de Dolphin y favoritos GTK (`ShowMountPointInSidebar`) | HECHO | `gdl-daemon/src/desktop.rs` (`set_sidebar_place`, `set_gtk_bookmark`), `daemon.rs` `apply_sidebar` |
| Modo Réplica (carpeta real, inotify + changes.list) | HECHO | `gdl-folders` (comparación en tres vías, `watch.rs` con inotify y `ItemsChanged`), `daemon/mirror.rs`; documentos de Google como punteros y accesos directos como vínculos |
| Unidades compartidas siempre en Transmisión | HECHO | Las unidades quedan en el montaje (`Node::SharedDrives`); no hay modo Réplica para ellas |
| Cambio entre Réplica y Transmisión con salvaguardas | HECHO | `MirrorCheck` (tamaño, espacio libre, pendientes), `SetStream` se rechaza con subidas pendientes y manda la carpeta anterior a la papelera solo si se pide; pestaña Google Drive |
| Sin límite de 4 GB | HECHO | Sin límite en FUSE; subida reanudable (`uploads.rs`) |
| Documentos de Google como punteros, abrir en el navegador, copiar crea acceso directo + aviso | HECHO | `gdl-common/src/gdocs.rs`, `gdl-engine/src/gdocs.rs`, `gdl-cli open-pointer`, `notify-shortcut-*` |
| Conversión de Documentos de Google a Office/OpenDocument y vuelta al editar | HECHO (fork) | `DocsConversion` en Preferencias › Configuración (`gdl-common/src/config.rs`, `gdocs.rs` `Conversion`); `gdl-folders/src/sync.rs` (exportación/importación, revisión remota separada en `synced.remote_md5`, colisiones de nombre, conflicto binario y limpieza al cambiar de formato); `gdl-drive/src/client.rs` (`export_stream`, `upload_converted`); pruebas `folder_downloads_google_docs_as_office_and_uploads_edits_back`, `mirror_converts_google_docs_and_removes_stale_pointers`, `switching_conversion_format_keeps_local_edits_as_binary_copies`, `docs_conversion_preference_applies_live_to_running_folders` |
| Navegador de nube en la ventana (listar, filtrar, crear, abrir, copiar vínculo, compartir y eliminar) | HECHO (fork) | `gdl-ui/ui/screens/home/cloud.js`, `cloud-model.js`, `cloud.css`, `home.js` (vista lateral; raíz y filtro compactos en la cabecera, menú **Nuevo** con Documento/Hoja/Presentación y carpeta, **Recientes** persistente por cuenta que abre lo creado o usado, destaca la carpeta nueva y actualiza nombres al refrescar); `gdl-daemon/src/daemon/cloud.rs` y métodos D-Bus `CloudRoots/CloudList/CloudRefresh/CloudEntries/CloudCreate/CloudTrash/CloudOpen/CloudLink` (`gdl-ipc/src/lib.rs`, `gdl-daemon/src/dbus.rs`, `gdl-ui/src/bridge.rs`); pruebas `cloud_browser_lists_navigates_creates_and_trashes`, `cloud_browser_opens_and_links_shared_items_and_lists_drives`, `cloud_refresh_reads_renamed_items_and_entries_updates_recent`, e2e `cloud_browser_navigates_filters_creates_and_deletes` |
| Modo headless en servidor (`--headless` / `GDL_HEADLESS=1`) | HECHO (fork) | `gdl-daemon/src/main.rs` (opción y `FileTokenStore`), `gdl-drive/src/token_store.rs` (credenciales en archivo `0600`), `daemon.rs` (`Config::headless`, sin FUSE ni integraciones de escritorio), `gdl-daemon/src/daemon/mirror.rs` (Réplica recusada); CLI `folders/add-folder/remove-folder/set-folder-direction/preferences/set-preference` (`gdl-cli/src/main.rs`); pruebas `headless_account_syncs_folders_without_mounting`, `file_store_round_trips_and_keeps_the_file_private`, `headless_commands_parse` |
| Accesos directos de Drive como symlinks a `.shortcut-targets-by-id` | HECHO | `gdl-fs/src/fs.rs` (`FileType::Symlink`, `link_target`) |
| `/` como `∕` y duplicados con sufijo estable | HECHO | `gdl-common/src/names.rs` (`to_local`, `to_remote`, `dedupe`) |
| Eliminar manda a la papelera de Drive | HECHO | `gdl-fs/src/trash.rs`, `fs.rs` (`trash_item`); pruebas `unlink_moves_to_drive_trash_never_deletes` y, para volver, `restore_from_drive_trash_moves_it_back` |

### 6.3 Archivos bajo demanda, caché y sin conexión

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Metadatos de todo el Drive en SQLite por cuenta | HECHO | `gdl-store/src/lib.rs`, `schema.rs`, `gdl-engine/src/indexer.rs` |
| Lectura en bloques, tabla de intervalos, readahead secuencial | HECHO | `gdl-engine/src/cache.rs` (bloques de 1 MiB, ventanas de 8 a 64 MiB; pruebas `sequential_read_uses_growing_windows`, `random_seek_downloads_only_nearby_blocks`) |
| "Disponible sin conexión" en archivos/carpetas, se mantiene actualizado, "Solo en línea", estado mixto | HECHO | `gdl-engine/src/pins.rs` ("Solo en línea" libera el espacio al momento, sin tocar lo que está abierto o sin subida: `BlockCache::release`, prueba `unpin_keeps_dirty_and_open_content`); `offline.js` (`offline-state-mixed`) |
| Escrituras en caché + cola persistente, subidas reanudables | HECHO | `uploads.rs` (`recover_on_start`), `gdl-store`, `no_data_loss_tests.rs` |
| Caché: `ContentCachePath` con migración y progreso | HECHO | `engine.rs` (`open_moving`, `move_content` con porcentaje, prueba `cache_move_reports_progress`), `daemon.rs` `open_engine` (aviso `cache-moved` con el porcentaje); sin reiniciar (prueba `cache_moves_without_restart`) |
| Caché: `ContentCacheMaxKbytes` sin contar fijados/pendientes | HECHO | `cache.rs` prueba `eviction_respects_limit_and_skips_pinned_and_dirty` |
| Caché: `MinFreeDiskSpaceKBytes` (500 MB), deja de escribir y avisa | HECHO | `config.rs` (512000 KB), `cache.rs` `check_disk`, `notify-disk-low` |
| Caché: eliminación por uso menos reciente | HECHO | `cache.rs` `evict_if_needed`, `store.touch_access` |
| Pantalla de archivos sin conexión / almacenamiento | HECHO | `ui/screens/offline.js` (barra segmentada, breadcrumb, quitar, Limpiar caché, Limpiar sin conexión, acceso directo a la configuración). Uso "por cuenta" = cuenta única |
| Visor de almacenamiento de Drive | HECHO | Sección **Almacenamiento** de Preferencias (`ui/screens/storage.js` + `storage/model.js`): barra de cuota con Drive, papelera, otros servicios Google y libre (`storage_overview`), lista de la papelera con restaurar, eliminar permanentemente y vaciar (`trash_list`, `trash_restore`, `trash_delete`, `empty_trash`), confirmación con código aleatorio de 4 dígitos para las acciones irreversibles, archivos más pesados (`storage_heavy`) con vista previa por miniatura remota sin descargar el contenido (`storage_preview`) y acciones para abrir en Drive o mover a la papelera. La papelera de unidades compartidas se administra aparte en la web. Pruebas de Drive, D-Bus, modelo JS y e2e `storage_section_shows_quota_trash_and_preview` |
| Sin internet: accede a caché/fijados, EIO claro, notificación "Sin conexión", ediciones en cola | HECHO | `cache.rs` prueba `offline_with_missing_block_is_offline_error_but_cached_block_still_reads`; `notify-offline-*` |
| Pausar y reanudar (bandeja y ventana) | HECHO | `engine.rs set_paused`, `tray-pause`/`action-pause` |
| Pausar en conexión limitada (NetworkManager) | HECHO | `gdl-daemon/src/metered.rs`, `daemon.rs` `watch_metered` |
| Guardar con sincronización pausada pregunta si se quiere reanudar | HECHO | `notify-paused-*` con acción "Reanudar", que reanuda toda la app (`run_action`, prueba `resume_from_notification_resumes_all_accounts`) |

### 6.4 Sincronización, conflictos y recuperación

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Envío/recepción automáticos, progreso por elemento | HECHO | `gdl-engine/src/activity.rs` (`ActivityState`: cola, pausado, subiendo %, subido, cancelando, cancelado, descargando, papelera, restaurando); con la sincronización pausada, la cola aparece como "pausado" |
| Cancelar subida, aviso "terminó antes", carpeta "subidas canceladas" | HECHO | `uploads.rs CancelOutcome` (Canceled/TooLate/InUse), `kept.rs` |
| Detección de conflicto por revisión base | HECHO | `schema.rs`, `changes.rs` (prueba `remote_edit_over_dirty_item_marks_conflict`) |
| Transmisión: nube en la ruta original, edición en Lost and Found, notificación con "Ver archivos" y "Mover todo a…" | HECHO | `uploads.rs`, `notify.rs` (`OPEN_LOST_FOUND` y `MOVE_LOST_FOUND`); "Mover todo a…" pide la carpeta en la ventana y llama a `MoveLostAndFound` (`gdl-daemon/src/daemon/lost_found.rs`), sin sobrescribir nada, ni dentro del montaje o de las carpetas de la app (pruebas `move_lost_found_refuses_inside_the_mount`, `move_lost_found_refuses_mount_behind_a_link`, `move_lost_found_reports_a_partial_move`) |
| Envío imposible (sin permiso, etc.) va a Lost and Found | HECHO | prueba `permission_denied_goes_to_lost_and_found` |
| Eliminado en la nube con edición pendiente: no se recrea, Lost and Found | HECHO | prueba `remote_delete_during_pending_edit_goes_to_lost_and_found_and_is_not_recreated` |
| Réplica: dos versiones lado a lado con sufijo de conflicto | HECHO | `gdl-folders/src/decide.rs` (` (conflito AAAA-MM-DD HHhMM)`), prueba `both_edited_keeps_both_versions_everywhere` |
| Recuperar archivos no sincronizados | HECHO | `uploads.rs` `recover_on_start`; Lost and Found y pendientes copiables en el cierre de sesión `--move` |
| Recuperación automática tras fallo de la base de datos local | HECHO | `gdl-store/src/salvage.rs` (`quick_check` al abrir), `gdl-engine/src/recovery.rs`; prueba `corrupt_database_keeps_pending_content` |
| Detección de ransomware (entropía, pausa, aviso con 3 opciones) | HECHO | `gdl-engine/src/ransomware.rs` (entropía > 7,6, 20 en 60 s, formatos comprimidos excluidos), pausa propia y aviso con las 3 opciones; renombrar a extensión de cifrado (`.locked`…) cuenta en el mismo detector; pruebas `twenty_encrypted_files_pause`, `compressed_formats_do_not_count`, `mass_rename_to_encrypted_pauses` |
| Límites de Drive en mensajes claros | HECHO | Cuota llena, límite diario de subida, límite de descarga, carpeta con más de 100 niveles, carpeta o unidad compartida en el límite de 500 mil elementos y sin permiso tienen categoría y texto (`gdl-engine/src/errors.rs`, `gdl-drive/src/client.rs`) |
| Lista de errores: categorías, paginación, acciones por elemento | HECHO | `ui/screens/errors.js` + `errors/model.js` (10 por página, Abrir carpeta, Reintentar) |
| Lista de errores: aviso de errores en otra cuenta + cambiar de cuenta | HECHO | `AccountSummary.errors`; la lista de errores muestra "Hay N errores en <e-mail>" para cada otra cuenta, con "Cambiar de cuenta" (`errors.js`) |

### 6.5 Respaldo de carpetas de la computadora y dispositivos

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Pestaña "Mi computadora": agregar carpeta | HECHO | `ui/screens/preferences.js` `computerTab`, `AddLocalFolder` |
| Configurador por carpeta (cuenta, destino, tamaño, conteo) | HECHO | `addFolder` + `CheckLocalFolder` (rechazos con texto propio) |
| Detener la sincronización con confirmación | HECHO | `folder-actions.js` `stopFolder`; los archivos quedan en ambos lados |
| Subcarpetas excluidas de la sincronización (`ExcludedFolders`) | HECHO | `gdl-common/src/config.rs`, `gdl-folders/src/sync.rs` (`is_excluded`, barrido y papelera de Drive), `daemon/folders.rs`, `preferences.js`, `home/folders.js`; pruebas `excluded_folder_*` |
| Protección ante borrados locales de herramientas de IA: ventana de gracia, conservar en Drive, pausar/reanudar y aviso con opciones | HECHO (fork) | `gdl-store/src/folders.rs` (`DeletePolicy`, `StopReason::Paused`, migración), `gdl-folders/src/sync.rs` (ventana de gracia con `pending_deletes`, política `keep` y estado `paused`), `guard::is_mass_delete` y `notify::for_folder`; `gdl-daemon` (`set_folder_delete_policy`, `pause_folder`, `resume_folder`), `gdl-ipc`, `bridge.rs`, `folder-actions.js`; pruebas `local_delete_waits_grace_and_recreated_path_updates_same_item`, `local_delete_goes_to_drive_trash_after_grace`, `grace_timer_trashes_after_deadline_without_other_events`, `confirmed_mass_delete_is_not_delayed_again_by_grace`, `keep_policy_never_trashes_remote_on_local_delete`, `paused_pair_does_not_sync_or_trash`, `folder_delete_policy_and_pause_are_applied` |
| Fusionar con carpeta existente | HECHO | `AddLocalFolder(merge)` con la carpeta del mismo nombre en "Computadoras/<esta computadora>" |
| Carpetas XDG sugeridas | HECHO | Paso de carpetas del primer uso, con el tamaño de cada una |
| Carpetas conectadas bidireccionales (destino "Computadoras") | HECHO | `daemon/folders.rs`, carpetas de apoyo encontradas por `appProperties`; "Computadoras" en el montaje |
| Avisos: carpeta desapareció/movida/sin permiso | HECHO | `notify::for_folder` (y eliminación masiva pidiendo confirmación), "Elegir nueva ubicación" |
| Prohibir anidar carpetas sincronizadas | HECHO | `gdl-folders/src/guard.rs` (`overlap`, rechazos `nested`/`contains`) |
| Dispositivos extraíbles mediante UDisks2 (notificación, recordar, ignorados, respaldo único, "quitar de forma segura") | HECHO | `gdl-daemon/src/devices.rs` y `daemon/devices.rs` (`Devices`, `BackupDevice`, `IgnoreDevice`, `ForgetDevice`); el aviso tiene "Hacer respaldo", "Hacer respaldo siempre" e "Ignorar este dispositivo" (`DEVICE_ALWAYS`, `DEVICE_IGNORE`) |
| `DisableExternalMediaSync` y preferencia "preguntar sobre dispositivos" | HECHO | `devices_refused`, `PromptToBackupDevices` en la pestaña "Mi computadora" |
| Recursos compartidos de red (NAS), respaldo cada 6 h | HECHO | `guard::check_folder` acepta y marca `network`; `FolderSync` compara sin inotify cada `Timing::network` (6 h), con Solo subir por defecto en el configurador; la Réplica sigue rechazando red (`mirror_place`). Pruebas `network_volume_is_accepted_and_flagged` y `network_folder_uses_periodic_compare_without_inotify` |
| `DisableMirroredMyDrive` y `DisableMirroredFolders` | HECHO | `mirror_refused`, `folders_refused` (pares guardados no se ejecutan con la política) |

### 6.6 Unidades compartidas, "Compartidos conmigo" y accesos directos

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Unidades compartidas aparecen en el montaje | HECHO | `layout.rs` (`Unidades compartidas/<nombre>`), `client.rs` (`supportsAllDrives`, `drives`); los nombres repetidos reciben el final del id (`drive_dir_names`); pruebas `shared_drive_folder_lists_enabled_drives`, `same_named_drives_get_distinct_folders` |
| Pantalla "Administrar unidades compartidas" (activar/desactivar, guardar/cancelar) | HECHO | `ui/screens/shared-drives.js`, pestaña dentro de `drives` en Preferencias y menú en la carpeta "Unidades compartidas"; desactivar con subida pendiente se rechaza; e2e `shared_drives_screen_saves_and_creates` |
| Aviso de unidad con alta actividad | HECHO | Más de 1 000 cambios en una consulta activan el aviso `busy-shared-drive`, como máximo una vez al día por unidad (`gdl-engine/src/changes.rs`); familia que se puede desactivar |
| Crear unidad compartida (pantalla y menú contextual, nombre único) | HECHO | `CreateSharedDrive` (nombre único con " (2)"), "Nueva unidad compartida" en la pantalla y en el menú de la carpeta "Unidades compartidas"; prueba `new_drive_names_are_unique` |
| "Compartidos conmigo": lista con fecha | HECHO | `ipc SharedItem.shared_ms`, `ui/screens/home/shared.js`, `gdl-engine/src/search.rs` |
| "Agregar acceso directo" en la ubicación elegida | HECHO | Pantalla `shortcut.js` (Mi unidad y unidades que aceptan elementos, descendiendo por las carpetas), abierta desde el menú y desde "Compartidos conmigo"; prueba `shortcut_goes_to_the_chosen_folder`, e2e `shortcut_screen_picks_a_folder` |
| "Abrir en la web" | HECHO | `home/shared.js` (`open_item` target `web`) |
| Avisos al mover entre Unidades compartidas/carpetas compartidas (con "no mostrar de nuevo") | HECHO | `moved-to-shared-drive` y `moved-to-shared-folder` (carpeta de Mi unidad que es de otra persona, por `ownedByMe`), y `moved-out-of-shared-drive` (salió de una unidad compartida), todos desactivables (`gdl-engine/src/ops.rs` `move_item`, pruebas `move_under_someone_elses_folder_warns`, `move_between_same_owner_folders_is_quiet`, `move_out_of_shared_drive_warns`). Variante: el aviso aparece después de mover, porque el montaje no tiene forma de preguntar antes |
| Mover carpeta de Mi unidad a unidad compartida: no compatible y orienta a la web | HECHO | `Engine::move_item` (`FolderCrossDrive` → `EPERM`) y aviso `folder-move-unsupported`; prueba `moving_a_folder_into_a_shared_drive_is_refused` |


Frontend: `crates/gdl-ui/ui/` (JS puro). Bandeja: `crates/gdl-tray/src/{model,main,hotkey}.rs`. Textos: `locales/*/{main,ui}.ftl`.

### 6.7 Ventana principal

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Encabezado: estado (completada, incompleta/error, sincronizando N + tiempo restante, sin internet, almacenamiento lleno) | HECHO | `home/model.js` `headerFor` (TITLES, `header-remaining`, `-error-detail`, `-offline-detail`, `-quota-detail`) |
| "Última sincronización hace…" | HECHO | `home/model.js` `lastSync` |
| Botón Pausar/Reanudar | HECHO | `home.js` `togglePause`; iconos `pause`/`play_arrow` con `aria-label` y arco animado `.syncing` en `home.css` |
| Campo "Buscar en Google Drive" | HECHO | `home.js` + `home/inline-search.js` (lista desplegable en la misma ventana; `search` sigue siendo la búsqueda rápida flotante de la bandeja) |
| Menú de la cuenta: foto + uso de almacenamiento | HECHO | `home/account.js` `accountMenu` (avatar, nombre, correo, uso/total) |
| Agregar cuenta / cambiar de cuenta | HECHO | `home/account.js` (lista con foto, correo y estado; cambiar; agregar); e2e `account_menu_switches_and_adds_accounts` |
| Desconectar | HECHO | `home/disconnect.js` (con opciones para las pendientes; "Terminar de sincronizar" solo dice que desconectó después de la última subida, prueba e2e `disconnect_after_sync_reports_when_done`) |
| Administrar almacenamiento, Privacidad, Términos | HECHO | `account.js` y la tarjeta de cuota llena de `home/start.js` abren `preferences:storage` (**Preferencias › Almacenamiento**); Privacidad y Términos siguen con `openLink('privacy'/'terms')` |
| Inicio: tarjeta Necesita atención | HECHO | `home/start.js` `attention` |
| Inicio: Archivos sin conexión, Compartidos conmigo, Gemini | HECHO | `home/start.js` `render`; las tarjetas abren la sección correspondiente de Preferencias |
| Inicio: Unidades compartidas | HECHO | Tarjeta de Unidades compartidas en Inicio (`home/model.js` `drivesCard`) |
| Inicio: Carpetas conectadas | HECHO | Tarjeta "Carpetas conectadas" (`foldersCard`) |
| Actividad e Historial fusionados: estado de la cola, filtros Todo/Sincronizados/Eliminados, lista única paginada y ordenable | HECHO | `home/activity.js`, `home/model.js` `activityRows`/`filterActivity`, `open_history_folder` en el servicio |
| Actividad: menú por fila (abrir en el gestor, abrir en la web, copiar vínculo, cancelar subida) | HECHO | `activity.js` `rowMenu` |
| Actividad: "Compartir" (solo después de la subida) | HECHO | `rowActions` en el menú de la fila: "Compartir" solo en un elemento que ya está en Drive |
| Historial: últimos 50 sincronizados y últimos 50 eliminados con icono de tipo de archivo | HECHO | `gdl-store/src/history.rs` (`sync_history`), `gdl-folders/src/sync.rs`, `gdl-engine/src/activity.rs`; fusionado en `home/activity.js` |
| Primera lectura del Drive con estado y elementos leídos | HECHO | `Status::indexing/indexed`, `gdl-engine/src/indexer.rs` (`initial_index_with_progress`), `daemon.rs` (`mount_account`), bandeja, primer uso y CLI; prueba `first_index_shows_account_and_items_read` |
| Exclusiones elegidas antes de la primera sincronización | HECHO | `onboarding.js` paso Carpetas de la computadora: guarda `ExcludedFolders` antes de `add_local_folder` |
| Vista Carpetas conectadas | HECHO | Vista con las filas de `folderRows` y el mismo menú de Preferencias |
| Vista Archivos sin conexión | HECHO | sección `offline` de Preferencias (`screens/offline.js`) |
| Vista Compartidos conmigo | HECHO | sección `shared` de Preferencias (`home/shared.js`) |
| Vista Unidades compartidas | HECHO | sección `drives` de Preferencias con dos pestañas: lista (`home/drives.js`, abrir la carpeta o en la web) y "Administrar unidades compartidas" (`shared-drives.js`) |
| Notificaciones con contador de no leídas | HECHO | `home/notifications.js`, `home.js` `setUnread` / `updateBadge` |
| Vínculos rápidos (Drive web, FAQ, ayuda sin conexión) | HECHO | al final de la sección `about` de Preferencias (`screens/about.js`) |
| Más opciones: Preferencias, Acerca de, Salir, comentarios, diagnóstico, registro detallado y restablecimientos | HECHO | `home/more.js` `moreMenu`; lo que ya vive en Preferencias (offline, errores, notificaciones, unidades compartidas, desconectar) ya no se repite en el menú; pulsarlo dos veces cierra el menú (`components.js` `popupMenu`) |
| Más opciones: Enviar comentarios | HECHO | `more.js` → pantalla `feedback` |
| Más opciones: registro detallado activar/desactivar | HECHO | `more.js` `verbose` (`set_verbose_logging`) |
| Más opciones: generar información de diagnóstico | HECHO | `more.js` `diagnostics` (`generate_diagnostics`) |
| Más opciones: Restablecer preferencias | HECHO | `more.js` `reset` -> `reset_preferences` |
| Más opciones: Desconectar todas las cuentas | HECHO | `more.js` `disconnect-all` → `logout_all`, con el flujo de desconexión |
| Más opciones: Salir con confirmación si se está sincronizando | HECHO | `more.js` `quit` |
| Extra (fuera de la especificación): preferencias de notificación | HECHO | `more.js` + `notification-settings.js` |
| Atajo de teclado que enfoca el panel de estado | HECHO | `home.js` `wire`: Ctrl+Shift+Alt+G -> `ui.header.focus()` |

### 6.8 Ícono en la bandeja

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| StatusNotifierItem mediante ksni | HECHO | `gdl-tray/src/main.rs` (impl `ksni::Tray`) |
| Iconos: sincronizado, sincronizando (animado), error, pausado, sin internet, sin inicio de sesión | HECHO | `tray/model.rs` `SYNC_ICONS`/`STILL_ICONS`; SVG `assets/icons/hicolor/scalable/status/gdl-*.svg`; `animated()`/`icon_at` |
| Tooltips: Todo sincronizado, Sincronizando N, Sin internet (N), Pausado (N), Almacenamiento lleno, No inició sesión | HECHO | `model.rs` `from_status`; `main.ftl` tray-* |
| Tooltip "Conectado con N cuentas" | HECHO | `tray/model.rs` (`status.accounts.len() > 1`) |
| Clic izquierdo abre la ventana principal | HECHO | `model.rs` `click: Action::Open("home")` (sin inicio de sesión: onboarding) |
| Menú derecho: Abrir carpeta, Abrir en el navegador, Buscar, Pausar/Reanudar | HECHO | `model.rs` `items` |
| Menú derecho: Archivos sin conexión, Lista de errores (conteo), Preferencias, Acerca de, Salir | HECHO | `model.rs` `items`; con algo pendiente, Salir pasa por la confirmación de la ventana (`home:quit`, prueba `quit_goes_through_the_window`) |
| Menú derecho: Enviar comentarios, diagnóstico | HECHO | `model.rs` `tray-feedback`, `Action::GenerateDiagnostics` |
| Menú derecho: Administrar unidades compartidas, registro detallado, Restablecer preferencias, Desconectar todas | HECHO | `gdl-tray/src/model.rs`: los cuatro elementos; los que piden confirmación abren la ventana (`home:reset-preferences`, `home:disconnect-all`) |

### 6.9 Búsqueda rápida

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Ventana flotante | HECHO | `gdl-ui/src/screens.rs` (`search`, `floating: true`) |
| Atajo global Ctrl+Alt+G configurable mediante el portal XDG GlobalShortcuts | HECHO | `gdl-tray/src/hotkey.rs` (`ashpd` GlobalShortcuts, `parse_trigger`), `main.rs` `keep_search_hotkey`; predeterminado `Ctrl+Alt+G`; configurable en Preferencias (`SearchHotKey`) |
| Alternativa KGlobalAccel | FALTA | Ninguna ocurrencia de KGlobalAccel en el código |
| Búsqueda por nombre (base de datos local) y contenido (Drive API `fullText`), sin red solo nombres | HECHO | `gdl-engine/src/search.rs` `search` (`search_names` + `client.search`, tiempo límite, recurre a la base de datos) |
| Resultados con icono, nombre y ruta | HECHO | `ui/screens/search.js` `draw`, `search/model.js` `iconFor`/`folderOf` |
| Sugerencias recientes con el campo vacío | HECHO | `search.js` `ask` -> `recent_items`; `search-recent` |
| Mensaje "Ningún elemento coincide con…" | HECHO | `search.js` `search-none` |
| Abrir resultado desde el montaje (archivo o carpeta) | HECHO | `search.js` `open` -> `open_item target:'file'` |
| "En la cuenta seleccionada" | HECHO | `api.call` lleva la cuenta mostrada (`state.js` `currentAccount`) |

### 6.10 Preferencias

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Dos pestañas "Mi computadora" y "Google Drive" | HECHO | `preferences.js`: dos pestañas y el engrane, que abre la configuración avanzada con "Volver" |
| Pestaña "Mi computadora" (sección 6.5: carpetas de la computadora) | HECHO | `computerTab`: carpetas y dispositivos |
| Pestaña Drive: modo Transmisión | HECHO | `driveTab` |
| Pestaña Drive: modo Réplica | HECHO | `driveTab` `toMirror`/`toStream` (el cambio aplica al confirmar el diálogo) |
| Pestaña Drive: ubicación de la carpeta de Mi unidad y abrir carpeta | HECHO | `driveTab` (`form.mount`, `api.openMount`, "Cambiar" para la cuenta mostrada con `changeMount` → `SetMountPoint`); el predeterminado de la primera cuenta sigue en `DefaultMountPoint` (`settingsPage`) |
| Pie: Cambios pendientes, Cancelar, Guardar | HECHO | `draw`/`updateFooter`/`save`/`cancel` |
| Aviso "requiere reiniciar" + "Reiniciar ahora" | HECHO | `ui.banner`, `api.call('restart')` |
| Ubicación de la transmisión + mostrar en Lugares del administrador de archivos | HECHO | `DefaultMountPoint`, `ShowMountPointInSidebar` |
| Carpeta de caché (Cambiar/Restablecer) + límite (1 hasta máximo) | HECHO | `folder('ContentCachePath')` (aplica al guardar, sin reiniciar), `cacheLimit` (máx. = caché + libre) |
| Ver almacenamiento de la caché | HECHO | botón `pref-cache-storage` -> pantalla `offline` |
| Sección Almacenamiento (cuota, papelera y archivos más pesados) | HECHO | `ui/screens/storage.js` y `storage/model.js`; D-Bus `StorageOverview`, `TrashList`, `TrashRestore`, `TrashDelete`, `EmptyTrash`, `StorageHeavy` y `StoragePreview` (`gdl-ipc`, `gdl-daemon/src/daemon/storage.rs`); confirmaciones con código aleatorio de 4 dígitos; vista previa por `thumbnailLink` sin descargar el archivo |
| Iniciar al iniciar sesión | HECHO | `AutoStartOnLogin` |
| Proxy automático / directo / manual | HECHO | `proxy()`, `proxyMode`/`proxyPatch` |
| Límites de ancho de banda de descarga/subida KB/s | HECHO | `limit('BandwidthRxKBPS'/'BandwidthTxKBPS')` |
| Atajo de búsqueda | HECHO | `hotkey()` (`SearchHotKey`) |
| Informe automático de errores (desactivado de forma predeterminada) | HECHO | casilla `AutomaticErrorReporting` |
| Preguntar sobre respaldo de dispositivos + lista de ignorados | HECHO | Pestaña "Mi computadora": `PromptToBackupDevices` y la lista con "Ignorar" y "Quitar" |
| Pausar en conexión limitada | HECHO | `PauseSyncingOnMeteredConnection`; `daemon/src/metered.rs` |
| Tema (sistema o claro) | HECHO | `theme()` (`UITheme`) |
| Desconectar la cuenta | HECHO | `settingsTab` sección `pref-account` |
| Elementos bloqueados por política "Administrado por el administrador" | HECHO | `row()` (fieldset disabled + `pref-managed`), `fromPrefs` `managed` |
| Recorrido de bienvenida opcional | HECHO | `ui/tour/`: recorrido de la ventana principal, ofrecido al final del primer uso y en Preferencias > Otros |

### 6.11 Primer uso

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Pasos en lista vertical | HECHO | `onboarding.js` `draw` (`ol.steps`) |
| 1. Iniciar sesión / crear cuenta | HECHO | pasos `setup` (guía de cliente OAuth) y `sign-in` |
| 2. Esperando inicio de sesión con "Generar vínculo" | HECHO | paso `waiting`, botón `onboarding-generate-link` |
| 3. Presentación | HECHO | paso `intro` |
| 4. "Ve tus archivos en Dolphin" con botón abrir | HECHO | paso `files` (`api.openMount`) |
| 5. Elegir carpetas para sincronizar (sugerencias y tamaño) | HECHO | Paso `folders` del primer uso |
| 6. Resumen | HECHO | Paso Resumen del primer uso (`summaryRows`): cuenta, modo, carpeta y carpetas elegidas |
| 7. Cómo hacer disponible sin conexión | HECHO | paso `offline` |
| Botones Omitir, Volver, Continuar | HECHO | `footer`, `actions` en `onboarding/model.js` |
| Política `DisableOnboardingDialog` | HECHO | `gdl-common/src/config.rs`; `onboarding.js` `loginOnly`; `stepsFor` |


Leyenda: HECHO / PARCIAL / FALTA. Rutas relativas a la raíz del repositorio.

### 6.12 Integración con el gestor de archivos

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Iconos de estado (KOverlayIconPlugin) | HECHO | `integrations/dolphin/gdriveoverlay.cpp` (emblemas `gdl-emblem-{cloud,cached,offline,syncing,conflict,error}` (`cached` = archivo completo en la caché sin estar fijado) mediante el xattr `user.gdl.state`, actualizados por la señal D-Bus `StatesChanged`; `error` cuando el elemento está en la lista de errores, pruebas `failed_upload_shows_error_state` y `error_state_clears_after_retry`). Nautilus, Nemo y Caja muestran los mismos emblemas de los archivos del montaje con la extensión GTK (`InfoProvider` y `user.gdl.state`); Thunar y COSMIC no tienen esa interfaz. |
| Abrir con Drive web | HECHO | `Action::OpenWeb` (`gdl-daemon/src/menu.rs`). |
| Abrir con Docs / Hojas de cálculo / Presentaciones | HECHO | `Action::OpenDocs/OpenSheets/OpenSlides` para archivos de Office (`menu.rs`, `gdl-engine/src/gdocs.rs` `OfficeEditor`). |
| Compartir | HECHO | `Action::Share` abre la ventana `share:<id>` (`ui/screens/share.js`). |
| Copiar vínculo (con aviso público/dominio/restringido) | HECHO | `Action::CopyLink` + `notify_link_copied` (`daemon/sharing.rs`, textos `notify-link-*`). |
| Acceso sin conexión / Solo en línea (marca mixta) | HECHO | `menu.rs` (`Offline::Mixed`, rótulo `menu-offline-mixed`), plugin Dolphin `gdrivemenu.cpp` (casilla marcada solo si todo está sin conexión) y extensión GTK (`MARKS`, prueba `test_partly_offline_is_marked_with_a_dash`). |
| Agregar acceso directo a Google Drive | HECHO | `menu.rs` `Action::AddShortcut` (elementos que no son accesos directos) abre la pantalla `shortcut` |
| Administrar versiones | HECHO | `Action::Versions` abre la ventana `versions:<id>` (solo archivos con versiones), que indica cuando no hay versiones o la lista no cargó, con "Reintentar" (`versions.js` `versionsNote`, `drawFailed`). |
| Ver papelera | HECHO | `Action::Trash` (`menu.rs`). |
| Actualizar carpeta | HECHO | `Action::Refresh`. |
| Enviar o sincronizar esta carpeta (fuera del montaje) | HECHO | `Action::SyncFolder` abre el configurador; emblemas en las carpetas sincronizadas (`FolderStates`), con `error` en el archivo que falló en la última comparación (`FolderSync::has_failed`, prueba `folder_states_show_errors_inside_a_pair`). |
| Agregar carpeta a exclusiones desde el menú contextual | HECHO | `Action::ExcludeFolder` en `menu.rs` y `daemon.rs` (`exclusion_candidate`), visible en una subcarpeta de una carpeta sincronizada; prueba `menu_excludes_a_folder_inside_a_synced_pair`. |
| Agregar a la réplica de la cuenta 1–4 | FALTA | Sirve a la Réplica de carpetas elegidas, que no existe en Linux; registrado en "Diferencias inevitables". |
| Administrar / Crear unidad compartida | HECHO | `menu.rs` `NewSharedDrive`/`ManageSharedDrives` en la carpeta "Unidades compartidas" |
| Crear nuevo documento, hoja de cálculo, presentación | HECHO | `Action::NewDocument/NewSpreadsheet/NewPresentation` (`menu.rs`). |
| Preguntar a Gemini (web) | FALTA | Ninguna acción en el menú (solo tarjeta Gemini en la ventana principal). |
| Miniaturas sin descargar (thumbnailLink) | HECHO | `crates/gdl-engine/src/thumbs/{seeder,freedesktop}.rs` (alimenta la caché freedesktop con el `thumbnailLink`; no es un thumbnailer KIO propio). |
| Excluir montajes de Baloo en el primer uso | HECHO | `desktop.rs` `set_baloo_exclusion` (en cada montaje, en una sesión KDE; se revierte al desinstalar). |
| Otros gestores: acciones básicas y emblemas en GTK | HECHO | `integrations/gtk/gdrive_desktop_linux_menu.py` (Nautilus/Nemo/Caja/Thunar; emblemas en Nautilus/Nemo/Caja), `crates/gdl-daemon/src/cosmic.rs`. |

### 6.13 Compartir, versiones, papelera y creación

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Ventana "Compartir": agregar personas con rol y mensaje | HECHO | `ui/screens/share.js`, D-Bus `share_add`/`share_set_role`, `gdl-drive/src/client/sharing.rs`. |
| Ventana "Compartir": acceso general (restringido/dominio/vínculo) | HECHO | `share_set_general` → `Engine::set_general_access` (el cambio quita los de otro tipo). |
| Ventana "Compartir": copiar vínculo | HECHO | Desde el menú (`CopyLink`) y desde el botón de la ventana. |
| Abrir la ventana mediante MCP (corregir permiso de un correo) | HECHO | `open_acl_dialog` → D-Bus `OpenShare` abre la ventana Compartir con el correo ingresado; prueba `acl_dialog_only_opens`. |
| Administrar versiones (descargar, restaurar, conservar siempre; mensajes) | HECHO | `ui/screens/versions.js`, D-Bus `version_download/restore/keep`, `gdl-engine/src/sharing.rs` (restaurar se convierte en una edición local que se sube como versión nueva). |
| Papelera: carpeta de solo lectura + Restaurar | HECHO (variante) | Papelera KIO `.Trash-<uid>` en el montaje (`gdl-fs/src/trash.rs`); restaurar = `engine.untrash` (`gdl-fs/src/write.rs` `restore`); la `.Papelera de Drive` del montaje queda de solo lectura y se restaura arrastrando el elemento a una carpeta de Drive (pruebas `restore_from_drive_trash_moves_it_back`, `restore_from_drive_trash_numbers_clashes`, `drive_trash_stays_read_only`); 30 días quedan a cargo de Drive. No hay un botón "Restaurar" propio: restaurar es arrastrar, como en el gestor de archivos. |
| Crear Docs/Hojas de cálculo/Presentaciones en la carpeta y abrir en el navegador | HECHO | `menu.rs` (`NEW_FILES`) + `MenuAction`; `menu_action` en `gdl-cli/src/menu_action.rs`. |

### 6.14 Notificaciones

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Notificaciones del sistema con acciones + lista en la ventana | HECHO | `gdl-daemon/src/notify.rs` (`Notifier`, `org.freedesktop.Notifications`), D-Bus `Notifications/InvokeNotificationAction` (`dbus.rs`), pantalla en `ui/screens/home/notifications.js`. |
| Errores fatales y de cuenta | HECHO | `Offline`, `UploadFailed`, inicio de sesión expirado (`NeedsSignIn`, con "Iniciar sesión") y cuenta bloqueada por la organización (`AccountDisabled`, 403 `domainPolicy`). |
| Almacenamiento y cuota | HECHO | `QuotaFull`, `DiskLow`, `QuotaAlmostFull` (90 % y 95 %, `gdl-engine/src/health.rs`) y `LocalDiskFull` (`ENOSPC` al escribir). |
| Sincronización y carpetas | HECHO | `LostAndFound`, `SavedWhilePaused`, `UploadCanceled`, `CopiedAsShortcut`, carpetas conectadas, eliminación masiva, `ItemsRecovered`, `UploadsStuck` (3 días) y elementos movidos a la papelera (`notify::items_trashed`). |
| Permisos y movimientos | HECHO | `NoPermission` (crear, mover, renombrar, eliminar; el montaje responde `EACCES`), unidad compartida con mucha actividad y mover a carpeta de otra persona |
| Dispositivos (¿respaldo?, quitar de forma segura, respaldo completado/error) | HECHO | `notify::device_ask`/`device_done` (un aviso por dispositivo, con "Hacer respaldo siempre" e "Ignorar" en el propio aviso, prueba `device_notice_offers_always_and_ignore`). |
| "Nueva versión de la app" (lanzamientos de GitHub) | HECHO | `gdl-daemon/src/updates.rs`, `daemon/releases.rs` (1 min después del inicio y cada 24 h; cada versión avisa una vez). |
| "No mostrar de nuevo" + pantalla Preferencias de notificación | HECHO | `dbus.rs` (`NotificationSettings`), `ui/screens/notification-settings.js`; el botón "No mostrar de nuevo" va en el propio aviso y en la lista de la ventana (`notify.rs` `MUTE`, prueba `mute_action_turns_the_kind_off`). |

### 6.15 Diagnóstico, comentarios y Acerca de

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Registro detallado activar/desactivar | HECHO | `gdl-daemon/src/logging.rs` (archivo rotativo 5 × 10 MB; detallado por 24 h), D-Bus `SetVerboseLogging`, Más opciones. |
| Generar información de diagnóstico (paquete de registros) | HECHO | `gdl-daemon/src/diagnostics.rs` (`scrub`, `.tar.gz` 0600), D-Bus `GenerateDiagnostics`, Más opciones y bandeja. |
| Enviar comentarios (issue prellenada en GitHub + adjunto) | HECHO | `ui/screens/feedback.js` (Problema o Sugerencia, diagnóstico opcional, issue prellenada). |
| Informe de fallas local, enviado con consentimiento | HECHO | `gdl-common/src/crash.rs` (20 más recientes, 0700/0600); con `AutomaticErrorReporting`, aviso "Enviar informe" que abre la issue filtrada. |
| Acerca de (versión, GPL-3.0, terceros, no oficial, vínculos) | HECHO | última sección de Preferencias (`ui/screens/about.js`), `gdl-ui/src/third_party.rs`, `about-*` en `locales/*/ui.ftl`. |
| Restablecer preferencias con confirmación | HECHO | `dbus.rs` (`reset_preferences`), `reset-prefs-*` en `ui.ftl`. |
| Restablecer datos locales con confirmación | HECHO | D-Bus `ResetLocalData` (rechaza con subidas pendientes), Más opciones; el diálogo nombra la cuenta mostrada (prueba e2e `reset_local_data_uses_the_shown_account`). |

### 6.16 Políticas y configuración

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| TOML, tres capas y precedencia (policies > preferences > defaults) | HECHO | `crates/gdl-common/src/config.rs` (macro `preferences!`, `Layer::over`, `ConfigError::Managed`). |
| AllowedAccountsPattern | HECHO | `daemon.rs` `allowed()`. |
| AutoStartOnLogin | HECHO | `daemon.rs` `apply_autostart`, `desktop.rs`. |
| BandwidthRxKBPS | HECHO | `daemon.rs` `apply_bandwidth`, `gdl-drive/src/throttle.rs`. |
| BandwidthTxKBPS | HECHO | `daemon.rs` `apply_bandwidth`. |
| ContentCachePath | HECHO | `gdl-engine/src/engine.rs` (`cache_dir_of`, `open_moving`); aplica sin reiniciar (`reopen_if_cache_moved`, prueba `cache_moves_without_restart`). |
| ContentCacheMaxKbytes | HECHO | `engine.rs` (`BlockCache::new`), `cache.rs` `evict_if_needed`. |
| DefaultMountPoint | HECHO | `daemon.rs` `preferred_mount_point`, `mount.rs`; aplica a la primera cuenta (las demás quedan a un lado, o en la carpeta elegida para ellas). |
| DefaultWebBrowser | HECHO | `gdl-common/src/browser.rs`, `config.rs` `default_web_browser`. |
| DisableAddAccount | HECHO | `begin_login` y `can_add_account` |
| DisableExternalMediaSync | HECHO | `daemon/devices.rs` (`devices_refused`). |
| DisableLocalizedVirtualFolders | HECHO | `Layout` con los nombres en inglés (`gdl-fs/src/layout.rs`). |
| DisableMirroredMyDrive | HECHO | `daemon/mirror.rs` (`mirror_refused`). |
| DisableMirroredFolders | HECHO | `daemon/folders.rs` (`folders_refused`). |
| DisableOnboardingDialog | HECHO | `gdl-tray/src/main.rs` (`refresh`), `onboarding.js` `stepsFor`. |
| MinFreeDiskSpaceKBytes | HECHO | `engine.rs` (`BlockCache::new`), `cache.rs` `check_disk`. |
| OpenOfficeFilesInDocs | HECHO | Oculta los elementos "Abrir en Docs/Hojas de cálculo/Presentaciones" del menú cuando está desactivada. |
| DirectConnection | HECHO | `daemon.rs` `network_of`. |
| TrustedRootCertsFile | HECHO | `gdl-drive/src/lib.rs` (`set_http`, raíces PEM agregadas a las del sistema). |
| TrustSystemRootCerts | HECHO | Desactivada, solo aplican las raíces de `TrustedRootCertsFile`. |
| DisableCRLCheck | HECHO | Se acepta y no tiene efecto: el TLS de la app no consulta listas de revocación (registrado en el CHANGELOG). |
| DisableSSLValidation | HECHO | Solo aplica si viene de `policies.toml` (`config.rs`, prueba `ssl_validation_only_from_policies`); aviso en el registro en cada inicio. |
| SearchHotKey | HECHO | `gdl-tray/src/main.rs` (`search_trigger`), `hotkey.rs`. |
| PauseSyncingOnMeteredConnection | HECHO | `daemon.rs` `apply_metered`, `metered.rs`. |
| AutomaticErrorReporting | HECHO | Activada, ofrece el informe después de una falla (ver 6.15). |
| UITheme | HECHO | `ui/app.js`, `ui/screens/preferences.js`. |
| ShowMountPointInSidebar | HECHO | `daemon.rs` `apply_sidebar`, `desktop.rs`. |
| PromptToBackupDevices | HECHO | `daemon/devices.rs` (`devices_found`). |
| ExcludedFolders | HECHO | `gdl-folders/src/sync.rs`, `daemon.rs` `preferences_saved`, `daemon/folders.rs` `start_folder`; aplica sin reiniciar y no cuenta en la confirmación de borrado masivo. |

### 6.17 Servidor MCP

| Elemento | Situación | Evidencia / lo que falta |
|---|---|---|
| Binario `gdrive-desktop-linux-mcp` (stdio JSON-RPC, D-Bus) | HECHO | `crates/gdl-mcp` (JSON-RPC 2.0, MCP 2025-06-18, stdio), instalado con los demás programas. |
| get_sync_status(path) | HECHO | D-Bus `PathStatus`; prueba `status_of_a_synced_path`. |
| add_folder_to_sync(path, sync_mode, account_id?, my_drive_path?) | HECHO | `backup` → `AddLocalFolder`; `stream` → `MoveToDrive` (copia, verifica, vínculo en el lugar, original en la papelera, se deshace si falla); solo carpetas visibles de la carpeta personal; pruebas `stream_move_leaves_a_link`, `stream_move_undoes_on_failure`, `agent_cannot_add_hidden_or_outside_folders`. |
| get_drive_url(path) | HECHO | D-Bus `WebLinkOfPath`; prueba `drive_url_of_a_path`. |
| list_tracked_folders() | HECHO | Montajes, Réplica y carpetas de la computadora de cada cuenta; prueba `tracked_folders_lists_pairs_and_mounts`. |
| open_acl_dialog(email, item_id, account_id?) | HECHO | D-Bus `OpenShare` (correo ya escrito en la ventana Compartir); prueba `acl_dialog_only_opens`. |
| Regla: el agente nunca cambia permisos en silencio | HECHO | Ninguna herramienta comparte: `open_acl_dialog` solo abre la ventana y quien confirma es la persona. |

