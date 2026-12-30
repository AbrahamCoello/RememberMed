import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Duración de una animación, o cero si el usuario desactivó las animaciones
/// en la accesibilidad del teléfono
Duration duracionAnimacion(BuildContext context, Duration duracion) =>
    MediaQuery.maybeDisableAnimationsOf(context) == true
        ? Duration.zero
        : duracion;

/// Cambia de tamaño poco a poco con su contenido, o de golpe si el usuario
/// desactivó las animaciones ([AnimatedSize] falla con duración cero)
class TamanoAnimado extends StatelessWidget {
  const TamanoAnimado({
    super.key,
    this.alignment = Alignment.center,
    required this.child,
  });

  final AlignmentGeometry alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final duracion =
        duracionAnimacion(context, const Duration(milliseconds: 250));
    if (duracion == Duration.zero) return child;
    return AnimatedSize(
      duration: duracion,
      curve: Curves.easeOutCubic,
      alignment: alignment,
      child: child,
    );
  }
}

/// Tarjeta que se hunde un poco al tocarla y vibra levemente.
///
/// [colorAcento] pinta una franja a la izquierda con el color del medicamento.
class TarjetaAnimada extends StatefulWidget {
  const TarjetaAnimada({
    super.key,
    required this.child,
    this.onTap,
    this.margin,
    this.color,
    this.colorAcento,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? margin;
  final Color? color;
  final Color? colorAcento;

  @override
  State<TarjetaAnimada> createState() => _TarjetaAnimadaState();
}

class _TarjetaAnimadaState extends State<TarjetaAnimada> {
  bool _presionada = false;

  void _cambiar(bool presionada) {
    if (presionada != _presionada) setState(() => _presionada = presionada);
  }

  @override
  Widget build(BuildContext context) {
    Widget contenido = widget.child;
    if (widget.colorAcento != null) {
      contenido = DecoratedBox(
        decoration: BoxDecoration(
          border:
              Border(left: BorderSide(color: widget.colorAcento!, width: 5)),
        ),
        child: contenido,
      );
    }

    return AnimatedScale(
      scale: _presionada ? 0.97 : 1,
      duration: duracionAnimacion(context, const Duration(milliseconds: 140)),
      curve: Curves.easeOut,
      child: Card(
        margin: widget.margin,
        color: widget.color,
        child: InkWell(
          onTap: widget.onTap == null
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  widget.onTap!();
                },
          onHighlightChanged: widget.onTap == null ? null : _cambiar,
          child: contenido,
        ),
      ),
    );
  }
}

/// Botón (o cualquier widget) que rebota al pulsarlo
class Rebote extends StatefulWidget {
  const Rebote({super.key, required this.child, this.escala = 0.93});

  final Widget child;
  final double escala;

  @override
  State<Rebote> createState() => _ReboteState();
}

class _ReboteState extends State<Rebote> {
  bool _presionado = false;

  void _cambiar(bool presionado) {
    if (presionado != _presionado) setState(() => _presionado = presionado);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => _cambiar(true),
      onPointerUp: (_) => _cambiar(false),
      onPointerCancel: (_) => _cambiar(false),
      child: AnimatedScale(
        scale: _presionado ? widget.escala : 1,
        duration: duracionAnimacion(context, const Duration(milliseconds: 120)),
        curve: _presionado ? Curves.easeOut : Curves.elasticOut,
        child: widget.child,
      ),
    );
  }
}

/// Número que cuenta desde 0 (o desde su valor anterior) hasta [valor]
class ContadorAnimado extends StatelessWidget {
  const ContadorAnimado({
    super.key,
    required this.valor,
    this.estilo,
    this.sufijo = '',
  });

  final num valor;
  final TextStyle? estilo;
  final String sufijo;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: valor.toDouble()),
      duration: duracionAnimacion(context, const Duration(milliseconds: 900)),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => Text('${v.round()}$sufijo', style: estilo),
    );
  }
}

/// Barra de progreso que se llena con animación
class BarraProgresoAnimada extends StatelessWidget {
  const BarraProgresoAnimada({
    super.key,
    required this.valor,
    this.color,
    this.fondo,
    this.alto = 8,
  });

  /// Entre 0 y 1
  final double valor;
  final Color? color;
  final Color? fondo;
  final double alto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: valor.clamp(0.0, 1.0)),
      duration: duracionAnimacion(context, const Duration(milliseconds: 900)),
      curve: Curves.easeOutCubic,
      builder: (context, v, _) => LinearProgressIndicator(
        value: v,
        minHeight: alto,
        color: color ?? theme.colorScheme.primary,
        backgroundColor: fondo ?? theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(alto / 2),
      ),
    );
  }
}

/// Anillo de progreso que se llena con animación, con contenido en el centro
class AnilloProgresoAnimado extends StatelessWidget {
  const AnilloProgresoAnimado({
    super.key,
    required this.valor,
    required this.tamano,
    required this.color,
    required this.fondo,
    this.grosor = 8,
    this.centro,
  });

  /// Entre 0 y 1
  final double valor;
  final double tamano;
  final double grosor;
  final Color color;
  final Color fondo;
  final Widget? centro;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: tamano,
      height: tamano,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: valor.clamp(0.0, 1.0)),
            duration:
                duracionAnimacion(context, const Duration(milliseconds: 1100)),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) => SizedBox.expand(
              child: CircularProgressIndicator(
                value: v,
                strokeWidth: grosor,
                strokeCap: StrokeCap.round,
                color: color,
                backgroundColor: fondo,
              ),
            ),
          ),
          // El texto del centro se reduce si con letra grande no cabe
          if (centro != null)
            Padding(
              padding: EdgeInsets.all(grosor + 2),
              child: FittedBox(fit: BoxFit.scaleDown, child: centro),
            ),
        ],
      ),
    );
  }
}

/// Pantalla vacía con un icono que flota suavemente
class EstadoVacio extends StatelessWidget {
  const EstadoVacio({
    super.key,
    required this.icono,
    required this.titulo,
    this.mensaje,
    this.accion,
  });

  final IconData icono;
  final String titulo;
  final String? mensaje;
  final Widget? accion;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sinAnimaciones = MediaQuery.maybeDisableAnimationsOf(context) == true;

    Widget insignia = Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary.withValues(alpha: 0.18),
            theme.colorScheme.secondary.withValues(alpha: 0.18),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Icon(icono, size: 56, color: theme.colorScheme.primary),
    );
    if (!sinAnimaciones) {
      insignia = insignia
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .moveY(begin: -5, end: 5, duration: 1800.ms, curve: Curves.easeInOut);
    }

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            insignia,
            const SizedBox(height: 24),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (mensaje != null) ...[
              const SizedBox(height: 8),
              Text(
                mensaje!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            if (accion != null) ...[
              const SizedBox(height: 24),
              accion!,
            ],
          ]
              .animate(interval: 80.ms)
              .fadeIn(duration: 400.ms)
              .slideY(begin: 0.15, end: 0),
        ),
      ),
    );
  }
}

/// Mensaje inferior con icono y color, para confirmar una acción
void mostrarMensaje(
  ScaffoldMessengerState messenger, {
  required String texto,
  required IconData icono,
  required Color color,
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      backgroundColor: color,
      content: Row(
        children: [
          Icon(icono, color: Colors.white),
          const SizedBox(width: 12),
          Expanded(
              child: Text(texto, style: const TextStyle(color: Colors.white))),
        ],
      ),
    ));
}
