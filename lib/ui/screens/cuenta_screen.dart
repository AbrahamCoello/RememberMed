import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/providers.dart';
import '../theme/app_colors.dart';
import '../widgets/animaciones.dart';
import '../widgets/margen_sistema.dart';

/// Cuenta y copia en la nube: entrar con Google o correo, estado de la
/// sincronización, cerrar sesión y borrar la cuenta
class CuentaScreen extends ConsumerStatefulWidget {
  const CuentaScreen({super.key});

  @override
  ConsumerState<CuentaScreen> createState() => _CuentaScreenState();
}

class _CuentaScreenState extends ConsumerState<CuentaScreen> {
  final _correo = TextEditingController();
  final _clave = TextEditingController();
  bool _conCorreo = false;
  bool _ocupado = false;
  bool _verClave = false;

  @override
  void dispose() {
    _correo.dispose();
    _clave.dispose();
    super.dispose();
  }

  Future<void> _hacer(Future<void> Function() accion, {String? exito}) async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _ocupado = true);
    try {
      await accion();
      if (exito != null) {
        mostrarMensaje(messenger,
            texto: exito,
            icono: Icons.check_circle_rounded,
            color: AppColors.tomada);
      }
    } catch (e) {
      mostrarMensaje(messenger,
          texto: mensajeErrorNube(e),
          icono: Icons.error_outline,
          color: AppColors.omitida);
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  NubeController get _nube => ref.read(nubeProvider.notifier);

  /// Revisa el correo y la contraseña antes de llamar a la nube
  Future<void> Function() _conCredenciales(
      Future<void> Function(String correo, String clave) accion) {
    return () async {
      final correo = _correo.text.trim();
      if (!correo.contains('@') || correo.length < 5) {
        throw StateError('Escribe tu correo.');
      }
      if (_clave.text.length < 6) {
        throw StateError('La contraseña debe tener al menos 6 caracteres.');
      }
      await accion(correo, _clave.text);
    };
  }

  @override
  Widget build(BuildContext context) {
    final nube = ref.watch(nubeProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Cuenta y nube')),
      body: !nube.disponible
          ? const EstadoVacio(
              icono: Icons.cloud_off_rounded,
              titulo: 'La nube aún no está activada',
              mensaje: 'Esta versión de la app no está conectada a la nube. '
                  'Tus datos siguen guardados en este teléfono.',
            )
          : nube.conectado
              ? _conectado(nube)
              : _sinCuenta(nube),
    );
  }

  Widget _cabecera() {
    final theme = Theme.of(context);
    Widget punto(IconData icono, String texto) => Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            children: [
              Icon(icono, color: Colors.white, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(texto,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: Colors.white)),
              ),
            ],
          ),
        );
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.gradienteProxima,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.cloud_rounded, color: Colors.white, size: 40),
          const SizedBox(height: 8),
          Text(
            'Guarda tus datos en la nube',
            style: theme.textTheme.titleLarge
                ?.copyWith(color: Colors.white, fontWeight: FontWeight.w800),
          ),
          punto(Icons.phonelink_lock_rounded,
              'Si cambias o pierdes el teléfono, tus medicamentos e historial no se pierden'),
          punto(Icons.devices_rounded, 'Los mismos datos en varios teléfonos'),
          punto(Icons.family_restroom_rounded,
              'Comparte a una persona con un familiar y ve si tomó su medicamento'),
        ],
      ),
    ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.08, end: 0);
  }

  Widget _sinCuenta(EstadoNube nube) {
    final theme = Theme.of(context);
    final puede = nube.consentimiento && !_ocupado;
    return ListView(
      padding: margenConBarraSistema(
          context, const EdgeInsets.fromLTRB(16, 8, 16, 32)),
      children: [
        _cabecera(),
        const SizedBox(height: 16),
        Card(
          margin: EdgeInsets.zero,
          child: CheckboxListTile(
            value: nube.consentimiento,
            onChanged: (v) => _nube.aceptarConsentimiento(v ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            title: const Text(
              'Acepto que mis medicamentos e historial se guarden en la nube '
              '(Google Firebase) para sincronizarlos.',
            ),
            subtitle: const Text(
                'Puedes borrar tu cuenta y tus datos de la nube cuando quieras.'),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 54,
          child: Rebote(
            child: FilledButton.icon(
              onPressed: puede
                  ? () => _hacer(_nube.entrarConGoogle,
                      exito: '¡Listo! Tus datos se guardan en la nube')
                  : null,
              icon: const Icon(Icons.account_circle_rounded),
              label: const Text('Continuar con Google'),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 50,
          child: OutlinedButton.icon(
            onPressed:
                puede ? () => setState(() => _conCorreo = !_conCorreo) : null,
            icon: const Icon(Icons.mail_outline_rounded),
            label: const Text('Usar correo y contraseña'),
          ),
        ),
        AnimatedSize(
          duration:
              duracionAnimacion(context, const Duration(milliseconds: 250)),
          curve: Curves.easeOutCubic,
          child: !_conCorreo || !nube.consentimiento
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextField(
                        controller: _correo,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        decoration: const InputDecoration(
                          labelText: 'Correo',
                          prefixIcon: Icon(Icons.alternate_email_rounded),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _clave,
                        obscureText: !_verClave,
                        autofillHints: const [AutofillHints.password],
                        decoration: InputDecoration(
                          labelText: 'Contraseña (mínimo 6)',
                          prefixIcon: const Icon(Icons.lock_outline_rounded),
                          suffixIcon: IconButton(
                            tooltip: _verClave ? 'Ocultar' : 'Mostrar',
                            icon: Icon(_verClave
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded),
                            onPressed: () =>
                                setState(() => _verClave = !_verClave),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: FilledButton(
                              onPressed: _ocupado
                                  ? null
                                  : () => _hacer(
                                        _conCredenciales(_nube.entrarConCorreo),
                                        exito:
                                            '¡Listo! Tus datos se guardan en la nube',
                                      ),
                              child: const Text('Entrar'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _ocupado
                                  ? null
                                  : () => _hacer(
                                        _conCredenciales(_nube.crearCuenta),
                                        exito:
                                            'Cuenta creada. Tus datos se guardan en la nube',
                                      ),
                              child: const Text('Crear cuenta'),
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: _ocupado
                            ? null
                            : () => _hacer(
                                  () async {
                                    if (!_correo.text.contains('@')) {
                                      throw StateError(
                                          'Escribe tu correo para enviarte el enlace.');
                                    }
                                    await _nube.restablecerClave(_correo.text);
                                  },
                                  exito:
                                      'Te enviamos un correo para cambiar la contraseña',
                                ),
                        child: const Text('¿Olvidaste tu contraseña?'),
                      ),
                    ],
                  ),
                ),
        ),
        if (_ocupado) ...[
          const SizedBox(height: 16),
          const Center(child: CircularProgressIndicator()),
        ],
        const SizedBox(height: 16),
        Text(
          'Si ya usabas RecuerdaMed en otro teléfono, entra con la misma cuenta '
          'y tus datos aparecerán aquí.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _conectado(EstadoNube nube) {
    final theme = Theme.of(context);
    final usuario = nube.usuario!;
    final nombre = usuario.displayName?.trim().isNotEmpty == true
        ? usuario.displayName!
        : (usuario.email ?? 'Tu cuenta');
    final sync = nube.sync;

    final (IconData icono, Color color, String titulo) = sync.subiendo
        ? (
            Icons.cloud_sync_rounded,
            theme.colorScheme.primary,
            'Guardando cambios…'
          )
        : sync.error != null
            ? (Icons.cloud_off_rounded, AppColors.pospuesta, sync.error!)
            : sync.pendientes > 0
                ? (
                    Icons.cloud_upload_rounded,
                    AppColors.pospuesta,
                    '${sync.pendientes} ${sync.pendientes == 1 ? 'cambio' : 'cambios'} por guardar'
                  )
                : (
                    Icons.cloud_done_rounded,
                    AppColors.tomada,
                    'Todo guardado en la nube'
                  );

    Widget iconoEstado = Icon(icono, color: color, size: 32);
    if (sync.subiendo && MediaQuery.maybeDisableAnimationsOf(context) != true) {
      iconoEstado = iconoEstado
          .animate(onPlay: (c) => c.repeat(reverse: true))
          .fade(begin: 1, end: 0.4, duration: 700.ms);
    }

    return ListView(
      padding: margenConBarraSistema(
          context, const EdgeInsets.fromLTRB(16, 8, 16, 32)),
      children: [
        Card(
          margin: EdgeInsets.zero,
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
              radius: 26,
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
              child: Text(
                nombre.characters.first.toUpperCase(),
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
            ),
            title: Text(nombre,
                style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Text(usuario.email ?? ''),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    iconoEstado,
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(titulo,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700)),
                          if (sync.ultima != null)
                            Text(
                              'Última vez: ${_haceCuanto(sync.ultima!)}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: sync.subiendo ? null : _nube.sincronizarAhora,
                  icon: const Icon(Icons.sync_rounded),
                  label: const Text('Sincronizar ahora'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          margin: EdgeInsets.zero,
          child: ListTile(
            leading: Icon(Icons.family_restroom_rounded,
                color: theme.colorScheme.primary),
            title: const Text('Compartir con un familiar'),
            subtitle: const Text(
                'En Personas, toca compartir junto a una persona y envía el código.'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => context.push('/perfiles'),
          ),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: _ocupado ? null : _confirmarSalir,
          icon: const Icon(Icons.logout_rounded),
          label: const Text('Cerrar sesión'),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: theme.colorScheme.error),
          onPressed: _ocupado ? null : () => _confirmarEliminar(nube),
          icon: const Icon(Icons.delete_forever_rounded),
          label: const Text('Eliminar mi cuenta y mis datos de la nube'),
        ),
        if (_ocupado) ...[
          const SizedBox(height: 16),
          const Center(child: CircularProgressIndicator()),
        ],
      ]
          .animate(interval: 50.ms)
          .fadeIn(duration: 300.ms)
          .slideY(begin: 0.06, end: 0),
    );
  }

  String _haceCuanto(DateTime fecha) {
    final minutos = DateTime.now().difference(fecha).inMinutes;
    if (minutos < 1) return 'hace un momento';
    if (minutos < 60) return 'hace $minutos min';
    final horas = minutos ~/ 60;
    return horas < 24 ? 'hace $horas h' : 'hace ${horas ~/ 24} días';
  }

  Future<void> _confirmarSalir() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Cerrar sesión?'),
        content: const Text(
            'Tus datos se quedan en este teléfono y en la nube. Los cambios que '
            'hagas sin sesión no se guardarán en la nube hasta que vuelvas a entrar.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Cerrar sesión')),
        ],
      ),
    );
    if (ok == true) await _hacer(_nube.salir, exito: 'Sesión cerrada');
  }

  Future<void> _confirmarEliminar(EstadoNube nube) async {
    final clave = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Eliminar tu cuenta?'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Se borrarán de la nube tu cuenta, tus personas, medicamentos e '
              'historial, y dejarás de ver lo que otros compartieron contigo. '
              'En este teléfono tus datos se conservan. No se puede deshacer.',
            ),
            if (nube.conCorreo) ...[
              const SizedBox(height: 12),
              TextField(
                controller: clave,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Tu contraseña'),
              ),
            ] else ...[
              const SizedBox(height: 8),
              const Text(
                  'Por seguridad te pediremos confirmar tu cuenta de Google.'),
            ],
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    final texto = clave.text;
    clave.dispose();
    if (ok == true) {
      await _hacer(() => _nube.eliminarCuenta(clave: texto),
          exito: 'Tu cuenta y tus datos de la nube se eliminaron');
    }
  }
}
