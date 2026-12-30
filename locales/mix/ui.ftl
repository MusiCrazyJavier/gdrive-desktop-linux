# Texts of the window screens (gdl-ui), formatted by i18n.js.

service-unavailable = Servicio ndá'a responder. Sa'a otra vez…
screen-not-ready = Pantalla ndí asi construyendo.
action-close = Cerrar

about-name = gdrive-desktop-linux
about-version = Versión { $version }
about-license = Software libre, publicado nuu licencia GPL-3.0.
about-unofficial = Cliente no oficial Google Drive: proyecto ndí ndá'a kúu afiliado ni respaldado por Google.
about-third-party = Software de terceros ({ $count })
about-license-file = archivo licencias nuu paquete
about-project = Página proyecto: { $url }
about-update-available = Versión { $version } disponible
about-update-now = Actualizar nuni
about-update-release = Nde'e lo nuevo
about-update-downloading = Descargando versión { $version }…
about-update-password = Escribir contraseña administrador para instalar versión { $version }.
about-update-installing = Instalando versión { $version }… App va a reiniciar por sí solo.

action-pause = Pausar
action-resume = Reanudar

header-signed-out = Ndá'a ni iniciar sesión ndo'o
header-starting = Conectando nuu cuenta ndo'o…
header-indexing = Leyendo Drive ndo'o primera vez… ({ $indexed } elementos leídos)
header-synced = Sincronización completa
header-error = Sincronización incompleta
header-syncing = { $count ->
    [one] Sincronizando 1 elemento
   *[other] Sincronizando { $count } elementos
}
header-offline = Ndá'a yó'o conexión internet
header-quota-full = Almacenamiento lleno
header-needs-sign-in = Iniciar sesión otra vez nuu cuenta
header-paused = Sincronización pausada
header-last-sync-now = Última sincronización: hace menos de un minuto
header-last-sync = Última sincronización: { $ago }
header-never-synced = Ndá'a ni sincronizar
header-remaining = Aproximadamente { $time } restante
header-error-detail = { $count ->
    [one] 1 elemento ndá'a kuvi sincronizar
   *[other] { $count } elementos ndá'a kuvi sincronizar
}
header-offline-detail = Cambios va a subir kua regresar conexión
header-quota-detail = Liberar almacenamiento Drive para seguir sincronizando

showing = Mostrando { $from }–{ $to } de { $total }

action-cancel = Cancelar
action-retry = Sa'a otra vez
sign-in = Iniciar sesión
search-placeholder = Buscar nuu Google Drive
account-menu = Cuenta
more-options = Mas opciones

view-start = Inicio
view-activity = Actividad sincronización
view-history = Historial
view-folders = Carpetas conectadas
view-offline = Archivos sin conexión
view-shared = Compartido ndi sá'a
view-notifications = Notificaciones
view-links = Enlaces rápidos
view-cloud = Navegador nube
cloud-title = Navegador nube
cloud-new = Nuevo
cloud-recent = Recientes
cloud-root = Lugar
cloud-refresh = Actualizar
cloud-filter = Filtrar carpeta ndí
cloud-empty = Ndá'a yó'o nuu carpeta ndí.
cloud-no-match = Ndá'a archivo kuu coincide nuu "{ $query }".
cloud-folder = Carpeta
cloud-shared-by = Compartido pa { $owner }
cloud-new-folder = Carpeta yaa
cloud-new-document = Documento Google
cloud-new-spreadsheet = Hoja cálculo Google
cloud-new-presentation = Presentación Google
cloud-created = Hecho nuu Google Drive
cloud-open-folder = Jev carpeta
cloud-delete = Xicaa nuu lixeira
cloud-delete-title = ¿Xicaa nuu lixeira Google Drive?
cloud-delete-body = "{ $name }" kuu nduu nuu lixeira Google Drive. Kuvi restaurar nuu Google Drive nuu navegador.
cloud-deleted = Nduu nuu lixeira Google Drive

sidebar-collapse = Colapsar barra lateral
sidebar-expand = Expandir barra lateral
activity-filter-all = Ndíi
activity-filter-synced = Sincronizados
activity-filter-deleted = Borrados

nav-label = Secciones
pref-nav-errors = Lista errores
row-folder-unavailable = Carpeta que ni contener archivo ndí ya ndá'a yó'o.

home-signed-out = Iniciar sesión para nde'e archivos ndo'o te seguir sincronización.
home-starting = Conectando nuu cuentas ndo'o. Solo tarda unos segundos.
home-indexing = Leyendo Drive ndo'o primera vez… ({ $indexed } elementos leídos). Kuvi tardar unos minutos.

card-attention = Kúni atención
card-attention-none = Ndá'a yó'o ni un que kúni atención nuni.
card-attention-errors = { $count ->
    [one] 1 elemento ndá'a kuvi sincronizar.
   *[other] { $count } elementos ndá'a kuvi sincronizar.
}
card-attention-open = Nde'e lista errores
suspicious-title = Actividad sospechosa nuu archivos ndo'o
suspicious-text = Kua'a archivos ni cambiar como na virus kúu encriptando. Subidas cuenta ndí pausadas; versiones anteriores asi yó'o nuu Drive.
suspicious-review = Revisar
suspicious-recognize = Kuni sá'a actividad ndí
suspicious-allow = Permitir sincronizar
card-offline = Archivos disponibles sin conexión
card-offline-text = { $count ->
    [0] Ndá'a yó'o elementos sin conexión
    [one] 1 elemento sin conexión ({ $size })
   *[other] { $count } elementos sin conexión ({ $size })
}
card-offline-open = Nde'e archivos sin conexión
card-folders = Carpetas conectadas
card-folders-none = Ndá'a yó'o carpeta de computadora ndí sincronizando.
card-folders-text = { $count ->
    [one] 1 carpeta sincronizando.
   *[other] { $count } carpetas sincronizando.
}
card-folders-attention = { $count ->
    [one] 1 carpeta kúni atención.
   *[other] { $count } carpetas kúni atención.
}
card-folders-open = Nde'e carpetas
card-drives = Unidades compartidas
card-drives-none = Ndá'a kúu miembro ndo'o de ni un unidad compartida.
card-drives-text = { $count ->
    [one] 1 unidad compartida
   *[other] { $count } unidades compartidas
}
card-drives-off = { $off ->
    [one] { $count } unidades compartidas (1 apagada)
   *[other] { $count } unidades compartidas ({ $off } apagadas)
}
card-drives-open = Nde'e unidades
view-drives = Unidades compartidas
drives-empty = Ndá'a kúu miembro ndo'o de ni un unidad compartida. Crear un o pedir agregar ndo'o.
drives-off = Apagada
drives-open-folder = Abrir nuu carpeta
card-shared = Compartido ndi sá'a
card-shared-text = { $count ->
    [0] Ndá'a yó'o yiví compartir archivos ndi ndo'o
    [one] 1 elemento compartido ndi ndo'o
   *[other] { $count } elementos compartidos ndi ndo'o
}
card-shared-open = Nde'e elementos compartidos
card-sync = Estado sincronización
card-sync-open = Nde'e actividad
card-gemini = Gemini
card-gemini-text = Ka'an ndi Gemini sobre archivos Drive ndo'o, nuu web.
card-gemini-open = Abrir Gemini

activity-empty = Ndá'a yó'o actividad sincronización.
activity-upload-paused = Pausado
activity-upload-queued = Esperando subir
activity-uploading = Subiendo
activity-uploading-percent = Subiendo ({ $percent }%)
activity-uploaded = Subido
activity-upload-canceling = Cancelando subida
activity-upload-canceled = Subida cancelada
activity-upload-failed = Ndá'a kuvi subir
activity-downloading = Descargando
activity-downloaded = Descargado
activity-trashing = Moviendo nuu papelera
activity-trashed = Nuun papelera
activity-restoring = Restaurando
activity-restored = Restaurado
history-text = Últimos 50 archivos sincronizados te últimos 50 archivos borrados para cuenta ndí.
history-tab-synced = Sincronizados
history-tab-deleted = Borrados
history-empty-synced = Ndá'a yó'o archivos sincronizados.
history-empty-deleted = Ndá'a yó'o archivos borrados.
history-action-uploaded = Subido nuu Drive
history-action-downloaded = Descargado de Drive
history-action-drive-trash = Movido nuu papelera Drive
history-action-computer-trash = Movido nuu papelera computadora
column-name = Sivi
column-size = Tamaño
column-date = Fecha
column-status = Estado
page-size = Elementos por página
page-previous = Página anterior
page-next = Página siguiente
row-menu = Acciones elemento
row-open-folder = Abrir nuu administrador archivos
row-open-web = Abrir nuu web
row-share = Compartir
row-copy-link = Copiar enlace
row-cancel-upload = Cancelar subida
link-copied = Enlace copiado
upload-canceled = Subida cancelada. Versión local yó'o nuu "Subidas canceladas".
upload-finished-first = Subida ni terminar antes que kuvi cancelar.
upload-in-use = Archivo asi abierto nuu otro programa. Cerrar te sa'a otra vez.

offline-empty = Ndá'a yó'o archivos disponibles sin conexión.
offline-manage = Administrar archivos sin conexión

shared-empty = Ndá'a yó'o ni un compartido ndi ndo'o.
shared-by = { $owner } · { $date }
shared-add-shortcut = Agregar atajo nuu Drive
shortcut-title = Agregar atajo nuu Drive
shortcut-text = Elegir carpeta para atajo. Elemento queda nuu lugar nda'a kúu; atajo solo señala.
shortcut-places = Lugares
shortcut-no-subfolders = Carpeta ndí ndá'a yó'o subcarpetas.
shortcut-no-places = Ndá'a yó'o carpeta nuu cuenta ndí kuvi crear atajo.
shortcut-add = Agregar atajo
shortcut-missing = Ndá'a yó'o elemento para crear atajo.

notifications-empty = Ndá'a yó'o notificaciones.
notification-mute = Ndá'a mostrar otra vez
notification-muted = Tipo notificación ndí ndá'a va a mostrar otra vez. Kuvi activar otra vez nuu "Preferencias notificaciones".
notification-dismiss = Descartar

link-drive-web = Google Drive nuu web
link-faq = Preguntas frecuentes
link-help = Ayuda
link-privacy = Política privacidad
link-terms = Términos uso

account-usage = Usando { $used } de { $total }
account-usage-unlimited = Usando { $used }
account-disconnect = Desconectar cuenta
account-add = Agregar otra cuenta
account-sign-in-again = Iniciar sesión otra vez
account-needs-sign-in = Kúni iniciar sesión otra vez
account-disconnect-all = Desconectar ndíi cuentas
disconnect-all-title = ¿Desconectar ndíi cuentas?
disconnect-all-body = Ndíi cuentas ({ $count }) va a desconectar de computadora ndí.
disconnect-all-done = Cuentas desconectadas
onboarding-resume-title = Iniciar sesión otra vez nuu cuenta
onboarding-resume-text = Sesión de { $account } ya expirar. Iniciar sesión otra vez ndi mismo cuenta: archivos nuu computadora ndí quedan ndí, te tu'un en cola sigue kua regresar ndo'o.
onboarding-step-add = Agregar cuenta
onboarding-step-resume = Iniciar sesión otra vez
onboarding-add-title = Agregar otra cuenta Google
onboarding-add-text = Navegador va a abrir página iniciar sesión Google. Iniciar sesión ndi otra cuenta: tiene su propio carpeta, te ambos sincronizan nuu mismo tiempo. Client ID primera cuenta se reutiliza.
onboarding-login-failed-already-connected = Cuenta ndí ya conectada.
onboarding-login-failed-other-account = Ni iniciar sesión ndo'o ndi otra cuenta. Iniciar sesión ndi cuenta que kúni iniciar sesión otra vez.
onboarding-login-failed-too-many-accounts = Ya ni llegar límite 4 cuentas. Desconectar un antes de agregar otra.
onboarding-login-failed-add-account-disabled = Administrador ndo'o ndá'a permitir agregar otra cuenta.
onboarding-login-failed-blocked-by-organization = Organización cuenta ndí ndá'a permitir usar ndi app ndí. Contactar administrador o iniciar sesión ndi otra cuenta.
onboarding-login-failed-account-disabled = Cuenta deshabilitada. Revisar cuenta ndi Google o iniciar sesión ndi otra.
onboarding-login-failed-timeout = Iniciar sesión ndá'a ni completar nuu tiempo. Sa'a otra vez.
onboarding-login-failed-access-denied = Ndá'a ni permitir acceso nuu cuenta. Para usar app, permitir acceso nuu navegador.
onboarding-login-failed-offline = Ndá'a yó'o conexión internet. Revisar conexión te sa'a otra vez.
onboarding-login-failed-missing-refresh-token = Google ndá'a ni dar acceso continuo nuu cuenta. Quitar acceso app nuu ajustes Cuenta Google ndo'o te iniciar sesión otra vez.
onboarding-login-failed-failed = Iniciar sesión ndá'a ni funcionar. Sa'a otra vez.
onboarding-slow-title = ¿Iniciar sesión tardando demasiado?
onboarding-slow-text = Na página Google ni cerrar o ni mostrar error, generar enlace nuevo te sa'a otra vez.
onboarding-regenerate-link = Generar enlace otra vez
storage-manage = Administrar almacenamiento
storage-title = Almacenamiento
storage-quota-title = Uso almacenamiento
storage-quota-summary = { $used } nuu { $total } kúu meyaj
storage-quota-unlimited = { $used } kúu meyaj · Ndá'a límite almacenamiento
storage-quota-bar = Desglose uso almacenamiento
storage-drive = Archivos Drive
storage-trash = Lixeira
storage-other = Otras servicios Google
storage-free = Libre
storage-loading = Cargar ndi…
storage-loading-slow = Ndí tarda más nuu le usual…
storage-load-failed = Ndá'a kuvi cargar datos almacenamiento.
storage-trash-count = { $count ->
    [one] 1 elemento
   *[other] { $count } elementos
}
storage-trash-empty = Ndá'a yó'o nuu lixeira.
storage-trash-hint = Elementos núu lixeira Mi Drive. Lixeira drives compartidos kuu administrar aparte nuu Google Drive nuu navegador.
storage-empty-trash = Vaciar lixeira
storage-emptying = Ta vaciar lixeira…
storage-trash-restore = Restaurar
storage-trash-delete = Borrar para siempre
storage-trash-restored = Restaurado nuu Drive
storage-trash-deleted = Borrado para siempre
storage-trash-emptied = Lixeira vaciada
storage-delete-title = ¿Borrar para siempre?
storage-delete-body = "{ $name }" ({ $size }) kuu borrar para siempre. Ndá'a kuvi suu.
storage-empty-title = ¿Vaciar lixeira?
storage-empty-body = Jundee kúu yó'o nuu lixeira kuu borrar para siempre. Ndá'a kuvi suu.
storage-confirm-label = Código confirmación
storage-confirm-hint = Escribir código { $code } para confirmar.
storage-heavy-title = Archivos más pesados
storage-heavy-text = Archivos más pesados nuu a Drive. Vista previa kuu usar miniatura Google ndo'o ndá'a descargar jundee archivo.
storage-heavy-load = Mostrar archivos más pesados
storage-heavy-empty = Ndá'a yó'o archivos para mostrar.
storage-heavy-open = Abrir nuu Drive
storage-preview = Vista previa
storage-preview-loading = Cargar vista previa…
storage-preview-unavailable = Ndá'a yó'o vista previa para archivo ndí.

more-errors = { $count ->
    [0] Lista errores
   *[other] Lista errores ({ $count })
}
more-notification-settings = Preferencias notificaciones
more-shared-drives = Administrar unidades compartidas
more-reset = Restablecer preferencias
more-preferences = Preferencias
more-about = Acerca de
more-quit = Salir

reset-title = ¿Restablecer preferencias?
reset-body = Ndíi tu'un ni cambiar ndo'o nuu preferencias regresa nuu predeterminado. Ajustes definidos por administrador ndo'o asi aplican.
reset-confirm = Restablecer
reset-done = Preferencias restablecidas
more-feedback = Enviar tu'un
more-diagnostics = Generar información diagnóstico
more-verbose-on = Activar registro detallado
more-verbose-off = Desactivar registro detallado
more-reset-local = Restablecer datos locales
diagnostics-done = Paquete diagnóstico guardado. Ni abrir carpeta.
verbose-on-done = Registro detallado activado por 24 horas
verbose-off-done = Registro detallado desactivado
reset-local-title = ¿Restablecer datos locales?
reset-local-body = App borra tu'un ni guardar nuu computadora ndí sobre cuenta { $account } te lee Drive otra vez. Archivos sin conexión va a descargar otra vez. Archivos ndo'o nuu Drive te nuu carpetas computadora ndá'a cambian.
reset-local-done = Datos locales restablecidos. Drive asi leyendo otra vez.

quit-title = ¿Salir de Google Drive?
quit-body = { $count ->
    [one] 1 elemento asi esperando sincronizar. Va a sincronizar kua abrir app otra vez.
   *[other] { $count } elementos asi esperando sincronizar. Van a sincronizar kua abrir app otra vez.
}

disconnect-title = ¿Desconectar cuenta?
disconnect-body = Cuenta { $account } va a desconectar de computadora ndí.
disconnect-offline-warning = Archivos sin conexión te caché cuenta ndí va a quitar de computadora ndí.
disconnect-pending = { $count ->
    [one] 1 archivo ndá'a ni sincronizar. ¿Qué va a pasar ndi?
   *[other] { $count } archivos ndá'a ni sincronizar. ¿Qué va a pasar ndi?
}
disconnect-finish = Terminar sincronizar, despues desconectar
disconnect-move = { $count ->
    [one] Mover archivo sin sincronizar nuu un carpeta
   *[other] Mover { $count } archivos sin sincronizar nuu un carpeta
}
disconnect-discard = { $count ->
    [one] Borrar archivo sin sincronizar
   *[other] Borrar { $count } archivos sin sincronizar
}
disconnect-discard-sure = Kuni sá'a entender que archivos ndí va a perder
lost-found-pick-folder = Elegir carpeta para mover Lost and Found
lost-found-moved = { $count ->
    [one] 1 elemento movido.
   *[other] { $count } elementos movidos.
}
disconnect-pick-folder = Elegir carpeta para archivos sin sincronizar
disconnect-progress = Desconectando…
disconnect-finishing = Terminando sincronizar. Cuenta va a desconectar despues de última subida.
disconnect-done = Cuenta desconectada

# First run
onboarding-steps = Pasos
onboarding-step-setup = Crear Client ID
onboarding-setup-title = Crear Client ID ndo'o nuu Google Cloud
onboarding-setup-text = Nuun versión ndí app ndá'a yó'o su propio iniciar sesión Google: ndo'o crea ndo'o, sin costo. Tarda como 10 minutos te solo necesita sa'a un vez. Seguir partes nuu orden; cada botón abre página correcta nuu navegador ndo'o. ¿Ya yó'o Client ID ndo'o? Clic Seguir.
onboarding-setup-open = Abrir nuu Google Cloud
onboarding-setup-copy = Copiar
onboarding-setup-copied = Copiado
onboarding-setup-project-title = Crear proyecto
onboarding-setup-project-text = Iniciar sesión ndi cuenta Google que va a usar ndo'o nuu app. Poner sivi proyecto (por ejemplo, Drive on Linux) te clic Crear. Nuun partes siguientes, revisar arriba de página que proyecto ndí seleccionado.
onboarding-setup-drive-api-title = Activar Google Drive API
onboarding-setup-drive-api-text = Nuun página Google Drive API, clic Activar. Sin ndí app ndá'a kuvi nde'e archivos ndo'o.
onboarding-setup-branding-title = Configurar pantalla consentimiento
onboarding-setup-branding-text = Clic Empezar te llenar sivi app (por ejemplo, Drive on Linux) te correo soporte ndo'o. Nuun Audiencia, elegir Externo; escribir correo contacto, aceptar política te clic Crear. Despues, nuu página Branding: ndá'a subir logo (ndi logo, Google pide verificación largo; na ya subir un, clic Quitar). Nuun Dominio app, pegar página inicio, política privacidad te términos de abajo; nuun Dominios autorizados, clic Agregar dominio te pegar dominio. Clic Guardar abajo de página. Sin campos ndí, Google ndá'a va a dejar publicar app (parte 5).
onboarding-setup-field-homepage = Página inicio
onboarding-setup-field-privacy = Política privacidad
onboarding-setup-field-terms = Términos servicio
onboarding-setup-field-domain = Dominio autorizado
onboarding-setup-scopes-title = Elegir permisos
onboarding-setup-scopes-text = Nuun Acceso datos, clic Agregar o quitar alcances. Abajo de panel, nuu caja Agregar alcances manualmente, pegar tres de abajo (separados por comas), clic Agregar a tabla te revisar que ndíi tres seleccionados. Clic Actualizar te, de vuelta nuu página, Guardar abajo; sin Guardar, ndá'a ni un se guarda. Al final, email te openid aparecen nuun Alcances no sensibles te drive nuun Tus alcances restringidos.
onboarding-setup-audience-title = Publicar app
onboarding-setup-audience-text = Nuun Audiencia, clic Publicar app te despues Confirmar. Na nde'e ndo'o "Para publicar app, completar configuración nuu página branding", regresar a parte 3 te llenar campos Dominio app. Despues de publicar, Google muestra "App ndo'o kúni verificación": kuvi ignorar, app funciona sin verificación (hasta 100 cuentas). Ndá'a dejar "en prueba": nuun modo ndí Google saca sesión ndo'o cada 7 kivi, te solo cuentas agregadas nuun Usuarios prueba kuvi iniciar sesión.
onboarding-setup-client-title = Crear credencial
onboarding-setup-client-text = Nuun Tipo aplicación, elegir App escritorio, poner sivi te clic Crear. Copiar Client ID te Client secret te pegar nuun paso siguiente. Guardar solo nuu app: ndá'a enviar nuu ni un yiví.
onboarding-trouble-title = Problemas comunes
onboarding-trouble-publish-blocked = "Para publicar app, completar configuración nuu página branding"
onboarding-trouble-publish-blocked-fix = Falta página inicio, política privacidad o dominio autorizado, o ni subir logo. Llenar te quitar logo nuun parte 3, clic Guardar te sa'a otra vez publicar.
onboarding-trouble-access-denied = "access_denied"
onboarding-trouble-access-denied-fix = Ni clic Cancelar ndo'o, o app asi "en prueba" te cuenta ndo'o ndá'a yó'o nuun Usuarios prueba. Publicar app (parte 5) o agregar cuenta ndo'o nuun Audiencia → Usuarios prueba te sa'a otra vez.
onboarding-trouble-redirect-mismatch = "redirect_uri_mismatch"
onboarding-trouble-redirect-mismatch-fix = Credencial ndá'a kúu App escritorio. Crear un nuevo (parte 6).
onboarding-trouble-weekly-logout = Iniciar sesión deja funcionar despues de un semana
onboarding-trouble-weekly-logout-fix = App queda "en prueba". Publicar app (parte 5) te iniciar sesión otra vez.
onboarding-trouble-api-disabled = "Google Drive API has not been used in project…"
onboarding-trouble-api-disabled-fix = API Drive ndá'a activado nuu proyecto (parte 2).
onboarding-waiting-unverified = Na nde'e ndo'o "Google ndá'a ni verificar app ndí", clic Avanzado te despues Ir a app: aviso aparece chi app kúu ndo'o te Google ndá'a ni revisar. Datos ndo'o solo viajan entre computadora ndí te Google.
onboarding-step-sign-in = Iniciar sesión
onboarding-step-waiting = Iniciar sesión nuu navegador
onboarding-step-intro = Conocer app
onboarding-step-files = Archivos ndo'o
onboarding-step-offline = Trabajar sin conexión
onboarding-step-folders = Carpetas computadora
onboarding-folders-title = Sincronizar carpetas de computadora ndí
onboarding-folders-text = Carpetas que marcar ndo'o van nuu "Computadoras" nuu Google Drive, te cambios sincronizan nuu ambos lados.
onboarding-folders-none = Ndá'a ni encontrar ni un de carpetas usuales (Escritorio, Documentos, Imágenes, Videos).
onboarding-folders-later = Kuvi elegir otras carpetas mas tarde, nuu Preferencias > Computadora sá'a.
onboarding-excluded-title = Subcarpetas excluidas de sincronización
onboarding-excluded-text = Na ndá'a kúni ndo'o que un subcarpeta vaya nuu Google Drive, elegirla antes de seguir. Queda intacta nuu computadora ndí te ndá'a se sube.
onboarding-excluded-empty = Ndá'a yó'o subcarpetas excluidas.
onboarding-excluded-add = Agregar carpeta excluida
onboarding-skip = Omitir
onboarding-back = Atrás
onboarding-continue = Seguir
onboarding-finish = Ya kúu
onboarding-sign-in-title = Iniciar sesión ndi cuenta Google ndo'o
onboarding-sign-in-text = Pegar Client ID te Client secret que ni crear ndo'o nuun paso anterior. ¿Ndá'a yó'o asi? Clic Atrás te seguir guía.
onboarding-client-guide = Abrir guía completa nuu sitio proyecto
onboarding-client-id = Client ID
onboarding-client-secret = Client secret
onboarding-client-note = Ambos se guardan nuu llavero sistema, junto ndi iniciar sesión ndo'o.
onboarding-create-account = Crear cuenta Google
onboarding-missing-client = Llenar Client ID te Client secret para seguir.
onboarding-login-failed = Iniciar sesión ndá'a ni funcionar: { $error }
onboarding-waiting-title = Terminar iniciar sesión nuu navegador ndo'o
onboarding-waiting-text = Navegador ndo'o ni abrir página iniciar sesión Google. Iniciar sesión te permitir acceso; ventana ndí avanza por sí sola. Solicitud válida por 5 minutos.
onboarding-indexing-title = Leyendo Drive ndo'o primera vez
onboarding-indexing-text = Iniciar sesión ni funcionar. App leyendo archivos nuu Drive ndo'o; na kua'a, kuvi tardar unos minutos. ({ $count } elementos leídos hasta nuni)
onboarding-waiting-other = ¿Ndá'a ni abrir navegador, o kúni ndo'o usar otro? Generar enlace te pegar donde kúni ndo'o.
onboarding-generate-link = Generar enlace
onboarding-link-copied = Enlace copiado
onboarding-intro-title = Drive ndo'o, nuu computadora ndo'o
onboarding-intro-stream-title = Archivos kua necesita ndo'o
onboarding-intro-stream-text = Ndíi aparece nuu un carpeta, pero solo tu'un abre ndo'o ocupa espacio.
onboarding-intro-sync-title = Siempre actualizado
onboarding-intro-sync-text = Tu'un cambia ndo'o ndí llega nuu Drive, te tu'un cambia nuu Drive aparece ndí.
onboarding-intro-offline-title = También sin conexión
onboarding-intro-offline-text = Guardar nuu computadora ndo'o archivos que siempre kúni ndo'o tener a mano.
onboarding-files-title = Nde'e archivos ndo'o nuu Dolphin
onboarding-files-text = Google Drive kúu un carpeta nuu { $path }. Abrir nuu Dolphin te usar como cualquier otra.
onboarding-open-folder = Abrir carpeta
onboarding-offline-title = Archivos disponibles sin conexión
onboarding-offline-text = Para usar archivo o carpeta sin internet, ejecutar nuu terminal:
onboarding-offline-command = gdrive-desktop-linux pin <path>
onboarding-offline-list = Elementos sin conexión listados nuu "Archivos sin conexión" nuu ventana principal.

# Preferences
pref-tab-computer = Computadora sá'a
pref-tab-drive = Google Drive
pref-tab-settings = Ajustes
pref-computer-empty = Ndá'a yó'o carpeta de computadora ndí respaldado nuu Google Drive.
pref-suggested-folders = Sugerencias: carpetas ndo'o que ndá'a ni sincronizar
pref-suggested-add = Agregar
pref-add-folder = Agregar carpeta
pref-computer-text = Carpetas que elegir ndo'o ndí van nuu "Computadoras" nuu Google Drive, te cambios sincronizan nuu ambos lados.
pref-excluded-folders = Carpetas excluidas
pref-excluded-folders-text = Elegir subcarpetas dentro carpetas sincronizadas ndo'o que ndá'a deber subir nuu Google Drive. Na un carpeta excluida ya yó'o nuu Drive, va a mover nuu papelera Drive.
pref-add-excluded-folder = Agregar carpeta excluida
pref-excluded-empty = Ndá'a yó'o carpetas excluidas.
pref-excluded-remove = Quitar
pref-excluded-added = Agregado "{ $name }" nuu carpetas excluidas
pref-excluded-removed = Quitado "{ $name }" de carpetas excluidas
pref-ignore-rules = Reglas de ignorar
pref-ignore-rules-text = Patrones como nuu .gitignore, junjun línea, pa ndaa archivos te carpetas fuera sincronización sin borrar nada nuu ningun lado. Elementos ignorados nunca se suben, descargan ni quitan.
pref-ignore-rules-hint = `*` te `?` coinciden ndani jun nombre; `**` pasa carpetas; jun `/` al final es pa carpetas; `!` incluye otra vez; `#` inicia comentario.
pref-ignore-preset = Agregar carpetas generadas comunes
pref-devices = Dispositivos USB te tarjetas memoria
pref-ask-devices = Preguntar na respaldar dispositivos kua conectan
pref-devices-empty = Ndá'a yó'o dispositivos conectados.
pref-device-always = Respaldado cada vez que conecta
pref-device-ignored = Ignorado
pref-device-busy = Respaldando…
pref-device-backup = Respaldar
pref-device-ignore = Ignorar dispositivo ndí
pref-device-forget = Quitar
device-backup-title = ¿Respaldar "{ $name }"?
device-backup-text = Archivos dispositivo van nuu "Computadoras" nuu Google Drive. Ndá'a ni un se borra de dispositivo.
device-backup-remember = Respaldar cada vez que conecta dispositivo ndí
device-backup-started = Respaldando "{ $name }"
folder-open = Abrir carpeta
folder-relocate = Elegir lugar nuevo
folder-stop = Detener sincronización
folder-stop-title = ¿Detener sincronización de "{ $name }"?
folder-stop-body = Archivos quedan nuu computadora ndí te nuu Google Drive; solo cambios dejan sincronizar.
folder-stopped = Carpeta "{ $name }" ya ndá'a sincroniza.
folder-state-stopped-missing = Detenida: ndá'a ni encontrar carpeta.
folder-state-stopped-no-permission = Detenida: ndá'a yó'o permiso para leer carpeta.
folder-state-stopped-moved = Detenida: carpeta ni mover.
folder-state-paused = Pausada: ndá'a sincroniza hasta reanudas.
folder-state-confirm-deletes = { $count ->
    [one] Esperando confirmar ndo'o para mover 1 elemento nuu papelera.
   *[other] Esperando confirmar ndo'o para mover { $count } elementos nuu papelera.
}
folder-confirm-deletes = Mover nuu papelera
folder-confirm-keep = Conservar nuu Drive
folder-confirm-pause = Pausar
folder-config-title = Agregar carpeta
folder-config-account = Cuenta
folder-config-summary = { $files ->
    [one] 1 archivo, { $size }
   *[other] { $files } archivos, { $size }
}
folder-config-sync = Sincronizar ndi Google Drive
folder-config-merge = Unir ndi carpeta mismo sivi que ya yó'o nuu "Computadoras"
folder-config-destination = Carpeta Drive
folder-config-computers = Computadoras (respaldo)
folder-config-pick-destination = Elegir otro carpeta nuu Drive
folder-config-destination-none = Ndá'a yó'o carpeta elegida
folder-config-network = Carpeta de red (NAS): x-compare cada 6 hora, sin vigilancia de cambios en tiempo real.
folder-config-selected = Carpeta elegida: { $path }
folder-config-use-destination = Usar carpeta ndí
folder-config-direction = Dirección sincronización
direction-two-way = De ida y vuelta
direction-upload-only = Solo subir (respaldo)
direction-download-only = Solo descargar
folder-direction-changed = "{ $name }": dirección cambiada a { $direction }
folder-delete-policy = Cuando borras nuu computadora
delete-policy-trash = Mover nuu papelera Drive
delete-policy-keep = Conservar nuu Drive
folder-delete-policy-changed = "{ $name }": { $policy }
folder-pause = Pausar sincronización
folder-resume = Reanudar sincronización
folder-paused = Carpeta "{ $name }" pausada.
folder-resumed = Carpeta "{ $name }" vuelve sincronizar.
folder-config-done = Ya kúu
folder-added = Carpeta "{ $name }" asi sincronizando.
folder-refused-missing = Carpeta ndá'a yó'o.
folder-refused-unreadable = Ndá'a kuvi leer carpeta.
folder-refused-nested = Carpeta ndí ya yó'o dentro de un carpeta sincronizada o carpeta Google Drive.
folder-refused-contains = Carpeta ndí contiene un carpeta sincronizada o carpeta Google Drive.
folder-refused-network = Carpetas red ndá'a kuvi sincronizar.
folder-refused-folders-disabled = Administrador ndo'o ni desactivar sincronizar carpetas de computadora ndí.
folder-refused-devices-disabled = Administrador ndo'o ni desactivar respaldo dispositivos.
folder-refused-mirror-disabled = Administrador ndo'o ni desactivar espejo de Drive sá'a.
folder-refused-mirror-pending = Archivos nuu espejo asi subiendo. Sa'a otra vez kua terminar.
folder-refused-moving = Carpeta ndí asi moviendo. Sa'a otra vez nuu un momento.
folder-refused-remote-missing = Ndá'a ni encontrar carpeta Drive.
folder-refused-remote-not-folder = Elemento elegido nuu Drive ndá'a kuvi carpeta.
folder-refused-remote-root = Elegir un carpeta dentro de Drive sá'a, ndá'a Drive sá'a mismo.
folder-refused-remote-read-only = Carpeta Drive ndí solo leer; elegir Solo descargar.
folder-refused-remote-paired = Carpeta Drive ndí ya asi sincronizando ndi otro carpeta nuu computadora ndí.
pref-mirror-name = Drive sá'a
mirror-config-title = Espejo archivos
mirror-config-text = Un copia de ndíi Drive sá'a queda nuu carpeta ndí nuu computadora ndo'o, disponible hasta sin internet. Unidades compartidas quedan nuu carpeta Google Drive.
mirror-config-folder = Carpeta Drive sá'a
mirror-config-pick = Elegir carpeta
mirror-config-summary = { $size } va a descargar; { $free } libre nuu disco.
mirror-no-space = Ndá'a yó'o suficiente espacio.
mirror-config-pending = { $count ->
    [one] 1 elemento ndá'a ni subir te asi subiendo.
   *[other] { $count } elementos ndá'a ni subir te asi subiendo.
}
mirror-config-done = Espejo
mirror-on = Drive sá'a asi espejando nuu computadora ndí.
stream-config-title = Transmitir archivos
stream-config-text = Archivos regresan nuu nube te carpeta { $path } deja sincronizar.
stream-config-remove = Mover carpeta vieja nuu papelera
stream-config-done = Transmitir
stream-on = Archivos Drive sá'a ya regresar nuu nube.
pref-drive-mode = Kua vive Drive sá'a nuu computadora ndí
pref-stream = Transmitir archivos
pref-stream-text = Archivos quedan nuu nube te descargan kua abrir ndo'o. Ocupa poco espacio disco.
pref-mirror = Espejo archivos
pref-mirror-text = Un copia de ndíi queda nuu computadora ndí te otra nuu nube.
pref-drive-folder = Carpeta Google Drive
pref-open-folder = Abrir carpeta
pref-shared-drives = Administrar unidades compartidas
pref-section-location = Dónde yó'o archivos ndo'o
pref-mount = Lugar transmisión
pref-sidebar = Mostrar nuu Lugares de administrador archivos
pref-section-cache = Caché
pref-cache-path = Carpeta caché
pref-change = Cambiar
pref-reset = Reiniciar
pref-pick-folder = Elegir carpeta
pref-default = Predeterminado
pref-cache-limit = Límite caché (GB)
pref-cache-limit-hint = Vacío: app decide. De 1 a { $max } GB.
pref-cache-storage = Nde'e almacenamiento caché
pref-section-docs = Documentos Google
pref-docs-conversion = Conversión Documentos Google
pref-docs-off = Desactivada (abrir Documentos Google nuu navegador)
pref-docs-office = Microsoft Office (.docx, .xlsx, .pptx)
pref-docs-opendocument = OpenDocument (.odt, .ods, .odp)
pref-docs-hint = Nuu carpetas sincronizadas, Documentos, Hojas de cálculo sok Presentaciones kuu guardar ke archivos editables; cambios locales kuu suu nuu formatos Google. Kua kambia formato, copias sin cambios kuu nduu nuu lixeira local sok copias editadas kuu kdaa ke archivos separados.
pref-section-system = Sistema
pref-autostart = Iniciar app kua iniciar sesión ndo'o
pref-metered = Pausar sincronización nuu conexiones medidas
pref-theme = Tema
pref-theme-system = Sistema
pref-theme-light = Claro
pref-language = Idioma
pref-language-auto = Automático (idioma sistema)
pref-section-network = Red
pref-proxy = Proxy
pref-proxy-auto = Detectar automáticamente (de sistema)
pref-proxy-direct = Conexión directa
pref-proxy-manual = Manual
pref-proxy-server = Dirección proxy
pref-bandwidth-rx = Límite descarga (KB/s)
pref-bandwidth-tx = Límite subida (KB/s)
pref-section-lan = Red local
pref-lan-download = Descargar archivos nuu otras computadoras nuu red local ndí
pref-lan-sharing = Compartir archivos ndo'o caché nuu otras computadoras nuu red local ndí
pref-lan-text = Solo computadoras kuu iniciar sesión nuu misma cuenta nuu red ndí kuvi conectar; transferencias kuu autenticadas te encriptadas.
lan-peers = { $count ->
    [one] 1 computadora conectada
   *[other] { $count } computadoras conectadas
}
lan-peers-none = Ndá'a yó'o computadoras conectadas.
lan-downloaded = Descargado de otras computadoras: { $size }
lan-served = Compartido nuu otras computadoras: { $size }
lan-refresh = Actualizar
lan-regenerate = Generar clave otra vez
lan-regenerate-title = ¿Generar otra vez clave red local?
lan-regenerate-text = Va a crear se clave nueva para cuentas conectadas. Otras computadoras va a recibir automáticamente nuu menos de un minuto; mientras tanto ndá'a kuvi descargar archivos entre sí.
lan-regenerated = Clave red local generada otra vez
pref-section-other = Otro
pref-hotkey = Atajo búsqueda
pref-hotkey-hint = Clic campo te presionar combinación teclas.
pref-error-reports = Enviar reportes error automáticamente
pref-error-reports-hint = Despues de crash, app ofrece abrir reporte, ya llenado, nuu navegador ndo'o, sin tokens ni correos; ndo'o mismo lo envía.
pref-account = Cuenta
pref-managed = Administrado por administrador ndo'o
pref-pending = Cambios pendientes
pref-save = Guardar
pref-restart-needed = Algunos cambios solo aplican despues que app reinicia.
pref-restart-now = Reiniciar nuni
pref-saved = Preferencias guardadas
pref-invalid-cache = Usar número entero de 1 a { $max }.
pref-invalid-bandwidth = Usar número entero mayor que cero.
pref-invalid-proxy = Usar dirección como http://server:port (http, https, socks5 o socks5h).

# Notification preferences
notification-settings-title = Preferencias notificaciones
notification-settings-text = Elegir avisos que app muestra. Errores graves te avisos cuenta siempre aparecen.
notification-settings-empty = Ndá'a yó'o aviso que kuvi desactivar.

# Quick search
search-recent = Recientes
search-none = Ndá'a yó'o elementos que coinciden ndi "{ $query }".
search-failed = Búsqueda ndá'a ni funcionar: { $error }

# Error list
errors-title = Errores sincronización
errors-empty = Ndá'a yó'o errores sincronización.
errors-other-account = { $count ->
    [one] Yó'o 1 error nuu { $email }
   *[other] Yó'o { $count } errores nuu { $email }
}
errors-switch-account = Cambiar cuenta
errors-done = Ya kúu
errors-count = { $count ->
    [one] 1 elemento
   *[other] { $count } elementos
}
error-category-held = Archivos detenidos por actividad sospechosa
error-category-held-text = Van a subir kua reanudar ndo'o sincronización o reconocer actividad.
error-category-quota = Almacenamiento lleno
error-category-quota-text = Liberar espacio nuu Google Drive o conseguir mas almacenamiento: subidas reanudan despues.
error-category-upload-limit = Límite diario subidas alcanzado
error-category-upload-limit-text = Google Drive acepta hasta 750 GB subidas por kivi. Subidas reanudan mañana.
error-category-download-limit = Límite descargas alcanzado
error-category-download-limit-text = Archivo ni descargar demasiadas veces nuu poco tiempo. Google Drive permite otra vez dentro 24 horas; pedir copia nuu dueño na necesita ndo'o antes.
error-category-folder-too-deep = Carpeta anidada demasiado profundo
error-category-folder-too-deep-text = Google Drive permite hasta 100 niveles carpetas. Mover elemento nuu carpeta menos anidada.
error-category-shared-drive-full = Carpeta o unidad compartida llena
error-category-shared-drive-full-text = Un carpeta Google Drive guarda hasta 500,000 elementos. Mover o borrar elementos de ndí, o usar otro carpeta.
error-category-no-permission = Ndá'a yó'o permiso para editar
error-category-no-permission-text = Versión ndo'o ni guardar nuu Lost and Found.
error-category-local-no-permission = Ndá'a yó'o permiso para leer nuu computadora ndí
error-category-local-no-permission-text = App ndá'a kuvi leer archivos ndí; quedan nuu carpeta. Permitir leer te sa'a otra vez.
error-category-too-large = Archivo demasiado grande
error-category-too-large-text = Archivo más grande que Google Drive acepta.
error-category-cloud-missing = Elemento ya ndá'a yó'o nuu Google Drive
error-category-cloud-missing-text = Ni borrar o ya ndá'a compartido ndi ndo'o.
error-category-local-missing = Archivo ya ndá'a yó'o nuu computadora ndí
error-category-local-missing-text = Ni borrar o mover antes de subir.
error-category-lost-and-found = Guardado nuu Lost and Found
error-category-lost-and-found-text = Versiones locales que ndá'a kuvi subir, guardadas para que ndo'o revise.
error-category-unknown = Otros errores
error-category-unknown-text = Sa'a otra vez; na sigue pasando, revisar error técnico de cada elemento.

# Offline files
offline-title = Archivos sin conexión
offline-usage = Uso disco
offline-usage-offline = Sin conexión
offline-usage-cache = Caché
offline-usage-free = Libre
offline-state-on = Disponible sin conexión
offline-state-mixed = Algo de contenido sin conexión
offline-remove = Quitar acceso sin conexión
offline-removed = Acceso sin conexión quitado
offline-folder-empty = Ndá'a yó'o ni un nuu carpeta ndí disponible sin conexión.
offline-clear-cache = Limpiar caché
offline-cache-cleared = { $size } liberado
offline-clear-offline = Borrar archivos sin conexión
offline-clear-title = ¿Borrar archivos sin conexión?
offline-clear-body = Ya ndá'a disponibles sin internet te van a salir de computadora ndí. Ndá'a se borra ni un nuu Google Drive.
offline-clear-confirm = Borrar
offline-cleared = Archivos sin conexión quitados de computadora ndí
offline-cache-settings = Ajustes caché
offline-refresh = Actualizar

uninstall-open = Desinstalar…
uninstall-title = ¿Desinstalar Google Drive?
uninstall-body = Programas quitan de computadora ndí te carpeta Drive ya ndá'a aparece. Archivos ndo'o nuu Google Drive, nuu nube, ndá'a tocar.
uninstall-purge = También borrar datos nuu computadora ndí
uninstall-purge-hint = Cuenta conectada, caché, archivos sin conexión, miniaturas te preferencias. Copias guardadas nuu Lost and Found quedan.
uninstall-confirm = Desinstalar
uninstall-progress = Desinstalando… Na app vino de paquete, sistema pide contraseña administrador.
uninstall-waiting = Terminando subidas pendientes antes de desconectar…
uninstall-done = Google Drive desinstalado
uninstall-done-body = Programas quitados de computadora ndí.

share-missing = Abrir ventana ndí de menú Google Drive nuu administrador archivos.
share-title = Compartir "{ $name }"
share-cannot = Solo kuvi nde'e ndo'o yiví yó'o acceso: cambiar compartir necesita permiso editar.
share-add = Agregar yiví
share-add-placeholder = Agregar yiví por correo
share-role = Rol
share-role-of = Rol de { $name }
share-role-reader = Lector
share-role-commenter = Comentador
share-role-writer = Editor
share-role-owner = Dueño
share-role-remove = Quitar acceso
share-notify = Notificar yiví por correo
share-message = Mensaje (opcional)
share-send = Enviar
share-invalid = Revisar correos ndí: { $emails }
share-added = { $count ->
    [one] Acceso dado nuu 1 yiví
   *[other] Acceso dado nuu { $count } yiví
}
share-removed = Acceso quitado
share-people = Yiví yó'o acceso
share-general = Acceso general
share-general-role = Rol de cualquier yiví yó'o enlace
share-general-restricted = Restringido
share-general-restricted-text = Solo yiví yó'o acceso kuvi abrir ndi enlace.
share-general-domain = { $domain }
share-general-domain-text = Cualquier yiví nuu { $domain } yó'o enlace kuvi abrir.
share-general-anyone = Cualquier yiví yó'o enlace
share-general-anyone-text = Cualquier yiví nuu internet yó'o enlace kuvi abrir.
share-copy-link = Copiar enlace
share-done = Ya kúu

versions-missing = Abrir ventana ndí de menú Google Drive nuu administrador archivos.
versions-title = Versiones de "{ $name }"
versions-text = Versiones viejas kuvi borrar despues 30 kivi o 100 versiones, excepto que quedan para siempre.
versions-none = Archivo ndí ndá'a yó'o versiones anteriores.
versions-failed = Ndá'a kuvi obtener versiones.
versions-retry = Sa'a otra vez
versions-current = Actual
versions-kept = Guardado para siempre
versions-actions = Acciones versión
versions-download = Descargar
versions-downloaded = Guardado nuu { $path }
versions-restore = Restaurar
versions-restore-title = ¿Restaurar versión ndí?
versions-restore-body = Archivo regresa nuu contenido de { $date }. Versión actual queda nuu lista.
versions-restored = Versión restaurada; sube como versión nueva
versions-keep = Guardar para siempre
versions-unkeep = Ndá'a guardar para siempre
versions-kept-done = Versión ndí va a quedar para siempre
versions-unkept-done = Versión ndí kuvi borrar con tiempo

shared-drives-title = Unidades compartidas
shared-drives-text = Elegir cuáles unidades compartidas aparecen nuu carpeta "Unidades compartidas" nuu computadora ndí. Las que apagar ndo'o desaparecen de carpeta te dejan sincronizar.
shared-drives-account = Cuenta
shared-drives-empty = Cuenta ndí ndá'a yó'o unidades compartidas.
shared-drives-new = Unidad compartida nueva
shared-drives-name = Sivi unidad compartida
shared-drives-create = Crear
shared-drives-created = Unidad compartida "{ $name }" creada
shared-drives-saved = Cambios guardados

feedback-title = Enviar tu'un
feedback-intro = Ka'an ndo'o nuu sá'a qué ni pasar o qué kuvi mejorar. Texto abre nuu navegador como issue GitHub de proyecto, entonce kuvi revisar antes de enviar.
feedback-kind = Tipo
feedback-kind-problem = Problema
feedback-kind-idea = Sugerencia
feedback-text = Descripción
feedback-placeholder = Describir problema o sugerencia
feedback-include-diagnostics = Incluir información diagnóstico
feedback-public = Issues GitHub públicos: ndá'a escribir contraseñas ni datos personales.
feedback-send = Enviar
feedback-attach = Por favor adjuntar archivo { $file } nuu issue ndí. Ya ni guardar te ni abrir carpeta; kuvi abrir para revisar qué yó'o dentro antes de adjuntar.
feedback-cut = Texto demasiado largo te ni cortar. Terminar descripción nuu navegador.
onboarding-step-summary = Resumen
onboarding-summary-title = Ndíi ya listo para sincronizar
onboarding-summary-text = Revisar tu'un ni elegir ndo'o. Para cambiar carpetas, usar Atrás; ndíi demás está nuu Preferencias.
onboarding-summary-account = Cuenta
onboarding-summary-mode = Drive sá'a
onboarding-summary-stream = Transmitir (archivos quedan nuu nube)
onboarding-summary-mirror = Espejo (un copia queda nuu computadora ndí)
onboarding-summary-mount = Carpeta Google Drive
onboarding-summary-folders = Carpetas computadora
onboarding-summary-no-folders = Ninguna
onboarding-summary-excluded = Subcarpetas excluidas
onboarding-summary-no-excluded = Ninguna
onboarding-take-tour = Tomar recorrido
tour-status-title = Estado sincronización
tour-status-text = Nde'e na ndíi kúu sincronizado te qué falta subir, te pausar o reanudar.
tour-search-title = Buscar
tour-search-text = Encontrar archivos Drive por sivi o por contenido.
tour-nav-title = Actividad te carpetas
tour-nav-text = Actividad, carpetas conectadas, archivos sin conexión, elementos compartidos te notificaciones están ndí.
tour-account-title = Cuenta ndo'o
tour-account-text = Nde'e almacenamiento ndo'o, cambiar cuentas o agregar otra.
tour-more-title = Mas opciones
tour-more-text = Preferencias, enviar tu'un te ndíi demás que app ofrece.
tour-next = Siguiente
tour-done = Ya kúu
pref-take-tour = Tomar recorrido ventana principal
