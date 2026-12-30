import '../models/models.dart';

/// Conversión entre los objetos locales (Isar) y los documentos de Firestore,
/// y reglas para decidir qué versión gana cuando dos teléfonos cambian lo mismo.
///
/// Las fechas viajan como milisegundos desde 1970 (independientes de la zona
/// horaria). El campo `modificado` (hora del servidor) lo añade SyncService.

int? _ms(DateTime? fecha) => fecha?.millisecondsSinceEpoch;

DateTime? _fecha(Object? valor) =>
    valor is num ? DateTime.fromMillisecondsSinceEpoch(valor.toInt()) : null;

T _enumPorNombre<T extends Enum>(
    List<T> valores, Object? nombre, T porDefecto) {
  for (final v in valores) {
    if (v.name == nombre) return v;
  }
  return porDefecto;
}

// -----------------------------------------------------------------------------
// Perfiles
// -----------------------------------------------------------------------------

/// Datos de un perfil que cualquier miembro puede editar (sin la lista de
/// miembros ni el dueño, que solo se fijan al crearlo)
Map<String, dynamic> perfilAMapa(Perfil p) => {
      'uuid': p.uuid,
      'nombre': p.nombre,
      'emoji': p.emoji,
      'color': p.color,
      'creado': _ms(p.fechaCreacion),
      'actualizado': _ms(p.actualizado ?? p.fechaCreacion),
      'borrado': false,
    };

/// Copia en [p] lo que llega de la nube. [uid] es la cuenta de este teléfono.
void aplicarMapaAPerfil(Perfil p, Map<String, dynamic> m, String uid) {
  p.nombre = (m['nombre'] as String?) ?? p.nombre;
  p.emoji = (m['emoji'] as String?) ?? p.emoji;
  p.color = (m['color'] as String?) ?? p.color;
  p.fechaCreacion = _fecha(m['creado']) ?? p.fechaCreacion;
  p.actualizado = _fecha(m['actualizado']);
  p.propietarioUid = m['propietario'] as String?;
  p.miembros = List<String>.from((m['miembros'] as List?) ?? const []);
  p.principalDe = m['principalDe'] as String?;
  p.esPrincipal = p.principalDe == uid;
  p.pendienteSubir = false;
}

// -----------------------------------------------------------------------------
// Medicamentos
// -----------------------------------------------------------------------------

Map<String, dynamic> frecuenciaAMapa(Frecuencia f) => {
      'tipo': f.tipo.name,
      'horarios': f.horarios,
      'diasSemana': f.diasSemana.map((d) => d.name).toList(),
      'intervaloHoras': f.intervaloHoras,
      'horaInicio': f.horaInicio,
      'diasTomaSi': f.diasTomaSi,
      'diasTomaNo': f.diasTomaNo,
      'fechaInicioCiclo': _ms(f.fechaInicioCiclo),
      'fechaInicioPeriodo': _ms(f.fechaInicioPeriodo),
      'fechaFinPeriodo': _ms(f.fechaFinPeriodo),
    };

Frecuencia frecuenciaDeMapa(Map<String, dynamic> m) => Frecuencia()
  ..tipo =
      _enumPorNombre(FrecuenciaTipo.values, m['tipo'], FrecuenciaTipo.diaria)
  ..horarios = List<String>.from((m['horarios'] as List?) ?? const [])
  ..diasSemana = [
    for (final d in (m['diasSemana'] as List?) ?? const [])
      _enumPorNombre(DiaSemana.values, d, DiaSemana.lunes),
  ]
  ..intervaloHoras = (m['intervaloHoras'] as num?)?.toInt()
  ..horaInicio = m['horaInicio'] as String?
  ..diasTomaSi = (m['diasTomaSi'] as num?)?.toInt()
  ..diasTomaNo = (m['diasTomaNo'] as num?)?.toInt()
  ..fechaInicioCiclo = _fecha(m['fechaInicioCiclo'])
  ..fechaInicioPeriodo = _fecha(m['fechaInicioPeriodo'])
  ..fechaFinPeriodo = _fecha(m['fechaFinPeriodo']);

Map<String, dynamic> medicamentoAMapa(Medicamento m) => {
      'uuid': m.uuid,
      'perfilUuid': m.perfilUuid,
      'nombre': m.nombre,
      'dosis': m.dosis,
      'tipo': m.tipo.name,
      'frecuencia': frecuenciaAMapa(m.frecuencia),
      'color': m.color,
      'icono': m.icono,
      'notas': m.notas,
      'stockActual': m.stockActual,
      'stockInicial': m.stockInicial,
      'stockMinimo': m.stockMinimo,
      'alertasStockHabilitadas': m.alertasStockHabilitadas,
      'recordatorioReabastecerHabilitado': m.recordatorioReabastecerHabilitado,
      'diasAnticipacionReabastecer': m.diasAnticipacionReabastecer,
      'fechaCreacion': _ms(m.fechaCreacion),
      'fechaModificacion': _ms(m.fechaModificacion),
      'activo': m.activo,
      'fechaInicio': _ms(m.fechaInicio),
      'fechaFin': _ms(m.fechaFin),
      'actualizado':
          _ms(m.actualizado ?? m.fechaModificacion ?? m.fechaCreacion),
      'borrado': false,
    };

/// Rellena [m] (nuevo o existente) con lo que llega de la nube
Medicamento medicamentoDeMapa(Map<String, dynamic> d,
    {Medicamento? existente}) {
  final m = existente ?? Medicamento();
  m.uuid = d['uuid'] as String;
  m.perfilUuid = d['perfilUuid'] as String?;
  m.nombre = (d['nombre'] as String?) ?? '';
  m.dosis = (d['dosis'] as String?) ?? '';
  m.tipo =
      _enumPorNombre(TipoMedicamento.values, d['tipo'], TipoMedicamento.otro);
  m.frecuencia = frecuenciaDeMapa(
      Map<String, dynamic>.from((d['frecuencia'] as Map?) ?? const {}));
  m.color = (d['color'] as String?) ?? '1288DC';
  m.icono = d['icono'] as String?;
  m.notas = d['notas'] as String?;
  m.stockActual = (d['stockActual'] as num?)?.toInt() ?? 0;
  m.stockInicial = (d['stockInicial'] as num?)?.toInt() ?? 0;
  m.stockMinimo = (d['stockMinimo'] as num?)?.toInt() ?? 0;
  m.alertasStockHabilitadas = (d['alertasStockHabilitadas'] as bool?) ?? true;
  m.recordatorioReabastecerHabilitado =
      (d['recordatorioReabastecerHabilitado'] as bool?) ?? true;
  m.diasAnticipacionReabastecer =
      (d['diasAnticipacionReabastecer'] as num?)?.toInt() ?? 3;
  m.fechaCreacion = _fecha(d['fechaCreacion']) ?? DateTime.now();
  m.fechaModificacion = _fecha(d['fechaModificacion']);
  m.activo = (d['activo'] as bool?) ?? true;
  m.fechaInicio = _fecha(d['fechaInicio']) ?? m.fechaCreacion;
  m.fechaFin = _fecha(d['fechaFin']);
  m.actualizado = _fecha(d['actualizado']);
  m.pendienteSubir = false;
  return m;
}

// -----------------------------------------------------------------------------
// Dosis
// -----------------------------------------------------------------------------

Map<String, dynamic> dosisAMapa(Dosis d) => {
      'uuid': d.uuid,
      'medicamentoUuid': d.medicamentoUuid,
      'horaOriginal': _ms(d.horaOriginal),
      'fechaHoraProgramada': _ms(d.fechaHoraProgramada),
      'fechaHoraTomada': _ms(d.fechaHoraTomada),
      'estado': d.estado.name,
      'vecesPospuesta': d.vecesPospuesta,
      'notas': d.notas,
      'fechaCreacion': _ms(d.fechaCreacion),
      'actualizado': _ms(d.actualizado ?? d.fechaCreacion),
      'borrado': false,
    };

Dosis dosisDeMapa(Map<String, dynamic> m, {Dosis? existente}) {
  final d = existente ??
      (Dosis()
        ..notificacionAlertaEnviada = false
        ..notificacionId = null
        ..notificacionRecordatorioId = null);
  d.uuid = existente?.uuid ?? (m['uuid'] as String?) ?? '';
  d.medicamentoUuid = m['medicamentoUuid'] as String;
  d.fechaHoraOriginal = _fecha(m['horaOriginal']);
  d.fechaHoraProgramada =
      _fecha(m['fechaHoraProgramada']) ?? d.fechaHoraOriginal ?? DateTime.now();
  d.fechaHoraTomada = _fecha(m['fechaHoraTomada']);
  d.estado =
      _enumPorNombre(EstadoDosis.values, m['estado'], EstadoDosis.pendiente);
  d.vecesPospuesta = (m['vecesPospuesta'] as num?)?.toInt() ?? 0;
  d.notas = m['notas'] as String?;
  d.fechaCreacion = _fecha(m['fechaCreacion']) ?? DateTime.now();
  d.actualizado = _fecha(m['actualizado']);
  d.pendienteSubir = false;
  return d;
}

bool _resuelta(EstadoDosis estado) =>
    estado == EstadoDosis.tomada || estado == EstadoDosis.omitida;

// -----------------------------------------------------------------------------
// Conflictos
// -----------------------------------------------------------------------------

/// Gana lo que llega de la nube salvo que aquí haya un cambio sin subir más
/// reciente (gana el último cambio)
bool ganaRemoto({
  required bool localPendiente,
  required DateTime? localActualizado,
  required Object? remotoActualizado,
}) {
  if (!localPendiente) return true;
  final remoto = _fecha(remotoActualizado);
  if (remoto == null) return false;
  if (localActualizado == null) return true;
  return remoto.isAfter(localActualizado);
}

/// Para una dosis, "tomada" u "omitida" siempre gana a "pendiente" o
/// "pospuesta": si un teléfono la marcó, no puede volver atrás porque otro
/// teléfono tuviera una copia vieja. Si las dos están igual de avanzadas, gana
/// el último cambio.
bool ganaDosisRemota(Dosis local, Map<String, dynamic> remota) {
  final estadoRemoto = _enumPorNombre(
      EstadoDosis.values, remota['estado'], EstadoDosis.pendiente);
  final remotaResuelta = _resuelta(estadoRemoto);
  final localResuelta = _resuelta(local.estado);
  if (remotaResuelta && !localResuelta) return true;
  if (localResuelta && !remotaResuelta) return false;
  return ganaRemoto(
    localPendiente: local.pendienteSubir,
    localActualizado: local.actualizado,
    remotoActualizado: remota['actualizado'],
  );
}
