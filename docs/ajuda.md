# Ayuda

## Primeros pasos

1. Crea tu ID de cliente siguiendo la [guía del ID de cliente](guia-client-id.md).
2. Haz clic en el icono de Google Drive en la bandeja y elige **Iniciar sesión**.
3. Después del inicio de sesión, la carpeta `~/Google Drive` aparece con `Mi unidad` dentro, y también
   en el panel «Lugares» de Dolphin y en los favoritos de Nautilus, Nemo, Caja y Thunar (se puede
   desactivar en Preferencias). Las unidades compartidas, si la cuenta tiene alguna, quedan en
   `~/Google Drive/Unidades compartidas`. La primera vez que se lee un Drive grande, la ventana, la
   bandeja y `status` muestran **Leyendo tu Drive por primera vez…** con la cantidad de elementos
   leídos, en lugar de aparecer como si no hubiera cuenta.
4. El primer uso termina con un **Resumen** de lo elegido y ofrece el **recorrido** de la ventana
   principal, que también está en Preferencias.

## Varias cuentas

Desde el menú de la cuenta (la foto en la parte superior de la ventana), **Agregar otra cuenta** inicia
sesión con una cuenta de Google más, hasta 4. Cada cuenta recibe su propia carpeta,
`~/Google Drive (<correo>)`, y todas se sincronizan al mismo tiempo; en **Preferencias › Google
Drive**, **Cambiar** cambia la carpeta de la cuenta mostrada (vale después de reiniciar la app). Al
hacer clic en una cuenta de la lista se cambia la cuenta mostrada en la ventana. Cuando el acceso de
una cuenta vence, aparece con **Volver a iniciar sesión**; las demás siguen sincronizando. En **Más
opciones** está **Desconectar todas las cuentas**.

## Unidades compartidas

En **Preferencias › Unidades compartidas** hay dos pestañas en la parte superior: la lista de tus
unidades (abrir en la carpeta o en la web) y **Administrar unidades compartidas** (también se abre
desde la carpeta «Unidades compartidas», de la bandeja o de Más opciones). Ahí eliges qué unidades
aparecen en la carpeta «Unidades compartidas» de esta computadora y puedes crear una nueva. Las que
apagues desaparecen de la carpeta y dejan de sincronizarse; las que enciendas vuelven a aparecer y a
sincronizarse. Si la cuenta no pertenece a ninguna, el aviso aparece centrado en el recuadro. Mover un
archivo a una unidad compartida cambia quién puede verlo; mover una carpeta de Mi unidad a una unidad
no es posible desde la app y hay que hacerlo en Drive desde la web. La app avisa cuando un elemento va
a una unidad compartida o a la carpeta de otra persona, y cuando una unidad compartida tiene mucha
actividad.

## Réplica de Mi unidad

En **Preferencias › Google Drive**, **Replicar archivos** lleva Mi unidad completa a una carpeta común
de la computadora (sugerida junto a la carpeta de Google Drive; puedes elegir otra), disponible
incluso sin internet. Antes de confirmar, la ventana muestra cuánto se descargará y el espacio libre.
Las unidades compartidas siguen en la carpeta de Google Drive. **Transmitir archivos** vuelve al modo
anterior después de que todo lo modificado se sube, y puede mandar la carpeta de la Réplica a la
papelera del sistema.

## Carpetas de la computadora

En **Preferencias › Mi computadora**, **Agregar carpeta** sincroniza una carpeta de la computadora
con «Computadoras/<esta computadora>» en Drive, en ambos sentidos. En Dolphin, el botón derecho en
una carpeta fuera de Drive ofrece **Sincronizar esta carpeta con Google Drive**. Nada se borra
definitivamente: lo que borras en la computadora va a la papelera de Drive, y lo que sale de Drive va
a la papelera del sistema.

Las eliminaciones locales tienen una **ventana de gracia** de unos minutos antes de ir a la
papelera de Drive: si el mismo camino vuelve a aparecer en ese tiempo (por ejemplo, una herramienta
que regenera el proyecto), el contenido nuevo actualiza el mismo elemento de Drive en vez de crear
otro y dejar el anterior en la papelera. Si el archivo no vuelve, se aplica la política de
eliminación de la carpeta, que se elige en su menú **⋮**:

- **Mover a la papelera de Drive**: comportamiento de espejo habitual.
- **Conservar en Drive**: lo que se borra en la computadora no se borra en Drive; si el mismo
  camino vuelve a aparecer se sincroniza contra el elemento existente.

Si desaparecen muchos archivos a la vez, la carpeta se detiene y el aviso de **Preferencias** ofrece
**Mover a la papelera**, **Conservar en Drive** o **Pausar**. Una carpeta pausada no sincroniza
hasta que se reanuda desde su menú **⋮** (**Pausar sincronización** / **Reanudar sincronización**);
los archivos quedan intactos en ambos lados. Las carpetas de red no se pueden sincronizar. La
pestaña sugiere carpetas comunes (Documentos, Imágenes…) para agregar con un clic.

En la misma pestaña, **Carpetas excluidas de la sincronización** (también en **Carpetas conectadas**)
permite elegir subcarpetas dentro de las carpetas sincronizadas que no deben subirse ni descargarse.
En el primer uso, el paso **Carpetas de la computadora** ofrece elegir esas subcarpetas excluidas
antes de sincronizar: se guardan antes de agregar las carpetas, así que el primer escaneo ya las
deja fuera y nunca se suben a Drive.
Los archivos de una carpeta excluida quedan intactos en la computadora; si esa carpeta ya estaba en
Drive, se mueve a la papelera de Drive (recuperable por 30 días). También se puede excluir una
subcarpeta de una carpeta sincronizada desde el menú contextual del administrador de archivos:
**Google Drive › Agregar carpeta a exclusiones**. Quitar la exclusión vuelve a sincronizar la
carpeta desde cero. Si una carpeta conectada o excluida se borra por fuera de la app, la app lo
comprueba y deja de mostrarla en las listas (los archivos de Drive se conservan).

## Papelera

Borrar un archivo de la carpeta de Drive lo manda a la papelera de Drive, que lo guarda por 30 días.
La carpeta `.Papelera de Drive` muestra lo que hay ahí, solo lectura; para restaurar, arrastra el
elemento a una carpeta de Drive (si ya existe uno con el mismo nombre, se quedan los dos). La
papelera de Dolphin también restaura lo que se mandó por ella.

En **Preferencias › Almacenamiento** se ve la cuota de la cuenta (archivos de Drive, papelera, otros
servicios de Google y espacio libre), la papelera de Mi unidad y los archivos más pesados del Drive.
Desde la papelera se puede **Restaurar**, **Eliminar permanentemente** un elemento o **Vaciar
papelera**; las dos últimas acciones piden escribir un código aleatorio de cuatro dígitos para
evitar borrados accidentales y muestran antes el nombre o el tamaño de lo que se va a borrar. La
papelera de las unidades compartidas se administra por separado en Google Drive en la web. En
**Archivos más pesados** se pueden abrir los archivos en Drive, moverlos a la papelera o ver una
**Vista previa** con la miniatura que ya genera Google, sin descargar el archivo completo; si un
archivo no tiene miniatura, la vista previa no está disponible.

El menú de la cuenta y la tarjeta de aviso por almacenamiento lleno llevan a **Preferencias ›
Almacenamiento**, sin salir de la app.

## Memorias USB y tarjetas de memoria

Cuando se conecta una memoria USB, tarjeta o cámara, la app pregunta si quieres respaldarla. El
respaldo solo sube (no se borra nada del dispositivo ni de Drive) y va a
«Computadoras/<esta computadora>/<nombre del dispositivo>»; al final, el aviso dice que se puede
quitar el dispositivo con seguridad. En **Preferencias › Mi computadora** se puede respaldar cada vez
que el dispositivo se conecte, ignorarlo o desactivar la pregunta.

## La ventana principal

- **Barra superior:** búsqueda en línea (muestra los archivos mientras escribes, sin abrir otra
  ventana), botón de pausa/reanudar con icono (y un arco animado mientras se sincronizan archivos),
  Más opciones y el menú de la cuenta.
- **Inicio:** lo que requiere atención, los archivos sin conexión, las carpetas conectadas, los
  compartidos contigo, las unidades compartidas y Gemini.
- **Actividad de sincronización:** el estado actual de la cola arriba y una lista única con filtros
  **Todo**, **Sincronizados** y **Eliminados** (los últimos 50 de cada uno), con icono del tipo de
  archivo, nombre, ruta, tamaño, estado y hora. Clic en cualquier fila abre su carpeta contenedora;
  si el archivo fue eliminado y la carpeta ya no existe, avisa. El menú de cada fila permite abrir,
  copiar vínculo, compartir o cancelar una subida. Con las subidas en pausa, la cola aparece como
  «En pausa».
- **Barra lateral:** se reduce a iconos (Inicio, Actividad, Carpetas conectadas y Notificaciones)
  con el botón de dos rectángulos; el estado se recuerda en la ventana.
- **Notificaciones:** el historial de avisos.
- **Más opciones:** archivos sin conexión, lista de errores, preferencias de notificaciones,
  administrar unidades compartidas, preferencias, desconectar todas las cuentas y salir.
- **Preferencias:** una sola ventana con menú lateral: **Mi computadora**, **Google Drive**,
  **Configuración**, **Almacenamiento**, **Archivos sin conexión**, **Compartidos conmigo**,
  **Unidades compartidas** (con las pestañas lista y **Administrar unidades compartidas**),
  **Lista de errores**, **Preferencias de notificaciones** y **Acerca de** (con los vínculos
  centrados al final, sin leyenda). Las ventanas y accesos anteriores (bandeja, menús de la app,
  CLI) abren la sección correspondiente.
- **Notificaciones:** los avisos con acciones muestran el texto arriba y los botones en una línea
  propia; al atender una acción (o «No volver a mostrar», «Descartar»), el aviso desaparece de la
  lista y del historial.

## Archivos sin conexión

Usa `gdrive-desktop-linux pin <ruta>` en la terminal para dejar un archivo o carpeta disponible sin
conexión, y `gdrive-desktop-linux unpin <ruta>` para volver a dejarlo solo en la nube (lo mismo que
**Solo en línea** en el botón derecho, que libera espacio al instante). La pantalla **Archivos sin
conexión** muestra lo que está en la computadora y el espacio usado. Cambiar la carpeta de la caché en
la configuración lleva los archivos descargados al lugar nuevo sin reiniciar la app, con un aviso que
muestra el porcentaje.

## Idioma

En **Preferencias › Configuración › Idioma**, «Automático» usa el idioma del sistema cuando es
uno de los ofrecidos. Español (México), portugués (Brasil) e inglés ya vienen en el paquete; chino
mandarín, hindi, árabe estándar moderno, francés, ruso, náhuat, maya, mixteco y tsotsil se descargan
del repositorio del proyecto la primera vez que se eligen (o al arrancar si el sistema está en uno
de ellos) y quedan guardados en la carpeta de datos. La ventana, los menús, los avisos y las
notificaciones cambian al guardar; los nombres de las carpetas virtuales de la montura (como
«Mi unidad») toman el idioma nuevo después de reiniciar el servicio.

## Reglas de exclusión

En **Preferencias › Mi computadora › Reglas de exclusión** se escriben patrones tipo
`.gitignore`, uno por línea, para dejar archivos y carpetas fuera de la sincronización de todas
las carpetas sincronizadas, del respaldo de dispositivos y de la réplica. Un patrón no sube ni
baja nada y nunca borra de ninguno de los lados; si un archivo ya estaba sincronizado cuando se
agrega la regla, se queda como está hasta que la regla se quite. Un `/` al inicio o en medio
ancla el patrón a la raíz de la carpeta; sin `/` vale para cualquier profundidad; `*`, `?`,
`[abc]`, `**`, `!` y `#` funcionan como en git. El botón **Agregar carpetas generadas comunes**
añade de una vez patrones para `node_modules/`, `dist/`, `build/`, `target/`, `.next/`,
`__pycache__/`, `.venv/`, `coverage/` y `.cache/`.

## Sincronización selectiva y en un solo sentido

Al agregar una carpeta en **Preferencias › Mi computadora**, además de la carpeta local se puede
elegir el destino en Drive —**Computadoras (respaldo)** o cualquier otra carpeta de Mi unidad o de
una unidad compartida— y el sentido de la sincronización: **En ambos sentidos**, **Solo subir
(respaldo)** o **Solo descargar**.

- **Solo subir:** lo que cambia en el computador sube al Drive; lo que cambia o se borra en el
  Drive no se baja ni borra la copia local, y borrar en el computador tampoco borra en Drive. Si
  ambos lados cambiaron, la versión local sube como copia con sufijo de conflicto sin sobrescribir
  la del Drive.
- **Solo descargar:** el computador sigue al Drive. Una edición local nunca sube: se conserva como
  copia con sufijo de conflicto y la versión del Drive vuelve al camino; un archivo borrado en el
  computador se restaura; un archivo que sale del Drive sin edición local va a la papelera del
  sistema; si se editó aquí y se borró en Drive, la edición local queda en el computador.
- Los archivos que solo existen en el lado que no corresponde no se borran: al agregar un par
  selectivo, lo que ya estaba en la carpeta local o en la carpeta de Drive se conserva.
- El sentido actual aparece en cada fila y se puede cambiar después desde el menú **⋮** de la
  carpeta (*En ambos sentidos*, *Solo subir* o *Solo descargar*) sin reiniciar la app.

## Red local (caché entre equipos)

En **Preferencias › Configuración › Red local** hay dos opciones, desactivadas de fábrica:

- **Descargar archivos de otros equipos de esta red local:** antes de pedir un bloque a Google
  Drive, el motor busca un equipo de la misma cuenta en la red local que tenga ese archivo
  completo y la misma versión (MD5); si no lo encuentra o falla, sigue desde Drive sin cambiar
  nada. Ayuda a las lecturas del streaming, a los archivos fijados sin conexión, al modo Réplica y
a las carpetas sincronizadas con Computadoras.
- **Compartir mis archivos en caché con otros equipos de esta red local:** el servicio anuncia
  la cuenta (por una huella HMAC, sin correo ni nombres de archivo) y ofrece solo archivos
  comunes completos, sin ediciones locales pendientes.

La clave de la cuenta se guarda en las `appProperties` privadas de la carpeta de apoyo de este
computador en Drive, de modo que los demás equipos de la cuenta la obtienen solos. Las
conexiones se autentican con HMAC-SHA256 y el contenido viaja cifrado (ChaCha20-Poly1305). Nada
se comparte si la opción correspondiente está apagada.

Debajo de las opciones, el panel de **Red local** muestra los equipos conectados (solo tras
autenticarse), los bytes descargados de otros equipos y los compartidos con ellos, con los
botones **Actualizar** y **Regenerar clave**. Al regenerar la clave se crea otra para las cuentas
conectadas y los demás equipos la recogen del Drive en menos de un minuto; hasta entonces no
descargan archivos entre sí.

## Carpetas de red (NAS)

Las carpetas en volúmenes de red o FUSE (NFS, SMB/CIFS, SMB2, AFS, 9P, Ceph, sshfs y similares)
se pueden agregar en **Preferencias › Mi computadora** igual que una carpeta local. El
configurador las marca como *Carpeta de red (NAS)* y, por defecto, propone **Solo subir
(respaldo)**, aunque se puede elegir En ambos sentidos, Solo subir o Solo descargar antes de
confirmar.

Estas carpetas no usan inotify: se comparan al agregarlas y después cada **6 horas** (o al
pulsar **Actualizar la carpeta** en el menú contextual, o al cambiar el sentido). En pares de
dos sentidos o de descarga, los cambios que llegan del Drive siguen apareciendo por los avisos
del motor. Si el volumen de red desaparece o se desmonta, el par se detiene sin modificar el
Drive. La Réplica de Mi unidad sigue sin aceptar volúmenes de red.

## Conversión de Documentos de Google

En **Preferencias › Configuración › Documentos de Google** se elige cómo se guardan los
Documentos, Hojas de cálculo y Presentaciones de Google dentro de las carpetas sincronizadas
(carpetas del computador, Réplica y respaldos):

- **Desactivada** (predeterminado): siguen como punteros `.gdoc`, `.gsheet` y `.gslides` en la
  Réplica y se abren en el navegador; en las carpetas del computador no se descargan.
- **Microsoft Office**: se guardan como `.docx`, `.xlsx` y `.pptx` editables.
- **OpenDocument**: se guardan como `.odt`, `.ods` y `.odp` editables.

Al guardar un archivo convertido, la próxima comparación lo envía de vuelta al Drive y sustituye
el contenido del mismo Documento de Google (no crea otro archivo); un cambio hecho en la web se
descarga como exportación nueva. Si ambos lados cambian, la copia local queda con el sufijo de
conflicto y sube como archivo binario aparte, y la versión del Drive vuelve al camino original.
Cambiar de formato o desactivar la conversión manda las copias sin cambios locales a la papelera
del sistema y deja las editadas como archivos binarios propios (o restaura los punteros). El
formato se aplica al momento en las carpetas que ya están sincronizando, sin reiniciar. Los tipos
sin formato editable (Formularios, Dibujos y demás) no se convierten. La montura de Transmisión
sigue mostrando los punteros.

## Navegador de nube

En la barra lateral de la ventana principal, **Navegador de nube** muestra los archivos y
carpetas de la cuenta sin abrir Google Drive en el navegador ni depender de la montura. En la
cabecera, junto al título, se elige entre **Mi unidad**, **Compartidos conmigo** y cada unidad
compartida habilitada, seguido del filtro que busca por nombre solo dentro de la carpeta abierta;
las migas de pan vuelven a cualquier carpeta anterior.

En la lista, las carpetas van primero; al hacer clic en una carpeta se entra y en un archivo se
abre en el navegador. El botón **Nuevo** abre el menú para crear un Documento, una Hoja de
cálculo o una Presentación de Google (que se abre en el navegador al crearse) o una carpeta nueva
(que queda destacada en la lista). Los elementos creados o abiertos se guardan en el apartado
**Recientes** al inicio de la vista, persistente por cuenta, para que no desaparezcan aunque la
lista esté ordenada por nombre. El menú **⋮** de cada fila permite abrir la carpeta, abrir en la
web, copiar el vínculo, **Compartir** (en los elementos propios) y **Mover a la papelera** (con
confirmación; sigue en la papelera de Drive y se puede restaurar desde la web). En
**Compartidos conmigo** se ve quién compartió cada elemento y no se ofrecen crear ni eliminar; las
carpetas compartidas se abren en la web.

La navegación por **Mi unidad** y las unidades compartidas habilitadas sale del banco local de la
cuenta (funciona también sin conexión para listar y filtrar); crear, eliminar, copiar el vínculo,
abrir y la lista de **Compartidos conmigo** necesitan conexión con Drive. **Actualizar** consulta
los cambios de Drive antes de recargar la carpeta: si un Documento, una Hoja de cálculo o una
Presentación se renombra en la web, la lista y **Recientes** muestran el nombre nuevo.

## Modo headless (servidor)

Para computadores sem área de trabalho (servidores), o serviço pode rodar com
`gdrive-desktop-linuxd --headless` (ou `GDL_HEADLESS=1`). Nesse modo:

- **Não monta o FUSE** nem altera Locais do Dolphin, favoritos GTK, Baloo ou ações do COSMIC;
  também não consulta atualizações nem dispositivos removíveis. A pasta da montagem não é criada;
  o que sincroniza são as **carpetas do computador** (`Carpetas conectadas`).
- **Credenciais em arquivo**: sem o chaveiro do sistema (Secret Service), o login fica em
  `<config_dir>/headless-tokens.json` com permissão `0600`; proteja esse arquivo como uma senha.
- Continua atendendo pelo D-Bus da sessão (use `systemd --user` ou `dbus-run-session`), então a
  CLI e o serviço funcionam sem janela nem bandeja. A **Réplica** é recusada nesse modo.

Roteiro típico:

```sh
gdrive-desktop-linuxd --headless &
gdrive-desktop-linux login                 # imprime o link para abrir no navegador de outra máquina
gdrive-desktop-linux add-folder /srv/dados --direction upload-only
gdrive-desktop-linux folders               # conta, id, sentido, estado, exclusões e caminho
gdrive-desktop-linux set-folder-direction 1 download-only
gdrive-desktop-linux set-preference DocsConversion '"office"'
gdrive-desktop-linux status
gdrive-desktop-linux remove-folder 1
```

As regras de exclusão (`IgnoreRules`), pastas excluídas (`ExcludedFolders`), conversão de
Documentos Google (`DocsConversion`) e demais preferências continuam valendo e podem ser
alteradas com `set-preference` (valor em JSON) ou editando `preferences.toml`.

## Menú contextual

En los archivos y carpetas de Drive (también en las carpetas sincronizadas locales, fuera de la
montura), el administrador de archivos gana el submenú **Google Drive**: abrir en el navegador,
copiar el vínculo (el aviso dice quién puede abrir), **Disponible sin conexión** o solo en línea,
**Compartir** (personas, roles y acceso general), **Administrar versiones** (descargar, restaurar o
conservar para siempre), **Agregar acceso directo a Drive** (eligiendo la carpeta) y, en los archivos
de Office, abrir en Documentos, Hojas de cálculo o Presentaciones. En una carpeta que aún no se
sincroniza, el submenú muestra solo **Agregar a Carpetas Sincronizadas**; al sincronizarla, el menú
completo aparece en cuanto el archivo queda en el Drive. En una carpeta dentro de una carpeta
sincronizada también aparece **Agregar carpeta a exclusiones**, que la añade a la lista de
exclusiones de Preferencias. En Dolphin, Nautilus,
Nemo y Caja, cada archivo muestra también una insignia: en la nube, descargado (en caché, por haber
sido abierto), sin conexión (fijado), sincronizando, en conflicto o con error (el «!» desaparece
cuando la subida sale bien).

En KDE, la app saca la carpeta de Drive del indexador de archivos (Baloo), que descargaría todo para
leer el contenido; las demás carpetas excluidas siguen como estaban. Desinstalar deshace el cambio.

## Actividad sospechosa en los archivos

Si muchos archivos se reescriben de un modo que recuerda a un virus que cifra archivos (veinte en un
minuto), o se renombran a extensiones de archivo cifrado como `.locked`, la app pausa las subidas de
la cuenta y avisa. Las versiones anteriores siguen en Drive. **Revisar** abre la lista de errores,
**Reconozco esta actividad** reanuda y no vuelve a avisar en una hora (por ejemplo, cuando tú mismo
estás cifrando archivos) y **Permitir la sincronización** reanuda. Los mismos botones están en la
tarjeta de Inicio y en la lista de errores mientras la pausa siga activa; en esa lista, los
archivos retenidos aparecen en su propio grupo, sin contar como errores, y desaparecen al reanudar.
Las fotos, videos, `.zip` y otros formatos ya comprimidos no cuentan.

## Elementos recuperados

Si los datos de la app de una cuenta se dañan (corte de luz, disco defectuoso), la app los guarda en
una carpeta `recuperacion` y lee la cuenta de nuevo desde Drive. Las ediciones que aún no se habían
subido van a Lost and Found, en la carpeta «Recuperados <fecha>»; el aviso «Elementos recuperados»
lleva hasta ellas. Nada se reenvía solo: mueve de vuelta a la carpeta de Drive lo que quieras
conservar. En el aviso de Lost and Found, **Mover todo a…** lleva todo a una carpeta elegida, sin
sobrescribir nada.

## Asistentes de IA (MCP)

El programa `gdrive-desktop-linux-mcp` permite que un asistente compatible con Model Context Protocol
consulte el estado y el vínculo de una ruta, vea las carpetas supervisadas, abra la ventana Compartir
con un correo ya escrito y agregue una carpeta a la sincronización. Solo acepta carpetas visibles
dentro de tu carpeta personal y nunca comparte nada sin que lo confirmes. El README muestra cómo
registrar el servidor en tu cliente.

## Actualizaciones

Una vez al día la app busca una versión nueva, y también al abrir **Preferencias › Acerca de**. Si la
encuentra, la notificación, el menú de la bandeja y **Preferencias › Acerca de** ofrecen **Actualizar
ahora** o **Después** (que vuelve a ofrecer al día siguiente). Actualizar ahora descarga el paquete
del formato que instalaste, verifica la firma del proyecto e instala; en los paquetes `.deb`, `.rpm`
y de Arch, el sistema pide la contraseña de administrador (cancelar no cambia nada). Al final, el
servicio, la bandeja y la ventana vuelven ya en la versión nueva, con el aviso «Actualizado». Las
instalaciones compiladas desde el código solo reciben el aviso y el enlace de la versión.

## Algo salió mal

En **Más opciones**:

- **Enviar comentarios** abre en el navegador un issue del proyecto ya rellenado con la versión y el
  sistema; marca «Incluir información de diagnóstico» para generar el paquete y adjuntarlo.
- **Generar información de diagnóstico** guarda en el Escritorio un `.tar.gz` con los registros, el
  sistema y las preferencias, sin tokens, contraseñas ni correos completos.
- **Activar el registro detallado** guarda más detalles en los registros por un día (o hasta
  desactivarlo).
- **Restablecer los datos locales** borra los datos de la app de la cuenta en esta computadora y la
  lee de nuevo desde Drive, con el mismo inicio de sesión (solo sin subidas pendientes).

Con «Enviar informes de error automáticamente» activado en Preferencias, después de un fallo la app
ofrece abrir el issue con el informe; quien envía eres tú.

Mira también las [preguntas frecuentes](perguntas-frequentes.md) y los issues en
<https://github.com/MusiCrazyJavier/gdrive-desktop-linux/issues>.
