import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import '../services/services.dart';
import 'database_provider.dart';
import 'dosis_provider.dart';

/// Provider para la lista de medicamentos activos
final medicamentosProvider = StreamProvider<List<Medicamento>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);

  yield* isar.medicamentos
      .filter()
      .activoEqualTo(true)
      .watch(fireImmediately: true);
});

/// Provider para todos los medicamentos (activos e inactivos)
final todosMedicamentosProvider =
    StreamProvider<List<Medicamento>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);

  yield* isar.medicamentos.where().watch(fireImmediately: true);
});

/// Provider para un medicamento específico por UUID
final medicamentoPorUuidProvider =
    StreamProvider.family<Medicamento?, String>((ref, uuid) async* {
  final isar = await ref.watch(isarProvider.future);

  yield* isar.medicamentos
      .filter()
      .uuidEqualTo(uuid)
      .watch(fireImmediately: true)
      .map((list) => list.isNotEmpty ? list.first : null);
});

/// Provider para medicamentos con stock bajo
final medicamentosStockBajoProvider =
    StreamProvider<List<Medicamento>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);

  yield* isar.medicamentos
      .filter()
      .activoEqualTo(true)
      .watch(fireImmediately: true)
      .map((medicamentos) => medicamentos.where((m) => m.stockBajo).toList());
});

/// Provider para medicamentos que necesitan reabastecerse
final medicamentosNecesitanReabastecerProvider =
    StreamProvider<List<Medicamento>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);

  yield* isar.medicamentos
      .filter()
      .activoEqualTo(true)
      .watch(fireImmediately: true)
      .map((medicamentos) =>
          medicamentos.where((m) => m.necesitaReabastecer).toList());
});

/// Notifier para operaciones CRUD de medicamentos.
///
/// Los errores se guardan en el estado y además se relanzan, para que la
/// pantalla no muestre "guardado" cuando algo ha fallado.
class MedicamentoNotifier extends StateNotifier<AsyncValue<void>> {
  MedicamentoNotifier(this.ref) : super(const AsyncValue.data(null));

  final Ref ref;
  final _uuid = const Uuid();
  final _notificaciones = NotificationService();

  Future<void> _ejecutar(
      Future<void> Function(Isar isar, DoseService service) tarea) async {
    state = const AsyncValue.loading();
    try {
      final isar = await ref.read(isarProvider.future);
      final service = await ref.read(doseServiceProvider.future);
      await tarea(isar, service);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  Future<Medicamento?> _buscar(Isar isar, String uuid) =>
      isar.medicamentos.filter().uuidEqualTo(uuid).findFirst();

  /// Crea un nuevo medicamento y programa sus dosis
  Future<void> crearMedicamento(Medicamento medicamento) =>
      _ejecutar((isar, service) async {
        if (medicamento.uuid.isEmpty) {
          medicamento.uuid = _uuid.v4();
        }
        medicamento.marcarCambio();
        await isar.writeTxn(() => isar.medicamentos.put(medicamento));
        await service.completarDosis(medicamento);
        await service.sincronizarAvisos();
      });

  /// Actualiza un medicamento y rehace sus dosis futuras
  Future<void> actualizarMedicamento(Medicamento medicamento) =>
      _ejecutar((isar, service) async {
        medicamento.fechaModificacion = DateTime.now();
        medicamento.marcarCambio();
        final perfilAnterior =
            (await _buscar(isar, medicamento.uuid))?.perfilUuid;
        await isar.writeTxn(() => isar.medicamentos.put(medicamento));
        if (perfilAnterior != null &&
            perfilAnterior != medicamento.perfilUuid) {
          await service.moverDePerfil(medicamento.uuid, perfilAnterior);
        }
        await service.eliminarDosisFuturas(medicamento.uuid);
        await service.completarDosis(medicamento);
        await service.sincronizarAvisos();
      });

  /// Elimina un medicamento (lo marca como inactivo y borra sus dosis futuras;
  /// el historial se conserva)
  Future<void> eliminarMedicamento(String uuid) =>
      _ejecutar((isar, service) async {
        final medicamento = await _buscar(isar, uuid);
        if (medicamento == null) return;
        medicamento.activo = false;
        medicamento.fechaModificacion = DateTime.now();
        medicamento.marcarCambio();
        await isar.writeTxn(() => isar.medicamentos.put(medicamento));
        await service.eliminarDosisFuturas(uuid);
        await service.sincronizarAvisos();
      });

  /// Elimina permanentemente un medicamento y todo su historial
  Future<void> eliminarMedicamentoPermanente(String uuid) =>
      _ejecutar((isar, service) async {
        await service.eliminarTodasLasDosis(uuid);
        final medicamento = await _buscar(isar, uuid);
        if (medicamento != null) {
          await isar.writeTxn(() async {
            await isar.medicamentos.delete(medicamento.id);
            if (medicamento.perfilUuid != null) {
              await isar.eliminaciones.put(Eliminacion.de(
                coleccion: 'medicamentos',
                docId: uuid,
                perfilUuid: medicamento.perfilUuid!,
              ));
            }
          });
        }
        await service.sincronizarAvisos();
      });

  /// Reactiva un medicamento inactivo
  Future<void> reactivarMedicamento(String uuid) =>
      _ejecutar((isar, service) async {
        final medicamento = await _buscar(isar, uuid);
        if (medicamento == null) return;
        medicamento.activo = true;
        medicamento.fechaModificacion = DateTime.now();
        medicamento.marcarCambio();
        await isar.writeTxn(() => isar.medicamentos.put(medicamento));
        await service.completarDosis(medicamento);
        await service.sincronizarAvisos();
      });

  /// Ajusta el stock de un medicamento
  Future<void> actualizarStock(String uuid, int nuevoStock) =>
      _ejecutar((isar, _) async {
        final medicamento = await _buscar(isar, uuid);
        if (medicamento == null) return;

        final estabaBajo = medicamento.stockBajo || medicamento.stockAgotado;
        final necesitabaReabastecer = medicamento.necesitaReabastecer;

        medicamento.stockActual = nuevoStock < 0 ? 0 : nuevoStock;
        // Si se añade más de lo que había al principio, es un reabastecimiento
        if (medicamento.stockActual > medicamento.stockInicial) {
          medicamento.stockInicial = medicamento.stockActual;
        }
        medicamento.fechaModificacion = DateTime.now();
        medicamento.marcarCambio();
        await isar.writeTxn(() => isar.medicamentos.put(medicamento));

        if (!estabaBajo &&
            (medicamento.stockBajo || medicamento.stockAgotado)) {
          await _notificaciones.showLowStockNotification(
              medicamento: medicamento);
        }
        if (!necesitabaReabastecer && medicamento.necesitaReabastecer) {
          await _notificaciones.showRestockReminderNotification(
            medicamento: medicamento,
            diasRestantes: medicamento.diasRestantesStock ?? 0,
          );
        }
      });

  /// Reabastecer stock
  Future<void> reabastecer(String uuid, int cantidad) =>
      _ejecutar((isar, _) async {
        final medicamento = await _buscar(isar, uuid);
        if (medicamento == null) return;
        medicamento.reabastecer(cantidad);
        medicamento.fechaModificacion = DateTime.now();
        medicamento.marcarCambio();
        await isar.writeTxn(() => isar.medicamentos.put(medicamento));
      });
}

/// Provider del notifier de medicamentos
final medicamentoNotifierProvider =
    StateNotifierProvider<MedicamentoNotifier, AsyncValue<void>>((ref) {
  return MedicamentoNotifier(ref);
});
