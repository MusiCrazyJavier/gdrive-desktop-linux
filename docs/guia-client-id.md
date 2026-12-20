# Guía: crear tu ID de cliente de Google

gdrive-desktop-linux no viene con una identidad propia en Google. Cada persona crea la suya, gratis,
en Google Cloud. Toma unos 10 minutos y solo hay que hacerlo una vez.

El primer uso de la app trae esta misma guía, con un botón que abre cada página de Google Cloud y
botones para copiar los permisos y las direcciones de la pantalla de consentimiento.

El ID de cliente y el secreto se guardan en el llavero del sistema (KWallet o GNOME Keyring), junto
con el inicio de sesión, y nunca en un archivo.

## 1. Crear un proyecto

1. Abre la [consola de Google Cloud](https://console.cloud.google.com/) con la cuenta de Google que
   vas a usar.
2. En el selector de proyectos, en la parte superior de la página, haz clic en **Nuevo proyecto**.
3. Ponle un nombre (por ejemplo, `Drive en Linux`) y haz clic en **Crear**.
4. Comprueba que el proyecto nuevo esté seleccionado antes de seguir.

## 2. Habilitar la API de Google Drive

1. En el menú, abre **API y servicios → Biblioteca**.
2. Busca **Google Drive API**, ábrela y haz clic en **Habilitar**.

## 3. Configurar la pantalla de consentimiento

1. Abre **Google Auth Platform → Marca** y haz clic en **Comenzar**.
2. Escribe el nombre de la app (por ejemplo, `Drive en Linux`) y tu correo de soporte.
3. En **Público**, elige **Externo**. Escribe el correo de contacto, acepta la política y haz clic en
   **Crear**.
4. De vuelta en la página **Marca**:
   - **No subas un logotipo.** Con logotipo, Google exige una verificación larga antes de publicar. Si
     ya subiste uno, haz clic en **Quitar**.
   - En **Dominio de la app**, llena con las páginas del sitio del proyecto (sirven para cualquier
     persona):

     | Campo | Valor |
     |---|---|
     | Página principal de la aplicación | `https://musicrazyjavier.github.io/gdrive-desktop-linux/` |
     | Vínculo de la Política de Privacidad | `https://musicrazyjavier.github.io/gdrive-desktop-linux/politica-de-privacidade.html` |
     | Vínculo de los Términos del servicio | `https://musicrazyjavier.github.io/gdrive-desktop-linux/termos-de-uso.html` |

   - En **Dominios autorizados**, haz clic en **Agregar dominio** y escribe `musicrazyjavier.github.io`.
   - Haz clic en **Guardar** al final de la página.

## 3.1. Elegir los permisos (scopes)

1. Abre **Google Auth Platform → Acceso a los datos** y haz clic en **Agregar o quitar permisos**.
2. Al final del panel, en **Agregar permisos manualmente**, pega los tres, separados por comas, y
   haz clic en **Agregar a la tabla**:
   - `https://www.googleapis.com/auth/drive`
   - `openid`
   - `email`
3. Comprueba que los tres quedaron marcados en la tabla y haz clic en **Actualizar**.
4. De vuelta en la página, haz clic en **Guardar** al final. **Sin Guardar, nada se queda grabado.**
5. Al final, `email` y `openid` aparecen en **Permisos no sensibles** y `drive` en
   **Tus permisos restringidos**.

## 3.2. Publicar la app

1. Abre **Google Auth Platform → Público** y haz clic en **Publicar app**, luego en **Confirmar**.
2. Si aparece *«Para publicar la app, completa la configuración en la página de marca»*, falta algún
   campo de **Dominio de la app** o hay un logotipo subido: vuelve al punto 4 del paso 3.
3. Después de publicar, Google muestra *«Tu app debe verificarse»*. Puedes ignorarlo: sin la
   verificación, la app funciona para hasta 100 cuentas.

> **Importante:** no dejes la app «en prueba». En ese modo Google invalida el inicio de sesión cada
> 7 días, y solo entran las cuentas agregadas en **Usuarios de prueba**. En producción, sin
> verificación, la app sigue siendo privada: solo quien tenga tu ID de cliente puede usarla.

## 4. Crear la credencial

1. Abre **API y servicios → Credenciales**.
2. Haz clic en **Crear credenciales → ID de cliente de OAuth**.
3. En **Tipo de aplicación**, elige **Aplicación de escritorio**.
4. Ponle un nombre y haz clic en **Crear**.
5. Copia el **ID de cliente** y el **Secreto del cliente**. Los vas a pegar en el primer inicio de
   sesión.

## 5. Primer inicio de sesión

1. En el primer uso de la app, pasa de la guía (Continuar) y pega el ID y el secreto.
2. El navegador abre la página de inicio de sesión de Google. Elige la cuenta.
3. Como la app no pasó la verificación de Google, aparece el aviso **«Google no ha verificado esta
   app»**. Haz clic en **Avanzado → Ir a (nombre de la app) (no seguro)**. El aviso existe porque la
   app es tuya y no se envió a Google para revisión; los datos solo viajan entre tu computadora y
   Google.
4. Autoriza el acceso a Google Drive. La página muestra «¡Listo! Ya puedes cerrar esta ventana y
   volver a la app.»

## Problemas comunes

| Mensaje | Qué hacer |
|---|---|
| «Para publicar la app, completa la configuración en la página de marca» | Faltan la página principal, la política o el dominio autorizado, o hay un logotipo subido. Corrígelo en el punto 4 del paso 3, guarda y publica de nuevo. |
| `access_denied` o «acceso denegado» | Hiciste clic en Cancelar, o la app sigue «en prueba» y tu cuenta no está en **Usuarios de prueba**. Publica la app (paso 3.2) o agrega tu cuenta en **Público → Usuarios de prueba**. |
| `redirect_uri_mismatch` | La credencial no es del tipo **Aplicación de escritorio**. Crea una nueva (paso 4). |
| El inicio de sesión deja de funcionar después de una semana | La app se quedó «en prueba». Publícala en producción (paso 3.2) e inicia sesión otra vez. |
| «Google Drive API has not been used in project…» | La API de Drive no está habilitada en el proyecto (paso 2). |
