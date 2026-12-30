import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/models.dart';
import '../../services/services.dart';
import '../../providers/providers.dart';
import '../theme/app_colors.dart';
import '../widgets/animaciones.dart';
import '../widgets/letra_grande.dart';
import '../widgets/margen_sistema.dart';
import '../widgets/perfiles.dart';

/// Personas cuyos medicamentos lleva el usuario (modo cuidador)
class PerfilesScreen extends ConsumerWidget {
  const PerfilesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final perfiles =
        ref.watch(perfilesProvider).valueOrNull ?? const <Perfil>[];
    final medicamentos =
        ref.watch(medicamentosProvider).valueOrNull ?? const [];
    final theme = Theme.of(context);
    final nube = ref.watch(nubeProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personas'),
        actions: [
          if (nube.disponible)
            IconButton(
              tooltip: 'Cuenta y nube',
              icon: Icon(nube.conectado
                  ? Icons.cloud_done_rounded
                  : Icons.cloud_outlined),
              onPressed: () => context.push('/cuenta'),
            ),
        ],
      ),
      body: ListView(
        padding: margenConBarraSistema(
            context, const EdgeInsets.fromLTRB(16, 8, 16, 96)),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: AppColors.gradienteProxima,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Text('👪', style: TextStyle(fontSize: 36)),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Lleva los medicamentos de tu familia en un solo lugar. '
                    'Cada aviso dirá de quién es y el informe para el médico '
                    'se genera por persona.',
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final p in perfiles)
            TarjetaAnimada(
              margin: const EdgeInsets.only(bottom: 10),
              colorAcento: AppColors.deMedicamento(p.color),
              onTap: () => mostrarEditorPerfil(context, perfil: p),
              child: FilaConBoton(
                relleno: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                icono: AvatarPerfil(perfil: p, tamano: 48),
                titulo: Text(
                  p.nombre,
                  style: const TextStyle(
                      fontWeight: FontWeight.w700, fontSize: 17),
                ),
                subtitulo: Text(_resumen(p, medicamentos, nube.uid)),
                boton: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (nube.conectado)
                      IconButton(
                        tooltip: 'Compartir',
                        icon: Icon(
                          p.compartido
                              ? Icons.group_rounded
                              : Icons.group_add_rounded,
                          color: theme.colorScheme.primary,
                        ),
                        onPressed: () => _compartir(context, p),
                      ),
                    if (p.esPrincipal)
                      const Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: Chip(label: Text('Tú')),
                      )
                    else
                      IconButton(
                        tooltip: 'Eliminar',
                        icon: Icon(Icons.delete_outline_rounded,
                            color: theme.colorScheme.error),
                        onPressed: () => _confirmarEliminar(context, ref, p),
                      ),
                  ],
                ),
              ),
            ),
          if (nube.disponible && nube.conectado)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: OutlinedButton.icon(
                onPressed: () => _unirse(context, ref),
                icon: const Icon(Icons.key_rounded),
                label: const Text('Unirme con un código'),
              ),
            )
          else if (nube.disponible)
            Card(
              margin: const EdgeInsets.only(top: 6),
              child: ListTile(
                leading: Icon(Icons.cloud_outlined,
                    color: theme.colorScheme.primary),
                title: const Text('¿Quieres compartir con un familiar?'),
                subtitle: const Text(
                    'Entra con tu cuenta para que otra persona vea y marque sus tomas desde su teléfono.'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () => context.push('/cuenta'),
              ),
            ),
        ]
            .animate(interval: 50.ms)
            .fadeIn(duration: 300.ms)
            .slideY(begin: 0.1, end: 0),
      ),
      floatingActionButton: Rebote(
        child: FloatingActionButton.extended(
          onPressed: () => mostrarEditorPerfil(context),
          icon: const Icon(Icons.person_add_alt_1_rounded),
          label: const Text('Añadir persona'),
        ),
      )
          .animate()
          .scale(delay: 250.ms, duration: 400.ms, curve: Curves.easeOutBack),
    );
  }

  String _resumen(Perfil p, List<Medicamento> medicamentos, String? uid) {
    final n = medicamentos.where((m) => m.perfilUuid == p.uuid).length;
    final cuantos = n == 0
        ? 'Sin medicamentos'
        : '$n ${n == 1 ? 'medicamento activo' : 'medicamentos activos'}';
    if (uid != null && p.propietarioUid != null && p.propietarioUid != uid) {
      return '$cuantos · Compartido contigo';
    }
    if (p.compartido) {
      final otras = p.miembros.length - 1;
      return '$cuantos · Compartido con $otras ${otras == 1 ? 'cuenta' : 'cuentas'}';
    }
    return cuantos;
  }

  void _compartir(BuildContext context, Perfil p) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => _HojaCompartir(perfil: p),
    );
  }

  Future<void> _unirse(BuildContext context, WidgetRef ref) async {
    final codigo = TextEditingController();
    final enviar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: const Text('Unirme con un código'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Escribe el código de 6 letras que te enviaron.'),
            const SizedBox(height: 12),
            TextField(
              controller: codigo,
              autofocus: true,
              textCapitalization: TextCapitalization.characters,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 24, letterSpacing: 6, fontWeight: FontWeight.w700),
              decoration:
                  const InputDecoration(counterText: '', hintText: 'ABC123'),
              onSubmitted: (_) => Navigator.pop(context, true),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Unirme')),
        ],
      ),
    );
    final texto = codigo.text;
    codigo.dispose();
    if (enviar != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final nombre = await ref.read(nubeProvider.notifier).unirse(texto);
      HapticFeedback.mediumImpact();
      mostrarMensaje(messenger,
          texto: 'Ahora ves los medicamentos de $nombre',
          icono: Icons.group_rounded,
          color: AppColors.tomada);
    } catch (e) {
      mostrarMensaje(messenger,
          texto: mensajeErrorNube(e),
          icono: Icons.error_outline,
          color: AppColors.omitida);
    }
  }

  Future<void> _confirmarEliminar(
      BuildContext context, WidgetRef ref, Perfil p) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(_esAjeno(ref, p)
            ? '¿Dejar de ver a ${p.nombre}?'
            : '¿Eliminar a ${p.nombre}?'),
        content: Text(
          _esAjeno(ref, p)
              ? 'Otra persona lo compartió contigo. Dejarás de ver sus medicamentos '
                  'en este teléfono; para quien lo compartió no cambia nada.'
              : p.compartido
                  ? 'Se borrarán sus medicamentos, su historial y sus avisos, también '
                      'para las cuentas con las que lo compartiste. No se puede deshacer.'
                  : 'Se borrarán sus medicamentos, su historial y sus avisos. '
                      'No se puede deshacer.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmado != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(perfilAccionesProvider).eliminar(p.uuid);
      mostrarMensaje(
        messenger,
        texto: '${p.nombre} eliminado',
        icono: Icons.delete_outline_rounded,
        color: AppColors.omitida,
      );
    } catch (e) {
      mostrarMensaje(
        messenger,
        texto: 'No se pudo eliminar: $e',
        icono: Icons.error_outline,
        color: AppColors.omitida,
      );
    }
  }
}

bool _esAjeno(WidgetRef ref, Perfil p) {
  final uid = ref.read(nubeProvider).uid;
  return uid != null && p.propietarioUid != null && p.propietarioUid != uid;
}

/// Código para que un familiar vea y marque las tomas desde su teléfono
class _HojaCompartir extends ConsumerStatefulWidget {
  const _HojaCompartir({required this.perfil});

  final Perfil perfil;

  @override
  ConsumerState<_HojaCompartir> createState() => _HojaCompartirState();
}

class _HojaCompartirState extends ConsumerState<_HojaCompartir> {
  String? _codigo;
  String? _error;
  bool _cargando = false;

  bool get _ajeno => _esAjeno(ref, widget.perfil);

  @override
  void initState() {
    super.initState();
    if (!_esAjeno(ref, widget.perfil)) _generar();
  }

  Future<void> _generar() async {
    setState(() {
      _cargando = true;
      _error = null;
    });
    try {
      final codigo = await ref
          .read(nubeProvider.notifier)
          .crearInvitacion(widget.perfil.uuid);
      if (mounted) setState(() => _codigo = codigo);
    } catch (e) {
      if (mounted) setState(() => _error = mensajeErrorNube(e));
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  String get _mensaje =>
      'Te comparto los medicamentos de ${widget.perfil.nombre} en RecuerdaMed. '
      'Abre la app, ve a Personas > "Unirme con un código" y escribe: $_codigo '
      '(válido 48 horas).';

  Future<void> _dejarDeCompartir() async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(nubeProvider.notifier)
          .dejarDeCompartir(widget.perfil.uuid);
      if (mounted) Navigator.pop(context);
      mostrarMensaje(messenger,
          texto: 'Ya no compartes a ${widget.perfil.nombre}',
          icono: Icons.group_off_rounded,
          color: AppColors.pospuesta);
    } catch (e) {
      mostrarMensaje(messenger,
          texto: mensajeErrorNube(e),
          icono: Icons.error_outline,
          color: AppColors.omitida);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = widget.perfil;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(child: AvatarPerfil(perfil: p, tamano: 64)),
            const SizedBox(height: 10),
            Text(
              _ajeno
                  ? '${p.nombre} es compartido contigo'
                  : 'Compartir a ${p.nombre}',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              _ajeno
                  ? 'Ves y marcas sus tomas, y lo que hagas lo ve también quien lo compartió.'
                  : 'Con este código, un familiar verá sus medicamentos y podrá marcar '
                      'las tomas desde su teléfono. Los dos recibirán los avisos.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            if (!_ajeno) ...[
              if (_cargando)
                const Center(child: CircularProgressIndicator())
              else if (_error != null) ...[
                Text(_error!,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: theme.colorScheme.error)),
                TextButton(
                    onPressed: _generar, child: const Text('Reintentar')),
              ] else if (_codigo != null) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  // El código entero en una línea aunque la letra sea grande
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: SelectableText(
                      _codigo!,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 8,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ).animate().scale(duration: 350.ms, curve: Curves.easeOutBack),
                const SizedBox(height: 6),
                Text('Válido 48 horas',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall),
                const SizedBox(height: 16),
                BotonAncho(
                  alto: 52,
                  child: FilledButton.icon(
                    onPressed: () => DeviceService().compartirTexto(_mensaje),
                    icon: const Icon(Icons.share_rounded),
                    label: const Text('Enviar por WhatsApp u otra app',
                        textAlign: TextAlign.center),
                  ),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: _codigo!));
                    mostrarMensaje(ScaffoldMessenger.of(context),
                        texto: 'Código copiado',
                        icono: Icons.copy_rounded,
                        color: AppColors.tomada);
                  },
                  icon: const Icon(Icons.copy_rounded),
                  label: const Text('Copiar código'),
                ),
              ],
              if (p.compartido) ...[
                const SizedBox(height: 16),
                TextButton.icon(
                  style: TextButton.styleFrom(
                      foregroundColor: theme.colorScheme.error),
                  onPressed: _dejarDeCompartir,
                  icon: const Icon(Icons.group_off_rounded),
                  label: Text('Dejar de compartir (${p.miembros.length - 1} '
                      '${p.miembros.length - 1 == 1 ? 'cuenta' : 'cuentas'})'),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
