# Seguridad

## Cómo reportar una vulnerabilidad

No abras un *issue* público para fallos de seguridad.

Usa el **reporte privado de vulnerabilidades** de GitHub:

https://github.com/MusiCrazyJavier/gdrive-desktop-linux/security/advisories/new

Incluye, si es posible:

- versión de la app y variante (`gdrive-desktop-linux` o GeraSync), distribución y escritorio;
- pasos para reproducir el problema;
- impacto esperado (confidencialidad, integridad, disponibilidad);
- ficheros o líneas de código relevantes y, si aplica, una prueba de concepto mínima;
- si el problema también afecta al proyecto original `junior9283/gdrive-desktop-linux`.

No incluyas tokens, contraseñas, claves privadas ni datos personales reales en el reporte. Si
necesitas mostrar un secreto, cámbialo por un valor de ejemplo.

## Alcance

En alcance:

- servicio (`gdrive-desktop-linuxd`), CLI, bandeja, ventana Tauri y servidor MCP;
- montaje FUSE, sincronización de carpetas, caché, base SQLite y manejo de archivos;
- OAuth, almacenamiento de tokens y actualizador;
- complementos de Dolphin, extensión GTK y scripts de instalación/empaquetado;
- workflows de CI/release.

Fuera de alcance: vulnerabilidades en Google Drive, GitHub, WebKitGTK, Qt/KDE o dependencias de
terceros sin un impacto propio demostrable (para esas, reporta también al proyecto correspondiente).

## Versiones soportadas

Se aceptan reportes sobre la última versión publicada (`1.4.x` en el momento de escribir esto) y
sobre la rama `main` del fork. Las versiones anteriores pueden recibir la corrección solo si el
fallo es crítico.

## Qué esperar

Este es un fork mantenido por una persona: se intentará confirmar el reporte y coordinarse para un
arreglo y una divulgación responsable, sin plazos garantizados. Si el fallo afecta al proyecto
original, se recomienda reportarlo también allí a través de su canal privado de seguridad.

## Buenas prácticas para contribuir

- No subas secretos ni credenciales al repositorio.
- Mantén las dependencias actualizadas y revisa los avisos de Dependabot y `cargo audit`.
- Las acciones de GitHub deben ir fijadas a un commit (SHA) completo.
