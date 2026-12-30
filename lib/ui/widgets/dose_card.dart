import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../theme/app_colors.dart';
import 'animaciones.dart';
import 'perfiles.dart';

/// Widget para mostrar una tarjeta de dosis
class DoseCard extends ConsumerWidget {
  final Dosis dosis;
  final Medicamento medicamento;
  final bool showDate;

  /// Posición en la lista, para que las tarjetas entren una detrás de otra
  final int indice;

  /// Persona a la que pertenece, cuando se ven las dosis de todos
  final Perfil? perfil;

  const DoseCard({
    super.key,
    required this.dosis,
    required this.medicamento,
    this.showDate = false,
    this.indice = 0,
    this.perfil,
  });

  bool get _resuelta =>
      dosis.estado == EstadoDosis.tomada || dosis.estado == EstadoDosis.omitida;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorMed = AppColors.deMedicamento(medicamento.color);
    final colorHora = _getTimeColor(context);

    Widget textoRetraso = Text(
      '${dosis.minutosRetraso} min tarde',
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.error,
        fontWeight: FontWeight.w600,
      ),
    );
    if (dosis.estaRetrasada &&
        MediaQuery.maybeDisableAnimationsOf(context) != true) {
      textoRetraso = textoRetraso
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .fade(begin: 1, end: 0.35, duration: 900.ms);
    }

    final tarjeta = AnimatedOpacity(
      opacity: _resuelta ? 0.72 : 1,
      duration: duracionAnimacion(context, const Duration(milliseconds: 300)),
      child: TarjetaAnimada(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        colorAcento: colorMed,
        onTap: _resuelta ? null : () => _showDoseActions(context, ref),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
          child: Row(
            children: [
              _IconoMedicamento(medicamento: medicamento, color: colorMed),
              const SizedBox(width: 14),

              // Información de la dosis
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      medicamento.nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        decoration: dosis.estado == EstadoDosis.tomada
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      medicamento.dosis,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.access_time_rounded,
                                size: 16, color: colorHora),
                            const SizedBox(width: 4),
                            Text(
                              _formatTime(),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorHora,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        if (dosis.estaRetrasada) textoRetraso,
                        if (perfil != null) EtiquetaPerfil(perfil: perfil!),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),
              // Estado de la dosis: cambia con una animación al marcarla
              AnimatedSwitcher(
                duration: duracionAnimacion(
                    context, const Duration(milliseconds: 350)),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: CurvedAnimation(
                      parent: animation, curve: Curves.easeOutBack),
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: _EstadoChip(
                    key: ValueKey(dosis.estado), estado: dosis.estado),
              ),
            ],
          ),
        ),
      ),
    );

    final retraso = (60 * indice.clamp(0, 8)).ms;
    return tarjeta
        .animate(delay: retraso)
        .fadeIn(duration: 350.ms)
        .slideX(begin: 0.12, end: 0, curve: Curves.easeOutCubic);
  }

  Color _getTimeColor(BuildContext context) {
    if (dosis.estaRetrasada) {
      return Theme.of(context).colorScheme.error;
    } else if (dosis.esHoraDeTomar) {
      return AppColors.pospuesta;
    } else {
      return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }

  String _formatTime() {
    if (showDate) {
      return DateFormat('dd/MM HH:mm').format(dosis.fechaHoraProgramada);
    }
    return DateFormat('HH:mm').format(dosis.fechaHoraProgramada);
  }

  /// Cierra el menú, ejecuta la acción y confirma con un mensaje
  Future<void> _ejecutar(
    BuildContext sheetContext,
    WidgetRef ref,
    Future<void> Function(DosisNotifier notifier) accion, {
    required String mensaje,
    required IconData icono,
    required Color color,
  }) async {
    final messenger = ScaffoldMessenger.of(sheetContext);
    final notifier = ref.read(dosisNotifierProvider.notifier);
    Navigator.pop(sheetContext);
    try {
      await accion(notifier);
      HapticFeedback.mediumImpact();
      mostrarMensaje(messenger, texto: mensaje, icono: icono, color: color);
    } catch (e) {
      mostrarMensaje(
        messenger,
        texto: 'No se pudo actualizar la dosis: $e',
        icono: Icons.error_outline,
        color: AppColors.omitida,
      );
    }
  }

  void _showDoseActions(BuildContext context, WidgetRef ref) {
    if (_resuelta) return; // No mostrar acciones si ya está tomada u omitida

    final colorMed = AppColors.deMedicamento(medicamento.color);

    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    _IconoMedicamento(
                        medicamento: medicamento, color: colorMed),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            medicamento.nombre,
                            style: theme.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${medicamento.dosis} · ${DateFormat('HH:mm').format(dosis.fechaHoraProgramada)}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _BotonAccion(
                  icono: Icons.check_circle_rounded,
                  texto: 'Marcar como tomada',
                  color: AppColors.tomada,
                  relleno: true,
                  onPressed: () => _ejecutar(
                    sheetContext,
                    ref,
                    (notifier) => notifier.marcarComoTomada(dosis.uuid),
                    mensaje: '¡Bien hecho! ${medicamento.nombre} registrada',
                    icono: Icons.check_circle_rounded,
                    color: AppColors.tomada,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _BotonAccion(
                        icono: Icons.snooze_rounded,
                        texto: 'Posponer 10 min',
                        color: AppColors.pospuesta,
                        onPressed: () => _ejecutar(
                          sheetContext,
                          ref,
                          (notifier) => notifier.posponerDosis(dosis.uuid),
                          mensaje: 'Te lo recordaremos en 10 minutos',
                          icono: Icons.snooze_rounded,
                          color: AppColors.pospuesta,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _BotonAccion(
                        icono: Icons.cancel_rounded,
                        texto: 'Omitir',
                        color: AppColors.omitida,
                        onPressed: () => _ejecutar(
                          sheetContext,
                          ref,
                          (notifier) => notifier.marcarComoOmitida(dosis.uuid),
                          mensaje: 'Dosis omitida',
                          icono: Icons.cancel_rounded,
                          color: AppColors.omitida,
                        ),
                      ),
                    ),
                  ],
                ),
              ]
                  .animate(interval: 50.ms)
                  .fadeIn(duration: 250.ms)
                  .slideY(begin: 0.25, end: 0),
            ),
          ),
        );
      },
    );
  }
}

/// Emoji del medicamento sobre un degradado de su color
class _IconoMedicamento extends StatelessWidget {
  const _IconoMedicamento({required this.medicamento, required this.color});

  final Medicamento medicamento;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.32),
            color.withValues(alpha: 0.12)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Center(
        child: Text(
          medicamento.icono ?? medicamento.tipo.icono,
          style: const TextStyle(fontSize: 26),
        ),
      ),
    );
  }
}

class _EstadoChip extends StatelessWidget {
  const _EstadoChip({super.key, required this.estado});

  final EstadoDosis estado;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.deEstado(estado);
    final esOscuro = Theme.of(context).brightness == Brightness.dark;
    final colorTexto =
        esOscuro ? Color.lerp(color, Colors.white, 0.45)! : color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: esOscuro ? 0.25 : 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(AppColors.iconoDeEstado(estado), size: 16, color: colorTexto),
          const SizedBox(width: 4),
          Text(
            estado.nombre,
            style: TextStyle(
              color: colorTexto,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// Botón grande de color para las acciones de una dosis
class _BotonAccion extends StatelessWidget {
  const _BotonAccion({
    required this.icono,
    required this.texto,
    required this.color,
    required this.onPressed,
    this.relleno = false,
  });

  final IconData icono;
  final String texto;
  final Color color;
  final VoidCallback onPressed;
  final bool relleno;

  @override
  Widget build(BuildContext context) {
    final esOscuro = Theme.of(context).brightness == Brightness.dark;
    final colorTexto = relleno
        ? Colors.white
        : (esOscuro ? Color.lerp(color, Colors.white, 0.45)! : color);
    return Rebote(
      child: SizedBox(
        height: 54,
        child: FilledButton.icon(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: relleno
                ? color
                : color.withValues(alpha: esOscuro ? 0.25 : 0.12),
            foregroundColor: colorTexto,
            iconColor: colorTexto,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
          icon: Icon(icono),
          label: Text(texto, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}
