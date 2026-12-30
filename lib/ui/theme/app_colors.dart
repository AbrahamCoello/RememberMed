import 'package:flutter/material.dart';
import '../../models/models.dart';

/// Colores de marca y de estado de RecuerdaMed.
///
/// Los colores de texto e iconos están oscurecidos lo suficiente para leerse
/// sobre blanco (contraste ≥ 4,5:1); los rellenos los usan con transparencia.
class AppColors {
  AppColors._();

  // Marca (sacada del icono)
  static const Color marca = Color(0xFF1288DC);
  static const Color marcaFuerte = Color(0xFF0B6FC0);
  static const Color marcaClara = Color(0xFF4FB3F6);
  static const Color turquesa = Color(0xFF0C8278);
  static const Color tinta = Color(0xFF0F2742);

  // Fondos
  static const Color fondoClaro = Color(0xFFF2F6FB);
  static const Color fondoOscuro = Color(0xFF0E1622);
  static const Color superficieOscura = Color(0xFF172231);

  // Estados de una dosis
  static const Color tomada = Color(0xFF178A54);
  static const Color pendiente = marcaFuerte;
  static const Color pospuesta = Color(0xFFB26A00);
  static const Color omitida = Color(0xFFD93A3F);

  /// Tarjeta "Próxima dosis"
  static const LinearGradient gradienteProxima = LinearGradient(
    colors: [marcaFuerte, turquesa],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Color deEstado(EstadoDosis estado) => switch (estado) {
        EstadoDosis.tomada => tomada,
        EstadoDosis.omitida => omitida,
        EstadoDosis.pospuesta => pospuesta,
        EstadoDosis.pendiente => pendiente,
      };

  static IconData iconoDeEstado(EstadoDosis estado) => switch (estado) {
        EstadoDosis.tomada => Icons.check_circle_rounded,
        EstadoDosis.omitida => Icons.cancel_rounded,
        EstadoDosis.pospuesta => Icons.snooze_rounded,
        EstadoDosis.pendiente => Icons.notifications_active_rounded,
      };

  /// Verde, ámbar o rojo según el porcentaje de adherencia (0-100)
  static Color deAdherencia(double porcentaje) {
    if (porcentaje >= 90) return tomada;
    if (porcentaje >= 70) return pospuesta;
    return omitida;
  }

  /// Color guardado del medicamento ("RRGGBB" o "AARRGGBB")
  static Color deMedicamento(String hex) {
    final limpio = hex.replaceAll('#', '');
    final valor =
        int.tryParse(limpio.length == 6 ? 'FF$limpio' : limpio, radix: 16);
    return valor == null ? marca : Color(valor);
  }
}

/// Momento del día, para el saludo y el color de la cabecera de "Hoy"
class PeriodoDelDia {
  const PeriodoDelDia._({
    required this.saludo,
    required this.emoji,
    required this.gradiente,
    required this.colorTexto,
  });

  final String saludo;
  final String emoji;
  final LinearGradient gradiente;
  final Color colorTexto;

  bool get textoClaro => colorTexto.computeLuminance() > 0.5;

  static const _manana = PeriodoDelDia._(
    saludo: 'Buenos días',
    emoji: '☀️',
    gradiente: LinearGradient(
      colors: [Color(0xFFFFC371), Color(0xFFFF9F6B)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    colorTexto: Color(0xFF3D1F00),
  );

  static const _tarde = PeriodoDelDia._(
    saludo: 'Buenas tardes',
    emoji: '🌤️',
    gradiente: LinearGradient(
      colors: [Color(0xFF0A5DA6), Color(0xFF1479CF)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    colorTexto: Colors.white,
  );

  static const _noche = PeriodoDelDia._(
    saludo: 'Buenas noches',
    emoji: '🌙',
    gradiente: LinearGradient(
      colors: [Color(0xFF2E2A6E), Color(0xFF5B3FA0)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    colorTexto: Colors.white,
  );

  static PeriodoDelDia de(DateTime hora) {
    if (hora.hour >= 5 && hora.hour < 12) return _manana;
    if (hora.hour >= 12 && hora.hour < 19) return _tarde;
    return _noche;
  }
}
