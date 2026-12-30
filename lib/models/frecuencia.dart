import 'package:isar_community/isar.dart';
import 'enums.dart';

part 'frecuencia.g.dart';

/// Modelo embebido que define la frecuencia de toma del medicamento
@embedded
class Frecuencia {
  /// Tipo de frecuencia
  @Enumerated(EnumType.name)
  late FrecuenciaTipo tipo;

  /// Para tipo 'diaria' o 'dias_especificos': lista de horas del día (formato HH:mm)
  /// Ejemplo: ['08:00', '14:00', '20:00']
  late List<String> horarios;

  /// Para tipo 'dias_especificos': días de la semana
  @Enumerated(EnumType.name)
  late List<DiaSemana> diasSemana;

  /// Para tipo 'intervalo_horas': cada cuántas horas
  /// Ejemplo: 8 (cada 8 horas)
  late int? intervaloHoras;

  /// Para tipo 'intervalo_horas': hora de inicio del primer intervalo
  /// Ejemplo: '08:00'
  late String? horaInicio;

  /// Para tipo 'ciclo': días que SÍ se toma
  late int? diasTomaSi;

  /// Para tipo 'ciclo': días que NO se toma
  late int? diasTomaNo;

  /// Para tipo 'ciclo': fecha de inicio del ciclo
  late DateTime? fechaInicioCiclo;

  /// Para tipo 'periodo': fecha de inicio del tratamiento
  late DateTime? fechaInicioPeriodo;

  /// Para tipo 'periodo': fecha de fin del tratamiento
  late DateTime? fechaFinPeriodo;

  Frecuencia();

  /// Constructor para frecuencia diaria
  Frecuencia.diaria({
    required this.horarios,
  }) {
    tipo = FrecuenciaTipo.diaria;
    diasSemana = [];
    intervaloHoras = null;
    horaInicio = null;
    diasTomaSi = null;
    diasTomaNo = null;
    fechaInicioCiclo = null;
    fechaInicioPeriodo = null;
    fechaFinPeriodo = null;
  }

  /// Constructor para días específicos
  Frecuencia.diasEspecificos({
    required this.diasSemana,
    required this.horarios,
  }) {
    tipo = FrecuenciaTipo.diasEspecificos;
    intervaloHoras = null;
    horaInicio = null;
    diasTomaSi = null;
    diasTomaNo = null;
    fechaInicioCiclo = null;
    fechaInicioPeriodo = null;
    fechaFinPeriodo = null;
  }

  /// Constructor para intervalo de horas
  Frecuencia.intervaloHoras({
    required this.intervaloHoras,
    required this.horaInicio,
  }) {
    tipo = FrecuenciaTipo.intervaloHoras;
    horarios = [];
    diasSemana = [];
    diasTomaSi = null;
    diasTomaNo = null;
    fechaInicioCiclo = null;
    fechaInicioPeriodo = null;
    fechaFinPeriodo = null;
  }

  /// Constructor para ciclo
  Frecuencia.ciclo({
    required this.diasTomaSi,
    required this.diasTomaNo,
    required this.fechaInicioCiclo,
    required this.horarios,
  }) {
    tipo = FrecuenciaTipo.ciclo;
    diasSemana = [];
    intervaloHoras = null;
    horaInicio = null;
    fechaInicioPeriodo = null;
    fechaFinPeriodo = null;
  }

  /// Constructor para periodo
  Frecuencia.periodo({
    required this.fechaInicioPeriodo,
    required this.fechaFinPeriodo,
    required this.horarios,
  }) {
    tipo = FrecuenciaTipo.periodo;
    diasSemana = [];
    intervaloHoras = null;
    horaInicio = null;
    diasTomaSi = null;
    diasTomaNo = null;
    fechaInicioCiclo = null;
  }

  /// Descripción legible de la frecuencia
  String get descripcion {
    switch (tipo) {
      case FrecuenciaTipo.diaria:
        return 'Todos los días a las ${horarios.join(", ")}';
      case FrecuenciaTipo.diasEspecificos:
        final dias = diasSemana.map((d) => d.nombreCorto).join(', ');
        return '$dias a las ${horarios.join(", ")}';
      case FrecuenciaTipo.intervaloHoras:
        return 'Cada $intervaloHoras horas desde las $horaInicio';
      case FrecuenciaTipo.ciclo:
        return '$diasTomaSi días sí, $diasTomaNo días no';
      case FrecuenciaTipo.periodo:
        return 'Del ${_formatDate(fechaInicioPeriodo!)} al ${_formatDate(fechaFinPeriodo!)}';
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
