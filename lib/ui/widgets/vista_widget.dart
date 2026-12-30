import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Vista previa del widget de pantalla de inicio, con el mismo aspecto que el
/// nativo (res/layout/widget_proxima_dosis.xml)
class VistaWidget extends StatelessWidget {
  const VistaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    const blanco = TextStyle(color: Colors.white);
    // Es un dibujo del widget: no crece con la letra del teléfono
    return MediaQuery.withNoTextScaling(
        child: Container(
      width: 280,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.gradienteProxima,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.marcaFuerte.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: DefaultTextStyle(
        style: blanco,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Icon(Icons.alarm_rounded, color: Colors.white, size: 16),
                const SizedBox(width: 6),
                Text(
                  'PRÓXIMA DOSIS',
                  style: blanco.copyWith(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '💊 Losartán',
              style: blanco.copyWith(fontSize: 19, fontWeight: FontWeight.w800),
            ),
            Text('50 mg', style: blanco.copyWith(fontSize: 14)),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '21:00',
                  style: blanco.copyWith(
                      fontSize: 30, fontWeight: FontWeight.w800),
                ),
                const SizedBox(width: 8),
                Text('Hoy', style: blanco.copyWith(fontSize: 14)),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Después: Metformina · 22:00',
              style: blanco.copyWith(
                fontSize: 12,
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
