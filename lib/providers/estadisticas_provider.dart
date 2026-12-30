import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import 'dosis_provider.dart';

/// Clase para almacenar estadísticas de adherencia
class EstadisticasAdherencia {
  final int totalDosis;
  final int dosisTomadasATiempo;
  final int dosisTomadasTarde;
  final int dosisOmitidas;
  final double porcentajeAdherencia;
  final int rachaActual;
  final int mejorRacha;

  const EstadisticasAdherencia({
    required this.totalDosis,
    required this.dosisTomadasATiempo,
    required this.dosisTomadasTarde,
    required this.dosisOmitidas,
    required this.porcentajeAdherencia,
    required this.rachaActual,
    required this.mejorRacha,
  });

  static const vacia = EstadisticasAdherencia(
    totalDosis: 0,
    dosisTomadasATiempo: 0,
    dosisTomadasTarde: 0,
    dosisOmitidas: 0,
    porcentajeAdherencia: 0.0,
    rachaActual: 0,
    mejorRacha: 0,
  );

  int get dosisTomadasTotal => dosisTomadasATiempo + dosisTomadasTarde;
  int get dosisPendientes => totalDosis - dosisTomadasTotal - dosisOmitidas;
}

/// Calcula las estadísticas de una lista de dosis.
///
/// La adherencia solo cuenta las dosis cuya hora ya llegó: las dosis futuras
/// de la semana o del mes no deben bajar el porcentaje.
EstadisticasAdherencia calcularEstadisticas(List<Dosis> dosis,
    {DateTime? ahora}) {
  if (dosis.isEmpty) return EstadisticasAdherencia.vacia;
  final referencia = ahora ?? DateTime.now();

  int dosisTomadasATiempo = 0;
  int dosisTomadasTarde = 0;
  int dosisOmitidas = 0;
  int dosisVencidas = 0;

  for (final d in dosis) {
    final vencida = !d.fechaHoraProgramada.isAfter(referencia);
    if (d.estado == EstadoDosis.tomada) {
      final tomada = d.fechaHoraTomada;
      if (tomada != null &&
          tomada.difference(d.fechaHoraProgramada).inMinutes > 15) {
        dosisTomadasTarde++;
      } else {
        dosisTomadasATiempo++;
      }
      // Una dosis tomada antes de su hora también cuenta como resuelta
      dosisVencidas++;
    } else if (d.estado == EstadoDosis.omitida) {
      dosisOmitidas++;
      dosisVencidas++;
    } else if (vencida) {
      dosisVencidas++;
    }
  }

  final dosisTomadasTotal = dosisTomadasATiempo + dosisTomadasTarde;
  final porcentajeAdherencia =
      dosisVencidas > 0 ? (dosisTomadasTotal / dosisVencidas) * 100 : 0.0;

  final (rachaActual, mejorRacha) = _calcularRachas(dosis, referencia);

  return EstadisticasAdherencia(
    totalDosis: dosis.length,
    dosisTomadasATiempo: dosisTomadasATiempo,
    dosisTomadasTarde: dosisTomadasTarde,
    dosisOmitidas: dosisOmitidas,
    porcentajeAdherencia: porcentajeAdherencia,
    rachaActual: rachaActual,
    mejorRacha: mejorRacha,
  );
}

/// Provider para estadísticas de adherencia en un rango de fechas. Se recalcula
/// solo cuando cambian las dosis (antes había que deslizar para refrescar).
final estadisticasAdherenciaProvider =
    FutureProvider.family<EstadisticasAdherencia, DateRangeStats>(
        (ref, range) async {
  final dosis = await ref
      .watch(dosisEnRangoProvider(DateRange(range.inicio, range.fin)).future);
  return calcularEstadisticas(dosis);
});

/// Calcula rachas de adherencia (días consecutivos tomando todos los
/// medicamentos). Solo considera las dosis cuya hora ya pasó, así que los días
/// futuros y lo que queda de hoy no rompen la racha.
(int rachaActual, int mejorRacha) _calcularRachas(
    List<Dosis> dosis, DateTime ahora) {
  final Map<DateTime, List<Dosis>> dosisPorDia = {};

  for (final d in dosis) {
    final resuelta =
        d.estado == EstadoDosis.tomada || d.estado == EstadoDosis.omitida;
    if (!resuelta && d.fechaHoraProgramada.isAfter(ahora)) continue;
    final fecha = DateTime(
      d.fechaHoraProgramada.year,
      d.fechaHoraProgramada.month,
      d.fechaHoraProgramada.day,
    );
    dosisPorDia.putIfAbsent(fecha, () => []).add(d);
  }
  if (dosisPorDia.isEmpty) return (0, 0);

  final diasOrdenados = dosisPorDia.keys.toList()..sort();

  int mejorRacha = 0;
  int rachaTemp = 0;
  DateTime? ultimoDia;

  for (final dia in diasOrdenados) {
    final todasTomadas =
        dosisPorDia[dia]!.every((d) => d.estado == EstadoDosis.tomada);

    if (todasTomadas) {
      final consecutivo = ultimoDia != null &&
          DateTime.utc(dia.year, dia.month, dia.day)
                  .difference(DateTime.utc(
                      ultimoDia.year, ultimoDia.month, ultimoDia.day))
                  .inDays ==
              1;
      rachaTemp = consecutivo ? rachaTemp + 1 : 1;
      if (rachaTemp > mejorRacha) mejorRacha = rachaTemp;
      ultimoDia = dia;
    } else {
      rachaTemp = 0;
      ultimoDia = null;
    }
  }

  // La racha sigue activa si el último día completo es hoy o ayer
  int rachaActual = 0;
  if (ultimoDia != null) {
    final inicioHoy = DateTime.utc(ahora.year, ahora.month, ahora.day);
    final diferencia = inicioHoy
        .difference(
            DateTime.utc(ultimoDia.year, ultimoDia.month, ultimoDia.day))
        .inDays;
    if (diferencia <= 1) rachaActual = rachaTemp;
  }

  return (rachaActual, mejorRacha);
}

/// Clase auxiliar para rango de fechas en estadísticas
class DateRangeStats {
  final DateTime inicio;
  final DateTime fin;

  const DateRangeStats(this.inicio, this.fin);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DateRangeStats &&
          runtimeType == other.runtimeType &&
          inicio == other.inicio &&
          fin == other.fin;

  @override
  int get hashCode => inicio.hashCode ^ fin.hashCode;
}

/// Provider para estadísticas del mes actual
final estadisticasMesActualProvider =
    FutureProvider<EstadisticasAdherencia>((ref) async {
  final now = DateTime.now();
  final inicioMes = DateTime(now.year, now.month, 1);
  final finMes = DateTime(now.year, now.month + 1, 1);

  return ref.watch(
      estadisticasAdherenciaProvider(DateRangeStats(inicioMes, finMes)).future);
});

/// Provider para estadísticas de la semana actual
final estadisticasSemanaActualProvider =
    FutureProvider<EstadisticasAdherencia>((ref) async {
  final now = DateTime.now();
  final inicioSemana =
      DateTime(now.year, now.month, now.day - (now.weekday - 1));
  final finSemana =
      DateTime(inicioSemana.year, inicioSemana.month, inicioSemana.day + 7);

  return ref.watch(
      estadisticasAdherenciaProvider(DateRangeStats(inicioSemana, finSemana))
          .future);
});

/// Provider para estadísticas de hoy
final estadisticasHoyProvider =
    FutureProvider<EstadisticasAdherencia>((ref) async {
  final now = DateTime.now();
  final inicioHoy = DateTime(now.year, now.month, now.day);
  final finHoy = DateTime(now.year, now.month, now.day + 1);

  return ref.watch(
      estadisticasAdherenciaProvider(DateRangeStats(inicioHoy, finHoy)).future);
});

/// Provider para mapa de adherencia (para calendario visual). Solo incluye días
/// con dosis cuya hora ya pasó, para no pintar los días futuros.
final mapaAdherenciaProvider =
    FutureProvider.family<Map<DateTime, double>, DateRangeStats>(
        (ref, range) async {
  final dosis = await ref
      .watch(dosisEnRangoProvider(DateRange(range.inicio, range.fin)).future);
  final ahora = DateTime.now();

  final Map<DateTime, List<Dosis>> dosisPorDia = {};
  for (final d in dosis) {
    final resuelta =
        d.estado == EstadoDosis.tomada || d.estado == EstadoDosis.omitida;
    if (!resuelta && d.fechaHoraProgramada.isAfter(ahora)) continue;
    final fecha = DateTime(
      d.fechaHoraProgramada.year,
      d.fechaHoraProgramada.month,
      d.fechaHoraProgramada.day,
    );
    dosisPorDia.putIfAbsent(fecha, () => []).add(d);
  }

  return {
    for (final entry in dosisPorDia.entries)
      entry.key:
          entry.value.where((d) => d.estado == EstadoDosis.tomada).length /
              entry.value.length,
  };
});
