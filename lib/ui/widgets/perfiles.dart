import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/models.dart';
import '../../providers/providers.dart';
import '../../services/services.dart';
import '../theme/app_colors.dart';
import 'animaciones.dart';

/// Emoji de la persona sobre un círculo de su color
class AvatarPerfil extends StatelessWidget {
  const AvatarPerfil({super.key, this.perfil, this.tamano = 40});

  /// null = "todas las personas"
  final Perfil? perfil;
  final double tamano;

  @override
  Widget build(BuildContext context) {
    final color = perfil == null
        ? Theme.of(context).colorScheme.primary
        : AppColors.deMedicamento(perfil!.color);
    return Container(
      width: tamano,
      height: tamano,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.35),
            color.withValues(alpha: 0.15)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: color.withValues(alpha: 0.5), width: 1.5),
      ),
      alignment: Alignment.center,
      child: Text(
        perfil?.emoji ?? '👪',
        style: TextStyle(fontSize: tamano * 0.5),
      ),
    );
  }
}

/// Etiqueta pequeña "👵 Mamá" para indicar de quién es algo
class EtiquetaPerfil extends StatelessWidget {
  const EtiquetaPerfil({super.key, required this.perfil});

  final Perfil perfil;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.deMedicamento(perfil.color);
    final esOscuro = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: esOscuro ? 0.3 : 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '${perfil.emoji} ${perfil.nombre}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: esOscuro
              ? Color.lerp(color, Colors.white, 0.5)
              : Color.lerp(color, Colors.black, 0.25),
        ),
      ),
    );
  }
}

/// Botón de la barra superior para cambiar de persona
class BotonPerfil extends ConsumerWidget {
  const BotonPerfil({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activo = ref.watch(perfilActivoObjetoProvider);
    final varias = ref.watch(variasPersonasProvider);
    final principal = ref.watch(perfilPrincipalProvider);
    final mostrado = activo ?? (varias ? null : principal);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Tooltip(
        message: 'Cambiar de persona',
        child: Rebote(
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => mostrarSelectorPerfil(context),
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: AnimatedSwitcher(
                duration: duracionAnimacion(
                    context, const Duration(milliseconds: 300)),
                transitionBuilder: (child, animacion) =>
                    ScaleTransition(scale: animacion, child: child),
                child: AvatarPerfil(
                  key: ValueKey(mostrado?.uuid ?? 'todos'),
                  perfil: mostrado,
                  tamano: 36,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Hoja para elegir a quién se está viendo
Future<void> mostrarSelectorPerfil(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    builder: (context) => const _SelectorPerfil(),
  );
}

class _SelectorPerfil extends ConsumerWidget {
  const _SelectorPerfil();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final perfiles = ref.watch(perfilesProvider).valueOrNull ?? const [];
    final activo = ref.watch(perfilActivoObjetoProvider);
    final medicamentos =
        ref.watch(medicamentosProvider).valueOrNull ?? const [];

    Future<void> elegir(String? uuid) async {
      HapticFeedback.selectionClick();
      await ref.read(perfilActivoProvider.notifier).elegir(uuid);
      if (context.mounted) Navigator.pop(context);
    }

    String resumen(Perfil p) {
      final n = medicamentos.where((m) => m.perfilUuid == p.uuid).length;
      final cuantos = n == 0
          ? 'Sin medicamentos'
          : '$n ${n == 1 ? 'medicamento' : 'medicamentos'}';
      return p.esPrincipal ? 'Tú · $cuantos' : cuantos;
    }

    final opciones = <Widget>[
      if (perfiles.length > 1)
        _OpcionPerfil(
          avatar: const AvatarPerfil(perfil: null),
          titulo: 'Todas las personas',
          subtitulo: 'Ver los medicamentos de todos',
          elegido: activo == null,
          onTap: () => elegir(null),
        ),
      for (final p in perfiles)
        _OpcionPerfil(
          avatar: AvatarPerfil(perfil: p),
          titulo: p.nombre,
          subtitulo: resumen(p),
          elegido: activo?.uuid == p.uuid ||
              (activo == null && perfiles.length == 1),
          onTap: () => elegir(p.uuid),
        ),
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '¿De quién quieres ver los medicamentos?',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Lleva también los medicamentos de tu familia: cada aviso dirá de quién es.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: opciones
                    .animate(interval: 40.ms)
                    .fadeIn(duration: 250.ms)
                    .slideX(begin: 0.08, end: 0),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      context.push('/perfiles');
                    },
                    icon: const Icon(Icons.manage_accounts_rounded),
                    label: const Text('Administrar'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () async {
                      final nuevo = await mostrarEditorPerfil(context);
                      if (nuevo != null) await elegir(nuevo.uuid);
                    },
                    icon: const Icon(Icons.person_add_alt_1_rounded),
                    label: const Text('Añadir'),
                  ),
                ),
              ],
            ),
            if (ref.watch(nubeProvider).disponible)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: TextButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    context.push('/cuenta');
                  },
                  icon: Icon(ref.watch(nubeProvider).conectado
                      ? Icons.cloud_done_rounded
                      : Icons.cloud_upload_rounded),
                  label: Text(ref.watch(nubeProvider).conectado
                      ? 'Guardado en la nube · ${ref.watch(nubeProvider).usuario?.email ?? ''}'
                      : 'Guardar mis datos en la nube'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OpcionPerfil extends StatelessWidget {
  const _OpcionPerfil({
    required this.avatar,
    required this.titulo,
    required this.subtitulo,
    required this.elegido,
    required this.onTap,
  });

  final Widget avatar;
  final String titulo;
  final String subtitulo;
  final bool elegido;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: elegido
            ? theme.colorScheme.primary.withValues(alpha: 0.10)
            : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: elegido
                ? theme.colorScheme.primary
                : theme.dividerTheme.color ?? theme.dividerColor,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          onTap: onTap,
          leading: avatar,
          title:
              Text(titulo, style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Text(subtitulo),
          trailing: elegido
              ? Icon(Icons.check_circle_rounded,
                      color: theme.colorScheme.primary)
                  .animate()
                  .scale(duration: 250.ms, curve: Curves.easeOutBack)
              : null,
        ),
      ),
    );
  }
}

/// Hoja para crear o editar una persona. Devuelve la persona guardada.
Future<Perfil?> mostrarEditorPerfil(BuildContext context, {Perfil? perfil}) {
  return showModalBottomSheet<Perfil>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: _EditorPerfil(perfil: perfil),
    ),
  );
}

class _EditorPerfil extends ConsumerStatefulWidget {
  const _EditorPerfil({this.perfil});

  final Perfil? perfil;

  @override
  ConsumerState<_EditorPerfil> createState() => _EditorPerfilState();
}

class _EditorPerfilState extends ConsumerState<_EditorPerfil> {
  late final TextEditingController _nombre;
  late String _emoji;
  late String _color;
  bool _guardando = false;

  bool get _editando => widget.perfil != null;

  @override
  void initState() {
    super.initState();
    final p = widget.perfil;
    _nombre = TextEditingController(
        text: p == null || p.nombre == 'Yo' && p.esPrincipal ? '' : p.nombre);
    _emoji = p?.emoji ?? '👵';
    _color = p?.color ?? PerfilService.colores[1];
  }

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    final nombre = _nombre.text.trim();
    if (nombre.isEmpty) return;
    setState(() => _guardando = true);
    final acciones = ref.read(perfilAccionesProvider);
    try {
      final Perfil resultado;
      if (_editando) {
        resultado = widget.perfil!
          ..nombre = nombre
          ..emoji = _emoji
          ..color = _color;
        await acciones.guardar(resultado);
      } else {
        resultado =
            await acciones.crear(nombre: nombre, emoji: _emoji, color: _color);
      }
      HapticFeedback.mediumImpact();
      if (mounted) Navigator.pop(context, resultado);
    } catch (e) {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final vistaPrevia = Perfil.nuevo(
        uuid: '', nombre: _nombre.text, emoji: _emoji, color: _color);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: AnimatedSwitcher(
                duration: duracionAnimacion(
                    context, const Duration(milliseconds: 250)),
                transitionBuilder: (child, a) =>
                    ScaleTransition(scale: a, child: child),
                child: AvatarPerfil(
                  key: ValueKey('$_emoji$_color'),
                  perfil: vistaPrevia,
                  tamano: 72,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _editando
                  ? (widget.perfil!.esPrincipal
                      ? 'Tu perfil'
                      : 'Editar persona')
                  : 'Añadir una persona',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            if (!_editando) ...[
              const SizedBox(height: 4),
              Text(
                'Por ejemplo, tu mamá, tu hijo o tu mascota. Sus avisos dirán su nombre.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: _nombre,
              autofocus: !_editando,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                hintText: 'Ej: Mamá',
                prefixIcon: Icon(Icons.badge_rounded),
              ),
              onChanged: (_) => setState(() {}),
              onSubmitted: (_) => _guardar(),
            ),
            const SizedBox(height: 16),
            Text('Foto', style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            SelectorEmoji(
              elegido: _emoji,
              onElegir: (e) => setState(() => _emoji = e),
            ),
            const SizedBox(height: 16),
            Text('Color', style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final c in PerfilService.colores)
                  GestureDetector(
                    onTap: () => setState(() => _color = c),
                    child: AnimatedScale(
                      scale: _color == c ? 1.15 : 1,
                      duration: duracionAnimacion(
                          context, const Duration(milliseconds: 200)),
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: AppColors.deMedicamento(c),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _color == c
                                ? theme.colorScheme.onSurface
                                : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: _color == c
                            ? const Icon(Icons.check,
                                size: 18, color: Colors.white)
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: FilledButton.icon(
                onPressed:
                    _nombre.text.trim().isEmpty || _guardando ? null : _guardar,
                icon: const Icon(Icons.check_rounded),
                label: Text(_editando ? 'Guardar cambios' : 'Añadir persona'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fila de emojis para elegir la foto de una persona
class SelectorEmoji extends StatelessWidget {
  const SelectorEmoji(
      {super.key, required this.elegido, required this.onElegir});

  final String elegido;
  final ValueChanged<String> onElegir;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final e in PerfilService.emojis)
          GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              onElegir(e);
            },
            child: AnimatedContainer(
              duration:
                  duracionAnimacion(context, const Duration(milliseconds: 200)),
              width: 46,
              height: 46,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: e == elegido
                    ? theme.colorScheme.primary.withValues(alpha: 0.16)
                    : theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.5),
                border: Border.all(
                  color: e == elegido
                      ? theme.colorScheme.primary
                      : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Text(e, style: const TextStyle(fontSize: 24)),
            ),
          ),
      ],
    );
  }
}
