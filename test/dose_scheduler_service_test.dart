import 'package:flutter_test/flutter_test.dart';
import 'package:recuerdamed/models/models.dart';
import 'package:recuerdamed/services/dose_scheduler_service.dart';

Medicamento _medicamento(Frecuencia frecuencia, {DateTime? fechaFin}) =>
    Medicamento.nuevo(
      uuid: 'med-1',
      nombre: 'Paracetamol',
      dosis: '500mg',
      tipo: TipoMedicamento.pastilla,
      frecuencia: frecuencia,
      fechaInicio: DateTime(2026, 12, 1),
      fechaFin: fechaFin,
    );

void main() {
  final scheduler = DoseSchedulerService();
  // Miércoles 9 de diciembre de 2026, 10:00
  final ahora = DateTime(2026, 12, 9, 10);

  group('Frecuencia diaria', () {
    test('genera los próximos 7 días a partir de ahora', () {
      final horas = scheduler.generateDoseTimes(
        medicamento:
            _medicamento(Frecuencia.diaria(horarios: ['08:00', '20:00'])),
        now: ahora,
      );

      expect(horas.first, DateTime(2026, 12, 9, 20));
      expect(horas.last, DateTime(2026, 12, 16, 8));
      expect(horas.length, 14);
    });

    test('respeta la fecha de fin incluyendo todo ese día', () {
      final horas = scheduler.generateDoseTimes(
        medicamento: _medicamento(
          Frecuencia.diaria(horarios: ['08:00', '20:00']),
          fechaFin: DateTime(2026, 12, 10),
        ),
        now: ahora,
      );

      expect(horas, [
        DateTime(2026, 12, 9, 20),
        DateTime(2026, 12, 10, 8),
        DateTime(2026, 12, 10, 20),
      ]);
    });
  });

  group('Frecuencia por periodo', () {
    test('incluye las dosis del último día del periodo', () {
      final horas = scheduler.generateDoseTimes(
        medicamento: _medicamento(Frecuencia.periodo(
          fechaInicioPeriodo: DateTime(2026, 12, 9),
          fechaFinPeriodo: DateTime(2026, 12, 11),
          horarios: ['21:00'],
        )),
        now: ahora,
      );

      expect(horas, [
        DateTime(2026, 12, 9, 21),
        DateTime(2026, 12, 10, 21),
        DateTime(2026, 12, 11, 21),
      ]);
    });

    test('un periodo largo solo genera los próximos días, no el año entero',
        () {
      final horas = scheduler.generateDoseTimes(
        medicamento: _medicamento(Frecuencia.periodo(
          fechaInicioPeriodo: DateTime(2026, 12, 1),
          fechaFinPeriodo: DateTime(2027, 12, 1),
          horarios: ['08:00'],
        )),
        now: ahora,
      );

      expect(horas.length, 7);
      expect(horas.first, DateTime(2026, 12, 10, 8));
    });
  });

  group('Frecuencia por ciclos', () {
    test('no genera dosis antes de que empiece el ciclo', () {
      final horas = scheduler.generateDoseTimes(
        medicamento: _medicamento(Frecuencia.ciclo(
          diasTomaSi: 2,
          diasTomaNo: 1,
          fechaInicioCiclo: DateTime(2026, 12, 12),
          horarios: ['09:00'],
        )),
        now: ahora,
      );

      expect(horas, [
        DateTime(2026, 12, 12, 9),
        DateTime(2026, 12, 13, 9),
        DateTime(2026, 12, 15, 9),
        DateTime(2026, 12, 16, 9),
      ]);
    });
  });

  group('Frecuencia por intervalo', () {
    test('cada 8 horas desde las 08:00', () {
      final horas = scheduler.generateDoseTimes(
        medicamento: _medicamento(
          Frecuencia.intervaloHoras(intervaloHoras: 8, horaInicio: '08:00'),
        ),
        days: 1,
        now: ahora,
      );

      expect(horas, [
        DateTime(2026, 12, 9, 16),
        DateTime(2026, 12, 10, 0),
        DateTime(2026, 12, 10, 8),
      ]);
    });

    test('sin intervalo configurado no genera nada (antes se colgaba)', () {
      final frecuencia =
          Frecuencia.intervaloHoras(intervaloHoras: 0, horaInicio: '08:00');
      final horas = scheduler.generateDoseTimes(
        medicamento: _medicamento(frecuencia),
        now: ahora,
      );

      expect(horas, isEmpty);
    });
  });

  group('Dosis', () {
    test(
        'posponer cuenta desde ahora si la dosis ya pasó y guarda la hora original',
        () {
      final dosis = Dosis.nueva(
        uuid: 'd-1',
        medicamentoUuid: 'med-1',
        fechaHoraProgramada: DateTime(2026, 12, 9, 8),
      );

      dosis.posponer(10, ahora: DateTime(2026, 12, 9, 8, 12));

      expect(dosis.fechaHoraProgramada, DateTime(2026, 12, 9, 8, 22));
      expect(dosis.horaOriginal, DateTime(2026, 12, 9, 8));
      expect(dosis.estado, EstadoDosis.pospuesta);
    });

    test('reconstruye la hora original de registros antiguos', () {
      final dosis = Dosis.nueva(
        uuid: 'd-2',
        medicamentoUuid: 'med-1',
        fechaHoraProgramada: DateTime(2026, 12, 9, 8, 20),
      )
        ..fechaHoraOriginal = null
        ..vecesPospuesta = 2;

      expect(dosis.horaOriginal, DateTime(2026, 12, 9, 8));
    });
  });
}
