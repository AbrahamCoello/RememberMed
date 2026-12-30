import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart';
import 'package:recuerdamed/models/models.dart';
import 'package:recuerdamed/providers/perfil_provider.dart';
import 'package:recuerdamed/services/informe_service.dart';
import 'package:recuerdamed/services/notification_service.dart';
import 'package:recuerdamed/services/widget_service.dart';

void main() {
  final yo = Perfil.nuevo(uuid: 'yo', nombre: 'Abraham', esPrincipal: true);
  final mama = Perfil.nuevo(uuid: 'mama', nombre: 'Mamá', emoji: '👵');

  Medicamento med(String uuid, String nombre, String perfil,
          {bool activo = true}) =>
      Medicamento.nuevo(
        uuid: uuid,
        nombre: nombre,
        dosis: '50 mg',
        tipo: TipoMedicamento.pastilla,
        frecuencia: Frecuencia.diaria(horarios: ['08:00', '20:00']),
        fechaInicio: DateTime(2026, 11, 1),
        perfilUuid: perfil,
        activo: activo,
      );

  Dosis dosis(String uuid, String medUuid, DateTime hora,
      {EstadoDosis estado = EstadoDosis.pendiente, DateTime? tomada}) {
    final d = Dosis.nueva(
        uuid: uuid, medicamentoUuid: medUuid, fechaHoraProgramada: hora);
    d.estado = estado;
    d.fechaHoraTomada = tomada;
    return d;
  }

  final losartan = med('m1', 'Losartán', 'mama');
  final metformina = med('m2', 'Metformina', 'yo');
  final ahora = DateTime(2026, 12, 9, 12);

  group('Avisos con el nombre de la persona', () {
    final d = Dosis.nueva(
      uuid: 'd1',
      medicamentoUuid: 'm1',
      fechaHoraProgramada: DateTime(2026, 12, 9, 20),
    );

    test('los medicamentos propios no llevan nombre', () {
      final avisos = NotificationService()
          .avisosParaDosis(dosis: d, medicamento: losartan, ahora: ahora);
      expect(avisos.firstWhere((a) => a.tipo == TipoAviso.principal).titulo,
          '💊 Hora de tu medicamento');
    });

    test('los de otra persona dicen de quién son en todos los avisos', () {
      final avisos = NotificationService().avisosParaDosis(
          dosis: d, medicamento: losartan, paraQuien: 'Mamá', ahora: ahora);
      expect(avisos, hasLength(5));
      for (final a in avisos) {
        expect(a.titulo, contains('Mamá'));
      }
      expect(avisos.firstWhere((a) => a.tipo == TipoAviso.principal).titulo,
          '💊 Hora del medicamento de Mamá');
    });
  });

  group('Filtro por persona', () {
    test('sin persona elegida se ve todo', () {
      const filtro = FiltroPerfil.todos();
      final lista = [dosis('a', 'm1', ahora), dosis('b', 'm2', ahora)];
      expect(filtro.aplicar(lista), hasLength(2));
    });

    test('con persona elegida solo se ven sus dosis', () {
      const filtro = FiltroPerfil({'m1'});
      final lista = [dosis('a', 'm1', ahora), dosis('b', 'm2', ahora)];
      expect(filtro.aplicar(lista).map((d) => d.uuid), ['a']);
    });

    test('dos filtros con los mismos medicamentos son iguales', () {
      expect(
          const FiltroPerfil({'m1', 'm2'}), const FiltroPerfil({'m2', 'm1'}));
      expect(const FiltroPerfil({'m1'}), isNot(const FiltroPerfil.todos()));
    });
  });

  group('Datos del widget', () {
    test('solo pone el nombre de las otras personas cuando hay varias', () {
      final datos = construirDatosWidget(
        dosis: [
          dosis('a', 'm2', DateTime(2026, 12, 9, 13)),
          dosis('b', 'm1', DateTime(2026, 12, 9, 14)),
        ],
        medicamentos: [losartan, metformina],
        perfiles: [yo, mama],
        ahora: ahora,
      );
      final lista = datos['dosis'] as List;
      expect(lista, hasLength(2));
      expect(lista[0]['nombre'], 'Metformina');
      expect(lista[0]['perfil'], isNull);
      expect(lista[1]['perfil'], 'Mamá');
      expect(
          lista[1]['hora'], DateTime(2026, 12, 9, 14).millisecondsSinceEpoch);
    });

    test('con una sola persona no pone nombres y omite medicamentos borrados',
        () {
      final datos = construirDatosWidget(
        dosis: [dosis('a', 'm2', ahora), dosis('b', 'borrado', ahora)],
        medicamentos: [metformina],
        perfiles: [yo],
        ahora: ahora,
      );
      final lista = datos['dosis'] as List;
      expect(lista, hasLength(1));
      expect(lista.single['perfil'], isNull);
    });
  });

  group('Informe para el médico', () {
    test('los periodos cubren días completos', () {
      final (desde7, hasta7) = PeriodoInforme.ultimos7.rango(ahora);
      expect(desde7, DateTime(2026, 12, 3));
      expect(hasta7, DateTime(2026, 12, 10));

      final (desdeMes, hastaMes) = PeriodoInforme.mesAnterior.rango(ahora);
      expect(desdeMes, DateTime(2026, 11, 1));
      expect(hastaMes, DateTime(2026, 12, 1));
    });

    test('cuenta a tiempo, tarde, omitidas y sin registrar; ignora lo futuro',
        () {
      final lista = [
        dosis('1', 'm1', DateTime(2026, 12, 8, 8),
            estado: EstadoDosis.tomada, tomada: DateTime(2026, 12, 8, 8, 5)),
        dosis('2', 'm1', DateTime(2026, 12, 8, 20),
            estado: EstadoDosis.tomada, tomada: DateTime(2026, 12, 8, 21)),
        dosis('3', 'm1', DateTime(2026, 12, 9, 8), estado: EstadoDosis.omitida),
        dosis('4', 'm1', DateTime(2026, 12, 9, 10)), // vencida sin registrar
        dosis('5', 'm1', DateTime(2026, 12, 9, 20)), // futura: no cuenta
        dosis('6', 'm1', DateTime(2026, 11, 1, 8), estado: EstadoDosis.tomada),
      ];
      final datos = calcularInforme(
        perfil: mama,
        medicamentos: [losartan],
        perfiles: [yo, mama],
        dosis: lista,
        desde: DateTime(2026, 12, 3),
        hasta: DateTime(2026, 12, 10),
        ahora: ahora,
      );
      final fila = datos.filas.single;
      expect(fila.previstas, 4);
      expect(fila.aTiempo, 1);
      expect(fila.tarde, 1);
      expect(fila.omitidas, 1);
      expect(fila.sinRegistrar, 1);
      expect(fila.adherencia, 50);
      expect(datos.registro.map((r) => r.dosis.uuid), ['1', '2', '3', '4']);
    });

    test('la puntualidad se mide contra la hora original aunque se posponga',
        () {
      final d = dosis('1', 'm1', DateTime(2026, 12, 8, 8));
      d.posponer(10, ahora: DateTime(2026, 12, 8, 8));
      d.posponer(10, ahora: DateTime(2026, 12, 8, 8, 10));
      d.marcarComoTomada(fechaHora: DateTime(2026, 12, 8, 8, 20));
      final datos = calcularInforme(
        perfil: mama,
        medicamentos: [losartan],
        perfiles: [mama],
        dosis: [d],
        desde: DateTime(2026, 12, 3),
        hasta: DateTime(2026, 12, 10),
        ahora: ahora,
      );
      expect(datos.filas.single.tarde, 1);
    });

    test('genera un PDF válido con acentos y emojis en los nombres', () async {
      final conEmoji = med('m3', 'Ibuprofeno 💊 niño', 'mama')
        ..notas = 'Después de comer';
      final datos = calcularInforme(
        perfil: null,
        medicamentos: [losartan, conEmoji],
        perfiles: [yo, mama],
        dosis: [
          dosis('1', 'm3', DateTime(2026, 12, 8, 8),
              estado: EstadoDosis.tomada, tomada: DateTime(2026, 12, 8, 8, 1)),
        ],
        desde: DateTime(2026, 12, 3),
        hasta: DateTime(2026, 12, 10),
        ahora: ahora,
      );
      final bytes =
          await InformeService.generarPdf(datos, PdfPageFormat.letter);
      expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
      expect(bytes.length, greaterThan(1000));
    });
  });
}
