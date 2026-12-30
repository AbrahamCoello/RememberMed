import 'dart:async';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart' hide Query;
import '../models/models.dart';
import 'dose_service.dart';
import 'perfil_service.dart';
import 'nube_mapeo.dart';
import 'notification_service.dart';

/// Estado de la sincronización, para mostrarlo en pantalla
@immutable
class EstadoSync {
  const EstadoSync({
    this.activa = false,
    this.subiendo = false,
    this.pendientes = 0,
    this.ultima,
    this.error,
  });

  final bool activa;
  final bool subiendo;
  final int pendientes;
  final DateTime? ultima;
  final String? error;

  EstadoSync copiar({
    bool? activa,
    bool? subiendo,
    int? pendientes,
    DateTime? ultima,
    String? error,
    bool quitarError = false,
  }) =>
      EstadoSync(
        activa: activa ?? this.activa,
        subiendo: subiendo ?? this.subiendo,
        pendientes: pendientes ?? this.pendientes,
        ultima: ultima ?? this.ultima,
        error: quitarError ? null : (error ?? this.error),
      );
}

/// Sincroniza la base de datos local con Firestore.
///
/// La base local sigue siendo la principal (la app funciona sin conexión y el
/// isolate de las notificaciones solo usa Isar). Cada cambio local queda
/// marcado como pendiente y se sube en segundo plano; los cambios de otros
/// teléfonos llegan por escuchas de Firestore y se mezclan con la regla de
/// "gana el último cambio", salvo que una dosis tomada u omitida nunca vuelve
/// a pendiente.
///
/// Estructura en Firestore:
///   perfiles/{perfil}                  nombre, emoji, color, propietario, miembros…
///   perfiles/{perfil}/medicamentos/{m}
///   perfiles/{perfil}/dosis/{medicamento_horaOriginal}
///   invitaciones/{codigo}              para compartir un perfil con otra cuenta
class SyncService {
  SyncService({required this.isar, required this.db, required this.uid});

  final Isar isar;
  final FirebaseFirestore db;
  final String uid;

  final estado = ValueNotifier<EstadoSync>(const EstadoSync());

  static const _espera = Duration(seconds: 25);
  static const _tamanoLote = 400;

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _subPerfiles;
  final _subsPorPerfil = <String, List<StreamSubscription<dynamic>>>{};
  final _reintentos = <String, int>{};
  final _vigilancias = <StreamSubscription<void>>[];
  Timer? _temporizadorSubida;
  Timer? _periodico;
  Timer? _temporizadorAvisos;
  bool _subiendo = false;
  bool _otraSubida = false;
  bool _detenido = false;
  bool _medicamentosCambiaron = false;

  /// La cuenta ya se revisó en la nube; hasta entonces no se sube nada
  bool _cuentaLista = false;
  int _reintentosPerfiles = 0;
  final _resueltasDesdeFuera = <String>{};

  /// Las mezclas con lo que llega de la nube se hacen de una en una
  Future<void> _cola = Future.value();

  CollectionReference<Map<String, dynamic>> get _perfiles =>
      db.collection('perfiles');

  // ---------------------------------------------------------------------------
  // Ciclo de vida
  // ---------------------------------------------------------------------------

  Future<void> iniciar() async {
    _detenido = false;
    estado.value = estado.value.copiar(activa: true, quitarError: true);
    try {
      await _prepararCuenta();
    } catch (e) {
      // Sin conexión o la nube no responde: se reintenta en cada subida
      debugPrint('☁️ No se pudo revisar la cuenta en la nube: $e');
    }
    _escucharPerfiles();
    _vigilancias.addAll([
      isar.dosis.watchLazy().listen((_) => programarSubida()),
      isar.medicamentos.watchLazy().listen((_) => programarSubida()),
      isar.perfiles.watchLazy().listen((_) => programarSubida()),
      isar.eliminaciones.watchLazy().listen((_) => programarSubida()),
    ]);
    _periodico = Timer.periodic(
      const Duration(minutes: 2),
      (_) => programarSubida(inmediata: true),
    );
    programarSubida(inmediata: true);
  }

  Future<void> detener() async {
    _detenido = true;
    _temporizadorSubida?.cancel();
    _periodico?.cancel();
    _temporizadorAvisos?.cancel();
    await _subPerfiles?.cancel();
    for (final subs in _subsPorPerfil.values) {
      for (final s in subs) {
        await s.cancel();
      }
    }
    _subsPorPerfil.clear();
    for (final v in _vigilancias) {
      await v.cancel();
    }
    _vigilancias.clear();
    estado.value = const EstadoSync();
  }

  Future<Ajustes> _ajustes() async => await isar.ajustes.get(0) ?? Ajustes();

  /// Revisa la cuenta en la nube una vez por sesión, antes de subir nada.
  ///
  /// Primera vez con esta cuenta en este teléfono: si la cuenta ya tenía un
  /// perfil "yo" en la nube (otro teléfono), se usa ese; y se sube todo lo local.
  /// Las demás veces, vuelve a subir los perfiles propios que falten en la nube.
  /// Lanza el error si la nube no responde o no da acceso.
  Future<void> _prepararCuenta() async {
    final ajustes = await _ajustes();
    // Del servidor, no de la caché: hay que saber qué hay de verdad en la nube
    final remotos = await _perfiles
        .where('miembros', arrayContains: uid)
        .get(const GetOptions(source: Source.server))
        .timeout(_espera);

    if (ajustes.uidNube == uid) {
      await _repararPerfilesFaltantes({for (final d in remotos.docs) d.id});
      _cuentaLista = true;
      return;
    }

    // Antes se usó otra cuenta en este teléfono: sus datos ya están en su
    // nube, así que se quitan de aquí para no mezclarlos con los de esta cuenta
    if (ajustes.uidNube != null) {
      await _quitarDatosDeOtraCuenta();
      await PerfilService(isar).asegurarPrincipal();
    }

    final principalRemoto = remotos.docs
        .where((d) =>
            d.data()['principalDe'] == uid && d.data()['borrado'] != true)
        .firstOrNull;
    final principalLocal =
        await isar.perfiles.filter().esPrincipalEqualTo(true).findFirst();
    if (principalRemoto != null &&
        principalLocal != null &&
        principalLocal.uuid != principalRemoto.id) {
      await _fusionarPrincipal(
          principalLocal, principalRemoto.id, principalRemoto.data());
    }

    await _marcarTodoParaSubir();
    ajustes.uidNube = uid;
    await isar.writeTxn(() => isar.ajustes.put(ajustes..id = 0));
    _cuentaLista = true;
  }

  /// Borra de este teléfono lo que vino de la nube de otra cuenta (lo que nunca
  /// se subió se queda y pasará a la cuenta nueva)
  Future<void> _quitarDatosDeOtraCuenta() async {
    final perfiles =
        await isar.perfiles.filter().propietarioUidIsNotNull().findAll();
    for (final p in perfiles) {
      final medicamentos =
          await isar.medicamentos.filter().perfilUuidEqualTo(p.uuid).findAll();
      final uuids = medicamentos.map((m) => m.uuid).toList();
      final dosis = uuids.isEmpty
          ? <Dosis>[]
          : await isar.dosis
              .filter()
              .anyOf(uuids, (q, u) => q.medicamentoUuidEqualTo(u))
              .findAll();
      await isar.writeTxn(() async {
        await isar.dosis.deleteAll(dosis.map((d) => d.id).toList());
        await isar.medicamentos
            .deleteAll(medicamentos.map((m) => m.id).toList());
        await isar.perfiles.delete(p.id);
      });
      for (final d in dosis) {
        if (d.estaActiva) {
          await NotificationService().cancelarAvisosDosis(d.uuid);
        }
      }
    }
    await isar.writeTxn(() => isar.eliminaciones.clear());
    final ajustes = await _ajustes();
    ajustes.perfilActivoUuid = null;
    await isar.writeTxn(() => isar.ajustes.put(ajustes..id = 0));
    _medicamentosCambiaron = true;
    _programarAvisos();
  }

  /// Los medicamentos del "yo" de este teléfono pasan al "yo" de la cuenta
  Future<void> _fusionarPrincipal(Perfil local, String uuidRemoto,
      Map<String, dynamic> datosRemotos) async {
    final ahora = DateTime.now();
    final medicamentos = await isar.medicamentos
        .filter()
        .perfilUuidEqualTo(local.uuid)
        .findAll();
    final dosis = medicamentos.isEmpty
        ? <Dosis>[]
        : await isar.dosis
            .filter()
            .anyOf(medicamentos.map((m) => m.uuid),
                (q, u) => q.medicamentoUuidEqualTo(u))
            .findAll();
    final existente =
        await isar.perfiles.filter().uuidEqualTo(uuidRemoto).findFirst();
    final remoto = existente ?? (Perfil()..uuid = uuidRemoto);
    remoto.fechaCreacion = DateTime.now();
    aplicarMapaAPerfil(remoto, datosRemotos, uid);
    final ajustes = await _ajustes();

    await isar.writeTxn(() async {
      for (final m in medicamentos) {
        m.perfilUuid = uuidRemoto;
        m.marcarCambio(ahora);
      }
      for (final d in dosis) {
        d.marcarCambio(ahora);
      }
      await isar.medicamentos.putAll(medicamentos);
      await isar.dosis.putAll(dosis);
      await isar.perfiles.delete(local.id);
      await isar.perfiles.put(remoto);
      if (ajustes.perfilActivoUuid == local.uuid) {
        ajustes.perfilActivoUuid = uuidRemoto;
        await isar.ajustes.put(ajustes..id = 0);
      }
    });
  }

  Future<void> _marcarTodoParaSubir() async {
    final ahora = DateTime.now();
    await isar.writeTxn(() async {
      final perfiles = await isar.perfiles.where().findAll();
      for (final p in perfiles) {
        p.actualizado ??= p.fechaCreacion;
        p.pendienteSubir = true;
      }
      await isar.perfiles.putAll(perfiles);

      final medicamentos = await isar.medicamentos.where().findAll();
      for (final m in medicamentos) {
        m.actualizado ??= m.fechaModificacion ?? m.fechaCreacion;
        m.pendienteSubir = true;
      }
      await isar.medicamentos.putAll(medicamentos);

      final dosis = await isar.dosis.where().findAll();
      for (final d in dosis) {
        d.actualizado ??= d.fechaHoraTomada ?? d.fechaCreacion;
        d.pendienteSubir = true;
      }
      await isar.dosis.putAll(dosis);
    });
    debugPrint('☁️ Todo marcado para subir ($ahora)');
  }

  /// Perfiles propios que este teléfono da por subidos pero no están en la nube
  /// (por ejemplo, la nube rechazó la subida antes de publicar las reglas): se
  /// vuelven a subir con sus medicamentos y dosis
  Future<void> _repararPerfilesFaltantes(Set<String> enLaNube) async {
    final propios =
        await isar.perfiles.filter().propietarioUidEqualTo(uid).findAll();
    final faltan = propios.where((p) => !enLaNube.contains(p.uuid)).toList();
    if (faltan.isEmpty) return;
    debugPrint('☁️ ${faltan.length} perfiles propios no están en la nube: '
        'se vuelven a subir');
    await isar.writeTxn(() async {
      for (final p in faltan) {
        p.actualizado ??= p.fechaCreacion;
        p.pendienteSubir = true;
        final medicamentos =
            await isar.medicamentos.filter().perfilUuidEqualTo(p.uuid).findAll();
        for (final m in medicamentos) {
          m.actualizado ??= m.fechaModificacion ?? m.fechaCreacion;
          m.pendienteSubir = true;
        }
        await isar.medicamentos.putAll(medicamentos);
        if (medicamentos.isEmpty) continue;
        final dosis = await isar.dosis
            .filter()
            .anyOf(medicamentos.map((m) => m.uuid),
                (q, u) => q.medicamentoUuidEqualTo(u))
            .findAll();
        for (final d in dosis) {
          d.actualizado ??= d.fechaHoraTomada ?? d.fechaCreacion;
          d.pendienteSubir = true;
        }
        await isar.dosis.putAll(dosis);
      }
      await isar.perfiles.putAll(faltan);
    });
  }

  // ---------------------------------------------------------------------------
  // Subida
  // ---------------------------------------------------------------------------

  void programarSubida({bool inmediata = false}) {
    if (_detenido) return;
    _temporizadorSubida?.cancel();
    _temporizadorSubida = Timer(
      inmediata ? Duration.zero : const Duration(seconds: 3),
      () => unawaited(subirPendientes()),
    );
  }

  Future<void> subirPendientes() async {
    if (_detenido) return;
    if (_subiendo) {
      _otraSubida = true;
      return;
    }
    _subiendo = true;
    estado.value = estado.value.copiar(subiendo: true);
    try {
      if (!_cuentaLista) await _prepararCuenta();
      await _subirPerfiles();
      await _subirEliminaciones();
      await _subirMedicamentos();
      await _subirDosis();
      estado.value =
          estado.value.copiar(ultima: DateTime.now(), quitarError: true);
    } on TimeoutException {
      estado.value =
          estado.value.copiar(error: 'Sin conexión: se subirá más tarde');
    } on FirebaseException catch (e) {
      debugPrint('☁️ Error subiendo cambios: $e');
      estado.value = estado.value.copiar(
        error: switch (e.code) {
          'permission-denied' =>
            'La nube no aceptó los cambios (sin permiso). Se reintentará.',
          'unavailable' => 'Sin conexión: se subirá más tarde',
          _ => 'No se pudo guardar en la nube (${e.code}). Se reintentará.',
        },
      );
    } catch (e) {
      debugPrint('☁️ Error subiendo cambios: $e');
      estado.value = estado.value.copiar(error: '$e');
    } finally {
      _subiendo = false;
      final pendientes = await contarPendientes();
      estado.value =
          estado.value.copiar(subiendo: false, pendientes: pendientes);
      if (_otraSubida) {
        _otraSubida = false;
        programarSubida();
      }
    }
  }

  Future<int> contarPendientes() async =>
      await isar.perfiles.filter().pendienteSubirEqualTo(true).count() +
      await isar.medicamentos.filter().pendienteSubirEqualTo(true).count() +
      await isar.dosis.filter().pendienteSubirEqualTo(true).count() +
      await isar.eliminaciones.count();

  Future<void> _subirPerfiles() async {
    final pendientes =
        await isar.perfiles.filter().pendienteSubirEqualTo(true).findAll();
    for (final p in pendientes) {
      final ref = _perfiles.doc(p.uuid);
      final datos = {
        ...perfilAMapa(p),
        'modificado': FieldValue.serverTimestamp()
      };
      final propio = p.propietarioUid == null || p.propietarioUid == uid;
      try {
        if (propio) {
          // Crear; si ya existe (otro teléfono de esta cuenta lo subió),
          // actualizar. Un perfil propio que falta en la nube se vuelve a crear.
          await db.runTransaction((tx) async {
            final actual = await tx.get(ref);
            if (actual.exists) {
              tx.update(ref, datos);
            } else {
              tx.set(ref, {
                ...datos,
                'propietario': uid,
                'miembros': [uid],
                'principalDe': p.esPrincipal ? uid : null,
              });
            }
          }).timeout(_espera);
        } else {
          await ref.update(datos).timeout(_espera);
        }
      } on FirebaseException catch (e) {
        // Un perfil compartido que ya no existe o al que ya no hay acceso lo
        // arreglará la escucha de perfiles. En uno propio, el rechazo es de la
        // nube (por ejemplo, reglas sin publicar): queda pendiente y no se
        // sube nada de su contenido hasta que la nube lo acepte.
        if (propio || (e.code != 'not-found' && e.code != 'permission-denied')) {
          rethrow;
        }
      }
      await isar.writeTxn(() async {
        final actual = await isar.perfiles.get(p.id);
        if (actual == null) return;
        if (actual.actualizado == p.actualizado) actual.pendienteSubir = false;
        if (actual.propietarioUid == null) {
          actual.propietarioUid = uid;
          actual.miembros = [uid];
          if (actual.esPrincipal) actual.principalDe = uid;
        }
        await isar.perfiles.put(actual);
      });
    }
  }

  /// Perfiles que ya existen en la nube (sus medicamentos y dosis se pueden subir)
  Future<Set<String>> _perfilesEnLaNube() async => {
        for (final p in await isar.perfiles.where().findAll())
          if (p.propietarioUid != null) p.uuid,
      };

  Future<void> _subirMedicamentos() async {
    final pendientes =
        await isar.medicamentos.filter().pendienteSubirEqualTo(true).findAll();
    if (pendientes.isEmpty) return;
    final enLaNube = await _perfilesEnLaNube();
    final subibles = pendientes
        .where((m) => m.perfilUuid != null && enLaNube.contains(m.perfilUuid))
        .toList();

    for (var i = 0; i < subibles.length; i += _tamanoLote) {
      final lote = subibles.sublist(i, min(i + _tamanoLote, subibles.length));
      final rechazados = await _escribir([
        for (final m in lote)
          (
            _perfiles.doc(m.perfilUuid).collection('medicamentos').doc(m.uuid),
            {
              ...medicamentoAMapa(m),
              'modificado': FieldValue.serverTimestamp()
            },
          ),
      ]);
      await isar.writeTxn(() async {
        for (var j = 0; j < lote.length; j++) {
          final actual = await isar.medicamentos.get(lote[j].id);
          if (actual == null) continue;
          if (actual.actualizado == lote[j].actualizado ||
              rechazados.contains(j)) {
            actual.pendienteSubir = false;
            await isar.medicamentos.put(actual);
          }
        }
      });
    }
  }

  Future<void> _subirDosis() async {
    final pendientes =
        await isar.dosis.filter().pendienteSubirEqualTo(true).findAll();
    if (pendientes.isEmpty) return;
    final enLaNube = await _perfilesEnLaNube();
    final perfilDe = {
      for (final m in await isar.medicamentos.where().findAll())
        m.uuid: m.perfilUuid,
    };
    final subibles = pendientes.where((d) {
      final perfil = perfilDe[d.medicamentoUuid];
      return perfil != null && enLaNube.contains(perfil);
    }).toList();

    for (var i = 0; i < subibles.length; i += _tamanoLote) {
      final lote = subibles.sublist(i, min(i + _tamanoLote, subibles.length));
      final rechazados = await _escribir([
        for (final d in lote)
          (
            _perfiles
                .doc(perfilDe[d.medicamentoUuid])
                .collection('dosis')
                .doc(d.idNube),
            {...dosisAMapa(d), 'modificado': FieldValue.serverTimestamp()},
          ),
      ]);
      await isar.writeTxn(() async {
        for (var j = 0; j < lote.length; j++) {
          final actual = await isar.dosis.get(lote[j].id);
          if (actual == null) continue;
          // Rechazada por las reglas: en la nube ya está tomada u omitida y
          // llegará por la escucha
          if (actual.actualizado == lote[j].actualizado ||
              rechazados.contains(j)) {
            actual.pendienteSubir = false;
            await isar.dosis.put(actual);
          }
        }
      });
    }
  }

  /// Escribe en lote; si las reglas rechazan el lote, prueba uno a uno.
  /// Devuelve las posiciones que las reglas rechazaron.
  Future<Set<int>> _escribir(
      List<(DocumentReference<Map<String, dynamic>>, Map<String, dynamic>)>
          ops) async {
    if (ops.isEmpty) return {};
    final lote = db.batch();
    for (final (ref, datos) in ops) {
      lote.set(ref, datos, SetOptions(merge: true));
    }
    try {
      await lote.commit().timeout(_espera);
      return {};
    } on FirebaseException catch (e) {
      if (e.code != 'permission-denied') rethrow;
    }
    final rechazados = <int>{};
    for (var i = 0; i < ops.length; i++) {
      try {
        await ops[i]
            .$1
            .set(ops[i].$2, SetOptions(merge: true))
            .timeout(_espera);
      } on FirebaseException catch (e) {
        if (e.code != 'permission-denied') rethrow;
        rechazados.add(i);
      }
    }
    return rechazados;
  }

  Future<void> _subirEliminaciones() async {
    final lista = await isar.eliminaciones.where().findAll();
    if (lista.isEmpty) return;
    final enLaNube = await _perfilesEnLaNube();
    final hechas = <int>[];

    for (final e in lista) {
      try {
        switch (e.coleccion) {
          case 'perfiles':
            if (e.salir) {
              await _perfiles.doc(e.docId).update({
                'miembros': FieldValue.arrayRemove([uid]),
              }).timeout(_espera);
            } else {
              await _borrarPerfilEnNube(e.docId);
            }
          case 'medicamentos':
            // Sigue en ese perfil (se borró y se volvió a crear): no borrar
            final sigue = await isar.medicamentos
                .filter()
                .uuidEqualTo(e.docId)
                .findFirst();
            if ((sigue == null || sigue.perfilUuid != e.perfilUuid) &&
                enLaNube.contains(e.perfilUuid)) {
              await _marcarBorrado(_perfiles
                  .doc(e.perfilUuid)
                  .collection('medicamentos')
                  .doc(e.docId));
            }
          case 'dosis':
            if (enLaNube.contains(e.perfilUuid) &&
                !await _dosisSigueEnPerfil(e.docId, e.perfilUuid)) {
              await _marcarBorrado(
                  _perfiles.doc(e.perfilUuid).collection('dosis').doc(e.docId));
            }
        }
        hechas.add(e.id);
      } on FirebaseException catch (error) {
        if (error.code == 'not-found' || error.code == 'permission-denied') {
          hechas.add(e.id); // Ya no existe o no hay acceso: nada que borrar
        } else {
          rethrow;
        }
      }
    }
    await isar.writeTxn(() => isar.eliminaciones.deleteAll(hechas));
  }

  /// La dosis existe aquí y su medicamento sigue en ese perfil (por ejemplo,
  /// se regeneró al editar el medicamento): no hay que borrarla en la nube
  Future<bool> _dosisSigueEnPerfil(String idNube, String perfilUuid) async {
    final separador = idNube.lastIndexOf('_');
    if (separador < 0) return false;
    final medicamentoUuid = idNube.substring(0, separador);
    final medicamento = await isar.medicamentos
        .filter()
        .uuidEqualTo(medicamentoUuid)
        .findFirst();
    if (medicamento?.perfilUuid != perfilUuid) return false;
    final ms = int.tryParse(idNube.substring(separador + 1));
    final locales = await isar.dosis
        .filter()
        .medicamentoUuidEqualTo(medicamentoUuid)
        .findAll();
    return locales.any((d) => d.horaOriginal.millisecondsSinceEpoch == ms);
  }

  Future<void> _marcarBorrado(DocumentReference<Map<String, dynamic>> ref) =>
      ref.set({
        'borrado': true,
        'actualizado': DateTime.now().millisecondsSinceEpoch,
        'modificado': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true)).timeout(_espera);

  /// Borra un perfil propio con todo su contenido (solo el dueño)
  Future<void> _borrarPerfilEnNube(String perfilUuid) async {
    final ref = _perfiles.doc(perfilUuid);
    for (final sub in ['dosis', 'medicamentos']) {
      while (true) {
        final docs =
            await ref.collection(sub).limit(_tamanoLote).get().timeout(_espera);
        if (docs.docs.isEmpty) break;
        final lote = db.batch();
        for (final d in docs.docs) {
          lote.delete(d.reference);
        }
        await lote.commit().timeout(_espera);
      }
    }
    await ref.delete().timeout(_espera);
  }

  // ---------------------------------------------------------------------------
  // Bajada
  // ---------------------------------------------------------------------------

  void _escucharPerfiles() {
    _subPerfiles = _perfiles
        .where('miembros', arrayContains: uid)
        .snapshots()
        .listen(
      (s) {
        _reintentosPerfiles = 0;
        _encolar(() => _alCambiarPerfiles(s));
      },
      onError: (Object e) {
        // La escucha se corta con el error (sin conexión al empezar, reglas
        // aún sin publicar…): se vuelve a abrir con espera creciente
        debugPrint('☁️ Error escuchando perfiles: $e');
        if (_detenido) return;
        final intento = ++_reintentosPerfiles;
        Timer(Duration(seconds: min(300, 5 * intento * intento)), () {
          if (_detenido) return;
          unawaited(_subPerfiles?.cancel());
          _escucharPerfiles();
        });
      },
    );
  }

  void _encolar(Future<void> Function() tarea) {
    _cola = _cola.then((_) => tarea()).catchError((Object e) {
      debugPrint('☁️ Error aplicando cambios de la nube: $e');
    });
  }

  Future<void> _alCambiarPerfiles(
      QuerySnapshot<Map<String, dynamic>> snap) async {
    for (final cambio in snap.docChanges) {
      final doc = cambio.doc;
      final datos = doc.data();
      if (cambio.type == DocumentChangeType.removed ||
          datos == null ||
          datos['borrado'] == true) {
        // Se borró o dejaron de compartirlo con esta cuenta
        await _dejarDeEscuchar(doc.id);
        await _quitarPerfilLocal(doc.id);
        continue;
      }
      // Se aplica aunque tenga escrituras propias sin confirmar (por ejemplo,
      // al unirse con un código): Firestore no vuelve a avisar al confirmarlas
      await _aplicarPerfil(doc.id, datos);
      _escucharContenido(doc.id);
    }
  }

  Future<void> _aplicarPerfil(String uuid, Map<String, dynamic> datos) async {
    // Otro teléfono de esta cuenta creó el "yo" en la nube mientras este estaba
    // sin conexión: se unen
    if (datos['principalDe'] == uid &&
        await isar.perfiles.filter().uuidEqualTo(uuid).findFirst() == null) {
      final principalLocal =
          await isar.perfiles.filter().esPrincipalEqualTo(true).findFirst();
      if (principalLocal != null && principalLocal.propietarioUid == null) {
        await _fusionarPrincipal(principalLocal, uuid, datos);
        return;
      }
    }

    // Se decide y se escribe en la misma transacción: si se leyera antes, una
    // subida que termina entre medias quedaría deshecha (el perfil volvería a
    // "pendiente" y se subiría una y otra vez)
    await isar.writeTxn(() async {
      final local = await isar.perfiles.filter().uuidEqualTo(uuid).findFirst();
      if (local != null &&
          !ganaRemoto(
            localPendiente: local.pendienteSubir,
            localActualizado: local.actualizado,
            remotoActualizado: datos['actualizado'],
          )) {
        // Gana lo local, pero los miembros siempre vienen de la nube
        final miembros =
            List<String>.from((datos['miembros'] as List?) ?? const []);
        final propietario = datos['propietario'] as String?;
        if (listEquals(local.miembros, miembros) &&
            local.propietarioUid == propietario) {
          return;
        }
        local.miembros = miembros;
        local.propietarioUid = propietario;
        await isar.perfiles.put(local);
        return;
      }

      final perfil = local ??
          (Perfil()
            ..uuid = uuid
            ..fechaCreacion = DateTime.now());
      aplicarMapaAPerfil(perfil, datos, uid);
      await isar.perfiles.put(perfil);
    });
  }

  Future<void> _quitarPerfilLocal(String uuid) async {
    final perfil = await isar.perfiles.filter().uuidEqualTo(uuid).findFirst();
    if (perfil == null ||
        (perfil.esPrincipal && perfil.propietarioUid == uid)) {
      return;
    }
    final medicamentos =
        await isar.medicamentos.filter().perfilUuidEqualTo(uuid).findAll();
    final uuids = medicamentos.map((m) => m.uuid).toList();
    final dosis = uuids.isEmpty
        ? <Dosis>[]
        : await isar.dosis
            .filter()
            .anyOf(uuids, (q, u) => q.medicamentoUuidEqualTo(u))
            .findAll();
    await isar.writeTxn(() async {
      await isar.dosis.deleteAll(dosis.map((d) => d.id).toList());
      await isar.medicamentos.deleteAll(medicamentos.map((m) => m.id).toList());
      await isar.perfiles.delete(perfil.id);
    });
    for (final d in dosis) {
      if (d.estaActiva) await NotificationService().cancelarAvisosDosis(d.uuid);
    }
    _medicamentosCambiaron = true;
    _programarAvisos();
  }

  void _escucharContenido(String perfilUuid) {
    if (_subsPorPerfil.containsKey(perfilUuid)) return;
    _subsPorPerfil[perfilUuid] = [];
    unawaited(() async {
      final perfil =
          await isar.perfiles.filter().uuidEqualTo(perfilUuid).findFirst();
      if (_detenido) return;
      Query<Map<String, dynamic>> consulta(String sub, DateTime? marca) {
        final col = _perfiles.doc(perfilUuid).collection(sub);
        return marca == null
            ? col
            : col.where('modificado', isGreaterThan: Timestamp.fromDate(marca));
      }

      _subsPorPerfil[perfilUuid]?.addAll([
        consulta('medicamentos', perfil?.marcaMedicamentos).snapshots().listen(
              (s) => _encolar(() => _aplicarMedicamentos(perfilUuid, s)),
              onError: (Object e) =>
                  _alFallarEscucha(perfilUuid, 'medicamentos', e),
            ),
        consulta('dosis', perfil?.marcaDosis).snapshots().listen(
              (s) => _encolar(() => _aplicarDosis(perfilUuid, s)),
              onError: (Object e) => _alFallarEscucha(perfilUuid, 'dosis', e),
            ),
      ]);
    }());
  }

  /// Una escucha se cortó (por ejemplo, el permiso aún no estaba listo justo
  /// después de unirse a un perfil): se vuelve a intentar con espera creciente
  void _alFallarEscucha(String perfilUuid, String que, Object error) {
    debugPrint('☁️ Error escuchando $que de $perfilUuid: $error');
    if (_detenido) return;
    final intento = (_reintentos[perfilUuid] ?? 0) + 1;
    _reintentos[perfilUuid] = intento;
    if (intento > 6) return;
    unawaited(_dejarDeEscuchar(perfilUuid).then((_) {
      Timer(Duration(seconds: 3 * intento * intento), () {
        if (!_detenido) _escucharContenido(perfilUuid);
      });
    }));
  }

  Future<void> _dejarDeEscuchar(String perfilUuid) async {
    for (final s in _subsPorPerfil.remove(perfilUuid) ?? const []) {
      await s.cancel();
    }
  }

  DateTime? _marcaMaxima(
      Iterable<DocumentChange<Map<String, dynamic>>> cambios) {
    DateTime? maxima;
    for (final c in cambios) {
      final marca = (c.doc.data()?['modificado'] as Timestamp?)?.toDate();
      if (marca != null && (maxima == null || marca.isAfter(maxima))) {
        maxima = marca;
      }
    }
    return maxima;
  }

  Future<void> _guardarMarca(String perfilUuid,
      {DateTime? medicamentos, DateTime? dosis}) async {
    if (medicamentos == null && dosis == null) return;
    await isar.writeTxn(() async {
      final perfil =
          await isar.perfiles.filter().uuidEqualTo(perfilUuid).findFirst();
      if (perfil == null) return;
      if (medicamentos != null) perfil.marcaMedicamentos = medicamentos;
      if (dosis != null) perfil.marcaDosis = dosis;
      await isar.perfiles.put(perfil);
    });
  }

  Future<void> _aplicarMedicamentos(
      String perfilUuid, QuerySnapshot<Map<String, dynamic>> snap) async {
    final cambios = snap.docChanges
        .where((c) =>
            c.type != DocumentChangeType.removed &&
            !c.doc.metadata.hasPendingWrites)
        .toList();
    if (cambios.isEmpty) return;
    var hubo = false;

    final borrados = <Medicamento>[];
    await isar.writeTxn(() async {
      for (final c in cambios) {
        final datos = c.doc.data();
        if (datos == null) continue;
        final local =
            await isar.medicamentos.filter().uuidEqualTo(c.doc.id).findFirst();
        final gana = local == null ||
            ganaRemoto(
              localPendiente: local.pendienteSubir,
              localActualizado: local.actualizado,
              remotoActualizado: datos['actualizado'],
            );
        if (!gana) continue;
        if (datos['borrado'] == true) {
          // Solo si sigue en este perfil (pudo moverse a otra persona)
          if (local != null && local.perfilUuid == perfilUuid) {
            borrados.add(local);
            await isar.medicamentos.delete(local.id);
            hubo = true;
          }
          continue;
        }
        await isar.medicamentos.put(
            medicamentoDeMapa({...datos, 'uuid': c.doc.id}, existente: local));
        hubo = true;
      }
    });

    for (final m in borrados) {
      final dosis =
          await isar.dosis.filter().medicamentoUuidEqualTo(m.uuid).findAll();
      await isar.writeTxn(
          () => isar.dosis.deleteAll(dosis.map((d) => d.id).toList()));
      for (final d in dosis) {
        if (d.estaActiva) {
          await NotificationService().cancelarAvisosDosis(d.uuid);
        }
      }
    }

    await _guardarMarca(perfilUuid, medicamentos: _marcaMaxima(cambios));
    if (hubo) {
      _medicamentosCambiaron = true;
      _programarAvisos();
    }
  }

  Future<void> _aplicarDosis(
      String perfilUuid, QuerySnapshot<Map<String, dynamic>> snap) async {
    final cambios = snap.docChanges
        .where((c) =>
            c.type != DocumentChangeType.removed &&
            !c.doc.metadata.hasPendingWrites)
        .toList();
    if (cambios.isEmpty) return;

    // Agrupar por medicamento para leer sus dosis locales una sola vez
    final porMedicamento = <String, List<Map<String, dynamic>>>{};
    for (final c in cambios) {
      final datos = c.doc.data();
      final medicamento = datos?['medicamentoUuid'] as String? ??
          (c.doc.id.contains('_')
              ? c.doc.id.substring(0, c.doc.id.lastIndexOf('_'))
              : null);
      if (datos == null || medicamento == null) continue;
      porMedicamento
          .putIfAbsent(medicamento, () => [])
          .add({...datos, '_id': c.doc.id});
    }

    var hubo = false;
    for (final MapEntry(key: medicamentoUuid, value: lista)
        in porMedicamento.entries) {
      final medicamento = await isar.medicamentos
          .filter()
          .uuidEqualTo(medicamentoUuid)
          .findFirst();
      final locales = await isar.dosis
          .filter()
          .medicamentoUuidEqualTo(medicamentoUuid)
          .findAll();
      final porId = {for (final d in locales) d.idNube: d};
      final porUuid = {for (final d in locales) d.uuid: d};

      await isar.writeTxn(() async {
        for (final datos in lista) {
          final id = datos.remove('_id') as String;
          final local = porId[id] ?? porUuid[datos['uuid']];

          if (datos['borrado'] == true) {
            final esDeEstePerfil =
                medicamento == null || medicamento.perfilUuid == perfilUuid;
            // También las ya tomadas: se borra el medicamento con su historial
            if (local != null &&
                esDeEstePerfil &&
                ganaRemoto(
                  localPendiente: local.pendienteSubir,
                  localActualizado: local.actualizado,
                  remotoActualizado: datos['actualizado'],
                )) {
              await isar.dosis.delete(local.id);
              _resueltasDesdeFuera.add(local.uuid);
              hubo = true;
            }
            continue;
          }
          // Documento incompleto (sin hora): no se puede ubicar la dosis
          if (datos['medicamentoUuid'] == null ||
              datos['horaOriginal'] == null) {
            continue;
          }

          if (local == null) {
            final nueva = dosisDeMapa(datos);
            if (nueva.uuid.isEmpty) nueva.uuid = id;
            await isar.dosis.put(nueva);
            hubo = true;
          } else if (ganaDosisRemota(local, datos)) {
            final estabaActiva = local.estaActiva;
            dosisDeMapa(datos, existente: local);
            await isar.dosis.put(local);
            if (estabaActiva && !local.estaActiva) {
              _resueltasDesdeFuera.add(local.uuid);
            }
            hubo = true;
          } else if (!local.estaActiva && !local.pendienteSubir) {
            // Aquí está tomada/omitida y en la nube no: volver a subirla
            local.pendienteSubir = true;
            await isar.dosis.put(local);
          }
        }
      });
    }

    await _guardarMarca(perfilUuid, dosis: _marcaMaxima(cambios));
    if (hubo) _programarAvisos();
  }

  /// Tras aplicar cambios de la nube: quitar avisos de dosis que otro teléfono
  /// resolvió, generar las dosis de medicamentos nuevos y reprogramar avisos
  void _programarAvisos() {
    _temporizadorAvisos?.cancel();
    _temporizadorAvisos = Timer(const Duration(milliseconds: 1500), () async {
      if (_detenido) return;
      final resueltas = _resueltasDesdeFuera.toList();
      _resueltasDesdeFuera.clear();
      final notificaciones = NotificationService();
      for (final uuid in resueltas) {
        await notificaciones.cancelarAvisosDosis(uuid);
      }
      final servicio = DoseService(isar);
      if (_medicamentosCambiaron) {
        _medicamentosCambiaron = false;
        await servicio.actualizarTodo();
      } else {
        await servicio.sincronizarAvisos();
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Compartir
  // ---------------------------------------------------------------------------

  static const _letras = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// Crea un código de 6 letras, válido 48 horas, para que otra cuenta pueda
  /// ver y editar este perfil
  Future<String> crearInvitacion(String perfilUuid) async {
    await subirPendientes();
    final perfil =
        await isar.perfiles.filter().uuidEqualTo(perfilUuid).findFirst();
    if (perfil == null || perfil.propietarioUid == null) {
      throw StateError('Este perfil aún no se ha guardado en la nube. '
          'Revisa tu conexión e inténtalo de nuevo.');
    }
    final aleatorio = Random.secure();
    final codigo =
        List.generate(6, (_) => _letras[aleatorio.nextInt(_letras.length)])
            .join();
    await db.collection('invitaciones').doc(codigo).set({
      'perfilUuid': perfilUuid,
      'nombre': perfil.nombre,
      'emoji': perfil.emoji,
      'creador': uid,
      'expira':
          Timestamp.fromDate(DateTime.now().add(const Duration(hours: 48))),
    }).timeout(_espera);
    return codigo;
  }

  /// Se une a un perfil con un código. Devuelve el nombre de la persona.
  Future<String> unirse(String codigo) async {
    final limpio = codigo.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
    if (limpio.length != 6) {
      throw StateError('El código tiene 6 letras o números.');
    }
    final invitacion =
        await db.collection('invitaciones').doc(limpio).get().timeout(_espera);
    final datos = invitacion.data();
    if (datos == null) {
      throw StateError('Ese código no existe. Revisa que esté bien escrito.');
    }
    final expira = (datos['expira'] as Timestamp?)?.toDate();
    if (expira == null || expira.isBefore(DateTime.now())) {
      throw StateError('El código ya caducó. Pide uno nuevo.');
    }
    await _perfiles.doc(datos['perfilUuid'] as String).update({
      'miembros': FieldValue.arrayUnion([uid]),
      'invitacion': limpio,
    }).timeout(_espera);
    return (datos['nombre'] as String?) ?? 'la persona';
  }

  /// El dueño deja de compartir el perfil con las demás cuentas
  Future<void> dejarDeCompartir(String perfilUuid) async {
    await _perfiles.doc(perfilUuid).update({
      'miembros': [uid]
    }).timeout(_espera);
  }

  // ---------------------------------------------------------------------------
  // Borrar la cuenta
  // ---------------------------------------------------------------------------

  /// Borra de la nube los perfiles propios y sale de los compartidos. Los datos
  /// de este teléfono se conservan.
  Future<void> borrarDatosDeLaCuenta() async {
    await detener();
    final remotos = await _perfiles
        .where('miembros', arrayContains: uid)
        .get()
        .timeout(_espera);
    for (final doc in remotos.docs) {
      if (doc.data()['propietario'] == uid) {
        await _borrarPerfilEnNube(doc.id);
      } else {
        await doc.reference.update({
          'miembros': FieldValue.arrayRemove([uid]),
        }).timeout(_espera);
      }
    }
    await isar.writeTxn(() async {
      final perfiles = await isar.perfiles.where().findAll();
      for (final p in perfiles) {
        p.propietarioUid = null;
        p.miembros = [];
        p.principalDe = null;
        p.marcaDosis = null;
        p.marcaMedicamentos = null;
      }
      await isar.perfiles.putAll(perfiles);
      await isar.eliminaciones.clear();
      final ajustes = await isar.ajustes.get(0) ?? Ajustes();
      ajustes.uidNube = null;
      ajustes.consentimientoNube = false;
      await isar.ajustes.put(ajustes..id = 0);
    });
  }
}
