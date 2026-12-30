import 'package:intl/intl.dart';
import '../models/models.dart';

/// Servicio para calcular las horas de las dosis según el tipo de frecuencia
class DoseSchedulerService {
  static final DoseSchedulerService _instance =
      DoseSchedulerService._internal();
  factory DoseSchedulerService() => _instance;
  DoseSchedulerService._internal();

  /// Genera las horas de las próximas dosis de un medicamento.
  ///
  /// Devuelve las horas desde [now] (con un minuto de margen) hasta [days] días
  /// después, sin pasar del fin del tratamiento si lo tiene. Antes, un
  /// tratamiento con fecha de fin o un periodo largo generaba todas sus dosis de
  /// golpe y superaba el límite de alarmas de Android.
  List<DateTime> generateDoseTimes({
    required Medicamento medicamento,
    int days = 7,
    DateTime? now,
  }) {
    final ahora = now ?? DateTime.now();
    final inicio = medicamento.fechaInicio.isAfter(ahora)
        ? medicamento.fechaInicio
        : ahora;

    var fin = inicio.add(Duration(days: days));
    final fechaFin = medicamento.fechaFin;
    if (fechaFin != null) {
      final finTratamiento = _endOfDay(fechaFin);
      if (finTratamiento.isBefore(fin)) fin = finTratamiento;
    }
    if (!fin.isAfter(inicio)) return [];

    final frecuencia = medicamento.frecuencia;
    final List<DateTime> doseTimes;

    switch (frecuencia.tipo) {
      case FrecuenciaTipo.diaria:
        doseTimes = _generateDailyDoses(
          startDate: inicio,
          endDate: fin,
          horarios: frecuencia.horarios,
        );

      case FrecuenciaTipo.diasEspecificos:
        doseTimes = _generateSpecificDaysDoses(
          startDate: inicio,
          endDate: fin,
          diasSemana: frecuencia.diasSemana,
          horarios: frecuencia.horarios,
        );

      case FrecuenciaTipo.intervaloHoras:
        final intervalo = frecuencia.intervaloHoras;
        final horaInicio = frecuencia.horaInicio;
        if (intervalo == null || intervalo <= 0 || horaInicio == null) {
          return [];
        }
        doseTimes = _generateIntervalDoses(
          startDate: inicio,
          endDate: fin,
          intervaloHoras: intervalo,
          horaInicio: horaInicio,
        );

      case FrecuenciaTipo.ciclo:
        final diasSi = frecuencia.diasTomaSi;
        final diasNo = frecuencia.diasTomaNo;
        final inicioCiclo = frecuencia.fechaInicioCiclo;
        if (diasSi == null ||
            diasNo == null ||
            inicioCiclo == null ||
            diasSi <= 0 ||
            diasNo < 0) {
          return [];
        }
        doseTimes = _generateCycleDoses(
          startDate: inicio,
          endDate: fin,
          diasTomaSi: diasSi,
          diasTomaNo: diasNo,
          fechaInicioCiclo: inicioCiclo,
          horarios: frecuencia.horarios,
        );

      case FrecuenciaTipo.periodo:
        final inicioPeriodo = frecuencia.fechaInicioPeriodo;
        final finPeriodo = frecuencia.fechaFinPeriodo;
        if (inicioPeriodo == null || finPeriodo == null) return [];
        // El periodo incluye completos el primer y el último día
        final desde = _later(_startOfDay(inicioPeriodo), inicio);
        final hasta = _earlier(_endOfDay(finPeriodo), fin);
        if (!hasta.isAfter(desde)) return [];
        doseTimes = _generateDailyDoses(
          startDate: desde,
          endDate: hasta,
          horarios: frecuencia.horarios,
        );
    }

    // Filtrar dosis que ya pasaron (con 1 minuto de margen)
    final cutoffTime = ahora.subtract(const Duration(minutes: 1));
    return doseTimes.where((dt) => dt.isAfter(cutoffTime)).toSet().toList()
      ..sort();
  }

  /// Dosis todos los días a las horas indicadas, dentro de [startDate, endDate]
  List<DateTime> _generateDailyDoses({
    required DateTime startDate,
    required DateTime endDate,
    required List<String> horarios,
  }) {
    final List<DateTime> doses = [];
    DateTime currentDate = _startOfDay(startDate);

    while (!currentDate.isAfter(endDate)) {
      for (final horario in horarios) {
        final doseTime = _combineDateAndTime(currentDate, horario);
        if (doseTime != null && _dentro(doseTime, startDate, endDate)) {
          doses.add(doseTime);
        }
      }
      currentDate = _nextDay(currentDate);
    }

    return doses;
  }

  /// Dosis en días concretos de la semana
  List<DateTime> _generateSpecificDaysDoses({
    required DateTime startDate,
    required DateTime endDate,
    required List<DiaSemana> diasSemana,
    required List<String> horarios,
  }) {
    final List<DateTime> doses = [];
    DateTime currentDate = _startOfDay(startDate);

    // DiaSemana a números (1-7, lunes = 1), igual que DateTime.weekday
    final targetWeekdays = diasSemana.map((d) => d.index).toSet();

    while (!currentDate.isAfter(endDate)) {
      if (targetWeekdays.contains(currentDate.weekday)) {
        for (final horario in horarios) {
          final doseTime = _combineDateAndTime(currentDate, horario);
          if (doseTime != null && _dentro(doseTime, startDate, endDate)) {
            doses.add(doseTime);
          }
        }
      }
      currentDate = _nextDay(currentDate);
    }

    return doses;
  }

  /// Dosis cada X horas a partir de la hora de inicio del primer día
  List<DateTime> _generateIntervalDoses({
    required DateTime startDate,
    required DateTime endDate,
    required int intervaloHoras,
    required String horaInicio,
  }) {
    final List<DateTime> doses = [];

    final primera = _combineDateAndTime(_startOfDay(startDate), horaInicio);
    if (primera == null) return doses;

    final paso = Duration(hours: intervaloHoras);

    // Empezar un día antes para no perder las tomas de madrugada de la serie
    // (por ejemplo, cada 8 h desde las 08:00 también toca a las 00:00)
    DateTime currentDose = primera.subtract(const Duration(days: 1));
    while (currentDose.isBefore(startDate)) {
      currentDose = currentDose.add(paso);
    }

    while (!currentDose.isAfter(endDate)) {
      doses.add(currentDose);
      currentDose = currentDose.add(paso);
    }

    return doses;
  }

  /// Dosis por ciclos (X días sí, Y días no) contados desde el inicio del ciclo
  List<DateTime> _generateCycleDoses({
    required DateTime startDate,
    required DateTime endDate,
    required int diasTomaSi,
    required int diasTomaNo,
    required DateTime fechaInicioCiclo,
    required List<String> horarios,
  }) {
    final List<DateTime> doses = [];
    final cycleDuration = diasTomaSi + diasTomaNo;
    final inicioCiclo = _startOfDay(fechaInicioCiclo);

    DateTime currentDate = _startOfDay(startDate);

    while (!currentDate.isAfter(endDate)) {
      final daysSinceCycleStart = _diasEntre(inicioCiclo, currentDate);

      // Antes de que empiece el ciclo no se toma nada
      if (daysSinceCycleStart >= 0 &&
          daysSinceCycleStart % cycleDuration < diasTomaSi) {
        for (final horario in horarios) {
          final doseTime = _combineDateAndTime(currentDate, horario);
          if (doseTime != null && _dentro(doseTime, startDate, endDate)) {
            doses.add(doseTime);
          }
        }
      }

      currentDate = _nextDay(currentDate);
    }

    return doses;
  }

  bool _dentro(DateTime t, DateTime desde, DateTime hasta) =>
      !t.isBefore(desde) && !t.isAfter(hasta);

  DateTime _later(DateTime a, DateTime b) => a.isAfter(b) ? a : b;

  DateTime _earlier(DateTime a, DateTime b) => a.isBefore(b) ? a : b;

  /// Inicio del día (00:00:00)
  DateTime _startOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Último instante del día (23:59:59.999)
  DateTime _endOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day + 1)
          .subtract(const Duration(milliseconds: 1));

  /// Día siguiente a las 00:00. Usa el calendario en lugar de sumar 24 horas,
  /// que falla los días de cambio de horario.
  DateTime _nextDay(DateTime date) =>
      DateTime(date.year, date.month, date.day + 1);

  /// Días de calendario entre dos fechas (sin efecto del cambio de horario)
  int _diasEntre(DateTime desde, DateTime hasta) =>
      DateTime.utc(hasta.year, hasta.month, hasta.day)
          .difference(DateTime.utc(desde.year, desde.month, desde.day))
          .inDays;

  /// Combina una fecha con una hora en formato "HH:mm". Devuelve null si la
  /// hora no tiene ese formato.
  DateTime? _combineDateAndTime(DateTime date, String timeString) {
    final parts = timeString.split(':');
    if (parts.length < 2) return null;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return null;
    return DateTime(date.year, date.month, date.day, hour, minute);
  }

  /// Calcula la próxima dosis para un medicamento
  DateTime? getNextDoseTime({
    required Medicamento medicamento,
    DateTime? afterTime,
  }) {
    final referenceTime = afterTime ?? DateTime.now();
    final doses = generateDoseTimes(
      medicamento: medicamento,
      days: 7,
      now: referenceTime,
    );
    for (final dose in doses) {
      if (dose.isAfter(referenceTime)) return dose;
    }
    return null;
  }

  /// Formatea una hora como texto legible
  String formatTime(DateTime time) => DateFormat('HH:mm').format(time);

  /// Formatea una fecha como texto legible
  String formatDate(DateTime date) => DateFormat('dd/MM/yyyy').format(date);

  /// Formatea fecha y hora como texto legible
  String formatDateTime(DateTime dateTime) =>
      DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
}
