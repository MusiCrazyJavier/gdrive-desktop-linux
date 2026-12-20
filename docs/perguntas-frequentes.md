# Preguntas frecuentes

**¿La app es de Google?**
No. Es un cliente no oficial y de código abierto, que usa las API públicas de Google Drive.

**¿Por qué necesito crear un ID de cliente?**
La app no tiene servidores ni credenciales propias. Tú creas tu ID de cliente en Google Cloud y solo
tú lo usas. El paso a paso está en la [guía del ID de cliente](guia-client-id.md).

**¿Los archivos ocupan espacio en mi disco?**
En el modo Transmisión, solo lo que abres o marcas como «Disponible sin conexión» queda en el disco.
El resto vive en la nube y aparece en la carpeta de Drive como si estuviera en la computadora.

**¿Puedo usarla sin internet?**
Sí, con los archivos que están sin conexión o ya en caché. Lo que modifiques sin internet se sube
cuando vuelve la conexión.

**Borré un archivo sin querer. ¿Y ahora?**
Los archivos borrados van a la papelera de Drive (la carpeta oculta `.Papelera de Drive` dentro de
la carpeta de Drive) y se pueden restaurar desde ahí o desde la web.

**¿Dónde están los registros para reportar un problema?**
Ejecuta `journalctl --user -u gdrive-desktop-linuxd` para ver los registros del servicio. Abre un
reporte en <https://github.com/MusiCrazyJavier/gdrive-desktop-linux/issues>.
