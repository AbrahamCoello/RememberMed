import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:isar_community/isar.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/models.dart';

/// Periodo que abarca el informe
enum PeriodoInforme {
  ultimos7('Últimos 7 días'),
  ultimos30('Últimos 30 días'),
  esteMes('Este mes'),
  mesAnterior('Mes anterior');

  const PeriodoInforme(this.etiqueta);
  final String etiqueta;

  /// Rango [desde, hasta) en días completos
  (DateTime, DateTime) rango(DateTime ahora) {
    final hoy = DateTime(ahora.year, ahora.month, ahora.day);
    final manana = DateTime(hoy.year, hoy.month, hoy.day + 1);
    return switch (this) {
      PeriodoInforme.ultimos7 => (
          DateTime(hoy.year, hoy.month, hoy.day - 6),
          manana
        ),
      PeriodoInforme.ultimos30 => (
          DateTime(hoy.year, hoy.month, hoy.day - 29),
          manana
        ),
      PeriodoInforme.esteMes => (DateTime(hoy.year, hoy.month, 1), manana),
      PeriodoInforme.mesAnterior => (
          DateTime(hoy.year, hoy.month - 1, 1),
          DateTime(hoy.year, hoy.month, 1)
        ),
    };
  }
}

/// Cumplimiento de un medicamento en el periodo
class FilaInforme {
  const FilaInforme({
    required this.medicamento,
    required this.previstas,
    required this.aTiempo,
    required this.tarde,
    required this.omitidas,
    required this.sinRegistrar,
  });

  final Medicamento medicamento;

  /// Dosis cuya hora ya llegó (o que ya se resolvieron) dentro del periodo
  final int previstas;
  final int aTiempo;
  final int tarde;
  final int omitidas;
  final int sinRegistrar;

  int get tomadas => aTiempo + tarde;

  /// Porcentaje 0-100, o null si no hubo dosis previstas
  double? get adherencia => previstas == 0 ? null : tomadas / previstas * 100;
}

/// Una toma del registro detallado
class RegistroToma {
  const RegistroToma(
      {required this.dosis, required this.medicamento, this.perfil});

  final Dosis dosis;
  final Medicamento medicamento;
  final Perfil? perfil;
}

/// Todo lo que aparece en el informe, ya calculado
class DatosInforme {
  const DatosInforme({
    required this.perfil,
    required this.desde,
    required this.hasta,
    required this.generado,
    required this.filas,
    required this.registro,
    this.perfilesPorUuid = const {},
  });

  /// Persona del informe; null si incluye a todas
  final Perfil? perfil;
  final DateTime desde;
  final DateTime hasta;
  final DateTime generado;
  final List<FilaInforme> filas;
  final List<RegistroToma> registro;
  final Map<String, Perfil> perfilesPorUuid;

  int get previstas => filas.fold(0, (s, f) => s + f.previstas);
  int get aTiempo => filas.fold(0, (s, f) => s + f.aTiempo);
  int get tarde => filas.fold(0, (s, f) => s + f.tarde);
  int get omitidas => filas.fold(0, (s, f) => s + f.omitidas);
  int get sinRegistrar => filas.fold(0, (s, f) => s + f.sinRegistrar);
  int get tomadas => aTiempo + tarde;
  double? get adherencia => previstas == 0 ? null : tomadas / previstas * 100;
}

/// Minutos tras la hora prevista a partir de los que una toma cuenta como tarde
const minutosTolerancia = 15;

/// Calcula el informe a partir de los medicamentos y las dosis del periodo.
///
/// Solo cuentan las dosis cuya hora ya llegó o que ya se resolvieron: lo que
/// queda de hoy no baja el cumplimiento. La puntualidad se mide contra la hora
/// original, antes de posponer.
DatosInforme calcularInforme({
  required Perfil? perfil,
  required List<Medicamento> medicamentos,
  required List<Perfil> perfiles,
  required List<Dosis> dosis,
  required DateTime desde,
  required DateTime hasta,
  required DateTime ahora,
}) {
  final medsPorUuid = {for (final m in medicamentos) m.uuid: m};
  final perfilesPorUuid = {for (final p in perfiles) p.uuid: p};

  final contadores = <String,
      List<int>>{}; // uuid -> [a tiempo, tarde, omitidas, sin registrar]
  final registro = <RegistroToma>[];

  final ordenadas = [...dosis]
    ..sort((a, b) => a.horaOriginal.compareTo(b.horaOriginal));
  for (final d in ordenadas) {
    final medicamento = medsPorUuid[d.medicamentoUuid];
    if (medicamento == null) continue;
    final prevista = d.horaOriginal;
    if (prevista.isBefore(desde) || !prevista.isBefore(hasta)) continue;

    final resuelta =
        d.estado == EstadoDosis.tomada || d.estado == EstadoDosis.omitida;
    if (!resuelta && d.fechaHoraProgramada.isAfter(ahora)) continue;

    final c = contadores.putIfAbsent(medicamento.uuid, () => [0, 0, 0, 0]);
    switch (d.estado) {
      case EstadoDosis.tomada:
        final tomada = d.fechaHoraTomada;
        if (tomada != null &&
            tomada.difference(prevista).inMinutes > minutosTolerancia) {
          c[1]++;
        } else {
          c[0]++;
        }
      case EstadoDosis.omitida:
        c[2]++;
      case EstadoDosis.pendiente:
      case EstadoDosis.pospuesta:
        c[3]++;
    }
    registro.add(RegistroToma(
      dosis: d,
      medicamento: medicamento,
      perfil: perfilesPorUuid[medicamento.perfilUuid],
    ));
  }

  // Medicamentos activos y los que tuvieron dosis en el periodo
  final incluidos = medicamentos
      .where((m) => m.activo || contadores.containsKey(m.uuid))
      .toList()
    ..sort((a, b) => a.nombre.toLowerCase().compareTo(b.nombre.toLowerCase()));

  final filas = [
    for (final m in incluidos)
      FilaInforme(
        medicamento: m,
        previstas:
            (contadores[m.uuid] ?? const [0, 0, 0, 0]).fold(0, (s, v) => s + v),
        aTiempo: contadores[m.uuid]?[0] ?? 0,
        tarde: contadores[m.uuid]?[1] ?? 0,
        omitidas: contadores[m.uuid]?[2] ?? 0,
        sinRegistrar: contadores[m.uuid]?[3] ?? 0,
      ),
  ];

  return DatosInforme(
    perfil: perfil,
    desde: desde,
    hasta: hasta,
    generado: ahora,
    filas: filas,
    registro: registro,
    perfilesPorUuid: perfilesPorUuid,
  );
}

/// Reúne los datos del informe y genera el PDF
class InformeService {
  InformeService(this.isar);

  final Isar isar;

  Future<DatosInforme> datos({
    required Perfil? perfil,
    required PeriodoInforme periodo,
    DateTime? ahora,
  }) async {
    final referencia = ahora ?? DateTime.now();
    final (desde, hasta) = periodo.rango(referencia);

    final perfiles = await isar.perfiles.where().findAll();
    final medicamentos = perfil == null
        ? await isar.medicamentos.where().findAll()
        : await isar.medicamentos
            .filter()
            .perfilUuidEqualTo(perfil.uuid)
            .findAll();
    final uuids = medicamentos.map((m) => m.uuid).toSet();

    // Margen por las dosis pospuestas, cuya hora actual difiere de la original
    final dosis = (await isar.dosis
            .filter()
            .fechaHoraProgramadaBetween(
              desde.subtract(const Duration(days: 1)),
              hasta.add(const Duration(days: 1)),
            )
            .findAll())
        .where((d) => uuids.contains(d.medicamentoUuid))
        .toList();

    return calcularInforme(
      perfil: perfil,
      medicamentos: medicamentos,
      perfiles: perfiles,
      dosis: dosis,
      desde: desde,
      hasta: hasta,
      ahora: referencia,
    );
  }

  static Future<Uint8List> generarPdf(
          DatosInforme datos, PdfPageFormat formato) =>
      _GeneradorPdf(datos).generar(formato);
}

// -----------------------------------------------------------------------------
// PDF
// -----------------------------------------------------------------------------

class _GeneradorPdf {
  _GeneradorPdf(this.d);

  final DatosInforme d;

  static const _azul = PdfColor.fromInt(0xFF0B6FC0);
  static const _turquesa = PdfColor.fromInt(0xFF0C8278);
  static const _verde = PdfColor.fromInt(0xFF178A54);
  static const _ambar = PdfColor.fromInt(0xFFB26A00);
  static const _rojo = PdfColor.fromInt(0xFFD93A3F);
  static const _gris = PdfColor.fromInt(0xFF5B6B7F);
  static const _fondo = PdfColor.fromInt(0xFFF2F6FB);
  static const _borde = PdfColor.fromInt(0xFFD6E2F0);

  final _fecha = DateFormat('dd/MM/yyyy');
  final _hora = DateFormat('HH:mm');

  /// Las fuentes estándar del PDF solo tienen caracteres latinos: se quitan
  /// emojis y otros símbolos que el usuario haya escrito
  static String _t(String texto) =>
      String.fromCharCodes(texto.runes.where((r) => r <= 0xFF)).trim();

  String get _nombrePaciente =>
      d.perfil == null ? 'Todas las personas' : _t(d.perfil!.nombre);

  bool get _variasPersonas => d.perfil == null;

  Future<Uint8List> generar(PdfPageFormat formato) async {
    final doc = pw.Document(
      title: 'Informe de medicación - $_nombrePaciente',
      author: 'RecuerdaMed',
      creator: 'RecuerdaMed',
    );

    final ultimoDia = d.hasta.subtract(const Duration(days: 1));
    final dias = d.hasta.difference(d.desde).inDays;

    doc.addPage(
      pw.MultiPage(
        pageFormat: formato,
        margin: const pw.EdgeInsets.fromLTRB(36, 36, 36, 40),
        theme: pw.ThemeData.withFont(
          base: pw.Font.helvetica(),
          bold: pw.Font.helveticaBold(),
        ),
        footer: _pie,
        build: (context) => [
          _cabecera(),
          pw.SizedBox(height: 14),
          _datosPaciente(ultimoDia, dias),
          pw.SizedBox(height: 16),
          _resumen(),
          pw.SizedBox(height: 22),
          _titulo('Medicamentos'),
          _tablaMedicamentos(),
          pw.SizedBox(height: 22),
          _titulo('Cumplimiento por medicamento'),
          _tablaCumplimiento(),
          pw.SizedBox(height: 22),
          _titulo('Registro de tomas'),
          ..._registro(),
        ],
      ),
    );
    return doc.save();
  }

  pw.Widget _cabecera() {
    return pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const pw.BoxDecoration(
        gradient: pw.LinearGradient(colors: [_azul, _turquesa]),
        borderRadius: pw.BorderRadius.all(pw.Radius.circular(10)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Informe de medicación',
                  style: pw.TextStyle(
                      color: PdfColors.white,
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 2),
              pw.Text('Para el profesional de salud',
                  style:
                      const pw.TextStyle(color: PdfColors.white, fontSize: 10)),
            ],
          ),
          pw.Text('RecuerdaMed',
              style: pw.TextStyle(
                  color: PdfColors.white,
                  fontSize: 14,
                  fontWeight: pw.FontWeight.bold)),
        ],
      ),
    );
  }

  pw.Widget _datosPaciente(DateTime ultimoDia, int dias) {
    pw.Widget dato(String etiqueta, String valor) => pw.Expanded(
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(etiqueta.toUpperCase(),
                  style: const pw.TextStyle(color: _gris, fontSize: 8)),
              pw.SizedBox(height: 2),
              pw.Text(valor,
                  style: pw.TextStyle(
                      fontSize: 11, fontWeight: pw.FontWeight.bold)),
            ],
          ),
        );
    return pw.Row(children: [
      dato('Paciente', _nombrePaciente),
      dato('Periodo',
          '${_fecha.format(d.desde)} al ${_fecha.format(ultimoDia)} ($dias días)'),
      dato('Generado',
          '${_fecha.format(d.generado)} ${_hora.format(d.generado)}'),
    ]);
  }

  pw.Widget _resumen() {
    final adherencia = d.adherencia;
    pw.Widget tarjeta(String valor, String etiqueta, PdfColor color) =>
        pw.Expanded(
          child: pw.Container(
            height: 58,
            alignment: pw.Alignment.center,
            margin: const pw.EdgeInsets.symmetric(horizontal: 3),
            padding: const pw.EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            decoration: pw.BoxDecoration(
              color: _fondo,
              border: pw.Border.all(color: _borde),
              borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
            ),
            child: pw.Column(children: [
              pw.Text(valor,
                  style: pw.TextStyle(
                      color: color,
                      fontSize: 18,
                      fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 2),
              pw.Text(etiqueta,
                  textAlign: pw.TextAlign.center,
                  style: const pw.TextStyle(color: _gris, fontSize: 8)),
            ]),
          ),
        );
    return pw.Row(children: [
      tarjeta(
        adherencia == null ? '-' : '${adherencia.round()}%',
        'Cumplimiento',
        adherencia == null ? _gris : _colorAdherencia(adherencia),
      ),
      tarjeta('${d.aTiempo}', 'Tomadas a tiempo', _verde),
      tarjeta(
          '${d.tarde}', 'Tomadas tarde\n(> $minutosTolerancia min)', _ambar),
      tarjeta('${d.omitidas}', 'Omitidas', _rojo),
      tarjeta('${d.sinRegistrar}', 'Sin registrar', _gris),
    ]);
  }

  pw.Widget _titulo(String texto) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 6),
        child: pw.Text(texto,
            style: pw.TextStyle(
                color: _azul, fontSize: 13, fontWeight: pw.FontWeight.bold)),
      );

  pw.Widget _tabla({
    required List<String> cabeceras,
    required List<List<String>> filas,
    Map<int, pw.TableColumnWidth>? anchos,
    Map<int, pw.Alignment>? alineaciones,
  }) {
    if (filas.isEmpty) {
      return pw.Text('Sin datos en este periodo.',
          style: const pw.TextStyle(color: _gris, fontSize: 9));
    }
    return pw.TableHelper.fromTextArray(
      headers: cabeceras,
      data: filas,
      columnWidths: anchos,
      cellAlignments: alineaciones,
      headerStyle: pw.TextStyle(
          color: PdfColors.white,
          fontSize: 8.5,
          fontWeight: pw.FontWeight.bold),
      headerDecoration: const pw.BoxDecoration(color: _azul),
      cellStyle: const pw.TextStyle(fontSize: 8.5),
      cellPadding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      oddRowDecoration: const pw.BoxDecoration(color: _fondo),
      border: pw.TableBorder(
        horizontalInside: const pw.BorderSide(color: _borde, width: 0.5),
        bottom: const pw.BorderSide(color: _borde, width: 0.5),
      ),
    );
  }

  pw.Widget _tablaMedicamentos() {
    final activos = d.filas.where((f) => f.medicamento.activo).toList();
    return _tabla(
      cabeceras: [
        'Medicamento',
        'Dosis',
        'Frecuencia',
        'Indicaciones',
        if (_variasPersonas) 'Persona',
      ],
      anchos: {
        0: const pw.FlexColumnWidth(2),
        1: const pw.FlexColumnWidth(1.2),
        2: const pw.FlexColumnWidth(3),
        3: const pw.FlexColumnWidth(2.4),
        if (_variasPersonas) 4: const pw.FlexColumnWidth(1.4),
      },
      filas: [
        for (final f in activos)
          [
            _t(f.medicamento.nombre),
            _t(f.medicamento.dosis),
            _t(f.medicamento.frecuencia.descripcion),
            _t(f.medicamento.notas ?? '-'),
            if (_variasPersonas) _nombrePerfil(f.medicamento.perfilUuid),
          ],
      ],
    );
  }

  pw.Widget _tablaCumplimiento() {
    return _tabla(
      cabeceras: [
        'Medicamento',
        'Previstas',
        'A tiempo',
        'Tarde',
        'Omitidas',
        'Sin registrar',
        'Cumplimiento',
      ],
      anchos: {0: const pw.FlexColumnWidth(2.6)},
      alineaciones: {
        for (var i = 1; i <= 6; i++) i: pw.Alignment.center,
      },
      filas: [
        for (final f in d.filas)
          if (f.previstas > 0)
            [
              '${_t(f.medicamento.nombre)}${f.medicamento.activo ? '' : ' (suspendido)'}',
              '${f.previstas}',
              '${f.aTiempo}',
              '${f.tarde}',
              '${f.omitidas}',
              '${f.sinRegistrar}',
              '${f.adherencia!.round()}%',
            ],
      ],
    );
  }

  List<pw.Widget> _registro() {
    if (d.registro.isEmpty) {
      return [
        pw.Text('No hay tomas previstas en este periodo.',
            style: const pw.TextStyle(color: _gris, fontSize: 9)),
      ];
    }
    return [
      _tabla(
        cabeceras: [
          'Fecha',
          'Hora prevista',
          'Medicamento',
          if (_variasPersonas) 'Persona',
          'Estado',
          'Hora de toma',
        ],
        anchos: {
          0: const pw.FlexColumnWidth(1.3),
          1: const pw.FlexColumnWidth(1.1),
          2: const pw.FlexColumnWidth(2.6),
        },
        filas: [
          for (final r in d.registro)
            [
              _fecha.format(r.dosis.horaOriginal),
              _hora.format(r.dosis.horaOriginal),
              '${_t(r.medicamento.nombre)} ${_t(r.medicamento.dosis)}',
              if (_variasPersonas) _t(r.perfil?.nombre ?? '-'),
              _estado(r.dosis),
              r.dosis.fechaHoraTomada == null
                  ? '-'
                  : _hora.format(r.dosis.fechaHoraTomada!),
            ],
        ],
      ),
    ];
  }

  String _estado(Dosis dosis) {
    switch (dosis.estado) {
      case EstadoDosis.tomada:
        final tomada = dosis.fechaHoraTomada;
        final minutos = tomada == null
            ? 0
            : tomada.difference(dosis.horaOriginal).inMinutes;
        return minutos > minutosTolerancia
            ? 'Tomada tarde (+$minutos min)'
            : 'Tomada';
      case EstadoDosis.omitida:
        return 'Omitida';
      case EstadoDosis.pendiente:
      case EstadoDosis.pospuesta:
        return 'Sin registrar';
    }
  }

  String _nombrePerfil(String? uuid) =>
      _t(d.perfilesPorUuid[uuid]?.nombre ?? '-');

  PdfColor _colorAdherencia(double porcentaje) {
    if (porcentaje >= 90) return _verde;
    if (porcentaje >= 70) return _ambar;
    return _rojo;
  }

  pw.Widget _pie(pw.Context context) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(top: 6),
      decoration: const pw.BoxDecoration(
        border: pw.Border(top: pw.BorderSide(color: _borde, width: 0.5)),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Expanded(
            child: pw.Text(
              'Datos registrados por el paciente o su cuidador en RecuerdaMed. '
              'No sustituye el criterio médico.',
              style: const pw.TextStyle(color: _gris, fontSize: 7.5),
            ),
          ),
          pw.Text('Página ${context.pageNumber} de ${context.pagesCount}',
              style: const pw.TextStyle(color: _gris, fontSize: 7.5)),
        ],
      ),
    );
  }
}
