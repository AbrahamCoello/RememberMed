import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import '../theme/app_colors.dart';
import '../widgets/letra_grande.dart';
import '../widgets/margen_sistema.dart';

/// Pantalla que revisa y corrige lo que el teléfono necesita para que los
/// avisos de las dosis lleguen solos, a su hora, aunque la app esté cerrada
class NotificationSetupScreen extends ConsumerStatefulWidget {
  const NotificationSetupScreen({super.key});

  @override
  ConsumerState<NotificationSetupScreen> createState() =>
      _NotificationSetupScreenState();
}

class _NotificationSetupScreenState
    extends ConsumerState<NotificationSetupScreen> with WidgetsBindingObserver {
  final _dispositivo = DeviceService();
  final _notificaciones = NotificationService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Al volver de Ajustes, mostrar el estado actualizado
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(estadoAvisosProvider);
    }
  }

  Future<void> _probar(int segundos) async {
    final messenger = ScaffoldMessenger.of(context);
    await _notificaciones.solicitarPermisos();
    final ok =
        await _notificaciones.programarNotificacionPrueba(segundos: segundos);
    if (!mounted) return;
    messenger.showSnackBar(SnackBar(
      content: Text(!ok
          ? '❌ No se pudo programar la prueba'
          : segundos < 60
              ? '✅ La notificación de prueba llegará en $segundos segundos'
              : '✅ Prueba programada. Sal de la app con el botón de inicio y '
                  'espera ${segundos ~/ 60} minutos: así se comprueba que llega con la app cerrada.'),
      backgroundColor: ok ? AppColors.tomada : AppColors.omitida,
      duration: const Duration(seconds: 8),
    ));
  }

  Future<void> _anadirWidget() async {
    final messenger = ScaffoldMessenger.of(context);
    final ok = await _dispositivo.anadirWidget();
    if (ok || !mounted) return;
    messenger.showSnackBar(const SnackBar(
      duration: Duration(seconds: 8),
      content: Text('Mantén pulsado un espacio vacío de la pantalla de inicio, '
          'toca "Widgets" y busca RecuerdaMed.'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final estado = ref.watch(estadoAvisosProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Configurar avisos')),
      body: estado.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (estado) {
          final n = estado.notificaciones;
          final d = estado.dispositivo;
          return ListView(
            padding: margenConBarraSistema(context, const EdgeInsets.all(16)),
            children: [
              Text(
                'Los avisos de cada dosis se programan solos al guardar un '
                'medicamento y suenan a su hora sin que tengas que hacer nada. '
                'Para que lleguen aunque la app esté cerrada, el teléfono tiene '
                'que dejarla funcionar en segundo plano.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              _Seccion(
                titulo: 'Estado',
                children: [
                  _EstadoTile(
                    ok: n.notificacionesPermitidas,
                    titulo: 'Notificaciones permitidas',
                    accion: 'Activar',
                    onAccion: _dispositivo.abrirAjustesNotificaciones,
                  ),
                  _EstadoTile(
                    ok: n.alarmasExactasPermitidas,
                    titulo: 'Alarmas a la hora exacta',
                    accion: 'Permitir',
                    onAccion: _dispositivo.abrirAjustesApp,
                  ),
                  _EstadoTile(
                    ok: d.sinOptimizacionBateria,
                    titulo: 'Sin restricciones de batería',
                    accion: 'Quitar',
                    onAccion: _dispositivo.pedirSinOptimizacionBateria,
                  ),
                  ListTile(
                    leading: Icon(Icons.schedule_rounded,
                        color: theme.colorScheme.primary),
                    title: Text(
                        '${n.avisosProgramados} avisos de dosis programados'),
                    subtitle: Text('Zona horaria: ${n.zonaHoraria}'),
                  ),
                ],
              ),
              if (d.fabricanteRestrictivo) ...[
                const SizedBox(height: 16),
                _Seccion(
                  titulo: d.esXiaomi
                      ? 'Imprescindible en Xiaomi, Redmi y POCO'
                      : 'Imprescindible en tu teléfono (${d.fabricante})',
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Text(
                        'Este fabricante congela las apps en segundo plano y bloquea '
                        'sus alarmas aunque estén bien programadas. Haz estos pasos '
                        'una sola vez:',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    _PasoTile(
                      numero: 1,
                      titulo: 'Activa "Inicio automático"',
                      detalle:
                          'Busca RecuerdaMed en la lista y activa el interruptor.',
                      accion: 'Abrir',
                      onAccion: _dispositivo.abrirInicioAutomatico,
                    ),
                    _PasoTile(
                      numero: 2,
                      titulo: 'Ahorro de batería: "Sin restricciones"',
                      detalle:
                          'En la información de la app, entra en "Ahorro de batería" '
                          'y elige "Sin restricciones".',
                      accion: 'Abrir',
                      onAccion: _dispositivo.abrirAjustesApp,
                    ),
                    _PasoTile(
                      numero: 3,
                      titulo:
                          'Notificaciones flotantes y en pantalla de bloqueo',
                      detalle:
                          'Actívalas para "Recordatorios de Medicamentos" y '
                          '"Alertas Urgentes", con sonido.',
                      accion: 'Abrir',
                      onAccion: _dispositivo.abrirAjustesNotificaciones,
                    ),
                    const _PasoTile(
                      numero: 4,
                      titulo: 'Bloquea la app en Recientes (recomendado)',
                      detalle:
                          'Abre la lista de apps recientes, mantén pulsada la '
                          'tarjeta de RecuerdaMed y toca el candado. Así "Limpiar todo" '
                          'no la cierra.',
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              _Seccion(
                titulo: 'Widget de pantalla de inicio',
                children: [
                  FilaConBoton(
                    icono: Icon(Icons.widgets_rounded,
                        color: theme.colorScheme.primary),
                    titulo: const Text('Próxima dosis siempre a la vista'),
                    subtitulo: const Text(
                        'Muestra qué toca y a qué hora sin abrir la app.'),
                    boton: FilledButton.tonal(
                      onPressed: _anadirWidget,
                      child: const Text('Añadir'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _Seccion(
                titulo: 'Comprobar',
                children: [
                  FilaConBoton(
                    icono: const Icon(Icons.timer_outlined),
                    titulo: const Text('Probar con la app cerrada'),
                    subtitulo: const Text(
                        'Programa un aviso para dentro de 2 minutos. Sal de la app y espera.'),
                    boton: FilledButton(
                      onPressed: () => _probar(120),
                      child: const Text('Probar'),
                    ),
                  ),
                  FilaConBoton(
                    icono: const Icon(Icons.notifications_active_outlined),
                    titulo: const Text('Prueba rápida'),
                    subtitulo: const Text('Aviso en 30 segundos'),
                    boton: OutlinedButton(
                      onPressed: () => _probar(30),
                      child: const Text('Probar'),
                    ),
                  ),
                ],
              ),
            ]
                .animate(interval: 70.ms)
                .fadeIn(duration: 350.ms)
                .slideY(begin: 0.06, end: 0),
          );
        },
      ),
    );
  }
}

class _Seccion extends StatelessWidget {
  const _Seccion({required this.titulo, required this.children});

  final String titulo;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                titulo,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _EstadoTile extends StatelessWidget {
  const _EstadoTile({
    required this.ok,
    required this.titulo,
    required this.accion,
    required this.onAccion,
  });

  final bool ok;
  final String titulo;
  final String accion;
  final Future<bool> Function() onAccion;

  @override
  Widget build(BuildContext context) {
    return FilaConBoton(
      icono: Icon(
        ok ? Icons.check_circle_rounded : Icons.error_rounded,
        color: ok ? AppColors.tomada : Theme.of(context).colorScheme.error,
      )
          .animate(key: ValueKey(ok))
          .scale(duration: 350.ms, curve: Curves.easeOutBack),
      titulo: Text(titulo),
      subtitulo: ok ? null : const Text('Falta: los avisos pueden no llegar'),
      boton: ok
          ? null
          : FilledButton.tonal(onPressed: onAccion, child: Text(accion)),
    );
  }
}

class _PasoTile extends StatelessWidget {
  const _PasoTile({
    required this.numero,
    required this.titulo,
    required this.detalle,
    this.accion,
    this.onAccion,
  });

  final int numero;
  final String titulo;
  final String detalle;
  final String? accion;
  final Future<bool> Function()? onAccion;

  @override
  Widget build(BuildContext context) {
    return FilaConBoton(
      icono: CircleAvatar(
        radius: 14,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        child: Text('$numero',
            style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
      titulo: Text(titulo),
      subtitulo: Text(detalle),
      tresLineas: true,
      boton: accion == null
          ? null
          : FilledButton.tonal(onPressed: onAccion, child: Text(accion!)),
    );
  }
}
