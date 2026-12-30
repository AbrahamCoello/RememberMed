import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/services.dart';

/// Lo que hace falta comprobar para saber si los avisos llegarán con la app cerrada
class EstadoAvisos {
  final InfoDispositivo dispositivo;
  final DiagnosticoNotificaciones notificaciones;

  const EstadoAvisos({required this.dispositivo, required this.notificaciones});

  /// Todo lo que la app puede comprobar está bien. El "inicio automático" de
  /// Xiaomi y similares no se puede leer, así que no entra en este cálculo.
  bool get todoListo =>
      notificaciones.notificacionesPermitidas &&
      notificaciones.alarmasExactasPermitidas &&
      dispositivo.sinOptimizacionBateria;
}

/// Estado de permisos y ajustes del teléfono. Se invalida al volver a la app,
/// porque el usuario puede haber cambiado algo en Ajustes.
final estadoAvisosProvider = FutureProvider<EstadoAvisos>((ref) async {
  final dispositivo = await DeviceService().info();
  final notificaciones = await NotificationService().diagnostico();
  return EstadoAvisos(dispositivo: dispositivo, notificaciones: notificaciones);
});
