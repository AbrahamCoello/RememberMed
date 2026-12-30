import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/models.dart';
import 'device_service.dart';

/// Datos del widget de pantalla de inicio "Próxima dosis".
///
/// La app deja en un archivo JSON las próximas dosis pendientes y el widget
/// nativo (WidgetProximaDosis.kt) elige la que toca según la hora, así sigue
/// al día aunque la app esté cerrada.
class WidgetService {
  WidgetService(this.isar);

  final Isar isar;

  /// Nombre del archivo, en la carpeta de documentos de la app. El widget lo
  /// lee desde Kotlin (PathUtils.getDataDirectory).
  static const archivo = 'widget_proximas_dosis.json';

  /// Cuántas dosis se guardan (de sobra para varias horas sin abrir la app)
  static const maxDosis = 20;

  /// Una dosis sigue en el widget hasta 30 min después de su hora
  static const minutosVisibleTrasLaHora = 30;

  Future<void> actualizar({DateTime? ahora}) async {
    try {
      final referencia = ahora ?? DateTime.now();
      final dosis = await isar.dosis
          .filter()
          .fechaHoraProgramadaGreaterThan(referencia
              .subtract(const Duration(minutes: minutosVisibleTrasLaHora)))
          .and()
          .group((q) => q
              .estadoEqualTo(EstadoDosis.pendiente)
              .or()
              .estadoEqualTo(EstadoDosis.pospuesta))
          .sortByFechaHoraProgramada()
          .limit(maxDosis * 2)
          .findAll();
      final medicamentos =
          await isar.medicamentos.filter().activoEqualTo(true).findAll();
      final perfiles = await isar.perfiles.where().findAll();

      final datos = construirDatosWidget(
        dosis: dosis,
        medicamentos: medicamentos,
        perfiles: perfiles,
        ahora: referencia,
      );

      final dir = await getApplicationDocumentsDirectory();
      await File('${dir.path}/$archivo').writeAsString(jsonEncode(datos));
      // Solo funciona en el isolate principal; desde el de las notificaciones
      // el widget se refresca solo en su siguiente actualización programada
      await DeviceService().actualizarWidget();
    } catch (e) {
      debugPrint('⚠️ No se pudo actualizar el widget: $e');
    }
  }
}

/// Construye el contenido del archivo del widget
Map<String, dynamic> construirDatosWidget({
  required List<Dosis> dosis,
  required List<Medicamento> medicamentos,
  required List<Perfil> perfiles,
  required DateTime ahora,
}) {
  final medsPorUuid = {for (final m in medicamentos) m.uuid: m};
  final perfilesPorUuid = {for (final p in perfiles) p.uuid: p};
  // Con una sola persona no hace falta decir de quién es cada dosis
  final variasPersonas = perfiles.length > 1;

  final lista = <Map<String, dynamic>>[];
  for (final d in dosis) {
    final medicamento = medsPorUuid[d.medicamentoUuid];
    if (medicamento == null) continue;
    final perfil = perfilesPorUuid[medicamento.perfilUuid];
    lista.add({
      'hora': d.fechaHoraProgramada.millisecondsSinceEpoch,
      'nombre': medicamento.nombre,
      'dosis': medicamento.dosis,
      'emoji': medicamento.icono ?? medicamento.tipo.icono,
      'perfil': variasPersonas && perfil != null && !perfil.esPrincipal
          ? perfil.nombre
          : null,
    });
    if (lista.length >= WidgetService.maxDosis) break;
  }

  return {
    'generado': ahora.millisecondsSinceEpoch,
    'dosis': lista,
  };
}
