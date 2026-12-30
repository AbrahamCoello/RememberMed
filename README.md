# RecuerdaMed - Recordatorios de Medicamentos

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.27.2-blue.svg" alt="Flutter Version">
  <img src="https://img.shields.io/badge/Dart-3.6.1-blue.svg" alt="Dart Version">
  <img src="https://img.shields.io/badge/Platform-Android-green.svg" alt="Platform">
</p>

## 📱 Descripción

RecuerdaMed es una aplicación móvil moderna para Android que ayuda a los usuarios a gestionar sus medicamentos con recordatorios inteligentes y notificaciones escalonadas. La app garantiza que nunca olvides tomar tus medicamentos a tiempo.

## ✨ Características Principales

### 🔔 Sistema de Notificaciones Inteligente
- **Recordatorio previo**: 15 minutos antes de la hora programada
- **Notificación principal**: A la hora exacta con 3 acciones rápidas
  - ✓ Marcar como tomada
  - ⏱ Posponer 10 minutos
  - ✗ Omitir
- **Escalada de alertas**: Si no se confirma la toma:
  - 1ra alerta a los 5 minutos
  - 2da alerta a los 10 minutos
  - 3ra alerta a los 15 minutos (con pantalla completa, sonido y vibración)

### 💊 Gestión Completa de Medicamentos
- Múltiples tipos: pastillas, cápsulas, jarabes, gotas, inyecciones, inhaladores, cremas
- Personalización con colores e iconos
- Notas adicionales (ej: "Tomar con comida")

### 📅 Frecuencias Flexibles
- **Diaria**: Todos los días a horas específicas
- **Días específicos**: Lunes, miércoles, viernes, etc.
- **Intervalo de horas**: Cada 8 horas, cada 12 horas, etc.
- **Ciclos**: 3 días sí, 2 días no
- **Periodos**: Tratamientos de duración limitada (7 días, 14 días, etc.)

### 📊 Control de Stock
- Seguimiento automático de cantidad restante
- Alertas de stock bajo
- Recordatorio de reabastecer con X días de anticipación
- Cálculo inteligente de cuántos días quedan

### 📈 Historial y Adherencia
- Estadísticas diarias, semanales y mensuales
- Porcentaje de adherencia
- Rachas de cumplimiento
- Calendario visual con código de colores

### 📄 Informe para el médico
- Resumen en pantalla y PDF (Carta o A4) por persona y periodo
- Medicamentos con frecuencia e indicaciones, cumplimiento por medicamento y
  registro de cada toma (a tiempo, tarde, omitida o sin registrar)
- Se comparte por WhatsApp, correo o Drive, o se imprime con el visor de Android

### 👪 Modo cuidador (varias personas)
- Perfiles con nombre, emoji y color (familiares, mascotas…)
- Cada medicamento pertenece a una persona; se puede ver a una o a todas
- Los avisos dicen de quién es el medicamento ("Hora del medicamento de Mamá")

### 🏠 Widget de pantalla de inicio
- Muestra la próxima dosis (y la siguiente) sin abrir la app
- Se mantiene al día solo: se redibuja a la hora de cada dosis y al cambiar el día

### 👋 Guía de bienvenida
- Presenta la app, pide el nombre, explica y pide los permisos de los avisos
  y ofrece añadir el widget. Quien ya tenía medicamentos no la ve.

### ☁️ Cuenta y nube (Firebase)
- Entrar con Google o con correo; los datos se sincronizan entre teléfonos
- Funciona sin conexión: todo se guarda primero en el teléfono y se sube después
- Compartir una persona con otra cuenta con un código de 6 letras (48 h): los dos
  ven y marcan las tomas y reciben los avisos
- Cerrar sesión y borrar la cuenta con sus datos de la nube desde la app
- Sin `android/app/google-services.json` la app funciona igual, sin nube.
  Cómo crear el proyecto: [GUIA_FIREBASE.md](GUIA_FIREBASE.md)

### 🎨 Interfaz Moderna
- Material Design 3
- Modo claro y oscuro
- Animaciones fluidas
- Fácil de usar

## 🛠️ Tecnologías Utilizadas

- **Framework**: Flutter 3.27.2
- **Lenguaje**: Dart 3.6.1
- **Base de datos**: Isar 3 vía `isar_community` (NoSQL local, compatible con páginas de 16 KB)
- **Estado**: Riverpod
- **Navegación**: go_router
- **Notificaciones**: flutter_local_notifications
- **Animaciones**: flutter_animate
- **Zona horaria**: timezone + flutter_timezone

## 📋 Requisitos Previos

- Flutter SDK 3.27.2 o superior
- Android SDK (API 21+)
- Android Studio o VS Code con extensiones de Flutter

## 🚀 Instalación y Configuración

### 1. Clonar el repositorio

```bash
git clone <repository-url>
cd rememberme_app   # la carpeta conserva su nombre original
```

### 2. Instalar dependencias

```bash
flutter pub get
```

### 3. Generar código de Isar

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Zona horaria

No hay que configurar nada: la app lee la zona horaria real del teléfono con
`flutter_timezone` (por ejemplo `America/Mexico_City` o `Europe/Madrid`). Si no
pudiera leerla, usa UTC; los avisos se programan como instantes absolutos, así
que siguen sonando a su hora.

### 5. Ejecutar la aplicación

```bash
flutter run
```

## 📱 Permisos de Android

La app requiere los siguientes permisos (ya configurados en AndroidManifest.xml):

- `POST_NOTIFICATIONS`: Para mostrar notificaciones
- `SCHEDULE_EXACT_ALARM`: Para alarmas exactas (Android 12+)
- `USE_EXACT_ALARM`: Para usar alarmas exactas
- `RECEIVE_BOOT_COMPLETED`: Para reprogramar alarmas después de reinicio
- `VIBRATE`: Para vibración en alertas
- `USE_FULL_SCREEN_INTENT`: Para alertas de pantalla completa
- `WAKE_LOCK`: Para despertar el dispositivo

## 🏗️ Estructura del Proyecto

```
lib/
├── database/           # Configuración de Isar
│   └── database.dart
├── models/            # Modelos de datos
│   ├── enums.dart
│   ├── frecuencia.dart
│   ├── medicamento.dart
│   └── dosis.dart
├── providers/         # Providers de Riverpod
│   ├── database_provider.dart
│   ├── medicamento_provider.dart
│   ├── dosis_provider.dart
│   └── estadisticas_provider.dart
├── services/          # Servicios de la app
│   ├── notification_service.dart   # Canales, avisos, IDs y zona horaria
│   ├── notification_actions.dart   # Botones de la notificación (segundo plano)
│   ├── dose_service.dart           # Dosis: generar, tomar, posponer, sincronizar
│   └── dose_scheduler_service.dart # Cálculo de horas según la frecuencia
├── ui/
│   ├── screens/      # Pantallas (hoy, medicamentos, historial, alta/edición)
│   ├── widgets/      # Widgets reutilizables
│   │   └── dose_card.dart
│   └── theme/        # Tema de la app
│       └── app_theme.dart
├── router/           # Configuración de rutas
│   └── app_router.dart
└── main.dart         # Punto de entrada

android/app/src/main/AndroidManifest.xml
    # Declara los receptores de flutter_local_notifications:
    # ScheduledNotificationReceiver (muestra los avisos programados),
    # ScheduledNotificationBootReceiver (los reprograma tras reiniciar o
    # actualizar) y ActionBroadcastReceiver (botones Tomada/Posponer/Omitir).
```

### Cómo funcionan los avisos

- Cada medicamento activo tiene dosis creadas para los próximos 7 días. La app
  completa los días que faltan al abrirse, al volver a primer plano y cada vez
  que se pulsa un botón de una notificación, sin duplicar dosis.
- Cada dosis programa 5 avisos (15 min antes, a la hora y 3 alertas). Android
  admite como máximo 500 alarmas por app, así que se programan como mucho 400,
  empezando por las dosis más cercanas.
- Los botones de la notificación funcionan con la app cerrada: se procesan en
  segundo plano, actualizan la dosis y el stock, y quitan las alertas restantes.
- Si la app no se abre ni se usa ninguna notificación durante más de 7 días,
  dejan de quedar dosis programadas. Abrirla una vez lo vuelve a poner al día.

## 🎯 Uso de la Aplicación

### Agregar un Medicamento

1. Presiona el botón flotante "+" en la pantalla principal
2. Completa los datos:
   - Nombre del medicamento
   - Dosis (ej: "500mg")
   - Tipo de medicamento
   - Frecuencia de toma
   - Stock inicial
   - Notas adicionales (opcional)
3. Presiona "Guardar"

### Gestionar Dosis del Día

En la pantalla "Hoy" verás:
- Tu próxima dosis destacada con tiempo restante
- Resumen estadístico del día
- Lista de todas las dosis programadas

Para cada dosis puedes:
- Tocar la tarjeta para ver acciones
- Marcar como tomada
- Posponer 10 minutos
- Omitir

### Notificaciones

Las notificaciones aparecerán automáticamente:
- **15 min antes**: "En 15 minutos: [Medicamento]"
- **A la hora**: "💊 Hora de tu medicamento" con botones de acción
- **Sin confirmar**:
  - 5 min después: "⚠️ ¡No olvides tu medicamento!"
  - 10 min después: "⚠️ ¡IMPORTANTE! Medicamento pendiente"
  - 15 min después: "🚨 ¡ALERTA!" con pantalla completa

## 🔧 Configuración Avanzada

### Personalizar Intervalos de Alerta

Edita el enum `TipoAviso` en `lib/services/notification_service.dart`. El campo
`minutos` es el desfase de cada aviso respecto a la hora de la dosis:

```dart
enum TipoAviso {
  recordatorio(offset: 0, minutos: -15),
  principal(offset: 1, minutos: 0),
  alerta1(offset: 2, minutos: 5),   // Cambiar a 10, 15, etc.
  ...
}
```

### Ajustar Stock Mínimo por Defecto

Edita `lib/models/medicamento.dart` constructor `Medicamento.nuevo`:

```dart
this.stockMinimo = 5, // Cambiar valor por defecto
```

## 🐛 Solución de Problemas

### Las notificaciones no aparecen

0. Pulsa el botón de la campana en la pantalla "Hoy": programa una notificación
   de prueba para dentro de 30 segundos con el mismo mecanismo que las dosis y
   muestra si faltan permisos, cuántos avisos hay programados y la zona horaria.
1. Verifica que los permisos estén otorgados en Configuración > Apps > RecuerdaMed
2. Desactiva la optimización de batería para la app
3. En algunos dispositivos (Xiaomi, Huawei), permite "inicio automático"

### Las alarmas no suenan después de reiniciar

- El receptor de arranque del plugin reprograma automáticamente las alarmas
- Si no funciona, abre la app una vez después del reinicio

### Error al compilar

```bash
# Limpiar y reconstruir
flutter clean
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

### Pruebas

```bash
flutter test
```

Cubren el cálculo de horas de cada frecuencia, los IDs y avisos de las
notificaciones, y las estadísticas de adherencia.

## 🎨 Icono y pantalla de arranque

- `assets/icon/`: capas del icono adaptativo (fondo con degradado, píldora y
  versión monocroma) e icono clásico. `assets/store/play_store_icon_512.png` es
  el icono para la ficha de Play Store.
- `assets/splash/`: logo para la pantalla de arranque (y versión reducida para
  Android 12+, que solo muestra una imagen dentro de un círculo).
- `android/app/src/main/res/drawable-*/ic_stat_recuerdamed.png`: icono pequeño de
  las notificaciones (silueta blanca).

Para regenerarlos tras cambiar las imágenes:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

## 🏪 Publicar en tiendas

- **Identificador**: `com.recuerdamed.app`. No se puede cambiar una vez publicada.
- **Firma**: crea una clave de subida y el archivo `android/key.properties`
  (los dos están en `.gitignore`; guárdalos en un lugar seguro, sin ellos no
  podrás publicar actualizaciones):

  ```bash
  keytool -genkey -v -keystore recuerdamed-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
  ```

  ```properties
  storePassword=tu-contraseña
  keyPassword=tu-contraseña
  keyAlias=upload
  storeFile=C:\ruta\a\recuerdamed-upload.jks
  ```

  Sin ese archivo, `flutter build apk --release` firma con la clave de
  depuración (solo vale para instalar a mano).
- **Play Store** pide un App Bundle: `flutter build appbundle --release`.
- **Revisar antes de enviar**: Google limita `USE_EXACT_ALARM` a apps de alarma o
  calendario y `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` a casos justificados; puede
  pedir una declaración de uso o que se cambie a `SCHEDULE_EXACT_ALARM`. También
  exige un `targetSdk` reciente y una política de privacidad.

## 📝 Notas Importantes

- Esta app es un **recordatorio**, no sustituye el consejo médico profesional
- Siempre consulta con tu médico sobre tu tratamiento
- La app funciona completamente offline (sin necesidad de internet)
- Los datos se guardan localmente en tu dispositivo

## 🚧 Funcionalidades Pendientes (Fase 2)

- [ ] Múltiples perfiles de usuario
- [ ] Exportar historial a PDF
- [ ] Widget de pantalla de inicio
- [ ] Fotos de medicamentos
- [ ] Contacto de emergencia con notificaciones SMS
- [ ] Respaldo en la nube
- [ ] Sincronización entre dispositivos

## 📄 Licencia

Este proyecto está bajo licencia MIT.

## 👨‍💻 Desarrollo

Desarrollado con ❤️ usando Flutter

---

**Versión**: 1.0.0  
**Fecha**: Noviembre 2026  
**Plataforma**: Android  
