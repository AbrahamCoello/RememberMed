import 'dart:io';
import 'dart:ui' show Color;
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../models/models.dart';
import 'notification_actions.dart';

/// Los cinco avisos que se programan para cada dosis
enum TipoAviso {
  recordatorio(offset: 0, minutos: -15),
  principal(offset: 1, minutos: 0),
  alerta1(offset: 2, minutos: 5),
  alerta2(offset: 3, minutos: 10),
  alerta3(offset: 4, minutos: 15);

  const TipoAviso({required this.offset, required this.minutos});

  /// Posición del aviso dentro del bloque de IDs de la dosis
  final int offset;

  /// Minutos respecto a la hora de la dosis
  final int minutos;
}

/// Un aviso concreto que debe quedar programado en Android
class AvisoProgramado {
  final int id;
  final TipoAviso tipo;
  final DateTime fecha;
  final String titulo;
  final String cuerpo;
  final String payload;

  const AvisoProgramado({
    required this.id,
    required this.tipo,
    required this.fecha,
    required this.titulo,
    required this.cuerpo,
    required this.payload,
  });
}

/// Estado de las notificaciones, para mostrarlo al usuario cuando algo falla
class DiagnosticoNotificaciones {
  final bool notificacionesPermitidas;
  final bool alarmasExactasPermitidas;
  final int avisosProgramados;
  final String zonaHoraria;

  const DiagnosticoNotificaciones({
    required this.notificacionesPermitidas,
    required this.alarmasExactasPermitidas,
    required this.avisosProgramados,
    required this.zonaHoraria,
  });
}

/// Servicio para gestionar notificaciones locales con escalada de alertas
class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const String _channelId = 'medication_reminders';
  static const String _channelName = 'Recordatorios de Medicamentos';
  static const String _channelDescription =
      'Notificaciones para recordar tomar medicamentos';

  static const String _channelIdUrgent = 'medication_urgent';
  static const String _channelNameUrgent = 'Alertas Urgentes';
  static const String _channelDescriptionUrgent =
      'Alertas cuando no se ha tomado un medicamento';

  // Android no permite subir la importancia de un canal ya creado, así que el
  // recordatorio previo usa un canal nuevo de prioridad alta y se borra el viejo
  static const String _channelIdReminder = 'medication_reminder_previo';
  static const String _channelIdReminderAntiguo = 'medication_reminder_15min';
  static const String _channelNameReminder = 'Recordatorios Previos';
  static const String _channelDescriptionReminder =
      'Recordatorios 15 minutos antes de cada dosis';

  /// Icono pequeño de las notificaciones: silueta blanca de la píldora. Android
  /// pinta el icono pequeño con un solo color, así que el icono de la app (lleno)
  /// se vería como un cuadro blanco en la barra de estado.
  static const String _iconoNotificacion = '@drawable/ic_stat_recuerdamed';

  /// Azul de la marca, para el acento de las notificaciones
  static const Color _colorMarca = Color(0xFF1288DC);

  /// Acciones de los botones de las notificaciones
  static const String accionTomada = 'taken';
  static const String accionPosponer = 'postpone';
  static const String accionOmitir = 'skip';

  /// Android guarda los avisos programados con su aspecto y sus botones. Hay que
  /// subir este número al cambiarlos, para que se reprogramen al actualizar.
  static const int _versionAvisos = 2;

  /// Android admite como máximo 500 alarmas por app. Se deja margen.
  static const int maxAvisosProgramados = 400;

  /// Cada dosis usa un bloque de 8 IDs: 0-4 para sus avisos. Los medicamentos
  /// usan 5 (stock bajo) y 6 (reabastecer) de su propio bloque. El ID 7 es la
  /// notificación de prueba.
  static const int _offsetStockBajo = 5;
  static const int _offsetReabastecer = 6;
  static const int idPrueba = 7;

  bool _initialized = false;
  bool _permisosSolicitados = false;
  String _zonaHoraria = 'UTC';

  /// Zona horaria IANA usada para programar (por ejemplo America/Mexico_City)
  String get zonaHoraria => _zonaHoraria;

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  /// Inicializa zona horaria, plugin y canales. Se puede llamar varias veces y
  /// también desde el isolate de segundo plano que procesa los botones.
  Future<void> initialize() async {
    if (_initialized) return;

    await _configurarZonaHoraria();

    const initSettings = InitializationSettings(
      android: AndroidInitializationSettings(_iconoNotificacion),
    );

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: procesarRespuestaNotificacion,
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );

    if (Platform.isAndroid) {
      await _createNotificationChannels();
    }

    _initialized = true;
  }

  /// Configura `tz.local` con la zona horaria real del teléfono.
  ///
  /// `DateTime.now().timeZoneName` devuelve abreviaturas como "CST" que no son
  /// nombres IANA, así que antes siempre se acababa usando Ciudad de México.
  /// Ahora se pide el identificador real a Android. Si no se puede, se usa UTC:
  /// los avisos se programan como instantes absolutos, así que siguen sonando a
  /// la hora correcta.
  Future<void> _configurarZonaHoraria() async {
    tz.initializeTimeZones();
    try {
      final nombre = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(nombre));
      _zonaHoraria = nombre;
    } catch (e) {
      debugPrint('⚠️ No se pudo obtener la zona horaria del teléfono: $e');
      tz.setLocalLocation(tz.UTC);
      _zonaHoraria = 'UTC';
    }
    debugPrint('🌍 Zona horaria: $_zonaHoraria');
  }

  /// Crea los canales de notificación en Android
  Future<void> _createNotificationChannels() async {
    const androidChannel = AndroidNotificationChannel(
      _channelId,
      _channelName,
      description: _channelDescription,
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );

    const androidChannelUrgent = AndroidNotificationChannel(
      _channelIdUrgent,
      _channelNameUrgent,
      description: _channelDescriptionUrgent,
      importance: Importance.max,
      playSound: true,
      enableVibration: true,
      enableLights: true,
    );

    const androidChannelReminder = AndroidNotificationChannel(
      _channelIdReminder,
      _channelNameReminder,
      description: _channelDescriptionReminder,
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );

    final android = _android;
    await android?.createNotificationChannel(androidChannel);
    await android?.createNotificationChannel(androidChannelUrgent);
    await android?.createNotificationChannel(androidChannelReminder);
    await android?.deleteNotificationChannel(_channelIdReminderAntiguo);
  }

  /// Pide permiso de notificaciones (Android 13+) y, si hace falta, de alarmas
  /// exactas. Solo una vez por ejecución de la app.
  Future<void> solicitarPermisos() async {
    if (_permisosSolicitados) return;
    _permisosSolicitados = true;

    final android = _android;
    if (android == null) return;

    try {
      await android.requestNotificationsPermission();
      final exactas = await android.canScheduleExactNotifications() ?? true;
      if (!exactas) {
        await android.requestExactAlarmsPermission();
      }
    } catch (e) {
      debugPrint('⚠️ Error solicitando permisos: $e');
    }
  }

  /// Devuelve el estado actual de permisos y avisos programados
  Future<DiagnosticoNotificaciones> diagnostico() async {
    final android = _android;
    final permitidas = await android?.areNotificationsEnabled() ?? true;
    final exactas = await android?.canScheduleExactNotifications() ?? true;
    final pendientes = await _plugin.pendingNotificationRequests();
    return DiagnosticoNotificaciones(
      notificacionesPermitidas: permitidas,
      alarmasExactasPermitidas: exactas,
      avisosProgramados: pendientes.where((p) => p.id != idPrueba).length,
      zonaHoraria: _zonaHoraria,
    );
  }

  // ---------------------------------------------------------------------------
  // IDs y payloads
  // ---------------------------------------------------------------------------

  /// Primer ID del bloque de 8 IDs asignado a un UUID.
  ///
  /// Usa FNV-1a en lugar de `String.hashCode`, que Dart no garantiza estable
  /// entre versiones. El resultado siempre cabe en un entero de 32 bits.
  static int idBase(String uuid) {
    var hash = 0x811c9dc5;
    for (final unit in uuid.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0xFFFFFFFF;
    }
    return (hash & 0x07FFFFFF) * 8;
  }

  /// Payload de un aviso de dosis: `tipo|uuidDosis|horaDosisEnMs`.
  /// La hora va incluida para detectar avisos que hay que reprogramar.
  static String payloadDosis(TipoAviso tipo, Dosis dosis) =>
      '${tipo.name}|${dosis.uuid}|${dosis.fechaHoraProgramada.millisecondsSinceEpoch}';

  /// Extrae el UUID de la dosis de un payload de aviso
  static String? uuidDosisDePayload(String? payload) {
    if (payload == null) return null;
    final partes = payload.split('|');
    if (partes.length < 2 || partes[1].isEmpty) return null;
    return partes[1];
  }

  /// Los avisos de stock y de prueba no son de dosis y no se sincronizan
  static bool _esAvisoDeDosis(PendingNotificationRequest p) {
    final payload = p.payload ?? '';
    return p.id != idPrueba &&
        !payload.startsWith('stock|') &&
        !payload.startsWith('restock|') &&
        !payload.startsWith('test|');
  }

  // ---------------------------------------------------------------------------
  // Avisos de dosis
  // ---------------------------------------------------------------------------

  /// Calcula los avisos que corresponden a una dosis y aún no han pasado
  ///
  /// [paraQuien] es el nombre de la persona cuando el medicamento es de alguien
  /// a quien cuida el usuario; null cuando es del propio usuario.
  List<AvisoProgramado> avisosParaDosis({
    required Dosis dosis,
    required Medicamento medicamento,
    String? paraQuien,
    DateTime? ahora,
  }) {
    final referencia = ahora ?? DateTime.now();
    final base = idBase(dosis.uuid);
    final info = '${medicamento.nombre} - ${medicamento.dosis}';
    final notas = medicamento.notas;
    final infoConNotas =
        notas == null || notas.isEmpty ? info : '$info · $notas';

    final avisos = <AvisoProgramado>[];
    for (final tipo in TipoAviso.values) {
      final fecha =
          dosis.fechaHoraProgramada.add(Duration(minutes: tipo.minutos));
      if (!fecha.isAfter(referencia)) continue;

      final quien = paraQuien;
      final (titulo, cuerpo) = quien == null
          ? switch (tipo) {
              TipoAviso.recordatorio => (
                  '⏰ Recordatorio',
                  'En 15 minutos: $info'
                ),
              TipoAviso.principal => (
                  '💊 Hora de tu medicamento',
                  infoConNotas
                ),
              TipoAviso.alerta1 => ('⚠️ ¡No olvides tu medicamento!', info),
              TipoAviso.alerta2 => (
                  '⚠️ ¡IMPORTANTE! Medicamento pendiente',
                  info
                ),
              TipoAviso.alerta3 => ('🚨 ¡ALERTA! Medicamento sin tomar', info),
            }
          : switch (tipo) {
              TipoAviso.recordatorio => (
                  '⏰ Recordatorio para $quien',
                  'En 15 minutos: $info'
                ),
              TipoAviso.principal => (
                  '💊 Hora del medicamento de $quien',
                  infoConNotas
                ),
              TipoAviso.alerta1 => (
                  '⚠️ ¡No olvides el medicamento de $quien!',
                  info
                ),
              TipoAviso.alerta2 => (
                  '⚠️ ¡IMPORTANTE! $quien tiene un medicamento pendiente',
                  info
                ),
              TipoAviso.alerta3 => (
                  '🚨 ¡ALERTA! $quien no ha tomado su medicamento',
                  info
                ),
            };

      avisos.add(AvisoProgramado(
        id: base + tipo.offset,
        tipo: tipo,
        fecha: fecha,
        titulo: titulo,
        cuerpo: cuerpo,
        payload: payloadDosis(tipo, dosis),
      ));
    }
    return avisos;
  }

  /// Deja programados exactamente los [deseados]: cancela los avisos de dosis
  /// que sobran y programa los que faltan o cambiaron. No toca los que ya están
  /// bien, para no reescribir cientos de alarmas cada vez que se abre la app.
  Future<void> sincronizarAvisos(List<AvisoProgramado> deseados) async {
    final pendientes = await _plugin.pendingNotificationRequests();
    final pendientesPorId = {for (final p in pendientes) p.id: p};
    final deseadosPorId = {for (final a in deseados) a.id: a};

    var cancelados = 0;
    for (final p in pendientes) {
      if (_esAvisoDeDosis(p) && !deseadosPorId.containsKey(p.id)) {
        await _plugin.cancel(p.id);
        cancelados++;
      }
    }

    final exactas = await _alarmasExactasPermitidas();
    var programados = 0;
    for (final aviso in deseados) {
      final modo = _modoPara(aviso.tipo, exactas: exactas);
      // El modo va en el payload para reprogramar si cambia (permisos o versión)
      final payload = '${aviso.payload}|${modo.name}|v$_versionAvisos';
      final actual = pendientesPorId[aviso.id];
      if (actual != null &&
          actual.payload == payload &&
          actual.title == aviso.titulo &&
          actual.body == aviso.cuerpo) {
        continue;
      }
      if (await _programar(aviso, modo, payload)) programados++;
    }

    debugPrint('🔔 Avisos sincronizados: ${deseados.length} deseados, '
        '$programados programados, $cancelados cancelados '
        '(alarmas exactas: $exactas)');
  }

  Future<bool> _alarmasExactasPermitidas() async =>
      await _android?.canScheduleExactNotifications() ?? true;

  /// Modo de alarma de cada aviso.
  ///
  /// Todos los avisos de una dosis (recordatorio previo, aviso principal y
  /// alertas) usan `alarmClock`: Android los trata como una alarma de reloj, no
  /// los retrasa en reposo (Doze) y los fabricantes con ahorro de batería
  /// agresivo, como Xiaomi, los bloquean mucho menos. Como contrapartida, el
  /// sistema muestra el icono de alarma y la hora del próximo aviso. Sin
  /// permiso de alarmas exactas se usan alarmas inexactas, que pueden llegar
  /// con unos minutos de retraso pero llegan.
  static AndroidScheduleMode _modoPara(TipoAviso tipo,
      {required bool exactas}) {
    if (!exactas) return AndroidScheduleMode.inexactAllowWhileIdle;
    return AndroidScheduleMode.alarmClock;
  }

  Future<bool> _programar(
    AvisoProgramado aviso,
    AndroidScheduleMode modo,
    String payload,
  ) async {
    try {
      await _plugin.zonedSchedule(
        aviso.id,
        aviso.titulo,
        aviso.cuerpo,
        tz.TZDateTime.from(aviso.fecha, tz.local),
        NotificationDetails(android: _detallesAndroid(aviso.tipo)),
        androidScheduleMode: modo,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: payload,
      );
      return true;
    } catch (e) {
      debugPrint(
          '❌ Error programando aviso ${aviso.id} (${aviso.tipo.name}): $e');
      return false;
    }
  }

  // Textos cortos: Android reparte el ancho entre los tres botones y con letra
  // grande recorta lo que no cabe
  static const List<AndroidNotificationAction> _accionesDosis = [
    AndroidNotificationAction(accionTomada, 'Tomada'),
    AndroidNotificationAction(accionPosponer, 'Posponer'),
    AndroidNotificationAction(accionOmitir, 'Omitir'),
  ];

  AndroidNotificationDetails _detallesAndroid(TipoAviso tipo) {
    switch (tipo) {
      case TipoAviso.recordatorio:
        return const AndroidNotificationDetails(
          _channelIdReminder,
          _channelNameReminder,
          channelDescription: _channelDescriptionReminder,
          // Prioridad alta: aparece como ventana emergente, no solo en la barra
          importance: Importance.high,
          priority: Priority.high,
          icon: _iconoNotificacion,
          color: _colorMarca,
          category: AndroidNotificationCategory.reminder,
          visibility: NotificationVisibility.public,
        );
      case TipoAviso.principal:
        return const AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDescription,
          importance: Importance.high,
          priority: Priority.high,
          icon: _iconoNotificacion,
          color: _colorMarca,
          category: AndroidNotificationCategory.reminder,
          visibility: NotificationVisibility.public,
          actions: _accionesDosis,
        );
      case TipoAviso.alerta1:
      case TipoAviso.alerta2:
      case TipoAviso.alerta3:
        return AndroidNotificationDetails(
          _channelIdUrgent,
          _channelNameUrgent,
          channelDescription: _channelDescriptionUrgent,
          importance: Importance.max,
          priority: Priority.max,
          icon: _iconoNotificacion,
          color: _colorMarca,
          // Solo la última alerta abre la app a pantalla completa
          fullScreenIntent: tipo == TipoAviso.alerta3,
          category: AndroidNotificationCategory.alarm,
          visibility: NotificationVisibility.public,
          actions: _accionesDosis,
        );
    }
  }

  /// Cancela (y quita de la barra) todos los avisos de una dosis
  Future<void> cancelarAvisosDosis(String dosisUuid) async {
    final base = idBase(dosisUuid);
    for (final tipo in TipoAviso.values) {
      await _plugin.cancel(base + tipo.offset);
    }
  }

  /// Cancela todas las notificaciones
  Future<void> cancelAllNotifications() async {
    await _plugin.cancelAll();
  }

  // ---------------------------------------------------------------------------
  // Notificaciones inmediatas
  // ---------------------------------------------------------------------------

  /// Programa una notificación de prueba dentro de [segundos] segundos usando el
  /// mismo mecanismo que los avisos de dosis. Así se comprueba de verdad que
  /// las notificaciones programadas llegan, aunque la app esté cerrada.
  Future<bool> programarNotificacionPrueba({int segundos = 30}) async {
    try {
      await _plugin.zonedSchedule(
        idPrueba,
        '✅ ¡Notificaciones funcionando!',
        'RecuerdaMed puede enviarte recordatorios de medicamentos.',
        tz.TZDateTime.now(tz.local).add(Duration(seconds: segundos)),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: _channelDescription,
            importance: Importance.high,
            priority: Priority.high,
            icon: _iconoNotificacion,
            color: _colorMarca,
            category: AndroidNotificationCategory.reminder,
            visibility: NotificationVisibility.public,
          ),
        ),
        // Mismo tipo de alarma que la notificación de una dosis
        androidScheduleMode: _modoPara(
          TipoAviso.principal,
          exactas: await _alarmasExactasPermitidas(),
        ),
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: 'test|',
      );
      return true;
    } catch (e) {
      debugPrint('❌ Error programando notificación de prueba: $e');
      return false;
    }
  }

  Future<void> _mostrarAhora({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: _channelDescription,
        importance: Importance.high,
        priority: Priority.high,
        icon: _iconoNotificacion,
        color: _colorMarca,
      ),
    );
    await _plugin.show(id, title, body, details, payload: payload);
  }

  /// Avisa de que el stock está bajo o se ha agotado
  Future<void> showLowStockNotification({
    required Medicamento medicamento,
  }) async {
    final agotado = medicamento.stockAgotado;
    await _mostrarAhora(
      id: idBase(medicamento.uuid) + _offsetStockBajo,
      title: agotado ? '📦 Sin stock' : '📦 Stock bajo',
      body: agotado
          ? 'Se acabó ${medicamento.nombre}'
          : '${medicamento.nombre}: quedan ${medicamento.stockActual} unidades',
      payload: 'stock|${medicamento.uuid}',
    );
  }

  /// Recuerda reabastecer un medicamento
  Future<void> showRestockReminderNotification({
    required Medicamento medicamento,
    required int diasRestantes,
  }) async {
    await _mostrarAhora(
      id: idBase(medicamento.uuid) + _offsetReabastecer,
      title: '🔔 Recuerda reabastecer',
      body: '${medicamento.nombre}: te quedan aproximadamente '
          '$diasRestantes ${diasRestantes == 1 ? 'día' : 'días'}',
      payload: 'restock|${medicamento.uuid}',
    );
  }
}
