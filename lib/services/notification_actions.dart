import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../database/database.dart';
import 'dose_service.dart';
import 'notification_service.dart';

/// Punto de entrada que Android llama cuando se pulsa un botón de una
/// notificación (Tomada / Posponer / Omitir) sin abrir la app. Se ejecuta en un
/// isolate aparte, así que abre su propia conexión a la base de datos.
@pragma('vm:entry-point')
Future<void> notificationTapBackground(NotificationResponse response) async {
  DartPluginRegistrant.ensureInitialized();
  AppDatabase.inspector = false;
  await procesarRespuestaNotificacion(response);
}

/// Procesa la respuesta a una notificación. Un toque normal solo abre la app;
/// un botón de acción actualiza la dosis y reprograma los avisos.
Future<void> procesarRespuestaNotificacion(
    NotificationResponse response) async {
  final accion = response.actionId;
  if (accion == null || accion.isEmpty) return;

  final dosisUuid = NotificationService.uuidDosisDePayload(response.payload);
  if (dosisUuid == null) return;

  try {
    await NotificationService().initialize();
    final isar = await AppDatabase().isar;
    await DoseService(isar).procesarAccion(dosisUuid, accion);
  } catch (e, st) {
    debugPrint(
        '❌ Error procesando acción "$accion" de la dosis $dosisUuid: $e\n$st');
  }
}
