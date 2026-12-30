import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Arranque de Firebase.
///
/// - Con `android/app/google-services.json` (descargado de la consola de
///   Firebase) se conecta al proyecto real.
/// - Con `--dart-define=FIREBASE_EMULADOR=10.0.2.2` se conecta al emulador local
///   de Firebase (para probar sin proyecto real).
/// - Con `--dart-define=SIN_NUBE=true` no se usa Firebase aunque exista
///   google-services.json (por ejemplo, mientras Authentication no está
///   activado en la consola).
/// - Sin ninguno de los dos, la app funciona igual pero sin cuenta ni nube.
class FirebaseService {
  FirebaseService._();

  static const _hostEmulador = String.fromEnvironment('FIREBASE_EMULADOR');
  static const _sinNube = bool.fromEnvironment('SIN_NUBE');

  static bool _disponible = false;

  /// Hay Firebase configurado y se pudo iniciar
  static bool get disponible => _disponible;

  /// Se está usando el emulador local
  static bool get usaEmulador => _hostEmulador.isNotEmpty;

  static Future<bool> iniciar() async {
    if (_sinNube) {
      debugPrint('☁️ Nube apagada en esta compilación (SIN_NUBE)');
      _disponible = false;
      return false;
    }
    try {
      if (usaEmulador) {
        try {
          await Firebase.initializeApp(
            options: const FirebaseOptions(
              apiKey: 'demo-api-key',
              appId: '1:000000000000:android:0000000000000000',
              messagingSenderId: '000000000000',
              projectId: 'demo-recuerdamed',
            ),
          );
        } on FirebaseException catch (e) {
          // Con google-services.json, Android ya inició Firebase con el
          // proyecto real: se usa ese (el emulador debe arrancar con su id)
          if (e.code != 'duplicate-app') rethrow;
          await Firebase.initializeApp();
        }
        FirebaseFirestore.instance.useFirestoreEmulator(_hostEmulador, 8085);
        await FirebaseAuth.instance.useAuthEmulator(_hostEmulador, 9099);
      } else {
        await Firebase.initializeApp();
      }
      _disponible = true;
    } catch (e) {
      debugPrint(
          '☁️ Firebase no está configurado: la app funciona sin nube ($e)');
      _disponible = false;
    }
    return _disponible;
  }
}
