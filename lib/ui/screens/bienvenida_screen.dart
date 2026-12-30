import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import '../theme/app_colors.dart';
import '../widgets/animaciones.dart';
import '../widgets/letra_grande.dart';
import '../widgets/margen_sistema.dart';
import '../widgets/perfiles.dart';
import '../widgets/vista_widget.dart';

/// Guía de la primera vez: presenta la app, pide el nombre, explica y pide los
/// permisos de los avisos y ofrece el widget de la pantalla de inicio
class BienvenidaScreen extends ConsumerStatefulWidget {
  const BienvenidaScreen({super.key});

  @override
  ConsumerState<BienvenidaScreen> createState() => _BienvenidaScreenState();
}

class _BienvenidaScreenState extends ConsumerState<BienvenidaScreen>
    with WidgetsBindingObserver {
  final _paginas = PageController();
  final _nombre = TextEditingController();
  final _notificaciones = NotificationService();
  final _dispositivo = DeviceService();
  int _pagina = 0;
  String _emoji = '🙂';
  bool _puedeAnadirWidget = false;
  bool _terminando = false;

  static const _total = 5;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _dispositivo.puedeAnadirWidget().then((v) {
      if (mounted) setState(() => _puedeAnadirWidget = v);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _paginas.dispose();
    _nombre.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Al volver de Ajustes, mostrar el estado actualizado de los permisos
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(estadoAvisosProvider);
    }
  }

  void _ir(int pagina) {
    FocusScope.of(context).unfocus();
    final duracion =
        duracionAnimacion(context, const Duration(milliseconds: 400));
    // Sin animaciones hay que saltar: con duración cero la página no se mueve
    if (duracion == Duration.zero) {
      _paginas.jumpToPage(pagina);
      return;
    }
    _paginas.animateToPage(
      pagina,
      duration: duracion,
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _permitirAvisos() async {
    await _notificaciones.solicitarPermisos();
    ref.invalidate(estadoAvisosProvider);
  }

  Future<void> _terminar(
      {bool agregarMedicamento = false, bool irACuenta = false}) async {
    if (_terminando) return;
    setState(() => _terminando = true);
    try {
      final servicio = await ref.read(perfilServiceProvider.future);
      final principal = await servicio.asegurarPrincipal();
      final nombre = _nombre.text.trim();
      if (nombre.isNotEmpty) principal.nombre = nombre;
      principal.emoji = _emoji;
      await servicio.guardar(principal);

      final ajustes = await servicio.leerAjustes();
      ajustes.bienvenidaCompletada = true;
      await servicio.guardarAjustes(ajustes);

      // Por si se saltó la página de los avisos
      await _notificaciones.solicitarPermisos();
      ref.invalidate(estadoAvisosProvider);
    } catch (e) {
      debugPrint('Error al terminar la bienvenida: $e');
    }
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    context.go('/home');
    if (agregarMedicamento) context.push('/medication/new');
    if (irACuenta) context.push('/cuenta');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ultima = _pagina == _total - 1;
    // Sin barra superior: iconos del sistema oscuros sobre el fondo claro
    final oscuro = theme.brightness == Brightness.dark;
    final estiloSistema = ColorBarraSistema.estilo(theme).copyWith(
      statusBarBrightness: theme.brightness,
      statusBarIconBrightness: oscuro ? Brightness.light : Brightness.dark,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: estiloSistema,
      child: Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                theme.colorScheme.primary.withValues(alpha: 0.10),
                theme.scaffoldBackgroundColor,
              ],
              begin: Alignment.topCenter,
              end: Alignment.center,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                // Saltar
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: AnimatedOpacity(
                      opacity: ultima ? 0 : 1,
                      duration: duracionAnimacion(
                          context, const Duration(milliseconds: 200)),
                      child: TextButton(
                        onPressed: ultima ? null : () => _ir(_total - 1),
                        child: const Text('Saltar'),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _paginas,
                    onPageChanged: (p) => setState(() => _pagina = p),
                    children: [
                      const _PaginaBienvenida(),
                      _PaginaNombre(
                        nombre: _nombre,
                        emoji: _emoji,
                        onEmoji: (e) => setState(() => _emoji = e),
                        onListo: () => _ir(2),
                      ),
                      _PaginaAvisos(onPermitir: _permitirAvisos),
                      _PaginaWidget(
                        puedeAnadir: _puedeAnadirWidget,
                        onAnadir: _dispositivo.anadirWidget,
                      ),
                      _PaginaListo(
                        nombre: _nombre.text.trim(),
                        terminando: _terminando,
                        onAgregar: () => _terminar(agregarMedicamento: true),
                        onInicio: _terminar,
                        onRecuperar: FirebaseService.disponible
                            ? () => _terminar(irACuenta: true)
                            : null,
                      ),
                    ],
                  ),
                ),
                // Puntos y botones
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: Row(
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(minWidth: 96),
                        child: AnimatedOpacity(
                          opacity: _pagina == 0 || ultima ? 0 : 1,
                          duration: duracionAnimacion(
                              context, const Duration(milliseconds: 200)),
                          child: TextButton(
                            onPressed: _pagina == 0 || ultima
                                ? null
                                : () => _ir(_pagina - 1),
                            child: const Text('Atrás'),
                          ),
                        ),
                      ),
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              for (var i = 0; i < _total; i++)
                                AnimatedContainer(
                                  duration: duracionAnimacion(context,
                                      const Duration(milliseconds: 250)),
                                  margin:
                                      const EdgeInsets.symmetric(horizontal: 3),
                                  width: i == _pagina ? 22 : 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: i == _pagina
                                        ? theme.colorScheme.primary
                                        : theme.colorScheme.primary
                                            .withValues(alpha: 0.25),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      ConstrainedBox(
                        constraints: const BoxConstraints(minWidth: 96),
                        child: AnimatedOpacity(
                          opacity: ultima ? 0 : 1,
                          duration: duracionAnimacion(
                              context, const Duration(milliseconds: 200)),
                          child: Rebote(
                            child: FilledButton(
                              onPressed: ultima ? null : () => _ir(_pagina + 1),
                              style: FilledButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                              ),
                              child: const Text('Siguiente'),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Estructura común: ilustración, título, texto y contenido extra
class _Pagina extends StatelessWidget {
  const _Pagina({
    required this.ilustracion,
    required this.titulo,
    required this.texto,
    this.children = const [],
  });

  final Widget ilustracion;
  final String titulo;
  final String texto;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: Column(
        children: [
          ilustracion,
          const SizedBox(height: 24),
          Text(
            titulo,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Text(
            texto,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 20),
          ...children,
        ]
            .animate(interval: 70.ms)
            .fadeIn(duration: 400.ms)
            .slideY(begin: 0.08, end: 0),
      ),
    );
  }
}

/// Círculo de color con un emoji o icono que flota
class _Ilustracion extends StatelessWidget {
  const _Ilustracion({this.emoji, this.icono});

  final String? emoji;
  final IconData? icono;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget circulo = Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary.withValues(alpha: 0.22),
            theme.colorScheme.secondary.withValues(alpha: 0.22),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: emoji != null
          ? EmojiIcono(emoji!, tamano: 72)
          : Icon(icono, size: 72, color: theme.colorScheme.primary),
    );
    if (MediaQuery.maybeDisableAnimationsOf(context) != true) {
      circulo = circulo
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .moveY(begin: -6, end: 6, duration: 2000.ms, curve: Curves.easeInOut);
    }
    return circulo;
  }
}

class _PaginaBienvenida extends StatelessWidget {
  const _PaginaBienvenida();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget logo = ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: Image.asset('assets/icon/icon_legacy.png',
          width: 140, height: 140, cacheWidth: 420),
    );
    logo = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: AppColors.marcaFuerte.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: logo,
    ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack);

    Widget punto(IconData icono, Color color, String texto) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icono, color: color),
              ),
              const SizedBox(width: 14),
              Expanded(child: Text(texto, style: theme.textTheme.bodyLarge)),
            ],
          ),
        );

    return _Pagina(
      ilustracion: logo,
      titulo: 'Te damos la bienvenida a RecuerdaMed',
      texto: 'Tus medicamentos, a su hora y sin olvidos.',
      children: [
        punto(Icons.alarm_rounded, AppColors.marcaFuerte,
            'Avisos a la hora exacta, aunque la app esté cerrada'),
        punto(Icons.family_restroom_rounded, AppColors.turquesa,
            'Los medicamentos de tu familia en un solo lugar'),
        punto(Icons.picture_as_pdf_rounded, AppColors.omitida,
            'Historial e informe en PDF para tu médico'),
      ],
    );
  }
}

class _PaginaNombre extends StatelessWidget {
  const _PaginaNombre({
    required this.nombre,
    required this.emoji,
    required this.onEmoji,
    required this.onListo,
  });

  final TextEditingController nombre;
  final String emoji;
  final ValueChanged<String> onEmoji;
  final VoidCallback onListo;

  @override
  Widget build(BuildContext context) {
    return _Pagina(
      ilustracion: AnimatedSwitcher(
        duration: duracionAnimacion(context, const Duration(milliseconds: 250)),
        transitionBuilder: (child, a) =>
            ScaleTransition(scale: a, child: child),
        child: AvatarPerfil(
          key: ValueKey(emoji),
          perfil: Perfil.nuevo(uuid: '', nombre: '', emoji: emoji),
          tamano: 130,
        ),
      ),
      titulo: '¿Cómo te llamas?',
      texto:
          'Así te saludamos. Si cuidas de alguien más, podrás añadirlo después.',
      children: [
        TextField(
          controller: nombre,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(
            labelText: 'Tu nombre',
            prefixIcon: Icon(Icons.badge_rounded),
          ),
          onSubmitted: (_) => onListo(),
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.centerLeft,
          child: Text('Elige tu foto',
              style: Theme.of(context).textTheme.bodyMedium),
        ),
        const SizedBox(height: 8),
        SelectorEmoji(elegido: emoji, onElegir: onEmoji),
      ],
    );
  }
}

class _PaginaAvisos extends ConsumerWidget {
  const _PaginaAvisos({required this.onPermitir});

  final Future<void> Function() onPermitir;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final estado = ref.watch(estadoAvisosProvider).valueOrNull;
    final dispositivo = DeviceService();
    final notificaciones =
        estado?.notificaciones.notificacionesPermitidas ?? false;
    final exactas = estado?.notificaciones.alarmasExactasPermitidas ?? false;
    final bateria = estado?.dispositivo.sinOptimizacionBateria ?? false;
    final restrictivo = estado?.dispositivo.fabricanteRestrictivo ?? false;
    final esXiaomi = estado?.dispositivo.esXiaomi ?? false;

    return _Pagina(
      ilustracion:
          const _Ilustracion(icono: Icons.notifications_active_rounded),
      titulo: 'Avisos que llegan a su hora',
      texto: 'Para avisarte aunque la app esté cerrada, RecuerdaMed necesita '
          'estos permisos. Solo se usan para tus recordatorios.',
      children: [
        _Permiso(
          ok: notificaciones,
          titulo: 'Notificaciones',
          detalle: 'Para mostrarte cada aviso',
          accion: 'Permitir',
          onAccion: () async {
            await onPermitir();
            final despues = await NotificationService().diagnostico();
            if (!despues.notificacionesPermitidas) {
              await dispositivo.abrirAjustesNotificaciones();
            }
          },
        ),
        _Permiso(
          ok: exactas,
          titulo: 'Alarmas a la hora exacta',
          detalle: 'Para que el aviso no se retrase',
          accion: 'Permitir',
          onAccion: () async {
            await onPermitir();
            await dispositivo.abrirAjustesApp();
          },
        ),
        _Permiso(
          ok: bateria,
          titulo: 'Sin restricciones de batería',
          detalle: restrictivo
              ? 'Imprescindible en tu teléfono: si no, puede bloquear los avisos'
              : 'Recomendado para que nada frene los avisos',
          accion: 'Quitar',
          onAccion: dispositivo.pedirSinOptimizacionBateria,
        ),
        if (esXiaomi)
          _Permiso(
            ok: false,
            pendienteSinError: true,
            titulo: 'Inicio automático (Xiaomi)',
            detalle: 'Busca RecuerdaMed en la lista y activa el interruptor',
            accion: 'Abrir',
            onAccion: dispositivo.abrirInicioAutomatico,
          ),
      ],
    );
  }
}

class _Permiso extends StatelessWidget {
  const _Permiso({
    required this.ok,
    required this.titulo,
    required this.detalle,
    required this.accion,
    required this.onAccion,
    this.pendienteSinError = false,
  });

  final bool ok;
  final String titulo;
  final String detalle;
  final String accion;
  final Future<void> Function() onAccion;

  /// No se puede comprobar (inicio automático): se muestra sin marcar error
  final bool pendienteSinError;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = ok
        ? AppColors.tomada
        : pendienteSinError
            ? theme.colorScheme.primary
            : AppColors.pospuesta;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: FilaConBoton(
        icono: Icon(
          ok
              ? Icons.check_circle_rounded
              : pendienteSinError
                  ? Icons.touch_app_rounded
                  : Icons.radio_button_unchecked_rounded,
          color: color,
        )
            .animate(key: ValueKey(ok))
            .scale(duration: 300.ms, curve: Curves.easeOutBack),
        titulo:
            Text(titulo, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitulo: Text(detalle),
        boton: ok
            ? null
            : FilledButton.tonal(
                onPressed: () => onAccion(),
                child: Text(accion),
              ),
      ),
    );
  }
}

class _PaginaWidget extends StatelessWidget {
  const _PaginaWidget({required this.puedeAnadir, required this.onAnadir});

  final bool puedeAnadir;
  final Future<bool> Function() onAnadir;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return _Pagina(
      ilustracion: const VistaWidget().animate().scale(
            duration: 500.ms,
            curve: Curves.easeOutBack,
          ),
      titulo: 'Tu próxima dosis, siempre a la vista',
      texto: 'Pon el widget de RecuerdaMed en la pantalla de inicio y mira '
          'qué toca sin abrir la app.',
      children: [
        if (puedeAnadir)
          Rebote(
            child: FilledButton.icon(
              onPressed: () => onAnadir(),
              icon: const Icon(Icons.add_to_home_screen_rounded),
              label: const Text('Añadir a la pantalla de inicio',
                  textAlign: TextAlign.center),
            ),
          )
        else
          Text(
            'Mantén pulsado un espacio vacío de la pantalla de inicio, toca '
            '"Widgets" y busca RecuerdaMed.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium,
          ),
      ],
    );
  }
}

class _PaginaListo extends StatelessWidget {
  const _PaginaListo({
    required this.nombre,
    required this.terminando,
    required this.onAgregar,
    required this.onInicio,
    this.onRecuperar,
  });

  final String nombre;
  final bool terminando;
  final VoidCallback onAgregar;
  final VoidCallback onInicio;

  /// Entrar con la cuenta de otro teléfono para recuperar los datos
  final VoidCallback? onRecuperar;

  @override
  Widget build(BuildContext context) {
    return _Pagina(
      ilustracion: const _Ilustracion(emoji: '🎉').animate().rotate(
            begin: -0.05,
            end: 0,
            duration: 600.ms,
            curve: Curves.elasticOut,
          ),
      titulo: nombre.isEmpty ? '¡Todo listo!' : '¡Todo listo, $nombre!',
      texto: 'Agrega tu primer medicamento y te avisaremos a su hora.',
      children: [
        BotonAncho(
          alto: 54,
          child: Rebote(
            child: FilledButton.icon(
              onPressed: terminando ? null : onAgregar,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Agregar mi primer medicamento',
                  textAlign: TextAlign.center),
            ),
          ),
        ),
        const SizedBox(height: 10),
        BotonAncho(
          alto: 50,
          child: OutlinedButton(
            onPressed: terminando ? null : onInicio,
            child: const Text('Ir al inicio'),
          ),
        ),
        if (onRecuperar != null) ...[
          const SizedBox(height: 6),
          TextButton.icon(
            onPressed: terminando ? null : onRecuperar,
            icon: const Icon(Icons.cloud_download_rounded),
            label: const Text('¿Ya usabas RecuerdaMed? Recupera tus datos',
                textAlign: TextAlign.center),
          ),
        ],
      ],
    );
  }
}
