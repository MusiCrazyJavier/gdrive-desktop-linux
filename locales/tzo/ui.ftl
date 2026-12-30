# Texts of the window screens (gdl-ui), formatted by i18n.js.

service-unavailable = Mu ta x-responder li servicio e. Ta x-prueba otra vez…
screen-not-ready = Ta x-pas to li pantalla li'e.
action-close = Ts'ap

about-name = gdrive-desktop-linux
about-version = Versión { $version }
about-license = Software libre, la x-lok' bajo licencia GPL-3.0.
about-unofficial = Cliente no oficial de Google Drive: mu oy relación li proyecto li'e xchi'uk Google ni ta x-apoyar yu'un Google.
about-third-party = Software de terceros ({ $count })
about-license-file = archivo de licencia ta paquete
about-project = Página del proyecto: { $url }
about-update-available = Oy versión { $version } disponible
about-update-now = Actualizar ora
about-update-release = Ver k'usi ach' xa
about-update-downloading = Ta x-descargar versión { $version }…
about-update-password = Escribe li contraseña de administrador sventa instalar versión { $version }.
about-update-installing = Ta x-instalar versión { $version }… Li app ta x-reiniciar ta s tu'un.

action-pause = Pausar
action-resume = Reanudar

header-signed-out = Mu ochemotuk ta cuenta
header-starting = Ta x-conectar ta a cuenta…
header-indexing = Ta x-leer a Drive primera vez… ({ $indexed } elementos leídos)
header-synced = Tz'akem sincronización
header-error = Mu tz'akuk sincronización
header-syncing = { $count ->
    [one] Ta x-sincronizar 1 elemento
   *[other] Ta x-sincronizar { $count } elementos
}
header-offline = Mu'yuk conexión a internet
header-quota-full = Lleno li almacenamiento e
header-needs-sign-in = Och xan ta cuenta
header-paused = Pausado sincronización
header-last-sync-now = Última sincronización menos de jun minuto
header-last-sync = Última sincronización { $ago }
header-never-synced = Mu to la x-sincronizar
header-remaining = Faltan como { $time }
header-error-detail = { $count ->
    [one] 1 elemento mu xu' la x-sincronizar
   *[other] { $count } elementos mu xu' la x-sincronizar
}
header-offline-detail = Ta x-subir li cambios k'alal ta x-sut li conexión e
header-quota-detail = Libera espacio ta Drive sventa seguir sincronizando

showing = Ta x-mostrar { $from }–{ $to } de { $total }

action-cancel = Cancelar
action-retry = Prueba otra vez
sign-in = Och ta cuenta
search-placeholder = Sa' ta Google Drive
account-menu = Cuenta
more-options = Mas opciones

view-start = Inicio
view-activity = Actividad de sincronización
view-history = Historial
view-folders = Carpetas conectadas
view-offline = Archivos sin internet
view-shared = Compartido conmigo
view-notifications = Notificaciones
view-links = Enlaces rápidos
view-cloud = Navegador ta nube
cloud-title = Navegador ta nube
cloud-new = Yach'
cloud-recent = Recientes
cloud-root = Lugar
cloud-refresh = X-actualizar
cloud-filter = Filtrar li carpeta li'e
cloud-empty = Mu'yuk ta x-kom ta li carpeta li'e.
cloud-no-match = Mu'yuk archivo ta x-kom sok "{ $query }".
cloud-folder = Carpeta
cloud-shared-by = Compartido yu'un { $owner }
cloud-new-folder = Yach' carpeta
cloud-new-document = Documento Google
cloud-new-spreadsheet = Hoja de cálculo Google
cloud-new-presentation = Presentación Google
cloud-created = Beeta ta Google Drive
cloud-open-folder = X-jev li carpeta
cloud-delete = X-bik ta basura
cloud-delete-title = ¿X-bik ta basura Google Drive?
cloud-delete-body = "{ $name }" ta x-bik ta basura Google Drive. Xu' x-restaurar ta Google Drive ta internet.
cloud-deleted = Bik ta basura Google Drive

sidebar-collapse = Cerrar barra lateral
sidebar-expand = Abrir barra lateral
activity-filter-all = Skotol
activity-filter-synced = Sincronizados
activity-filter-deleted = Borrados

nav-label = Secciones
pref-nav-errors = Lista de errores
row-folder-unavailable = Mu xa oy li carpeta b'ay oy li archivo li'e.

home-signed-out = Och ta cuenta sventa ver a archivos sok seguir li sincronización.
home-starting = Ta x-conectar ta a cuentas. Solo ta x-pas jay segundos.
home-indexing = Ta x-leer a Drive primera vez… ({ $indexed } elementos leídos). Xu' x-pas jay minutos.

card-attention = Ta x-k'an atención
card-attention-none = Mu'yuk k'usi ta x-k'an atención ora.
card-attention-errors = { $count ->
    [one] 1 elemento mu xu' la x-sincronizar.
   *[other] { $count } elementos mu xu' la x-sincronizar.
}
card-attention-open = Ver lista de errores
suspicious-title = Actividad sospechosa ta a archivos
suspicious-text = Ep archivos la x-cambiar jech ta x-il ko'ol virus ta x-encriptar. Pausado li subidas sventa cuenta li'e; oy to li versiones anteriores ta Drive.
suspicious-review = Revisar
suspicious-recognize = Jna li actividad li'e
suspicious-allow = Permitir sincronización
card-offline = Archivos disponibles sin internet
card-offline-text = { $count ->
    [0] Mu'yuk elementos sin internet
    [one] 1 elemento sin internet ({ $size })
   *[other] { $count } elementos sin internet ({ $size })
}
card-offline-open = Ver archivos sin internet
card-folders = Carpetas conectadas
card-folders-none = Mu'yuk carpeta de computadora li'e ta x-sincronizar.
card-folders-text = { $count ->
    [one] 1 carpeta ta x-sincronizar.
   *[other] { $count } carpetas ta x-sincronizar.
}
card-folders-attention = { $count ->
    [one] 1 carpeta ta x-k'an atención.
   *[other] { $count } carpetas ta x-k'an atención.
}
card-folders-open = Ver carpetas
card-drives = Drive compartidos
card-drives-none = Mu oyotuk ta jkot drive compartido.
card-drives-text = { $count ->
    [one] 1 drive compartido
   *[other] { $count } drive compartidos
}
card-drives-off = { $off ->
    [one] { $count } drive compartidos (1 apagado)
   *[other] { $count } drive compartidos ({ $off } apagados)
}
card-drives-open = Ver drives
view-drives = Drive compartidos
drives-empty = Mu oyotuk ta jkot drive compartido. Crear jun o k'opon sventa agregarte.
drives-off = Apagado
drives-open-folder = Jev ta carpeta
card-shared = Compartido conmigo
card-shared-text = { $count ->
    [0] Mu'yuk buch'u la x-compartir archivos xchi'ukot
    [one] 1 elemento compartido xchi'ukot
   *[other] { $count } elementos compartidos xchi'ukot
}
card-shared-open = Ver elementos compartidos
card-sync = Estado de sincronización
card-sync-open = Ver actividad
card-gemini = Gemini
card-gemini-text = K'opon xchi'uk Gemini sobre a archivos de Drive, ta web.
card-gemini-open = Jev Gemini

activity-empty = Mu to oy actividad de sincronización.
activity-upload-paused = Pausado
activity-upload-queued = Ta x-esperar sventa subir
activity-uploading = Ta x-subir
activity-uploading-percent = Ta x-subir ({ $percent }%)
activity-uploaded = Subido
activity-upload-canceling = Ta x-cancelar li subida
activity-upload-canceled = Subida cancelada
activity-upload-failed = La x-fallar li subida
activity-downloading = Ta x-descargar
activity-downloaded = Descargado
activity-trashing = Ta x-mover ta basura
activity-trashed = Ta basura
activity-restoring = Ta x-restaurar
activity-restored = Restaurado
history-text = Últimos 50 archivos sincronizados xchi'uk últimos 50 archivos borrados sventa cuenta li'e.
history-tab-synced = Sincronizados
history-tab-deleted = Borrados
history-empty-synced = Mu to oy archivos sincronizados.
history-empty-deleted = Mu to oy archivos borrados.
history-action-uploaded = Subido ta Drive
history-action-downloaded = Descargado de Drive
history-action-drive-trash = Movido ta basura de Drive
history-action-computer-trash = Movido ta basura de computadora
column-name = Nombre
column-size = Tamaño
column-date = Fecha
column-status = Estado
page-size = Elementos por página
page-previous = Página anterior
page-next = Siguiente página
row-menu = Acciones del elemento
row-open-folder = Jev ta administrador de archivos
row-open-web = Jev ta web
row-share = Compartir
row-copy-link = Copiar enlace
row-cancel-upload = Cancelar subida
link-copied = Copiado li enlace
upload-canceled = Subida cancelada. Oy ta "Subidas canceladas" li versión local e.
upload-finished-first = La x-tz'ak li subida antes k'alal la x-cancelar.
upload-in-use = Jevem to li archivo ta jun yan programa. Ts'ap sok prueba otra vez.

offline-empty = Mu'yuk archivos disponibles sin internet.
offline-manage = Administrar archivos sin internet

shared-empty = Mu'yuk k'usi compartido xchi'ukot.
shared-by = { $owner } · { $date }
shared-add-shortcut = Agregar atajo ta Drive
shortcut-title = Agregar atajo ta Drive
shortcut-text = Escoge li carpeta sventa li atajo. Ta x-kom li elemento ta b'ay oy; li atajo solo ta x-señalar b'ay oy.
shortcut-places = Lugares
shortcut-no-subfolders = Mu'yuk subcarpetas ta carpeta li'e.
shortcut-no-places = Mu'yuk carpeta b'ay xu' x-pas li cuenta li'e li atajo.
shortcut-add = Agregar atajo
shortcut-missing = Mu'yuk elemento sventa pas li atajo.

notifications-empty = Mu'yuk notificaciones.
notification-mute = Mu xa mostrar otra vez
notification-muted = Mu xa ta x-mostrar otra vez li tipo de notificación li'e. Xu' cha activar otra vez ta "Preferencias de notificaciones".
notification-dismiss = Quitar

link-drive-web = Google Drive ta web
link-faq = Preguntas frecuentes
link-help = Ayuda
link-privacy = Política de privacidad
link-terms = Términos de uso

account-usage = Ta x-usar { $used } de { $total }
account-usage-unlimited = Ta x-usar { $used }
account-disconnect = Desconectar cuenta
account-add = Agregar otra cuenta
account-sign-in-again = Och xan ta cuenta
account-needs-sign-in = Ta x-k'an och xan ta cuenta
account-disconnect-all = Desconectar skotol cuentas
disconnect-all-title = ¿Desconectar skotol cuentas?
disconnect-all-body = Skotol cuentas ({ $count }) ta x-desconectar de computadora li'e.
disconnect-all-done = Desconectadas li cuentas e
onboarding-resume-title = Och xan ta cuenta
onboarding-resume-text = La x-tz'ak tiempo li inicio de sesión sventa { $account }. Och xan xchi'uk mismo cuenta: li archivos ta computadora li'e ta x-kom ta li'e, sok k'usi oy ta cola ta x-seguir k'alal cha och xan.
onboarding-step-add = Agregar cuenta
onboarding-step-resume = Och xan ta cuenta
onboarding-add-title = Agregar otra cuenta de Google
onboarding-add-text = Ta x-jev li navegador ta página de inicio de sesión de Google. Och xchi'uk li yan cuenta: oy s carpeta propio, sok ta x-sincronizar ta mismo tiempo. Ta x-usar otra vez li Client ID de primera cuenta.
onboarding-login-failed-already-connected = Conectada xa li cuenta li'e.
onboarding-login-failed-other-account = La x-och ta cuenta xchi'uk jun yan cuenta. Och xchi'uk li cuenta ta x-k'an och xan ta cuenta.
onboarding-login-failed-too-many-accounts = Tz'akem xa li límite de 4 cuentas. Desconecta jun antes de agregar jun yan.
onboarding-login-failed-add-account-disabled = Mu ta x-permitir a administrador agregar jun yan cuenta.
onboarding-login-failed-blocked-by-organization = Mu ta x-permitir a organización de la cuenta cha usar li app li'e. K'opon ta administrador o och xchi'uk jun yan cuenta.
onboarding-login-failed-account-disabled = Desactivada li cuenta e. Revisa li cuenta xchi'uk Google o och xchi'uk jun yan.
onboarding-login-failed-timeout = Mu la x-tz'ak ta tiempo li inicio de sesión. Prueba otra vez.
onboarding-login-failed-access-denied = Mu la x-permitir li acceso ta cuenta. Sventa usar li app, permite li acceso ta navegador.
onboarding-login-failed-offline = Mu'yuk conexión a internet. Revisa li conexión sok prueba otra vez.
onboarding-login-failed-missing-refresh-token = Mu la x-otorgar Google acceso continuo ta cuenta. Quita li acceso de la app ta Ajustes de cuenta de Google sok och xan ta cuenta.
onboarding-login-failed-failed = Mu la x-trabajar li inicio de sesión. Prueba otra vez.
onboarding-slow-title = ¿Ta x-pas mucho tiempo li inicio de sesión?
onboarding-slow-text = Mi la x-ts'ap li página de Google o la x-mostrar jun error, genera jun nuevo enlace sok prueba otra vez.
onboarding-regenerate-link = Generar enlace otra vez
storage-manage = Administrar almacenamiento
storage-title = Almacenamiento
storage-quota-title = Uso almacenamiento
storage-quota-summary = { $used } ta { $total } ta x-mey
storage-quota-unlimited = { $used } ta x-mey · Mu'yuk límite almacenamiento
storage-quota-bar = Desglose uso almacenamiento
storage-drive = Archivos Drive
storage-trash = Basura
storage-other = Otras servicios Google
storage-free = Libre
storage-loading = Ta x-cargar…
storage-loading-slow = Li’e ta x-tarda más ke li usual…
storage-load-failed = Mu x-kom ta x-cargar datos almacenamiento.
storage-trash-count = { $count ->
    [one] 1 elemento
   *[other] { $count } elementos
}
storage-trash-empty = Mu'yuk k'usi ta basura.
storage-trash-hint = Li k'usi oy ta basura Mi Drive. Li basura drives compartidos ta x-administrar sok ta Google Drive ta internet.
storage-empty-trash = X-vaciar basura
storage-emptying = Ta x-vaciar basura…
storage-trash-restore = Restaurar
storage-trash-delete = X-borrar para siempre
storage-trash-restored = Restaurado ta Drive
storage-trash-deleted = Borrado para siempre
storage-trash-emptied = Basura vaciada
storage-delete-title = ¿X-borrar para siempre?
storage-delete-body = "{ $name }" ({ $size }) ta x-borrar para siempre. Mu x-kom ta x-su.
storage-empty-title = ¿X-vaciar basura?
storage-empty-body = Skotol k'usi oy ta basura ta x-borrar para siempre. Mu x-kom ta x-su.
storage-confirm-label = Código confirmación
storage-confirm-hint = X-ts'iba código { $code } para confirmar.
storage-heavy-title = Archivos más pesados
storage-heavy-text = Li archivos más pesados ta a Drive. Vista previa ta x-mey sok miniatura Google sok mu ta x-descargar skotol archivo.
storage-heavy-load = X-melol archivos más pesados
storage-heavy-empty = Mu'yuk archivos para x-melol.
storage-heavy-open = X-lok' ta Drive
storage-preview = Vista previa
storage-preview-loading = Ta x-cargar vista previa…
storage-preview-unavailable = Mu'yuk vista previa para archivo li'e.

more-errors = { $count ->
    [0] Lista de errores
   *[other] Lista de errores ({ $count })
}
more-notification-settings = Preferencias de notificaciones
more-shared-drives = Administrar drive compartidos
more-reset = Reiniciar preferencias
more-preferences = Preferencias
more-about = Acerca de
more-quit = Salir

reset-title = ¿Reiniciar preferencias?
reset-body = Skotol k'usi la x-cambiar ta preferencias ta x-sut ta valor predeterminado. Li ajustes definidos yu'un a administrador ta x-seguir aplicando.
reset-confirm = Reiniciar
reset-done = Reiniciadas li preferencias e
more-feedback = Enviar comentarios
more-diagnostics = Generar información de diagnóstico
more-verbose-on = Activar registro detallado
more-verbose-off = Desactivar registro detallado
more-reset-local = Reiniciar datos locales
diagnostics-done = Guardado li paquete de diagnóstico. La x-jev s carpeta.
verbose-on-done = Activado registro detallado por 24 horas
verbose-off-done = Desactivado registro detallado
reset-local-title = ¿Reiniciar datos locales?
reset-local-body = Ta x-borrar li app k'usi la x-guardar ta computadora li'e sobre li cuenta { $account } sok ta x-leer otra vez Drive. Ta x-descargar otra vez li archivos sin internet e. Mu ta x-cambiar li a archivos ta Drive ni ta carpetas de computadora.
reset-local-done = Reiniciados datos locales. Ta x-leer otra vez Drive.

quit-title = ¿Salir de Google Drive?
quit-body = { $count ->
    [one] 1 elemento oy to ta espera sventa sincronizar. Ta x-sincronizar k'alal ta x-jev li app.
   *[other] { $count } elementos oy to ta espera sventa sincronizar. Ta x-sincronizar k'alal ta x-jev li app.
}

disconnect-title = ¿Desconectar cuenta?
disconnect-body = Ta x-desconectar li cuenta { $account } de computadora li'e.
disconnect-offline-warning = Ta x-quitar de computadora li'e li archivos sin internet xchi'uk li caché de cuenta li'e.
disconnect-pending = { $count ->
    [one] 1 archivo mu to la x-sincronizar. ¿K'usi ta x-pas xchi'uk?
   *[other] { $count } archivos mu to la x-sincronizar. ¿K'usi ta x-pas xchi'uk?
}
disconnect-finish = Tz'ak sincronización, después desconecta
disconnect-move = { $count ->
    [one] Mover li archivo mu to sincronizado ta jun carpeta
   *[other] Mover li { $count } archivos mu to sincronizados ta jun carpeta
}
disconnect-discard = { $count ->
    [one] Borrar li archivo mu to sincronizado
   *[other] Borrar li { $count } archivos mu to sincronizados
}
disconnect-discard-sure = Jna ta x-ch'ay li archivos li'e
lost-found-pick-folder = Escoge li carpeta b'ay ta x-mover Perdidos y Encontrados
lost-found-moved = { $count ->
    [one] 1 elemento movido.
   *[other] { $count } elementos movidos.
}
disconnect-pick-folder = Escoge li carpeta sventa li archivos mu to sincronizados
disconnect-progress = Ta x-desconectar…
disconnect-finishing = Ta x-tz'ak sincronización. Ta x-desconectar li cuenta después de última subida.
disconnect-done = Desconectada li cuenta e

# First run
onboarding-steps = Pasos
onboarding-step-setup = Crear li Client ID
onboarding-setup-title = Crea a Client ID ta Google Cloud
onboarding-setup-text = Ta versión li'e mu oy inicio de sesión propio de Google ta app: vo'ote ta x-pas a Client ID, sin costo. Ta x-pas como 10 minutos sok solo jun vez. Sigue li partes ta orden; jujun botón ta x-jev li página correcta ta navegador. ¿Oy xa a Client ID? Clic ta Continuar.
onboarding-setup-open = Jev ta Google Cloud
onboarding-setup-copy = Copiar
onboarding-setup-copied = Copiado
onboarding-setup-project-title = Crea jun proyecto
onboarding-setup-project-text = Och xchi'uk li cuenta de Google ta x-usar ta app. B'i nombre li proyecto (ejemplo, Drive sventa Linux) sok clic ta Crear. Ta siguientes partes, revisa ta parte de arriba de página mi seleccionado li proyecto li'e.
onboarding-setup-drive-api-title = Activa li Google Drive API
onboarding-setup-drive-api-text = Ta página de Google Drive API, clic ta Activar. Sin li'e mu xu' x-il li app a archivos.
onboarding-setup-branding-title = Configura li pantalla de consentimiento
onboarding-setup-branding-text = Clic ta Comenzar, después ta x-tz'ib' li nombre de app (ejemplo, Drive sventa Linux) xchi'uk a correo de soporte. Ta Audiencia, escoge Externo; ta x-tz'ib' li correo de contacto, ta x-aceptar li política sok clic ta Crear. Después, ta página de Branding: mu x-subir logo (xchi'uk logo, ta x-k'an Google jun verificación largo; mi oy xa subido, clic ta Quitar). Ta Dominio de app, pega li página de inicio, política de privacidad xchi'uk términos ta abajo; ta Dominios autorizados, clic ta Agregar dominio, después pega li dominio. Clic ta Guardar ta final de página. Sin li campos li'e, mu ta x-permitir Google cha publicar li app (parte 5).
onboarding-setup-field-homepage = Página de inicio
onboarding-setup-field-privacy = Política de privacidad
onboarding-setup-field-terms = Términos del servicio
onboarding-setup-field-domain = Dominio autorizado
onboarding-setup-scopes-title = Escoge li permisos
onboarding-setup-scopes-text = Ta Acceso a datos, clic ta Agregar o quitar alcances. Ta final del panel, ta caja Agregar alcances manualmente, pega li tres ta abajo (separados por comas), clic ta Agregar a la tabla sok revisa mi skotol tres seleccionados. Clic ta Actualizar, después ta página, Guardar ta abajo; sin Guardar, mu'yuk k'usi ta x-guardar. Ta final, email xchi'uk openid ta x-mostrar ta Alcances no sensibles sok drive ta Alcances restringidos.
onboarding-setup-audience-title = Publica li app
onboarding-setup-audience-text = Ta Audiencia, clic ta Publicar app, después Confirmar. Mi ta x-il "Sventa publicar li app, tz'ak li configuración ta página de branding", sut ta parte 3 sok ta x-tz'ib' li campos de Dominio de app. Después de publicar, ta x-mostrar Google "A app ta x-k'an verificación": xu' cha ignorar, ta x-trabajar li app sin verificación (hasta 100 cuentas). Mu cha sak ta "en prueba": ta modo taje Google ta x-lok'esot jujun 7 días, sok solo cuentas agregadas ta Usuarios de prueba xu' x-och.
onboarding-setup-client-title = Crea li credencial
onboarding-setup-client-text = Ta Tipo de aplicación, escoge App de escritorio, b'i nombre sok clic ta Crear. Copia li Client ID xchi'uk li Client secret, después pega ta siguiente paso. Guarda solo ta app: mu cha enviar ta mu'yuk buch'u.
onboarding-trouble-title = Problemas comunes
onboarding-trouble-publish-blocked = "Sventa publicar li app, tz'ak li configuración ta página de branding"
onboarding-trouble-publish-blocked-fix = Faltan li página de inicio, política de privacidad o dominio autorizado, o oy xa subido jun logo. Ta x-tz'ib' sok quita li logo ta parte 3, clic ta Guardar sok prueba publicar otra vez.
onboarding-trouble-access-denied = "access_denied"
onboarding-trouble-access-denied-fix = La x-clic Cancelar, o ta to "en prueba" li app sok mu oy a cuenta ta Usuarios de prueba. Publica li app (parte 5) o agrega a cuenta ta Audiencia → Usuarios de prueba sok prueba otra vez.
onboarding-trouble-redirect-mismatch = "redirect_uri_mismatch"
onboarding-trouble-redirect-mismatch-fix = Mu App de escritorio li credencial e. Crea jun nueva (parte 6).
onboarding-trouble-weekly-logout = Ta x-parar x-trabajar li inicio de sesión después de jun semana
onboarding-trouble-weekly-logout-fix = La x-kom "en prueba" li app e. Publica li app (parte 5) sok och xan ta cuenta.
onboarding-trouble-api-disabled = "Google Drive API mu to la x-usar ta proyecto…"
onboarding-trouble-api-disabled-fix = Mu activado li Drive API ta proyecto (parte 2).
onboarding-waiting-unverified = Mi ta x-il "Google mu to la x-verificar li app li'e", clic ta Avanzado, después Ir a la app: ta x-lok' li advertencia yu'un a app li'e sok mu la x-revisar Google. Li a datos solo ta x-bat entre computadora li'e xchi'uk Google.
onboarding-step-sign-in = Och ta cuenta
onboarding-step-waiting = Inicio de sesión ta navegador
onboarding-step-intro = Conoce li app
onboarding-step-files = A archivos
onboarding-step-offline = Trabajar sin internet
onboarding-step-folders = Carpetas de computadora
onboarding-folders-title = Sincronizar carpetas de computadora li'e
onboarding-folders-text = Li carpetas ta x-marcar e ta x-bat ta "Computadoras" ta Google Drive, sok ta x-sincronizar li cambios ta cha'ich' lado.
onboarding-folders-none = Mu la x-encontrar mu jun li carpetas usuales (Escritorio, Documentos, Imágenes, Videos).
onboarding-folders-later = Xu' cha escoger yan carpetas después, ta Preferencias > Mi computadora.
onboarding-excluded-title = Subcarpetas excluidas de sincronización
onboarding-excluded-text = Mi mu ta a k'an cha bat jun subcarpeta ta Google Drive, escógela antes de continuar. Ta x-kom intacta ta computadora li'e sok mu ta x-subir.
onboarding-excluded-empty = Mu'yuk subcarpetas excluidas.
onboarding-excluded-add = Agregar carpeta excluida
onboarding-skip = Saltar
onboarding-back = Sut
onboarding-continue = Continuar
onboarding-finish = Listo
onboarding-sign-in-title = Och ta cuenta xchi'uk a cuenta de Google
onboarding-sign-in-text = Pega li Client ID xchi'uk li Client secret la x-pas ta paso anterior. ¿Mu to oy? Clic ta Sut sok sigue li guía.
onboarding-client-guide = Jev li guía completa ta página web del proyecto
onboarding-client-id = Client ID
onboarding-client-secret = Client secret
onboarding-client-note = Cha'ich' ta x-guardar ta keyring del sistema, xchi'uk li inicio de sesión.
onboarding-create-account = Crear cuenta de Google
onboarding-missing-client = Ta x-tz'ib' li Client ID xchi'uk li Client secret sventa continuar.
onboarding-login-failed = Mu la x-trabajar li inicio de sesión: { $error }
onboarding-waiting-title = Tz'ak li inicio de sesión ta navegador
onboarding-waiting-text = La x-jev li navegador li página de inicio de sesión de Google. Och ta cuenta sok permite li acceso; li ventana li'e ta x-bat ta s tu'un. Li solicitud ta x-trabajar 5 minutos.
onboarding-indexing-title = Ta x-leer a Drive primera vez
onboarding-indexing-text = La x-trabajar li inicio de sesión. Ta x-leer li app li archivos ta a Drive; mi ep, xu' x-pas jay minutos. ({ $count } elementos leídos hasta ora)
onboarding-waiting-other = ¿Mu la x-jev li navegador, o ta a k'an usar jun yan? Genera li enlace sok pega b'ay ta a k'an.
onboarding-generate-link = Generar enlace
onboarding-link-copied = Copiado li enlace
onboarding-intro-title = A Drive, ta computadora li'e mismo
onboarding-intro-stream-title = Archivos k'alal ta a k'an
onboarding-intro-stream-text = Skotol ta x-mostrar ta jun carpeta, pero solo k'usi ta x-jev e ta x-ocupar espacio.
onboarding-intro-sync-title = Siempre actualizado
onboarding-intro-sync-text = K'usi ta x-cambiar ta li'e ta x-k'ot ta Drive, sok k'usi ta x-cambiar ta Drive ta x-mostrar ta li'e.
onboarding-intro-offline-title = Sin internet también
onboarding-intro-offline-text = Guarda ta computadora li archivos ta a k'an siempre ta mano.
onboarding-files-title = Ver a archivos ta Dolphin
onboarding-files-text = Google Drive ja' jun carpeta ta { $path }. Jev ta Dolphin sok usa jech ko'ol jun yan.
onboarding-open-folder = Jev li carpeta e
onboarding-offline-title = Archivos disponibles sin internet
onboarding-offline-text = Sventa usar jun archivo o carpeta sin internet, pas ta terminal:
onboarding-offline-command = gdrive-desktop-linux pin <path>
onboarding-offline-list = Li elementos sin internet ta x-listar ta "Archivos sin internet" ta ventana principal.

# Preferences
pref-tab-computer = Mi computadora
pref-tab-drive = Google Drive
pref-tab-settings = Ajustes
pref-computer-empty = Mu'yuk carpeta de computadora li'e ta x-respaldar ta Google Drive.
pref-suggested-folders = Sugerencias: a carpetas mu to sincronizadas
pref-suggested-add = Agregar
pref-add-folder = Agregar carpeta
pref-computer-text = Li carpetas ta x-escoger ta li'e ta x-bat ta "Computadoras" ta Google Drive, sok ta x-sincronizar li cambios ta cha'ich' lado.
pref-excluded-folders = Carpetas excluidas
pref-excluded-folders-text = Escoge subcarpetas ta dentro de a carpetas sincronizadas mu ta x-subir ta Google Drive. Mi oy xa ta Drive jun carpeta excluida, ta x-mover ta basura de Drive.
pref-add-excluded-folder = Agregar carpeta excluida
pref-excluded-empty = Mu'yuk carpetas excluidas.
pref-excluded-remove = Quitar
pref-excluded-added = Agregada "{ $name }" ta carpetas excluidas
pref-excluded-removed = Quitada "{ $name }" de carpetas excluidas
pref-ignore-rules = Reglas de ignorar
pref-ignore-rules-text = Patrones jech ko'ol ta .gitignore, jun jun ta jun línea, sventa mu x-sincronizar li archivos sok carpetas huan mu x-ch'ay tlein ta jujun lado. Li elementos ignorados nunca ta x-subir, ta x-bajar ni ta x-quitar.
pref-ignore-rules-hint = `*` sok `?` ta x-cha'ik ta jun nombre; `**` ta x-pas ta carpetas; jun `/` ta ts'ak e ja' sventa carpetas; `!` ta x-incluir xan; `#` ta x-k'ajlubes comentario.
pref-ignore-preset = X-ch'ak comunes carpetas generadas
pref-devices = Dispositivos USB xchi'uk tarjetas de memoria
pref-ask-devices = Preguntar mi ta x-respaldar dispositivos k'alal ta x-conectar
pref-devices-empty = Mu'yuk dispositivos conectados.
pref-device-always = Respaldado jujun vez k'alal ta x-conectar
pref-device-ignored = Ignorado
pref-device-busy = Ta x-respaldar…
pref-device-backup = Respaldar
pref-device-ignore = Ignorar li dispositivo li'e
pref-device-forget = Quitar
device-backup-title = ¿Respaldar "{ $name }"?
device-backup-text = Li archivos del dispositivo ta x-bat ta "Computadoras" ta Google Drive. Mu'yuk k'usi ta x-borrar ta dispositivo.
device-backup-remember = Respaldar jujun vez k'alal conectado li dispositivo li'e
device-backup-started = Ta x-respaldar "{ $name }"
folder-open = Jev carpeta
folder-relocate = Escoger nueva ubicación
folder-stop = Parar sincronización
folder-stop-title = ¿Parar sincronización de "{ $name }"?
folder-stop-body = Ta x-kom li archivos ta computadora li'e sok ta Google Drive; solo ta x-parar x-sincronizar li cambios.
folder-stopped = Mu xa ta x-sincronizar li carpeta "{ $name }".
folder-state-stopped-missing = Parado: mu la x-encontrar li carpeta.
folder-state-stopped-no-permission = Parado: mu'yuk permiso sventa leer li carpeta.
folder-state-stopped-moved = Parado: la x-mover li carpeta.
folder-state-paused = Pausada: mu x-sincronizar k'alal mu x-reanudar.
folder-state-confirm-deletes = { $count ->
    [one] Ta x-esperar cha confirmar mover 1 elemento ta basura.
   *[other] Ta x-esperar cha confirmar mover { $count } elementos ta basura.
}
folder-confirm-deletes = Mover ta basura
folder-confirm-keep = Conservar ta Drive
folder-confirm-pause = Pausar
folder-config-title = Agregar carpeta
folder-config-account = Cuenta
folder-config-summary = { $files ->
    [one] 1 archivo, { $size }
   *[other] { $files } archivos, { $size }
}
folder-config-sync = Sincronizar xchi'uk Google Drive
folder-config-merge = Unir xchi'uk li carpeta de mismo nombre oy xa ta "Computadoras"
folder-config-destination = Carpeta Drive
folder-config-computers = Computadoras (respaldo)
folder-config-pick-destination = Escoje yan carpeta ta Drive
folder-config-destination-none = Mu'yuk carpeta la x-escoger
folder-config-network = Carpeta de red (NAS): se compara cada 6 horas, sin vigilancia de cambios en tiempo real.
folder-config-selected = Carpeta la x-escoger: { $path }
folder-config-use-destination = X-uso li carpeta li'e
folder-config-direction = Dirección sventa sincronizar
direction-two-way = Ida sok vuelta
direction-upload-only = Sno'ox x-subir (respaldo)
direction-download-only = Sno'ox x-descargar
folder-direction-changed = "{ $name }": dirección x-cambiada ta { $direction }
folder-delete-policy = K'alal ta x-borrar ta computadora
delete-policy-trash = Mover ta basura Drive
delete-policy-keep = Conservar ta Drive
folder-delete-policy-changed = "{ $name }": { $policy }
folder-pause = Pausar x-sincronizar
folder-resume = Reanudar x-sincronizar
folder-paused = Li carpeta "{ $name }" pausada.
folder-resumed = Li carpeta "{ $name }" la x-reanudar x-sincronizar.
folder-config-done = Listo
folder-added = Ta x-sincronizar li carpeta "{ $name }".
folder-refused-missing = Mu oy li carpeta e.
folder-refused-unreadable = Mu xu' la x-leer li carpeta e.
folder-refused-nested = Oy xa li carpeta li'e ta dentro de jun carpeta sincronizada o ta carpeta de Google Drive.
folder-refused-contains = Oy ta unem li carpeta li'e jun carpeta sincronizada o li carpeta de Google Drive.
folder-refused-network = Mu xu' x-sincronizar li carpetas de red.
folder-refused-folders-disabled = La x-apagar a administrador li sincronización de carpetas de computadora li'e.
folder-refused-devices-disabled = La x-apagar a administrador li respaldo de dispositivos.
folder-refused-mirror-disabled = La x-apagar a administrador li espejo de Mi Drive.
folder-refused-mirror-pending = Oy to archivos en el espejo ta x-subir. Prueba otra vez k'alal tz'ak.
folder-refused-moving = Ta to x-mover li carpeta li'e. Prueba otra vez ta jun momento.
folder-refused-remote-missing = Mu la x-encontrar li carpeta Drive e.
folder-refused-remote-not-folder = Mu carpeta li elemento la x-escoger ta Drive e.
folder-refused-remote-root = X-escoger jun carpeta ta unem Mi Drive, mu li Mi Drive mismo e.
folder-refused-remote-read-only = Sno'ox x-leer li carpeta Drive li'e; x-escoger Sno'ox x-descargar.
folder-refused-remote-paired = La x-sincronizar xa li carpeta Drive li'e sok yan carpeta ta computadora li'e.
pref-mirror-name = Mi Drive
mirror-config-title = Espejar archivos
mirror-config-text = Jun copia de skotol Mi Drive ta x-kom ta carpeta li'e ta computadora, disponible asta sin internet. Li drive compartidos ta x-kom ta carpeta de Google Drive.
mirror-config-folder = Carpeta de Mi Drive
mirror-config-pick = Escoger carpeta
mirror-config-summary = Ta x-descargar { $size }; { $free } libre ta disco.
mirror-no-space = Mu'yuk suficiente espacio.
mirror-config-pending = { $count ->
    [one] 1 elemento mu to la x-subir sok ta to x-subir.
   *[other] { $count } elementos mu to la x-subir sok ta to x-subir.
}
mirror-config-done = Espejo
mirror-on = Ta x-pas espejo de Mi Drive ta computadora li'e.
stream-config-title = Transmitir archivos
stream-config-text = Ta x-sut li archivos ta nube sok ta x-parar x-sincronizar li carpeta { $path }.
stream-config-remove = Mover li carpeta antigua ta basura
stream-config-done = Transmitir
stream-on = Ta x-sut li archivos de Mi Drive ta nube.
pref-drive-mode = K'u xa ta x-kux li Mi Drive ta computadora li'e
pref-stream = Transmitir archivos
pref-stream-text = Ta x-kom li archivos ta nube sok ta x-descargar k'alal ta x-jev. Ta x-ocupar poco espacio ta disco.
pref-mirror = Espejar archivos
pref-mirror-text = Jun copia de skotol ta x-kom ta computadora li'e sok jun yan ta nube.
pref-drive-folder = Carpeta de Google Drive
pref-open-folder = Jev li carpeta e
pref-shared-drives = Administrar drive compartidos
pref-section-location = B'ay oy a archivos
pref-mount = Ubicación de transmisión
pref-sidebar = Mostrar ta Lugares del administrador de archivos
pref-section-cache = Caché
pref-cache-path = Carpeta de caché
pref-change = Cambiar
pref-reset = Reiniciar
pref-pick-folder = Escoger li carpeta e
pref-default = Predeterminado
pref-cache-limit = Límite de caché (GB)
pref-cache-limit-hint = Vacío: li app ta x-decidir. De 1 asta { $max } GB.
pref-cache-storage = Ver almacenamiento de caché
pref-section-docs = Documentos Google
pref-docs-conversion = Conversión Documentos Google
pref-docs-off = Desactivada (x-jev Documentos Google ta navegador)
pref-docs-office = Microsoft Office (.docx, .xlsx, .pptx)
pref-docs-opendocument = OpenDocument (.odt, .ods, .odp)
pref-docs-hint = Ta li carpetas sincronizadas, Documentos, Hojas de cálculo sok Presentaciones ta x-guardar k'alal archivos xu' x-editar; cambios locales ta x-sut ta formatos Google. K'alal ta x-kambiar formato, copias mu'yuk cambios ta x-bin ta lixeira local sok copias editadas ta x-komtay k'alal archivos separatados.
pref-section-system = Sistema
pref-autostart = Iniciar li app k'alal cha och ta cuenta
pref-metered = Pausar sincronización ta conexiones medidas
pref-theme = Tema
pref-theme-system = Sistema
pref-theme-light = Claro
pref-language = Idioma
pref-language-auto = Automático (idioma del sistema)
pref-section-network = Red
pref-proxy = Proxy
pref-proxy-auto = Detectar automáticamente (de sistema)
pref-proxy-direct = Conexión directa
pref-proxy-manual = Manual
pref-proxy-server = Dirección del proxy
pref-bandwidth-rx = Límite de descarga (KB/s)
pref-bandwidth-tx = Límite de subida (KB/s)
pref-section-lan = Red local
pref-lan-download = Descargar archivos ta li yan computadoras ta red local li'e
pref-lan-sharing = Compartir archivos caché ta li yan computadoras ta red local li'e
pref-lan-text = Solo li computadoras la x-och ta cuenta li'e ta red li'e xu' x-conectar; ta x-autenticar sok ta x-encriptar li transferencias.
lan-peers = { $count ->
    [one] 1 computadora conectada
   *[other] { $count } computadoras conectadas
}
lan-peers-none = Mu'yuk computadoras conectadas ora.
lan-downloaded = Descargado ta yan computadoras: { $size }
lan-served = Compartido jmoj yan computadoras: { $size }
lan-refresh = X-actualizar
lan-regenerate = X-generar yan velta llave
lan-regenerate-title = ¿X-generar yan velta llave red local?
lan-regenerate-text = Ta x-creat jun yach' llave yu'un cuentas conectadas. Yan computadoras ta x-ch'ambeik ta jun minuto; k'alal mu'yuk to x-ch'ambeik e mu xu' x-descargar archivos jmoj.
lan-regenerated = Llave red local generada yan velta
pref-section-other = Otro
pref-hotkey = Atajo de búsqueda
pref-hotkey-hint = Clic ta campo sok presiona li combinación de teclas.
pref-error-reports = Enviar reportes de error automáticamente
pref-error-reports-hint = Después de jun crash, li app ta x-ofrecer jev li reporte, ya lleno, ta navegador, sin tokens ni correos; vo'ote ta x-enviar.
pref-account = Cuenta
pref-managed = Administrado yu'un a administrador
pref-pending = Cambios pendientes
pref-save = Guardar
pref-restart-needed = Jay cambios solo ta x-trabajar después k'alal ta x-reiniciar li app.
pref-restart-now = Reiniciar ora
pref-saved = Guardadas li preferencias e
pref-invalid-cache = Usa jun número entero de 1 asta { $max }.
pref-invalid-bandwidth = Usa jun número entero más grande ke cero.
pref-invalid-proxy = Usa jun dirección como http://server:port (http, https, socks5 o socks5h).

# Notification preferences
notification-settings-title = Preferencias de notificaciones
notification-settings-text = Escoge k'usi avisos ta x-mostrar li app. Li errores graves xchi'uk avisos de cuenta siempre ta x-lok'.
notification-settings-empty = Mu'yuk aviso xu' x-apagar.

# Quick search
search-recent = Reciente
search-none = Mu'yuk elementos ta x-coincidir xchi'uk "{ $query }".
search-failed = Mu la x-trabajar li búsqueda: { $error }

# Error list
errors-title = Errores de sincronización
errors-empty = Mu'yuk errores de sincronización.
errors-other-account = { $count ->
    [one] Oy 1 error ta { $email }
   *[other] Oy { $count } errores ta { $email }
}
errors-switch-account = Cambiar cuenta
errors-done = Listo
errors-count = { $count ->
    [one] 1 elemento
   *[other] { $count } elementos
}
error-category-held = Archivos detenidos yu'un actividad sospechosa
error-category-held-text = Ta x-subir k'alal cha reanudar sincronización o cha reconocer li actividad e.
error-category-quota = Lleno li almacenamiento e
error-category-quota-text = Libera espacio ta Google Drive o consigue mas almacenamiento: ta x-seguir li subidas después.
error-category-upload-limit = Tz'akem li límite diario de subida
error-category-upload-limit-text = Google Drive ta x-aceptar hasta 750 GB de subidas ta jujun día. Ta x-seguir li subidas mañana.
error-category-download-limit = Tz'akem li límite de descarga
error-category-download-limit-text = Ep veltas la x-descargar li archivo ta poco tiempo. Google Drive ta x-permitir otra vez ta 24 horas; k'anon ta dueño jun copia mi ta x-k'an mas pronto.
error-category-folder-too-deep = Carpeta demasiado profunda
error-category-folder-too-deep-text = Google Drive ta x-permitir hasta 100 niveles de carpetas. Mueve li elemento ta jun carpeta menos profunda.
error-category-shared-drive-full = Llena li carpeta o drive compartido
error-category-shared-drive-full-text = Jun carpeta de Google Drive ta x-aceptar hasta 500,000 elementos. Mueve o borra elementos de li'e, o usa jun yan carpeta.
error-category-no-permission = Mu'yuk permiso sventa editar
error-category-no-permission-text = Guardada li a versión ta Perdidos y Encontrados.
error-category-local-no-permission = Mu'yuk permiso sventa leer ta computadora li'e
error-category-local-no-permission-text = Mu xu' la x-leer li app li archivos li'e; ta x-kom ta carpeta. Permite li lectura sok prueba otra vez.
error-category-too-large = Demasiado grande li archivo e
error-category-too-large-text = Mas grande li archivo k'usi ta x-aceptar Google Drive.
error-category-cloud-missing = Mu xa oy li elemento ta Google Drive
error-category-cloud-missing-text = La x-borrar o mu xa ta x-compartir xchi'ukot.
error-category-local-missing = Mu xa oy li archivo ta computadora li'e
error-category-local-missing-text = La x-borrar o la x-mover antes k'alal la x-subir.
error-category-lost-and-found = Guardado ta Perdidos y Encontrados
error-category-lost-and-found-text = Versiones locales mu xu' la x-subir, guardadas sventa cha revisar.
error-category-unknown = Yan errores
error-category-unknown-text = Prueba otra vez; mi ta x-seguir x-pas, revisa li error técnico de jujun elemento.

# Offline files
offline-title = Archivos sin internet
offline-usage = Uso de disco
offline-usage-offline = Sin internet
offline-usage-cache = Caché
offline-usage-free = Libre
offline-state-on = Disponible sin internet
offline-state-mixed = Jay contenido sin internet
offline-remove = Quitar acceso sin internet
offline-removed = Quitado li acceso sin internet
offline-folder-empty = Mu'yuk k'usi disponible sin internet ta carpeta li'e.
offline-clear-cache = Limpiar caché
offline-cache-cleared = La x-liberar { $size }
offline-clear-offline = Borrar archivos sin internet
offline-clear-title = ¿Borrar archivos sin internet?
offline-clear-body = Mu xa ta x-oy ta sin internet sok ta x-lok' ta computadora li'e. Mu'yuk k'usi ta x-borrar ta Google Drive.
offline-clear-confirm = Limpiar
offline-cleared = Quitados los archivos sin internet de computadora li'e
offline-cache-settings = Ajustes de caché
offline-refresh = Actualizar

uninstall-open = Desinstalar…
uninstall-title = ¿Desinstalar Google Drive?
uninstall-body = Ta x-quitar li programas de computadora li'e sok mu xa ta x-mostrar li carpeta de Drive. Li a archivos ta Google Drive, ta nube, mu ta x-tocar.
uninstall-purge = Borrar también li datos ta computadora li'e
uninstall-purge-hint = Li cuenta conectada, li caché, archivos sin internet, miniaturas xchi'uk preferencias. Ta x-kom li copias guardadas ta Perdidos y Encontrados.
uninstall-confirm = Desinstalar
uninstall-progress = Ta x-desinstalar… Mi yu'un paquete li app e, li sistema ta x-k'an contraseña de administrador.
uninstall-waiting = Ta x-tz'ak li subidas pendientes antes de desconectar…
uninstall-done = Desinstalado Google Drive
uninstall-done-body = La x-quitar li programas de computadora li'e.

share-missing = Jev ventana li'e lok' ta menú de Google Drive ta administrador de archivos.
share-title = Compartir "{ $name }"
share-cannot = Solo xu' cha ver buch'u oy acceso: sventa cambiar compartir ta x-k'an permiso de editar.
share-add = Agregar personas
share-add-placeholder = Agregar personas por correo
share-role = Rol
share-role-of = Rol de { $name }
share-role-reader = Lector
share-role-commenter = Comentador
share-role-writer = Editor
share-role-owner = Propietario
share-role-remove = Quitar acceso
share-notify = Notificar personas por correo
share-message = Mensaje (opcional)
share-send = Enviar
share-invalid = Revisa estos correos: { $emails }
share-added = { $count ->
    [one] Dado acceso ta 1 persona
   *[other] Dado acceso ta { $count } personas
}
share-removed = Quitado li acceso
share-people = Personas con acceso
share-general = Acceso general
share-general-role = Rol de cualquier persona con li enlace
share-general-restricted = Restringido
share-general-restricted-text = Solo personas con acceso xu' x-jev xchi'uk li enlace.
share-general-domain = { $domain }
share-general-domain-text = Cualquier persona ta { $domain } con li enlace xu' x-jev.
share-general-anyone = Cualquier persona con li enlace
share-general-anyone-text = Cualquier persona ta internet con li enlace xu' x-jev.
share-copy-link = Copiar enlace
share-done = Listo

versions-missing = Jev ventana li'e lok' ta menú de Google Drive ta administrador de archivos.
versions-title = Versiones de "{ $name }"
versions-text = Xu' x-borrar versiones antiguas después de 30 días o 100 versiones, excepto li guardadas para siempre.
versions-none = Mu'yuk versiones anteriores ta archivo li'e.
versions-failed = Mu xu' la x-obtener li versiones.
versions-retry = Prueba otra vez
versions-current = Actual
versions-kept = Guardada para siempre
versions-actions = Acciones de versión
versions-download = Descargar
versions-downloaded = Guardado ta { $path }
versions-restore = Restaurar
versions-restore-title = ¿Restaurar versión li'e?
versions-restore-body = Ta x-sut li archivo ta s contenido de { $date }. Ta x-kom li versión actual ta lista.
versions-restored = Restaurada versión; ta x-subir como nueva versión
versions-keep = Guardar para siempre
versions-unkeep = No guardar para siempre
versions-kept-done = Ta x-guardar para siempre li versión li'e
versions-unkept-done = Xu' x-borrar li versión li'e ta tiempo

shared-drives-title = Drive compartidos
shared-drives-text = Escoge k'usi drive compartidos ta x-mostrar ta carpeta "Drive compartidos" ta computadora li'e. Li ta x-apagar e ta x-ch'ay ta carpeta sok ta x-parar x-sincronizar.
shared-drives-account = Cuenta
shared-drives-empty = Mu'yuk drive compartidos ta cuenta li'e.
shared-drives-new = Nuevo drive compartido
shared-drives-name = Nombre del drive compartido
shared-drives-create = Crear
shared-drives-created = Creado drive compartido "{ $name }"
shared-drives-saved = Guardados li cambios e

feedback-title = Enviar comentarios
feedback-intro = Alota k'usi la x-pas o k'usi xu' x-lek. Ta x-jev li texto ta navegador como jun issue de GitHub del proyecto, jech xu' cha revisar antes de enviar.
feedback-kind = Tipo
feedback-kind-problem = Problema
feedback-kind-idea = Sugerencia
feedback-text = Descripción
feedback-placeholder = Describe li problema o li sugerencia
feedback-include-diagnostics = Incluir información de diagnóstico
feedback-public = Li issues de GitHub ta público: mu cha tz'ib' contraseñas ni datos personales.
feedback-send = Enviar
feedback-attach = Por favor adjunta li archivo { $file } ta issue li'e. La x-guardar ora mismo sok la x-jev s carpeta; xu' cha jev sventa revisar k'usi oy ta unem antes de adjuntar.
feedback-cut = Demasiado largo li texto e sok la x-cortar. Tz'ak li descripción ta navegador.
onboarding-step-summary = Resumen
onboarding-summary-title = Skotol listo sventa sincronizar
onboarding-summary-text = Revisa k'usi la x-escoger. Sventa cambiar li carpetas, usa Sut; skotol li yan e oy ta Preferencias.
onboarding-summary-account = Cuenta
onboarding-summary-mode = Mi Drive
onboarding-summary-stream = Transmitir (archivos ta x-kom ta nube)
onboarding-summary-mirror = Espejo (jun copia ta x-kom ta computadora li'e)
onboarding-summary-mount = Carpeta de Google Drive
onboarding-summary-folders = Carpetas de computadora
onboarding-summary-no-folders = Mu'yuk
onboarding-summary-excluded = Subcarpetas excluidas
onboarding-summary-no-excluded = Mu'yuk
onboarding-take-tour = Tomar el recorrido
tour-status-title = Estado de sincronización
tour-status-text = Ver mi skotol oy sincronizado sok k'usi falta subir, sok pausar o reanudar.
tour-search-title = Buscar
tour-search-text = Encuentra archivos de Drive por nombre o por contenido.
tour-nav-title = Actividad xchi'uk carpetas
tour-nav-text = Actividad, carpetas conectadas, archivos sin internet, elementos compartidos xchi'uk notificaciones oy ta li'e.
tour-account-title = A cuenta
tour-account-text = Ver a almacenamiento, cambiar cuenta o agregar jun yan.
tour-more-title = Mas opciones
tour-more-text = Preferencias, comentarios xchi'uk skotol li yan ta x-ofrecer li app.
tour-next = Siguiente
tour-done = Listo
pref-take-tour = Tomar el recorrido de ventana principal
