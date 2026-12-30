import 'package:flutter_test/flutter_test.dart';
import 'package:recuerdamed/models/models.dart';
import 'package:recuerdamed/services/nube_mapeo.dart';

void main() {
  final hora = DateTime(2026, 12, 9, 8);

  Dosis dosis(
      {EstadoDosis estado = EstadoDosis.pendiente,
      bool pendiente = false,
      DateTime? actualizado}) {
    final d = Dosis.nueva(
      uuid: Dosis.uuidPara('med-1', hora),
      medicamentoUuid: 'med-1',
      fechaHoraProgramada: hora,
    );
    d.estado = estado;
    d.pendienteSubir = pendiente;
    d.actualizado = actualizado;
    return d;
  }

  group('Identificador de dosis en la nube', () {
    test('es igual en todos los teléfonos para el mismo medicamento y hora',
        () {
      final a = dosis();
      final b = Dosis.nueva(
          uuid: 'otro-uuid-antiguo',
          medicamentoUuid: 'med-1',
          fechaHoraProgramada: hora);
      expect(a.idNube, b.idNube);
      expect(a.uuid, a.idNube);
    });

    test('no cambia al posponer', () {
      final d = dosis();
      final antes = d.idNube;
      d.posponer(10, ahora: hora);
      expect(d.idNube, antes);
    });
  });

  group('Conversión', () {
    test('un medicamento ida y vuelta conserva todo', () {
      final m = Medicamento.nuevo(
        uuid: 'med-1',
        nombre: 'Losartán',
        dosis: '50 mg',
        tipo: TipoMedicamento.pastilla,
        frecuencia: Frecuencia.diasEspecificos(
          diasSemana: [DiaSemana.lunes, DiaSemana.viernes],
          horarios: ['08:00', '20:00'],
        ),
        fechaInicio: DateTime(2026, 11, 1),
        notas: 'En ayunas',
        stockActual: 20,
        perfilUuid: 'mama',
      )..marcarCambio(DateTime(2026, 12, 9, 10));

      final copia = medicamentoDeMapa(medicamentoAMapa(m));
      expect(copia.nombre, 'Losartán');
      expect(copia.perfilUuid, 'mama');
      expect(copia.frecuencia.tipo, FrecuenciaTipo.diasEspecificos);
      expect(copia.frecuencia.diasSemana, [DiaSemana.lunes, DiaSemana.viernes]);
      expect(copia.frecuencia.horarios, ['08:00', '20:00']);
      expect(copia.stockActual, 20);
      expect(copia.notas, 'En ayunas');
      expect(copia.actualizado, DateTime(2026, 12, 9, 10));
      expect(copia.pendienteSubir, isFalse);
    });

    test('una dosis ida y vuelta conserva estado, horas y hora original', () {
      final d = dosis()..posponer(10, ahora: hora);
      d.marcarComoTomada(fechaHora: DateTime(2026, 12, 9, 8, 12));
      final copia = dosisDeMapa(dosisAMapa(d));
      expect(copia.estado, EstadoDosis.tomada);
      expect(copia.horaOriginal, hora);
      expect(copia.fechaHoraProgramada, DateTime(2026, 12, 9, 8, 10));
      expect(copia.fechaHoraTomada, DateTime(2026, 12, 9, 8, 12));
      expect(copia.idNube, d.idNube);
    });

    test('un perfil marca como "yo" solo el de esta cuenta', () {
      final p = Perfil.nuevo(uuid: 'p1', nombre: '');
      aplicarMapaAPerfil(
          p,
          {
            'nombre': 'Mamá',
            'emoji': '👵',
            'color': 'E91E63',
            'propietario': 'uid-hija',
            'miembros': ['uid-hija', 'uid-mama'],
            'principalDe': 'uid-mama',
          },
          'uid-hija');
      expect(p.nombre, 'Mamá');
      expect(p.esPrincipal, isFalse);
      expect(p.compartido, isTrue);
      aplicarMapaAPerfil(
          p,
          {
            'principalDe': 'uid-mama',
            'miembros': ['uid-mama']
          },
          'uid-mama');
      expect(p.esPrincipal, isTrue);
    });
  });

  group('Conflictos', () {
    test('sin cambios locales pendientes, manda la nube', () {
      expect(
        ganaRemoto(
            localPendiente: false,
            localActualizado: DateTime(2030),
            remotoActualizado: 0),
        isTrue,
      );
    });

    test('con cambios locales pendientes gana el más reciente', () {
      final local = DateTime(2026, 12, 9, 10);
      expect(
        ganaRemoto(
          localPendiente: true,
          localActualizado: local,
          remotoActualizado:
              local.add(const Duration(minutes: 1)).millisecondsSinceEpoch,
        ),
        isTrue,
      );
      expect(
        ganaRemoto(
          localPendiente: true,
          localActualizado: local,
          remotoActualizado:
              local.subtract(const Duration(minutes: 1)).millisecondsSinceEpoch,
        ),
        isFalse,
      );
    });

    test(
        'una dosis tomada en otro teléfono gana aunque aquí se pospusiera después',
        () {
      final local = dosis(
        estado: EstadoDosis.pospuesta,
        pendiente: true,
        actualizado: DateTime(2026, 12, 9, 8, 30),
      );
      final remota = {
        'estado': 'tomada',
        'actualizado': DateTime(2026, 12, 9, 8, 5).millisecondsSinceEpoch,
      };
      expect(ganaDosisRemota(local, remota), isTrue);
    });

    test('una dosis tomada aquí no vuelve a pendiente por una copia vieja', () {
      final local = dosis(
          estado: EstadoDosis.tomada, actualizado: DateTime(2026, 12, 9, 8, 5));
      final remota = {
        'estado': 'pendiente',
        'actualizado': DateTime(2026, 12, 9, 9).millisecondsSinceEpoch,
      };
      expect(ganaDosisRemota(local, remota), isFalse);
    });

    test('si las dos están resueltas, gana el último cambio', () {
      final local = dosis(
        estado: EstadoDosis.omitida,
        pendiente: true,
        actualizado: DateTime(2026, 12, 9, 8, 10),
      );
      final remota = {
        'estado': 'tomada',
        'actualizado': DateTime(2026, 12, 9, 8, 20).millisecondsSinceEpoch,
      };
      expect(ganaDosisRemota(local, remota), isTrue);
    });
  });
}
