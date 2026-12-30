import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';
import '../models/models.dart';
import 'dose_scheduler_service.dart';
import 'notification_service.dart';
import 'widget_service.dart';

/// Lógica de negocio de las dosis, independiente de Riverpod para poder usarla
/// también desde el isolate que procesa los botones de las notificaciones.
class DoseService {
  DoseService(
    this.isar, {
    NotificationService? notificaciones,
    DoseSchedulerService? scheduler,
  })  : _notificaciones = notificaciones ?? NotificationService(),
        _scheduler = scheduler ?? DoseSchedulerService();

  final Isar isar;
  final NotificationService _notificaciones;
  final DoseSchedulerService _scheduler;

  /// Días hacia adelante para los que se mantienen dosis creadas
  static const int diasPorAdelantado = 7;

  /// Minutos que se pospone una dosis desde la notificación
  static const int minutosPosponer = 10;

  /// Serializa las operaciones que reprograman avisos dentro de este isolate
  static Future<void> _cola = Future.value();

  static Future<T> _enCola<T>(Future<T> Function() tarea) {
    final resultado = _cola.then((_) => tarea());
    _cola = resultado.then((_) {}, onError: (_) {});
    return resultado;
  }

  Future<Medicamento?> _medicamento(String uuid) =>
      isar.medicamentos.filter().uuidEqualTo(uuid).findFirst();

  Future<Dosis?> _dosis(String uuid) =>
      isar.dosis.filter().uuidEqualTo(uuid).findFirst();

  // ---------------------------------------------------------------------------
  // Generación de dosis
  // ---------------------------------------------------------------------------

  /// Crea las dosis que falten para los próximos [diasPorAdelantado] días.
  ///
  /// Antes solo se creaban dosis una vez, al guardar el medicamento, así que a
  /// los 7 días dejaba de haber dosis y notificaciones. Ahora se llama al abrir
  /// la app, al volver a ella y tras cada acción, y nunca duplica una dosis.
  Future<int> completarDosis(Medicamento medicamento, {DateTime? ahora}) async {
    if (!medicamento.activo) return 0;
    final referencia = ahora ?? DateTime.now();

    final horas = _scheduler.generateDoseTimes(
      medicamento: medicamento,
      days: diasPorAdelantado,
      now: referencia,
    );
    if (horas.isEmpty) return 0;

    final existentes = await isar.dosis
        .filter()
        .medicamentoUuidEqualTo(medicamento.uuid)
        .and()
        .fechaHoraProgramadaGreaterThan(
            referencia.subtract(const Duration(days: 1)))
        .findAll();
    final ocupadas =
        existentes.map((d) => d.horaOriginal.millisecondsSinceEpoch).toSet();

    // El id sale del medicamento y la hora: si otro teléfono de la misma
    // cuenta genera la misma dosis, en la nube son una sola
    final candidatas = [
      for (final hora in horas)
        if (!ocupadas.contains(hora.millisecondsSinceEpoch))
          Dosis.nueva(
            uuid: Dosis.uuidPara(medicamento.uuid, hora),
            medicamentoUuid: medicamento.uuid,
            fechaHoraProgramada: hora,
          )..marcarCambio(referencia),
    ];
    if (candidatas.isEmpty) return 0;
    final repetidas = (await isar.dosis
            .filter()
            .anyOf(candidatas, (q, d) => q.uuidEqualTo(d.uuid))
            .findAll())
        .map((d) => d.uuid)
        .toSet();
    final nuevas =
        candidatas.where((d) => !repetidas.contains(d.uuid)).toList();
    if (nuevas.isEmpty) return 0;

    await isar.writeTxn(() => isar.dosis.putAll(nuevas));
    debugPrint('💊 ${medicamento.nombre}: ${nuevas.length} dosis nuevas');
    return nuevas.length;
  }

  /// Borra las dosis futuras que aún no se han tomado (al editar la frecuencia
  /// o desactivar el medicamento) y quita sus avisos
  Future<void> eliminarDosisFuturas(String medicamentoUuid,
      {DateTime? ahora}) async {
    final referencia = ahora ?? DateTime.now();
    final futuras = await isar.dosis
        .filter()
        .medicamentoUuidEqualTo(medicamentoUuid)
        .and()
        .fechaHoraProgramadaGreaterThan(referencia)
        .and()
        .group((q) => q
            .estadoEqualTo(EstadoDosis.pendiente)
            .or()
            .estadoEqualTo(EstadoDosis.pospuesta))
        .findAll();
    if (futuras.isEmpty) return;

    final perfil = (await _medicamento(medicamentoUuid))?.perfilUuid;
    await isar.writeTxn(() async {
      await isar.dosis.deleteAll(futuras.map((d) => d.id).toList());
      if (perfil != null) {
        await isar.eliminaciones.putAll(_borrados(futuras, perfil));
      }
    });
    for (final dosis in futuras) {
      await _notificaciones.cancelarAvisosDosis(dosis.uuid);
    }
  }

  /// Borra todas las dosis de un medicamento y quita sus avisos
  Future<void> eliminarTodasLasDosis(String medicamentoUuid) async {
    final dosis = await isar.dosis
        .filter()
        .medicamentoUuidEqualTo(medicamentoUuid)
        .findAll();
    final perfil = (await _medicamento(medicamentoUuid))?.perfilUuid;
    await isar.writeTxn(() async {
      await isar.dosis.deleteAll(dosis.map((d) => d.id).toList());
      if (perfil != null) {
        await isar.eliminaciones.putAll(_borrados(dosis, perfil));
      }
    });
    for (final d in dosis) {
      if (d.estaActiva) await _notificaciones.cancelarAvisosDosis(d.uuid);
    }
  }

  /// Marcas para borrar estas dosis también en la nube
  List<Eliminacion> _borrados(List<Dosis> dosis, String perfilUuid) => [
        for (final d in dosis)
          Eliminacion.de(
              coleccion: 'dosis', docId: d.idNube, perfilUuid: perfilUuid),
      ];

  /// El medicamento pasó a otra persona: se borra de la nube de la anterior y
  /// se sube con sus dosis a la nueva
  Future<void> moverDePerfil(
      String medicamentoUuid, String perfilAnterior) async {
    final ahora = DateTime.now();
    final dosis = await isar.dosis
        .filter()
        .medicamentoUuidEqualTo(medicamentoUuid)
        .findAll();
    await isar.writeTxn(() async {
      await isar.eliminaciones.put(Eliminacion.de(
        coleccion: 'medicamentos',
        docId: medicamentoUuid,
        perfilUuid: perfilAnterior,
      ));
      await isar.eliminaciones.putAll(_borrados(dosis, perfilAnterior));
      for (final d in dosis) {
        d.marcarCambio(ahora);
      }
      await isar.dosis.putAll(dosis);
    });
  }

  // ---------------------------------------------------------------------------
  // Avisos
  // ---------------------------------------------------------------------------

  /// Deja programados los avisos de las dosis activas más próximas, hasta el
  /// límite de alarmas que admite Android
  Future<void> sincronizarAvisos({DateTime? ahora}) => _enCola(() async {
        final referencia = ahora ?? DateTime.now();

        final medicamentos =
            await isar.medicamentos.filter().activoEqualTo(true).findAll();
        final porUuid = {for (final m in medicamentos) m.uuid: m};

        // Si el usuario cuida de otras personas, el aviso dice de quién es
        final perfiles = await isar.perfiles.where().findAll();
        final nombrePorPerfil = {
          for (final p in perfiles)
            if (!p.esPrincipal) p.uuid: p.nombre,
        };

        // Desde 20 min atrás: una dosis de hace poco aún tiene alertas por sonar
        final dosis = await isar.dosis
            .filter()
            .fechaHoraProgramadaBetween(
              referencia.subtract(const Duration(minutes: 20)),
              referencia.add(const Duration(days: diasPorAdelantado + 1)),
            )
            .and()
            .group((q) => q
                .estadoEqualTo(EstadoDosis.pendiente)
                .or()
                .estadoEqualTo(EstadoDosis.pospuesta))
            .sortByFechaHoraProgramada()
            .findAll();

        final deseados = <AvisoProgramado>[];
        for (final d in dosis) {
          final medicamento = porUuid[d.medicamentoUuid];
          if (medicamento == null) continue;
          final avisos = _notificaciones.avisosParaDosis(
            dosis: d,
            medicamento: medicamento,
            paraQuien: nombrePorPerfil[medicamento.perfilUuid],
            ahora: referencia,
          );
          if (deseados.length + avisos.length >
              NotificationService.maxAvisosProgramados) {
            break;
          }
          deseados.addAll(avisos);
        }

        await _notificaciones.sincronizarAvisos(deseados);
        await WidgetService(isar).actualizar(ahora: referencia);
      });

  /// Completa las dosis de todos los medicamentos activos y sincroniza avisos
  Future<void> actualizarTodo({DateTime? ahora}) async {
    final referencia = ahora ?? DateTime.now();
    final medicamentos =
        await isar.medicamentos.filter().activoEqualTo(true).findAll();
    await _enCola(() async {
      for (final medicamento in medicamentos) {
        await completarDosis(medicamento, ahora: referencia);
      }
    });
    await sincronizarAvisos(ahora: referencia);
  }

  // ---------------------------------------------------------------------------
  // Acciones sobre una dosis
  // ---------------------------------------------------------------------------

  /// Marca una dosis como tomada y descuenta una unidad del stock
  Future<void> marcarComoTomada(String dosisUuid) async {
    final dosis = await _dosis(dosisUuid);
    if (dosis == null || !dosis.estaActiva) {
      // Ya estaba resuelta (por ejemplo, desde otra notificación): solo limpiar
      await _notificaciones.cancelarAvisosDosis(dosisUuid);
      return;
    }

    dosis.marcarComoTomada();
    dosis.marcarCambio();

    final medicamento = await _medicamento(dosis.medicamentoUuid);
    var avisarStock = false;
    var avisarReabastecer = false;
    if (medicamento != null && medicamento.stockActual > 0) {
      final estabaBajo = medicamento.stockBajo;
      final necesitabaReabastecer = medicamento.necesitaReabastecer;
      medicamento.reducirStock();
      medicamento.fechaModificacion = DateTime.now();
      medicamento.marcarCambio();
      // Avisar solo al cruzar el umbral, no en cada toma
      avisarStock = (!estabaBajo && medicamento.stockBajo) ||
          (medicamento.stockAgotado && medicamento.alertasStockHabilitadas);
      avisarReabastecer =
          !necesitabaReabastecer && medicamento.necesitaReabastecer;
    }

    await isar.writeTxn(() async {
      await isar.dosis.put(dosis);
      if (medicamento != null) await isar.medicamentos.put(medicamento);
    });

    await _notificaciones.cancelarAvisosDosis(dosisUuid);

    if (medicamento != null && avisarStock) {
      await _notificaciones.showLowStockNotification(medicamento: medicamento);
    }
    if (medicamento != null && avisarReabastecer) {
      await _notificaciones.showRestockReminderNotification(
        medicamento: medicamento,
        diasRestantes: medicamento.diasRestantesStock ?? 0,
      );
    }
    await WidgetService(isar).actualizar();
  }

  /// Marca una dosis como omitida
  Future<void> marcarComoOmitida(String dosisUuid) async {
    final dosis = await _dosis(dosisUuid);
    if (dosis != null && dosis.estaActiva) {
      dosis.marcarComoOmitida();
      dosis.marcarCambio();
      await isar.writeTxn(() => isar.dosis.put(dosis));
    }
    await _notificaciones.cancelarAvisosDosis(dosisUuid);
    await WidgetService(isar).actualizar();
  }

  /// Pospone una dosis y reprograma sus avisos para la nueva hora
  Future<void> posponer(String dosisUuid,
      {int minutos = minutosPosponer}) async {
    final dosis = await _dosis(dosisUuid);
    if (dosis == null || !dosis.estaActiva) return;

    dosis.posponer(minutos);
    dosis.marcarCambio();
    await isar.writeTxn(() => isar.dosis.put(dosis));

    // Quitar también las alertas ya visibles de la hora anterior
    await _notificaciones.cancelarAvisosDosis(dosisUuid);
    await sincronizarAvisos();
  }

  /// Ejecuta la acción de un botón de notificación y deja los avisos al día
  Future<void> procesarAccion(String dosisUuid, String accion) async {
    switch (accion) {
      case NotificationService.accionTomada:
        await marcarComoTomada(dosisUuid);
      case NotificationService.accionPosponer:
        await posponer(dosisUuid);
      case NotificationService.accionOmitir:
        await marcarComoOmitida(dosisUuid);
      default:
        debugPrint('⚠️ Acción de notificación desconocida: $accion');
        return;
    }
    // Aprovechar para crear dosis de días nuevos aunque no se abra la app
    await actualizarTodo();
  }
}
