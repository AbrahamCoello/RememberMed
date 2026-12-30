import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../services/services.dart';
import 'database_provider.dart';
import 'perfil_provider.dart';

/// Cuenta y sincronización con la nube
@immutable
class EstadoNube {
  const EstadoNube({
    required this.disponible,
    this.usuario,
    this.sync = const EstadoSync(),
    this.consentimiento = false,
  });

  /// La app está conectada a un proyecto de Firebase
  final bool disponible;
  final User? usuario;
  final EstadoSync sync;

  /// El usuario aceptó guardar sus datos en la nube
  final bool consentimiento;

  bool get conectado => usuario != null;
  String? get uid => usuario?.uid;

  /// Entró con correo y contraseña (para pedirla al borrar la cuenta)
  bool get conCorreo =>
      usuario?.providerData.any((p) => p.providerId == 'password') ?? false;

  EstadoNube copiar({
    User? usuario,
    bool quitarUsuario = false,
    EstadoSync? sync,
    bool? consentimiento,
  }) =>
      EstadoNube(
        disponible: disponible,
        usuario: quitarUsuario ? null : (usuario ?? this.usuario),
        sync: sync ?? this.sync,
        consentimiento: consentimiento ?? this.consentimiento,
      );
}

class NubeController extends StateNotifier<EstadoNube> {
  NubeController(this.ref)
      : super(EstadoNube(disponible: FirebaseService.disponible)) {
    _arrancar();
  }

  final Ref ref;
  StreamSubscription<User?>? _subAuth;
  SyncService? _sync;
  bool _googleIniciado = false;

  FirebaseAuth get _auth => FirebaseAuth.instance;

  Future<void> _arrancar() async {
    if (!state.disponible) return;
    final servicio = await ref.read(perfilServiceProvider.future);
    final ajustes = await servicio.leerAjustes();
    if (!mounted) return;
    state = state.copiar(consentimiento: ajustes.consentimientoNube);
    _subAuth = _auth.authStateChanges().listen(_alCambiarUsuario);
  }

  Future<void> _alCambiarUsuario(User? usuario) async {
    if (!mounted) return;
    if (usuario?.uid == state.uid && _sync != null) return;
    final anterior = _sync;
    _sync = null;
    await anterior?.detener();
    state = state.copiar(
      usuario: usuario,
      quitarUsuario: usuario == null,
      sync: const EstadoSync(),
    );
    if (usuario == null) return;

    final isar = await ref.read(isarProvider.future);
    final sync = SyncService(
        isar: isar, db: FirebaseFirestore.instance, uid: usuario.uid);
    _sync = sync;
    sync.estado.addListener(() {
      if (mounted && identical(_sync, sync)) {
        state = state.copiar(sync: sync.estado.value);
      }
    });
    try {
      await sync.iniciar();
    } catch (e) {
      debugPrint('☁️ No se pudo iniciar la sincronización: $e');
    }
  }

  Future<void> aceptarConsentimiento(bool acepta) async {
    final servicio = await ref.read(perfilServiceProvider.future);
    final ajustes = await servicio.leerAjustes();
    ajustes.consentimientoNube = acepta;
    ajustes.fechaConsentimiento = acepta ? DateTime.now() : null;
    await servicio.guardarAjustes(ajustes);
    if (mounted) state = state.copiar(consentimiento: acepta);
  }

  Future<GoogleSignInAccount> _cuentaGoogle() async {
    final google = GoogleSignIn.instance;
    if (!_googleIniciado) {
      await google.initialize();
      _googleIniciado = true;
    }
    return google.authenticate();
  }

  Future<void> entrarConGoogle() async {
    final cuenta = await _cuentaGoogle();
    final idToken = cuenta.authentication.idToken;
    await _auth
        .signInWithCredential(GoogleAuthProvider.credential(idToken: idToken));
  }

  Future<void> entrarConCorreo(String correo, String clave) =>
      _auth.signInWithEmailAndPassword(email: correo.trim(), password: clave);

  Future<void> crearCuenta(String correo, String clave) => _auth
      .createUserWithEmailAndPassword(email: correo.trim(), password: clave);

  Future<void> restablecerClave(String correo) =>
      _auth.sendPasswordResetEmail(email: correo.trim());

  /// Cierra la sesión. Los datos quedan en el teléfono y en la nube.
  Future<void> salir() async {
    try {
      await _sync?.subirPendientes().timeout(const Duration(seconds: 10));
    } catch (_) {}
    await _auth.signOut();
    if (_googleIniciado) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {}
    }
  }

  /// Borra la cuenta y sus datos de la nube (en este teléfono se conservan).
  /// Firebase pide haber entrado hace poco: se vuelve a confirmar la identidad.
  Future<void> eliminarCuenta({String? clave}) async {
    final usuario = _auth.currentUser;
    if (usuario == null) return;

    if (state.conCorreo) {
      await usuario.reauthenticateWithCredential(
        EmailAuthProvider.credential(
            email: usuario.email ?? '', password: clave ?? ''),
      );
    } else {
      final cuenta = await _cuentaGoogle();
      await usuario.reauthenticateWithCredential(
        GoogleAuthProvider.credential(idToken: cuenta.authentication.idToken),
      );
    }

    final sync = _sync;
    _sync = null;
    if (sync != null) {
      await sync.borrarDatosDeLaCuenta();
    }
    await usuario.delete();
    if (_googleIniciado) {
      try {
        await GoogleSignIn.instance.signOut();
      } catch (_) {}
    }
    if (mounted) state = state.copiar(consentimiento: false);
  }

  Future<void> sincronizarAhora() async => _sync?.subirPendientes();

  SyncService _sincronizacion() {
    final sync = _sync;
    if (sync == null) throw StateError('Entra con tu cuenta para compartir.');
    return sync;
  }

  Future<String> crearInvitacion(String perfilUuid) =>
      _sincronizacion().crearInvitacion(perfilUuid);

  Future<String> unirse(String codigo) => _sincronizacion().unirse(codigo);

  Future<void> dejarDeCompartir(String perfilUuid) =>
      _sincronizacion().dejarDeCompartir(perfilUuid);

  @override
  void dispose() {
    _subAuth?.cancel();
    _sync?.detener();
    super.dispose();
  }
}

final nubeProvider = StateNotifierProvider<NubeController, EstadoNube>(
    (ref) => NubeController(ref));

/// Explica en español un error de la cuenta o de la nube
String mensajeErrorNube(Object error) {
  if (error is GoogleSignInException) {
    return switch (error.code) {
      GoogleSignInExceptionCode.canceled =>
        'Se canceló el inicio de sesión con Google.',
      GoogleSignInExceptionCode.clientConfigurationError =>
        'Entrar con Google aún no está disponible. Usa correo y contraseña.',
      _ => 'No se pudo entrar con Google (${error.code.name}).',
    };
  }
  if (error is FirebaseAuthException) {
    return switch (error.code) {
      'invalid-email' => 'El correo no es válido.',
      'user-disabled' => 'Esta cuenta está desactivada.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' =>
        'Correo o contraseña incorrectos.',
      'email-already-in-use' =>
        'Ya existe una cuenta con ese correo. Entra con él.',
      'weak-password' => 'La contraseña debe tener al menos 6 caracteres.',
      'operation-not-allowed' ||
      'configuration-not-found' =>
        'Este modo de entrar aún no está activado. Inténtalo más tarde.',
      'network-request-failed' => 'Sin conexión a internet.',
      'too-many-requests' => 'Demasiados intentos. Espera un momento.',
      'requires-recent-login' =>
        'Por seguridad, vuelve a entrar e inténtalo de nuevo.',
      _ => error.message ?? 'Error de la cuenta (${error.code}).',
    };
  }
  if (error is FirebaseException) {
    return switch (error.code) {
      'permission-denied' => 'No tienes permiso para hacer eso.',
      'unavailable' => 'Sin conexión a internet.',
      'not-found' => 'No se encontró. Puede que ya no exista.',
      _ => error.message ?? 'Error de la nube (${error.code}).',
    };
  }
  if (error is StateError) return error.message;
  if (error is TimeoutException) {
    return 'Sin conexión: inténtalo de nuevo más tarde.';
  }
  return '$error';
}
