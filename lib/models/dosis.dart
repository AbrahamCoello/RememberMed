import 'package:isar_community/isar.dart';
import 'enums.dart';
import 'medicamento.dart';

part 'dosis.g.dart';

/// Modelo que representa una dosis programada o tomada de un medicamento
@collection
class Dosis {
  /// ID único generado por Isar
  Id id = Isar.autoIncrement;

  /// UUID para referencias externas
  @Index(unique: true)
  late String uuid;

  /// UUID del medicamento al que pertenece. Es la referencia que usa la app
  /// para encontrar el medicamento de una dosis.
  @Index()
  late String medicamentoUuid;

  /// Relación con el medicamento. No se rellena: se conserva solo para no
  /// alterar el esquema de la base de datos. Usa [medicamentoUuid].
  final medicamento = IsarLink<Medicamento>();

  /// Fecha y hora programada para esta dosis (cambia al posponer)
  @Index()
  late DateTime fechaHoraProgramada;

  /// Hora programada original, antes de cualquier posposición. Se usa para no
  /// duplicar dosis al generar los días siguientes. Es null en registros
  /// creados antes de existir este campo.
  DateTime? fechaHoraOriginal;

  /// Fecha y hora en que se tomó realmente (null si aún no se ha tomado)
  late DateTime? fechaHoraTomada;

  /// Estado de la dosis
  @Enumerated(EnumType.name)
  @Index()
  late EstadoDosis estado;

  /// Cantidad de veces que se ha pospuesto esta dosis
  late int vecesPospuesta;

  /// Notas adicionales para esta dosis específica
  late String? notas;

  /// ID de la notificación programada (para cancelarla si es necesario)
  late int? notificacionId;

  /// ID de la notificación de recordatorio (15 min antes)
  late int? notificacionRecordatorioId;

  /// Indica si se envió notificación de alerta (cuando no se tomó)
  late bool notificacionAlertaEnviada;

  /// Fecha de creación del registro
  late DateTime fechaCreacion;

  // --- Sincronización con la nube ---------------------------------------------

  /// Última modificación hecha en este teléfono (decide qué cambio gana si
  /// dos teléfonos editan lo mismo)
  DateTime? actualizado;

  /// Hay cambios que aún no se subieron a la nube
  @Index()
  bool pendienteSubir = false;

  /// Marca un cambio local para subirlo a la nube
  void marcarCambio([DateTime? ahora]) {
    actualizado = ahora ?? DateTime.now();
    pendienteSubir = true;
  }

  /// Identificador en la nube. Sale del medicamento y de la hora original, así
  /// todos los teléfonos que generan la misma dosis la reconocen como una sola.
  @ignore
  String get idNube =>
      '${medicamentoUuid}_${horaOriginal.millisecondsSinceEpoch}';

  /// Id local estable para las dosis nuevas (igual en todos los teléfonos)
  static String uuidPara(String medicamentoUuid, DateTime hora) =>
      '${medicamentoUuid}_${hora.millisecondsSinceEpoch}';

  Dosis();

  /// Constructor para nueva dosis
  Dosis.nueva({
    required this.uuid,
    required this.medicamentoUuid,
    required this.fechaHoraProgramada,
    this.estado = EstadoDosis.pendiente,
    this.vecesPospuesta = 0,
    this.notas,
    this.notificacionId,
    this.notificacionRecordatorioId,
    this.notificacionAlertaEnviada = false,
  })  : fechaHoraOriginal = fechaHoraProgramada,
        fechaHoraTomada = null,
        fechaCreacion = DateTime.now();

  /// Hora en la que tocaba la dosis según la frecuencia, aunque se haya pospuesto.
  /// En registros antiguos (sin [fechaHoraOriginal]) se reconstruye sabiendo que
  /// la versión anterior posponía siempre 10 minutos sobre la hora programada.
  @ignore
  DateTime get horaOriginal =>
      fechaHoraOriginal ??
      fechaHoraProgramada.subtract(Duration(minutes: 10 * vecesPospuesta));

  /// Indica si la dosis sigue esperando a que el usuario la tome
  @ignore
  bool get estaActiva =>
      estado == EstadoDosis.pendiente || estado == EstadoDosis.pospuesta;

  /// Marca la dosis como tomada
  void marcarComoTomada({DateTime? fechaHora}) {
    estado = EstadoDosis.tomada;
    fechaHoraTomada = fechaHora ?? DateTime.now();
  }

  /// Marca la dosis como omitida
  void marcarComoOmitida() {
    estado = EstadoDosis.omitida;
    fechaHoraTomada = DateTime.now();
  }

  /// Pospone la dosis X minutos contados desde ahora. Si la dosis todavía no
  /// ha llegado a su hora, se pospone desde su hora programada.
  void posponer(int minutos, {DateTime? ahora}) {
    fechaHoraOriginal ??= horaOriginal;
    final referencia = ahora ?? DateTime.now();
    final base = fechaHoraProgramada.isAfter(referencia)
        ? fechaHoraProgramada
        : referencia;
    fechaHoraProgramada = base.add(Duration(minutes: minutos));
    estado = EstadoDosis.pospuesta;
    vecesPospuesta++;
  }

  /// Verifica si la dosis está retrasada
  bool get estaRetrasada {
    if (!estaActiva) return false;
    return DateTime.now().isAfter(fechaHoraProgramada);
  }

  /// Calcula cuántos minutos de retraso tiene
  int get minutosRetraso {
    if (!estaRetrasada) return 0;
    return DateTime.now().difference(fechaHoraProgramada).inMinutes;
  }

  /// Verifica si es hora de tomar la dosis (dentro de una ventana de 15 min)
  bool get esHoraDeTomar {
    final ahora = DateTime.now();
    final diferencia = fechaHoraProgramada.difference(ahora).abs();
    return diferencia.inMinutes <= 15 && estaActiva;
  }

  /// Verifica si falta menos de 15 minutos
  bool get faltaMenosDe15Min {
    if (!estaActiva) return false;
    final ahora = DateTime.now();
    if (ahora.isAfter(fechaHoraProgramada)) return false;

    final diferencia = fechaHoraProgramada.difference(ahora);
    return diferencia.inMinutes <= 15 && diferencia.inMinutes > 0;
  }

  /// Copia la dosis con modificaciones
  Dosis copyWith({
    DateTime? fechaHoraProgramada,
    DateTime? fechaHoraTomada,
    EstadoDosis? estado,
    int? vecesPospuesta,
    String? notas,
    int? notificacionId,
    int? notificacionRecordatorioId,
    bool? notificacionAlertaEnviada,
  }) {
    return Dosis.nueva(
      uuid: uuid,
      medicamentoUuid: medicamentoUuid,
      fechaHoraProgramada: fechaHoraProgramada ?? this.fechaHoraProgramada,
      estado: estado ?? this.estado,
      vecesPospuesta: vecesPospuesta ?? this.vecesPospuesta,
      notas: notas ?? this.notas,
      notificacionId: notificacionId ?? this.notificacionId,
      notificacionRecordatorioId:
          notificacionRecordatorioId ?? this.notificacionRecordatorioId,
      notificacionAlertaEnviada:
          notificacionAlertaEnviada ?? this.notificacionAlertaEnviada,
    )
      ..id = id
      ..fechaHoraOriginal = horaOriginal
      ..fechaHoraTomada = fechaHoraTomada ?? this.fechaHoraTomada
      ..fechaCreacion = fechaCreacion;
  }
}
