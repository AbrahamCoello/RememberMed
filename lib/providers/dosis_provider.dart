import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import '../models/models.dart';
import '../services/services.dart';
import 'database_provider.dart';
import 'perfil_provider.dart';

/// Provider para todas las dosis
final todasDosisProvider = StreamProvider<List<Dosis>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);

  yield* isar.dosis
      .where()
      .sortByFechaHoraProgramada()
      .watch(fireImmediately: true);
});

/// Provider para dosis del día actual
final dosisHoyProvider = StreamProvider<List<Dosis>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  final filtro = ref.watch(filtroPerfilProvider);

  final now = DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);
  final endOfDay = startOfDay.add(const Duration(days: 1));

  yield* isar.dosis
      .filter()
      .fechaHoraProgramadaBetween(startOfDay, endOfDay)
      .sortByFechaHoraProgramada()
      .watch(fireImmediately: true)
      .map(filtro.aplicar);
});

/// Provider para dosis pendientes del día
final dosisPendientesHoyProvider = StreamProvider<List<Dosis>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  final filtro = ref.watch(filtroPerfilProvider);

  final today = DateTime.now();
  final startOfDay = DateTime(today.year, today.month, today.day);
  final endOfDay = startOfDay.add(const Duration(days: 1));

  yield* isar.dosis
      .filter()
      .fechaHoraProgramadaBetween(startOfDay, endOfDay)
      .and()
      .estadoEqualTo(EstadoDosis.pendiente)
      .sortByFechaHoraProgramada()
      .watch(fireImmediately: true)
      .map(filtro.aplicar);
});

/// Provider para dosis retrasadas
final dosisRetrasadasProvider = StreamProvider<List<Dosis>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  final filtro = ref.watch(filtroPerfilProvider);

  yield* isar.dosis
      .filter()
      .estadoEqualTo(EstadoDosis.pendiente)
      .or()
      .estadoEqualTo(EstadoDosis.pospuesta)
      .sortByFechaHoraProgramada()
      .watch(fireImmediately: true)
      .map((dosis) =>
          filtro.aplicar(dosis).where((d) => d.estaRetrasada).toList());
});

/// Provider para próxima dosis
final proximaDosisProvider = StreamProvider<Dosis?>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  final filtro = ref.watch(filtroPerfilProvider);

  final now = DateTime.now();

  yield* isar.dosis
      .filter()
      .fechaHoraProgramadaGreaterThan(now)
      .and()
      .group((q) => q
          .estadoEqualTo(EstadoDosis.pendiente)
          .or()
          .estadoEqualTo(EstadoDosis.pospuesta))
      .sortByFechaHoraProgramada()
      .watch(fireImmediately: true)
      .map((dosis) {
    final visibles = filtro.aplicar(dosis);
    return visibles.isNotEmpty ? visibles.first : null;
  });
});

/// Provider para dosis de un medicamento específico
final dosisPorMedicamentoProvider =
    StreamProvider.family<List<Dosis>, String>((ref, medicamentoUuid) async* {
  final isar = await ref.watch(isarProvider.future);

  yield* isar.dosis
      .filter()
      .medicamentoUuidEqualTo(medicamentoUuid)
      .sortByFechaHoraProgramadaDesc()
      .watch(fireImmediately: true);
});

/// Provider para dosis en un rango de fechas
final dosisEnRangoProvider =
    StreamProvider.family<List<Dosis>, DateRange>((ref, range) async* {
  final isar = await ref.watch(isarProvider.future);
  final filtro = ref.watch(filtroPerfilProvider);

  yield* isar.dosis
      .filter()
      .fechaHoraProgramadaBetween(range.inicio, range.fin)
      .sortByFechaHoraProgramada()
      .watch(fireImmediately: true)
      .map(filtro.aplicar);
});

/// Clase auxiliar para rango de fechas
class DateRange {
  final DateTime inicio;
  final DateTime fin;

  const DateRange(this.inicio, this.fin);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DateRange &&
          runtimeType == other.runtimeType &&
          inicio == other.inicio &&
          fin == other.fin;

  @override
  int get hashCode => inicio.hashCode ^ fin.hashCode;
}

/// Provider del servicio de dosis (lógica compartida con el isolate de fondo)
final doseServiceProvider = FutureProvider<DoseService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return DoseService(isar);
});

/// Notifier para operaciones de dosis desde la interfaz
class DosisNotifier extends StateNotifier<AsyncValue<void>> {
  DosisNotifier(this.ref) : super(const AsyncValue.data(null));

  final Ref ref;

  Future<void> _ejecutar(
      Future<void> Function(DoseService service) tarea) async {
    state = const AsyncValue.loading();
    try {
      final service = await ref.read(doseServiceProvider.future);
      await tarea(service);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      debugPrint('❌ Error en operación de dosis: $e');
      state = AsyncValue.error(e, st);
      rethrow;
    }
  }

  /// Marca una dosis como tomada
  Future<void> marcarComoTomada(String dosisUuid) =>
      _ejecutar((s) => s.marcarComoTomada(dosisUuid));

  /// Marca una dosis como omitida
  Future<void> marcarComoOmitida(String dosisUuid) =>
      _ejecutar((s) => s.marcarComoOmitida(dosisUuid));

  /// Pospone una dosis X minutos
  Future<void> posponerDosis(String dosisUuid,
          {int minutos = DoseService.minutosPosponer}) =>
      _ejecutar((s) => s.posponer(dosisUuid, minutos: minutos));
}

/// Provider del notifier de dosis
final dosisNotifierProvider =
    StateNotifierProvider<DosisNotifier, AsyncValue<void>>((ref) {
  return DosisNotifier(ref);
});
