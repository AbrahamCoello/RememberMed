import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Estado del teléfono que influye en que los avisos lleguen
class InfoDispositivo {
  final String fabricante;
  final bool sinOptimizacionBateria;

  const InfoDispositivo({
    required this.fabricante,
    required this.sinOptimizacionBateria,
  });

  /// Fabricantes que cierran o congelan las apps en segundo plano y exigen
  /// permisos extra (inicio automático, ahorro de batería) para que los avisos
  /// lleguen con la app cerrada
  bool get fabricanteRestrictivo => const {
        'xiaomi',
        'redmi',
        'poco',
        'huawei',
        'honor',
        'oppo',
        'realme',
        'oneplus',
        'vivo',
        'iqoo',
        'meizu',
        'asus',
        'samsung',
      }.contains(fabricante.toLowerCase());

  bool get esXiaomi =>
      const {'xiaomi', 'redmi', 'poco'}.contains(fabricante.toLowerCase());

  static const desconocido =
      InfoDispositivo(fabricante: '', sinOptimizacionBateria: true);
}

/// Acceso a los ajustes del sistema que necesita la app (código nativo en
/// MainActivity.kt). Solo funciona en el isolate principal; en el de segundo
/// plano las llamadas no hacen nada.
class DeviceService {
  static const _canal = MethodChannel('com.recuerdamed.app/dispositivo');

  Future<InfoDispositivo> info() async {
    try {
      final datos = await _canal.invokeMapMethod<String, dynamic>('info');
      if (datos == null) return InfoDispositivo.desconocido;
      return InfoDispositivo(
        fabricante: (datos['fabricante'] as String?) ?? '',
        sinOptimizacionBateria:
            (datos['sinOptimizacionBateria'] as bool?) ?? true,
      );
    } catch (e) {
      debugPrint('⚠️ No se pudo leer la información del dispositivo: $e');
      return InfoDispositivo.desconocido;
    }
  }

  /// Muestra el diálogo del sistema para quitar la optimización de batería
  Future<bool> pedirSinOptimizacionBateria() =>
      _invocar('pedirSinOptimizacionBateria');

  /// Abre la pantalla de inicio automático del fabricante (o los ajustes de la app)
  Future<bool> abrirInicioAutomatico() => _invocar('abrirInicioAutomatico');

  /// Abre la información de la app en Ajustes (batería, permisos…)
  Future<bool> abrirAjustesApp() => _invocar('abrirAjustesApp');

  /// Abre los ajustes de notificaciones de la app
  Future<bool> abrirAjustesNotificaciones() =>
      _invocar('abrirAjustesNotificaciones');

  /// Vuelve a armar las alarmas de los avisos guardados. Recupera los avisos
  /// cuando el sistema detuvo la app a la fuerza y borró sus alarmas.
  Future<bool> reprogramarAlarmas() => _invocar('reprogramarAlarmas');

  /// Redibuja el widget de pantalla de inicio con los datos guardados
  Future<bool> actualizarWidget() => _invocar('actualizarWidget');

  /// El lanzador permite añadir el widget desde la app (Android 8+)
  Future<bool> puedeAnadirWidget() => _invocar('puedeAnadirWidget');

  /// Muestra el diálogo del sistema para colocar el widget en la pantalla de inicio
  Future<bool> anadirWidget() => _invocar('anadirWidget');

  /// Abre el menú de compartir de Android con un texto (WhatsApp, SMS…)
  Future<bool> compartirTexto(String texto) =>
      _invocar('compartirTexto', texto);

  Future<bool> _invocar(String metodo, [Object? argumentos]) async {
    try {
      return await _canal.invokeMethod<bool>(metodo, argumentos) ?? false;
    } on MissingPluginException {
      return false;
    } catch (e) {
      debugPrint('⚠️ Error en $metodo: $e');
      return false;
    }
  }
}
