import 'package:isar_community/isar.dart';
import 'enums.dart';
import 'frecuencia.dart';

part 'medicamento.g.dart';

/// Modelo principal de medicamento
@collection
class Medicamento {
  /// ID único generado por Isar
  Id id = Isar.autoIncrement;

  /// UUID para referencias externas
  @Index(unique: true)
  late String uuid;

  /// Nombre del medicamento
  @Index()
  late String nombre;

  /// Dosis del medicamento (ej: "500mg", "10ml")
  late String dosis;

  /// Tipo de medicamento
  @Enumerated(EnumType.name)
  late TipoMedicamento tipo;

  /// Frecuencia de toma
  late Frecuencia frecuencia;

  /// Color para identificación visual (formato hexadecimal sin #)
  late String color;

  /// Icono o emoji para el medicamento
  late String? icono;

  /// Notas adicionales (ej: "Tomar con comida", "No conducir después")
  late String? notas;

  /// Control de stock: cantidad actual
  late int stockActual;

  /// Control de stock: cantidad inicial
  late int stockInicial;

  /// Control de stock: cantidad mínima para alertar
  late int stockMinimo;

  /// Control de stock: habilitar alertas de stock
  late bool alertasStockHabilitadas;

  /// Control de stock: habilitar recordatorio de reabastecer
  late bool recordatorioReabastecerHabilitado;

  /// Control de stock: días de anticipación para recordatorio de reabastecer
  late int diasAnticipacionReabastecer;

  /// Fecha de creación
  late DateTime fechaCreacion;

  /// Fecha de última modificación
  late DateTime? fechaModificacion;

  /// Indica si el medicamento está activo
  @Index()
  late bool activo;

  /// Fecha de inicio del tratamiento
  late DateTime fechaInicio;

  /// Fecha de fin del tratamiento (null si es indefinido)
  late DateTime? fechaFin;

  /// Perfil (persona) al que pertenece. Null solo en medicamentos creados
  /// antes de existir los perfiles; al abrir la app pasan al perfil principal.
  @Index()
  String? perfilUuid;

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

  Medicamento();

  /// Constructor con valores por defecto
  Medicamento.nuevo({
    required this.uuid,
    required this.nombre,
    required this.dosis,
    required this.tipo,
    required this.frecuencia,
    required this.fechaInicio,
    this.color = 'FF6B9DFF', // Azul por defecto
    this.icono,
    this.notas,
    this.stockActual = 0,
    this.stockInicial = 0,
    this.stockMinimo = 5,
    this.alertasStockHabilitadas = true,
    this.recordatorioReabastecerHabilitado = true,
    this.diasAnticipacionReabastecer = 3,
    this.activo = true,
    this.fechaFin,
    this.perfilUuid,
  })  : fechaCreacion = DateTime.now(),
        fechaModificacion = null;

  /// Copia el medicamento con modificaciones
  Medicamento copyWith({
    String? nombre,
    String? dosis,
    TipoMedicamento? tipo,
    Frecuencia? frecuencia,
    String? color,
    String? icono,
    String? notas,
    int? stockActual,
    int? stockInicial,
    int? stockMinimo,
    bool? alertasStockHabilitadas,
    bool? recordatorioReabastecerHabilitado,
    int? diasAnticipacionReabastecer,
    bool? activo,
    DateTime? fechaInicio,
    DateTime? fechaFin,
    String? perfilUuid,
  }) {
    return Medicamento.nuevo(
      uuid: uuid,
      nombre: nombre ?? this.nombre,
      dosis: dosis ?? this.dosis,
      tipo: tipo ?? this.tipo,
      frecuencia: frecuencia ?? this.frecuencia,
      fechaInicio: fechaInicio ?? this.fechaInicio,
      color: color ?? this.color,
      icono: icono ?? this.icono,
      notas: notas ?? this.notas,
      stockActual: stockActual ?? this.stockActual,
      stockInicial: stockInicial ?? this.stockInicial,
      stockMinimo: stockMinimo ?? this.stockMinimo,
      alertasStockHabilitadas:
          alertasStockHabilitadas ?? this.alertasStockHabilitadas,
      recordatorioReabastecerHabilitado: recordatorioReabastecerHabilitado ??
          this.recordatorioReabastecerHabilitado,
      diasAnticipacionReabastecer:
          diasAnticipacionReabastecer ?? this.diasAnticipacionReabastecer,
      activo: activo ?? this.activo,
      fechaFin: fechaFin ?? this.fechaFin,
      perfilUuid: perfilUuid ?? this.perfilUuid,
    )
      ..id = id
      ..fechaCreacion = fechaCreacion
      ..fechaModificacion = DateTime.now();
  }

  /// Calcula si necesita reabastecerse basado en el stock actual y las dosis diarias
  bool get necesitaReabastecer {
    if (!recordatorioReabastecerHabilitado || stockActual <= 0) {
      return false;
    }

    final dias = diasRestantesStock;
    return dias != null && dias <= diasAnticipacionReabastecer;
  }

  /// Días aproximados que dura el stock actual, o null si no se puede calcular
  @ignore
  int? get diasRestantesStock {
    if (stockActual <= 0) return 0;
    final tomas = tomasPorDia;
    if (tomas == 0) return null;
    return (stockActual / tomas).floor();
  }

  /// Calcula si el stock está bajo
  bool get stockBajo {
    return alertasStockHabilitadas &&
        stockActual > 0 &&
        stockActual <= stockMinimo;
  }

  /// Calcula si el stock está agotado
  bool get stockAgotado {
    return stockActual <= 0;
  }

  /// Calcula el porcentaje de stock restante
  double get porcentajeStock {
    if (stockInicial == 0) return 0.0;
    return (stockActual / stockInicial).clamp(0.0, 1.0);
  }

  /// Tomas por día en promedio (redondeado hacia arriba)
  @ignore
  int get tomasPorDia {
    switch (frecuencia.tipo) {
      case FrecuenciaTipo.diaria:
        return frecuencia.horarios.length;
      case FrecuenciaTipo.diasEspecificos:
        // Promedio de tomas por semana / 7
        return (frecuencia.diasSemana.length * frecuencia.horarios.length / 7)
            .ceil();
      case FrecuenciaTipo.intervaloHoras:
        final intervalo = frecuencia.intervaloHoras;
        if (intervalo == null || intervalo <= 0) return 0;
        return (24 / intervalo).floor();
      case FrecuenciaTipo.ciclo:
        final si = frecuencia.diasTomaSi;
        final no = frecuencia.diasTomaNo;
        if (si == null || no == null || si + no <= 0) return 0;
        return (si * frecuencia.horarios.length / (si + no)).ceil();
      case FrecuenciaTipo.periodo:
        return frecuencia.horarios.length;
    }
  }

  /// Reduce el stock después de tomar una dosis
  void reducirStock() {
    if (stockActual > 0) {
      stockActual--;
    }
  }

  /// Reabastecer el stock
  void reabastecer(int cantidad) {
    stockActual += cantidad;
    stockInicial = stockActual;
  }
}
