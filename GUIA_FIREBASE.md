# Activar la nube de RecuerdaMed (Firebase)

La app ya trae todo el código de la nube. Solo falta crear el proyecto en Firebase,
que es gratis (plan Spark) y se hace desde el navegador, también desde el teléfono.

## 1. Crear el proyecto

1. Entra en <https://console.firebase.google.com> con tu cuenta de Google.
2. **Crear un proyecto** → nombre: `RecuerdaMed` → Google Analytics: puedes desactivarlo.

## 2. Añadir la app Android

1. En la página del proyecto, toca el icono de **Android**.
2. **Nombre del paquete:** `com.recuerdamed.app` (exactamente así).
3. **Sobrenombre:** RecuerdaMed.
4. **Certificado SHA-1** (necesario para entrar con Google):
   `F5:A7:3F:16:39:6E:35:1B:68:EF:67:DB:0D:0E:6D:65:7D:08:78:9E`
   Es la huella de la clave con la que se firman las APK de prueba en esta PC.
5. **Registrar app** → **Descargar google-services.json** → envíame ese archivo.
   (Va dentro de la app: no es una contraseña, pero no hace falta publicarlo.)
6. Los demás pasos del asistente (SDK, Gradle) ya están hechos: toca Siguiente hasta terminar.

## 3. Activar el inicio de sesión

**Compilación** → **Authentication** → **Comenzar** → pestaña **Método de acceso**:

- **Correo electrónico/contraseña** → Habilitar → Guardar.
- **Google** → Habilitar → elige tu correo de asistencia → Guardar.

## 4. Crear la base de datos

**Compilación** → **Firestore Database** → **Crear base de datos**:

- **Ubicación:** la más cercana a tus usuarios. No se puede cambiar después.
  Para Latinoamérica: `southamerica-east1 (São Paulo)`; si la mayoría está en
  México o Centroamérica, `nam5 (Estados Unidos)` da menos latencia.
- **Modo producción** (las reglas del paso 5 dan el acceso correcto).

## 5. Pegar las reglas de seguridad

**Firestore Database** → pestaña **Reglas** → borra lo que hay, pega el contenido
del archivo `firestore.rules` → **Publicar**.

Las reglas hacen que cada persona solo la vean las cuentas con las que se
compartió, que solo entre alguien con un código válido y que una dosis tomada no
pueda volver a pendiente. (Las probé en el emulador con tres cuentas.)

## Para publicar en Play Store (más adelante)

- Cuando crees tu clave de publicación (ver README), añade su **SHA-1 y SHA-256** en
  Configuración del proyecto → Tus apps. Si usas la firma de apps de Google Play,
  añade también la SHA-1 que muestra Play Console.
- Google Play pide **política de privacidad** y, como hay cuentas, un **enlace web
  para pedir el borrado de la cuenta** (dentro de la app ya se puede borrar).
- En la sección **Seguridad de los datos** declara que guardas datos de salud
  (medicamentos), cifrados en tránsito, y que el usuario puede borrarlos.

## Probar sin proyecto real (para desarrollo)

```
firebase emulators:start --project demo-recuerdamed --only auth,firestore
flutter build apk --release --dart-define=FIREBASE_EMULADOR=10.0.2.2
```

El emulador de Firestore usa el puerto 8085 y el de Auth el 9099 (`firebase.json`).

Si `android/app/google-services.json` existe, Android inicia Firebase con el
proyecto real antes que la app, y la app usa ese id de proyecto aunque hable con
el emulador. En ese caso arranca el emulador con `--project recuerdamed-85fa7`
(sigue siendo todo local: Auth y Firestore no tocan el proyecto real).

## Compilar con la nube apagada

Mientras Authentication no esté activado en la consola, compila así para que la app no
muestre la cuenta ni la nube (aunque `google-services.json` esté en `android/app/`):

```
flutter build apk --release --split-per-abi --dart-define=SIN_NUBE=true
```

Cuando Authentication esté listo, compila sin `--dart-define=SIN_NUBE=true`.
