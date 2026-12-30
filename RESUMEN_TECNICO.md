# Resumen Técnico - RecuerdaMed

## 📊 Estado del Proyecto

**Estado**: Core funcional, con notificaciones verificadas en un emulador Android 15  
**Pantallas**: Hoy, Medicamentos (con búsqueda y filtros), Historial y Alta/Edición, todas implementadas  
**Siguiente fase**: Funcionalidades avanzadas (ver "Pendiente")

## 🔧 Correcciones del 9 de diciembre de 2026

### Notificaciones (no llegaban a la hora de la dosis)
- **Causa principal**: el `AndroidManifest.xml` no declaraba los receptores de
  `flutter_local_notifications`. Android disparaba la alarma, pero nadie mostraba
  la notificación. La de prueba sí salía porque se mostraba al momento, sin alarma.
  Ahora se declaran `ScheduledNotificationReceiver`, `ScheduledNotificationBootReceiver`
  y `ActionBroadcastReceiver`.
- Las dosis solo se creaban al guardar el medicamento, para 7 días. Pasada una
  semana no quedaban dosis ni avisos. Ahora `DoseService.actualizarTodo()` completa
  los días que faltan sin duplicar, al abrir la app, al volver a ella y tras cada
  acción hecha desde una notificación.
- Los botones Tomada/Posponer/Omitir no hacían nada: el manejador de segundo plano
  solo escribía en el log y el de primer plano leía mal la acción. Ahora
  `notification_actions.dart` abre la base de datos en segundo plano y aplica la acción.
- Se respeta el límite de 500 alarmas de Android: se programan como máximo 400
  avisos, empezando por las dosis más cercanas, y se reconcilian con los ya
  programados en lugar de reescribirlos todos.
- Los IDs de notificación usan un hash FNV estable en lugar de `String.hashCode`.
- Se activa core library desugaring, que el plugin exige en Android anteriores a 8.0.
- Se eliminaron `BootReceiver`, `NotificationActionReceiver` y `FullScreenAlertActivity`:
  no se usaban (el plugin ya cubre esas funciones).

### Zona horaria
- `DateTime.now().timeZoneName` devuelve abreviaturas como "CST", así que siempre
  se acababa usando Ciudad de México. Ahora se lee la zona IANA real con
  `flutter_timezone`, y si falla se usa UTC.

### Datos y lógica
- El stock nunca bajaba: se usaba un `IsarLink` que nunca se rellenaba. Ahora el
  medicamento se busca por `medicamentoUuid`.
- Posponer desde una alerta tardía programaba la dosis en el pasado. Ahora se
  pospone desde el momento actual, y la hora original se guarda en `fechaHoraOriginal`.
- Un tratamiento con fecha de fin o un periodo largo generaba todas sus dosis de golpe.
  Ahora se generan como máximo los 7 días siguientes, y el último día del periodo se incluye completo.
- Los ciclos ya no generan dosis antes de su fecha de inicio. Un intervalo de 0 horas ya no cuelga la app.
- Al eliminar o editar un medicamento se borran sus dosis futuras pendientes.
- Los avisos de stock solo saltan al cruzar el umbral, no en cada toma.
- Las estadísticas se actualizan solas. Las dosis futuras ya no bajan la
  adherencia ni rompen la racha.
- El calendario incluye el último día del mes, y el detalle de un día ya no se
  queda cargando.

### Interfaz
- El botón de la campana programa una notificación real para dentro de 30 segundos
  y muestra un diagnóstico (permisos, avisos programados, zona horaria).
- Búsqueda y filtros en la lista de medicamentos; los medicamentos eliminados se pueden reactivar.
- Localización en español para los selectores de fecha y hora.
- Los errores al guardar se muestran en lugar de indicar "guardado".

### Xiaomi y otros fabricantes restrictivos
- En un Xiaomi real la prueba de 30 s llegaba pero el aviso de una dosis no:
  HyperOS/MIUI congela la app en segundo plano y bloquea sus alarmas.
- Todos los avisos (recordatorio de 15 min antes, aviso de la dosis y alertas)
  se programan como `alarmClock` (alarma de reloj): no se retrasan en reposo y
  los fabricantes los bloquean mucho menos. El sistema muestra el icono de
  alarma y la hora del próximo aviso.
- El recordatorio previo usa un canal nuevo de prioridad alta
  (`medication_reminder_previo`) para salir como ventana emergente; el canal
  antiguo se borra al iniciar la app.
- Al cerrar la app a la fuerza (lo que hace Xiaomi con "Limpiar todo"), Android
  borra sus alarmas aunque el plugin las siga guardando. Al abrir la app se
  vuelven a armar con `ReprogramadorAlarmas` (Java, en el paquete del plugin
  porque su método no es público). Verificado: 34 alarmas → 0 tras la detención
  forzada → 34 al abrir la app, y el aviso llegó a su hora.
- Nueva pantalla "Configurar avisos" (campana de Inicio): estado de permisos y
  batería, botones que abren inicio automático, ahorro de batería y
  notificaciones del fabricante, y una prueba con la app cerrada (2 minutos).
  En Inicio aparece un aviso mientras falte algo, y en teléfonos restrictivos la
  pantalla se abre sola al arrancar hasta quitar la restricción de batería.
- Canal nativo `com.rememberme.app/dispositivo` en `MainActivity.kt`.

### Nombre, identificador e imagen (RecuerdaMed)
- Nombre visible: RecuerdaMed. Identificador: `com.recuerdamed.app` (antes
  `com.rememberme.rememberme_app`); paquete Dart `recuerdamed`; base de datos
  `recuerdamed_db`. Al cambiar el identificador es otra app: no hereda los datos
  de la anterior.
- Icono adaptativo, monocromo y clásico con `flutter_launcher_icons`; pantalla de
  arranque con `flutter_native_splash` (logo sobre blanco; en Android 12+ dentro
  del círculo del sistema). Icono de notificación propio (silueta) con el azul de
  la marca como acento.
- Firma de tiendas preparada: `android/key.properties` si existe; si no, clave de
  depuración.

### Versión release
- `android/app/proguard-rules.pro`: reglas de R8 para Gson, que el plugin de
  notificaciones usa para guardar los avisos programados.
- `res/raw/keep.xml`: evita que se elimine el icono de las notificaciones.
- Base de datos: `isar_community` (continuación mantenida de Isar 3) en lugar de
  `isar` 3.1, que compilaba con el SDK 30 y traía `libisar.so` alineada a 4 KB.
  Ver "Páginas de 16 KB" más abajo.
- APK release verificado en el emulador: aviso a su hora con la app cerrada y
  botón "Tomada" funcionando.

### Pruebas
- `flutter test`: 15 pruebas unitarias del cálculo de horas, los avisos y las estadísticas.
- Verificado en el emulador Pixel Tablet (API 35): la notificación de una dosis
  llegó a su hora con la app cerrada, y "Tomada" desde la notificación marcó la
  dosis, bajó el stock y canceló las alertas restantes.

## ✅ Implementado (Fase 1)

### 1. Configuración Base del Proyecto
- ✅ Proyecto Flutter inicializado con todas las dependencias
- ✅ Configuración de Android (minSdk 21, permisos completos)
- ✅ Material Design 3 con modo claro y oscuro
- ✅ Localización en español (es_ES)

### 2. Modelos de Datos (Isar Database)
- ✅ **Medicamento**: Modelo completo con:
  - Información básica (nombre, dosis, tipo, color, icono)
  - Frecuencia embebida con 5 tipos diferentes
  - Control de stock (actual, inicial, mínimo, alertas)
  - Lógica de cálculo (necesita reabastecer, stock bajo, porcentaje)
  
- ✅ **Dosis**: Modelo de dosis programadas con:
  - Estados (pendiente, tomada, omitida, pospuesta)
  - Fechas programadas y reales
  - IDs de notificaciones
  - Métodos de gestión (posponer, marcar, etc.)
  
- ✅ **Frecuencia**: Modelo embebido que soporta:
  - Diaria (horas específicas)
  - Días específicos de la semana
  - Intervalo de horas (cada X horas)
  - Ciclos (X días sí, Y días no)
  - Periodos (tratamientos limitados)

### 3. Servicios Core

#### NotificationService
- ✅ Inicialización con zonas horarias
- ✅ 3 canales de notificación (normal, urgente, recordatorio)
- ✅ Permisos Android 12+ (SCHEDULE_EXACT_ALARM)
- ✅ Escalada de alertas:
  - Recordatorio 15 min antes
  - Notificación principal con 3 acciones (tomada, posponer, omitir)
  - 3 alertas urgentes escalonadas (5, 10, 15 min)
- ✅ FullScreenIntent para alertas críticas
- ✅ Notificaciones de stock (bajo stock, reabastecer)
- ✅ Method channels para comunicación con receivers nativos

#### DoseSchedulerService
- ✅ Generación de dosis para todas las frecuencias
- ✅ Cálculo de próxima dosis
- ✅ Dosis del día
- ✅ Conteo en rangos de fechas
- ✅ Formateo de fechas y horas

### 4. Providers (Riverpod)

#### DatabaseProvider
- ✅ Acceso singleton a Isar
- ✅ Inicialización lazy

#### MedicamentoProvider
- ✅ Streams de medicamentos (activos, todos, por UUID)
- ✅ Filtros especiales (stock bajo, necesitan reabastecer)
- ✅ MedicamentoNotifier con operaciones CRUD completas
- ✅ Gestión de stock (actualizar, reabastecer, reducir)
- ✅ Integración con notificaciones de stock

#### DosisProvider
- ✅ Streams de dosis (hoy, pendientes, retrasadas, próxima)
- ✅ Filtros por medicamento y rango de fechas
- ✅ DosisNotifier con operaciones completas:
  - Generar dosis iniciales
  - Regenerar dosis (cambios de frecuencia)
  - Cancelar dosis
  - Marcar como tomada/omitida
  - Posponer
  - Manejo de acciones desde notificaciones
- ✅ Integración con reducción de stock

#### EstadisticasProvider
- ✅ Cálculo de adherencia (porcentaje, rachas)
- ✅ Estadísticas por día/semana/mes
- ✅ Mapa de adherencia para calendario
- ✅ Conteo de dosis tomadas a tiempo/tarde/omitidas

### 5. UI Implementada

#### AppTheme
- ✅ Material 3 con esquemas de color completos
- ✅ Modo claro y oscuro
- ✅ Componentes personalizados (cards, botones, inputs)
- ✅ Colores semánticos (primary, secondary, error, success, warning)

#### HomeScreen (Pantalla Principal "Hoy")
- ✅ Lista de dosis del día con estados visuales
- ✅ Próxima dosis destacada con gradiente
- ✅ Tiempo restante calculado dinámicamente
- ✅ Resumen estadístico del día
- ✅ Indicadores visuales de adherencia
- ✅ Pull to refresh
- ✅ Animaciones con flutter_animate

#### DoseCard (Widget Reutilizable)
- ✅ Tarjeta visual de dosis con icono, color personalizado
- ✅ Estados visuales (pendiente, tomada, omitida, pospuesta)
- ✅ Indicador de retraso
- ✅ Bottom sheet con acciones (tomada, posponer, omitir)
- ✅ Animaciones de entrada

### 6. Componentes Nativos Android

#### BootReceiver
- ✅ Reprograma alarmas después de reinicio
- ✅ Integración con Flutter engine
- ✅ Method channel configurado

#### NotificationActionReceiver
- ✅ Maneja acciones desde notificaciones
- ✅ Envía acciones a Flutter via method channel

#### FullScreenAlertActivity
- ✅ Alerta de pantalla completa
- ✅ Sonido de alarma
- ✅ Vibración con patrón
- ✅ 3 botones de acción
- ✅ Funciona sobre pantalla de bloqueo

### 7. Navegación
- ✅ go_router configurado
- ✅ Ruta home implementada
- ✅ Error handling

## 🚧 Pendiente (Fase 2)

> Las pantallas de los puntos 8, 9 y 10 ya existen. Lo que queda de esos puntos son mejoras (vista previa de dosis, gráficos, exportar a PDF).

### 8. Pantalla de Agregar/Editar Medicamento
- ⏳ Formulario completo con validación
- ⏳ Selector de tipo de medicamento con iconos
- ⏳ Color picker
- ⏳ Configuración de frecuencia (stepper o wizard)
- ⏳ Configuración de stock
- ⏳ Preview de próximas dosis

### 9. Pantalla de Lista de Medicamentos
- ⏳ Lista con tarjetas visuales
- ⏳ Filtros (activos, inactivos, stock bajo)
- ⏳ Búsqueda
- ⏳ Acciones rápidas (editar, eliminar, ver detalles)
- ⏳ Indicadores de stock

### 10. Pantalla de Historial y Adherencia
- ⏳ Calendario visual con colores
- ⏳ Gráficos de adherencia
- ⏳ Rachas destacadas
- ⏳ Filtros por medicamento
- ⏳ Exportación a PDF (fase 2)

### 11. Control de Stock Completo
- ⏳ Pantalla de gestión de stock
- ⏳ Historial de reabastecimiento
- ⏳ Predicción de agotamiento
- ⏳ Alertas configurables

### 14. Animaciones Avanzadas
- ⏳ Transiciones entre pantallas
- ⏳ Animaciones de listas
- ⏳ Hero animations
- ⏳ Lottie para animaciones especiales

### 15. FullScreenIntent Mejorado
- ⏳ Layout mejorado en XML
- ⏳ Personalización de colores
- ⏳ Información de medicamento completa

### 16. Boot Receiver Completo
- ⏳ Reprogramación inteligente de alarmas
- ⏳ Logging de eventos
- ⏳ Verificación de batería

## 📐 Arquitectura

### Patrón de Diseño
- **Estado**: Riverpod (Provider pattern)
- **Base de datos**: Repository pattern con Isar
- **Servicios**: Singleton services
- **UI**: Composición de widgets

### Flujo de Datos
```
UI (Screens/Widgets)
    ↓ (lee/escucha)
Providers (Riverpod)
    ↓ (accede)
Database/Services
    ↓ (persiste/notifica)
Isar DB / Notifications
```

### Responsabilidades

**Modelos**: 
- Definición de estructuras de datos
- Lógica de negocio básica (getters calculados)
- Validaciones simples

**Providers**: 
- Estado global de la aplicación
- Operaciones CRUD
- Transformaciones de datos
- Caché y optimizaciones

**Servicios**: 
- Lógica de negocio compleja
- Interacciones con APIs nativas
- Cálculos especializados
- Notificaciones

**UI**: 
- Presentación de datos
- Interacción del usuario
- Animaciones
- Navegación

## 🔧 Configuración Técnica

### Dependencias Principales
```yaml
flutter_riverpod: ^2.6.1      # Estado
isar_community: 3.3.0-dev.1   # Base de datos (Isar 3, compatible con 16 KB)
flutter_local_notifications   # Notificaciones
timezone: ^0.9.4              # Zonas horarias
go_router: ^14.8.1            # Navegación
flutter_animate: ^4.5.2       # Animaciones
permission_handler: ^11.4.0   # Permisos
intl: ^0.19.0                 # Internacionalización
uuid: ^4.6.0                  # UUIDs
```

### Configuración de Build

**minSdkVersion**: 21 (Android 5.0)  
**targetSdkVersion**: Latest  
**compileSdkVersion**: Latest

### Permisos Requeridos
- POST_NOTIFICATIONS
- SCHEDULE_EXACT_ALARM
- USE_EXACT_ALARM
- RECEIVE_BOOT_COMPLETED
- VIBRATE
- USE_FULL_SCREEN_INTENT
- WAKE_LOCK

## 📊 Métricas del Código

**Archivos creados**: ~25 archivos Dart + 3 archivos Kotlin  
**Líneas de código**: ~3,500 líneas (aproximado)  
**Modelos**: 4 (Medicamento, Dosis, Frecuencia, Enums)  
**Providers**: 4 grupos principales  
**Servicios**: 2 principales  
**Pantallas**: 1 completa  
**Widgets**: 2 reutilizables  

## 🎯 Próximos Pasos Recomendados

### Prioridad Alta
1. Implementar pantalla de agregar/editar medicamento
2. Implementar pantalla de lista de medicamentos
3. Conectar navegación entre pantallas
4. Testing en dispositivo físico

### Prioridad Media
5. Pantalla de historial y adherencia
6. Control de stock visual
7. Mejorar animaciones
8. Ajustes y configuración

### Prioridad Baja
9. Pantalla de sobre/ayuda
10. Onboarding para nuevos usuarios
11. Mejoras de accesibilidad
12. Optimizaciones de rendimiento

## 🧪 Testing

### Testing Manual Recomendado
1. ✅ Compilación exitosa
2. ⏳ Inicialización de la app
3. ⏳ Solicitud de permisos
4. ⏳ Creación de medicamento
5. ⏳ Programación de notificaciones
6. ⏳ Recepción de notificaciones
7. ⏳ Acciones desde notificaciones
8. ⏳ Pantalla completa de alerta
9. ⏳ Reinicio del dispositivo
10. ⏳ Gestión de stock

### Testing Automatizado
- ⏳ Unit tests para servicios
- ⏳ Widget tests para pantallas
- ⏳ Integration tests end-to-end

## 📝 Notas Técnicas

### Decisiones de Diseño

1. **Isar vs SQLite**: Isar elegido por:
   - Mejor rendimiento
   - API más simple
   - Soporte de modelos embebidos
   - Inspector integrado

2. **Riverpod vs Bloc**: Riverpod elegido por:
   - Menos boilerplate
   - Mejor testing
   - Compose-style API
   - Compile-time safety

3. **Notificaciones locales**: 
   - No requiere backend
   - Mayor privacidad
   - Funciona offline
   - Menor complejidad

### Limitaciones Conocidas

1. **iOS**: No implementado (solo Android)
2. **Notificaciones en iOS**: Limitadas a 64 pendientes
3. **Background tasks**: Limitados por optimización de batería
4. **Zonas horarias**: Configuración manual requerida

### Diseño visual y animaciones (diciembre 2026)

- **Colores**: `lib/ui/theme/app_colors.dart` reúne la marca (azul del icono `#1288DC`,
  azul fuerte `#0B6FC0` para botones y texto, turquesa `#0C8278`) y los colores de estado
  (tomada, pendiente, pospuesta, omitida). Los de texto cumplen contraste ≥ 4,5:1 sobre blanco.
  `PeriodoDelDia` da el saludo y el degradado de la cabecera de "Hoy" (mañana, tarde, noche).
- **Tema**: `app_theme.dart` construye claro y oscuro desde la misma función (`_construir`).
- **Widgets animados** (`lib/ui/widgets/animaciones.dart`): `TarjetaAnimada` (se hunde al
  tocarla y vibra), `Rebote` (botones), `ContadorAnimado`, `BarraProgresoAnimada`,
  `AnilloProgresoAnimado`, `EstadoVacio` (icono flotante) y `mostrarMensaje` (aviso de color).
  Todos respetan "Quitar animaciones" de la accesibilidad de Android.
- **Navegación**: las pestañas cambian con fundido (`_PestanasAnimadas` en `app_router.dart`,
  vía `navigatorContainerBuilder`, conservan su estado) y las pantallas completas entran
  deslizando (`_paginaConTransicion`).
- **Ojo con los botones**: en Flutter 3.27 `FilledButton.styleFrom(foregroundColor:)` no
  colorea el icono; hay que pasar también `iconColor`.

### Personas, informe, widget y bienvenida (diciembre 2026)

- **Perfiles** (`models/perfil.dart`, colección `perfiles`): siempre hay uno principal
  (`esPrincipal`). `Medicamento.perfilUuid` dice de quién es; al arrancar,
  `PerfilService.asegurarPrincipal()` asigna al principal los medicamentos antiguos.
  `filtroPerfilProvider` (igualdad por valor) filtra las listas de dosis según la persona
  elegida (`perfilActivoProvider`, guardada en `Ajustes`). `DoseService.sincronizarAvisos`
  pasa `paraQuien` a `avisosParaDosis` para los medicamentos de otras personas.
- **Ajustes** (`models/ajustes.dart`, fila única id 0): `bienvenidaCompletada` y
  `perfilActivoUuid`. `main.dart` los lee antes de `runApp` y decide la ruta inicial con
  `AppRouter.configurar`.
- **Informe** (`services/informe_service.dart`): `calcularInforme` es puro (probado en
  `test/perfiles_informe_widget_test.dart`); la puntualidad se mide contra `horaOriginal`
  con 15 min de tolerancia. El PDF usa las fuentes estándar (solo latín-1: se quitan
  emojis). No se usa `PdfPreview`: rasterizar páginas en Flutter tumbaba Impeller/Vulkan
  en el emulador; se comparte con `Printing.sharePdf` y se ve con `Printing.layoutPdf`.
- **Widget** (`WidgetProximaDosis.kt` + `res/layout/widget_proxima_dosis.xml`):
  `WidgetService` escribe `widget_proximas_dosis.json` en la carpeta de documentos de la
  app (también desde el isolate de las notificaciones) y, en el isolate principal, pide
  redibujar por el canal (`actualizarWidget`). El widget elige la dosis según la hora y se
  programa una alarma RTC para redibujarse a la hora de la dosis, 30 min después y a
  medianoche. `anadirWidget` usa `requestPinAppWidget` (Android 8+).
- **Bienvenida** (`ui/screens/bienvenida_screen.dart`): 5 páginas (presentación, nombre y
  emoji del perfil principal, permisos, widget, listo). Se salta si ya hay medicamentos.

### Nube con Firebase (diciembre 2026)

- **Arquitectura:** Isar sigue siendo la base principal (offline y usada por el isolate de
  las notificaciones). `SyncService` sube lo marcado con `pendienteSubir` y escucha
  Firestore. Estructura: `perfiles/{p}` (miembros, propietario, principalDe),
  `perfiles/{p}/medicamentos/{uuid}`, `perfiles/{p}/dosis/{medicamento_horaOriginalMs}`,
  `invitaciones/{código}`.
- **Identidad de dosis:** el id en la nube es `medicamentoUuid_horaOriginalMs`
  (`Dosis.idNube`) y las dosis nuevas usan ese mismo uuid, así dos teléfonos que generan
  la misma dosis no la duplican. Limitación: si cuidador y paciente están en zonas
  horarias distintas, las horas generadas no coinciden.
- **Conflictos** (`nube_mapeo.dart`, con tests): gana el último cambio (`actualizado`),
  salvo que una dosis tomada/omitida nunca vuelve a pendiente (también lo impiden las
  reglas). Los borrados viajan como marcas `borrado: true` (`Eliminacion` en local).
- **Descarga incremental:** cada perfil guarda `marcaMedicamentos`/`marcaDosis` (hora de
  servidor `modificado`) y solo pide lo posterior.
- **Cuenta:** al entrar por primera vez se sube todo; si la cuenta ya tenía un "yo" en la
  nube, el local se fusiona con él. Al cambiar de cuenta se quitan del teléfono los datos
  de la anterior. Borrar la cuenta borra los perfiles propios en la nube, sale de los
  compartidos y conserva los datos locales.
- **Toolchain:** Firebase (firebase_core 5, cloud_firestore 7, firebase_auth 7,
  google_sign_in 7) obligó a minSdk 24, AGP 8.7.3, Gradle 8.10.2, Kotlin 2.3.0 y Java 17.
  El plugin `google-services` solo se aplica si existe `google-services.json`.
- **Pruebas:** con el emulador de Firebase y dos emuladores Android se verificó: subida,
  recuperación en otro dispositivo sin duplicados, tomas marcadas en uno que llegan al otro,
  compartir con código entre dos cuentas y 8 comprobaciones de reglas con tokens reales.
  Google Sign-In no se pudo probar sin proyecto real.

### Mejoras Futuras Sugeridas

0. **Páginas de 16 KB (resuelto el 2026-12-11)**: Google Play exige que las librerías nativas
   estén alineadas a 16 KB para apps que apunten a Android 15+. La única que fallaba era
   `libisar.so` de Isar 3.1.0 (4 KB). Se cambió a `isar_community` 3.3.0-dev.1, la última cuyo
   generador funciona con Dart 3.6 (desde la 3.3.0 el generador pide Dart 3.7+). Todas las
   `.so` del APK quedan a 16 KB o más y el zip pasa `zipalign -c -P 16`. Se comprobó en el
   emulador que una base creada con Isar 3.1 se abre, se lee y se escribe tras actualizar.
   Al subir Flutter a una versión con Dart 3.9+, se puede pasar a `isar_community` 3.4.x.

1. **Performance**:
   - Paginación de dosis
   - Caché de imágenes
   - Lazy loading de listas

2. **UX**:
   - Tutorial interactivo
   - Sugerencias inteligentes
   - Modo oscuro automático por horario

3. **Funcionalidad**:
   - Integración con Google Calendar
   - Recordatorios por voz
   - Modo viaje (zona horaria automática)

## 🏆 Logros Destacados

✅ Sistema completo de notificaciones con escalada de alertas  
✅ Soporte para 5 tipos de frecuencias diferentes  
✅ Control de stock inteligente con predicciones  
✅ Cálculo de adherencia y rachas  
✅ Arquitectura limpia y escalable  
✅ Material 3 con modo oscuro  
✅ Pantalla principal funcional y animada  
✅ Integración nativa Android completa  

---

**Última actualización**: Noviembre 23, 2026  
**Versión del documento**: 1.0  
