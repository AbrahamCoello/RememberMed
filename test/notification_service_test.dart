import 'package:flutter_test/flutter_test.dart';
import 'package:recuerdamed/models/models.dart';
import 'package:recuerdamed/providers/estadisticas_provider.dart';
import 'package:recuerdamed/services/notification_service.dart';

void main() {
  final medicamento = Medicamento.nuevo(
    uuid: 'med-1',
    nombre: 'Ibuprofeno',
    dosis: '400mg',
    tipo: TipoMedicamento.pastilla,
    frecuencia: Frecuencia.diaria(horarios: ['08:00']),
    fechaInicio: DateTime(2026, 12, 1),
    notas: 'Con comida',
  );
  final ahora = DateTime(2026, 12, 9, 10);

  group('IDs de notificación', () {
    test('son estables, múltiplos de 8 y caben en 32 bits', () {
      const uuid = '3f2b8c1e-9a4d-4e6f-8b7a-1c2d3e4f5a6b';
      final id = NotificationService.idBase(uuid);

      expect(NotificationService.idBase(uuid), id);
      expect(id % 8, 0);
      expect(id + 7, lessThan(1 << 31));
      expect(id, isNot(NotificationService.idBase('otro-uuid')));
    });
  });

  group('Avisos de una dosis', () {
    test('una dosis futura tiene sus cinco avisos', () {
      final dosis = Dosis.nueva(
        uuid: 'dosis-1',
        medicamentoUuid: 'med-1',
        fechaHoraProgramada: DateTime(2026, 12, 9, 12),
      );

      final avisos = NotificationService().avisosParaDosis(
          dosis: dosis, medicamento: medicamento, ahora: ahora);
      final base = NotificationService.idBase('dosis-1');

      expect(avisos.map((a) => a.tipo), TipoAviso.values);
      expect(avisos.map((a) => a.id), [for (var i = 0; i < 5; i++) base + i]);
      expect(avisos.first.fecha, DateTime(2026, 12, 9, 11, 45));
      expect(avisos.last.fecha, DateTime(2026, 12, 9, 12, 15));
      expect(avisos[1].cuerpo, contains('Con comida'));
      expect(
          NotificationService.uuidDosisDePayload(avisos[1].payload), 'dosis-1');
    });

    test('una dosis de hace 7 minutos solo conserva las alertas que faltan',
        () {
      final dosis = Dosis.nueva(
        uuid: 'dosis-2',
        medicamentoUuid: 'med-1',
        fechaHoraProgramada: DateTime(2026, 12, 9, 9, 53),
      );

      final avisos = NotificationService().avisosParaDosis(
          dosis: dosis, medicamento: medicamento, ahora: ahora);

      expect(avisos.map((a) => a.tipo), [TipoAviso.alerta2, TipoAviso.alerta3]);
    });

    test('el payload cambia al posponer, para forzar la reprogramación', () {
      final dosis = Dosis.nueva(
        uuid: 'dosis-3',
        medicamentoUuid: 'med-1',
        fechaHoraProgramada: DateTime(2026, 12, 9, 12),
      );
      final antes =
          NotificationService.payloadDosis(TipoAviso.principal, dosis);

      dosis.posponer(10, ahora: ahora);

      expect(NotificationService.payloadDosis(TipoAviso.principal, dosis),
          isNot(antes));
    });
  });

  group('Estadísticas', () {
    Dosis dosisEn(DateTime hora, EstadoDosis estado) => Dosis.nueva(
          uuid: 'd-${hora.toIso8601String()}',
          medicamentoUuid: 'med-1',
          fechaHoraProgramada: hora,
          estado: estado,
        )..fechaHoraTomada = estado == EstadoDosis.tomada ? hora : null;

    test('las dosis futuras no bajan la adherencia ni rompen la racha', () {
      final dosis = [
        dosisEn(DateTime(2026, 12, 7, 8), EstadoDosis.tomada),
        dosisEn(DateTime(2026, 12, 8, 8), EstadoDosis.tomada),
        dosisEn(DateTime(2026, 12, 9, 8), EstadoDosis.tomada),
        dosisEn(DateTime(2026, 12, 9, 20), EstadoDosis.pendiente),
        dosisEn(DateTime(2026, 12, 10, 8), EstadoDosis.pendiente),
      ];

      final stats = calcularEstadisticas(dosis, ahora: ahora);

      expect(stats.porcentajeAdherencia, 100);
      expect(stats.rachaActual, 3);
      expect(stats.mejorRacha, 3);
      expect(stats.dosisPendientes, 2);
    });

    test('una dosis vencida sin tomar cuenta en contra', () {
      final dosis = [
        dosisEn(DateTime(2026, 12, 9, 8), EstadoDosis.tomada),
        dosisEn(DateTime(2026, 12, 9, 9), EstadoDosis.pendiente),
      ];

      final stats = calcularEstadisticas(dosis, ahora: ahora);

      expect(stats.porcentajeAdherencia, 50);
      expect(stats.rachaActual, 0);
    });
  });
}
