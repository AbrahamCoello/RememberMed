import 'package:isar_community/isar.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';

/// Perfiles (personas) y ajustes de la app. Sin Riverpod, para poder usarlo
/// también desde el isolate de las notificaciones.
class PerfilService {
  PerfilService(this.isar);

  final Isar isar;
  static const _uuid = Uuid();

  /// Emojis que se ofrecen como foto de un perfil
  static const emojis = [
    '🙂',
    '👩',
    '👨',
    '👵',
    '👴',
    '👧',
    '👦',
    '👶',
    '🧑',
    '🐶',
    '🐱',
    '❤️',
  ];

  /// Colores que se ofrecen para un perfil
  static const colores = [
    '1288DC',
    'E91E63',
    '0C8278',
    'F29D12',
    '7A4FBF',
    'D93A3F',
    '2E7D32',
    '795548',
  ];

  // ---------------------------------------------------------------------------
  // Perfiles
  // ---------------------------------------------------------------------------

  /// Garantiza que exista el perfil principal y le asigna los medicamentos que
  /// se crearon antes de existir los perfiles
  Future<Perfil> asegurarPrincipal() async {
    var principal =
        await isar.perfiles.filter().esPrincipalEqualTo(true).findFirst();
    if (principal == null) {
      principal = Perfil.nuevo(
        uuid: _uuid.v4(),
        nombre: 'Yo',
        esPrincipal: true,
      )..marcarCambio();
      final nuevo = principal;
      await isar.writeTxn(() => isar.perfiles.put(nuevo));
    }

    final sinPerfil =
        await isar.medicamentos.filter().perfilUuidIsNull().findAll();
    if (sinPerfil.isNotEmpty) {
      for (final m in sinPerfil) {
        m.perfilUuid = principal.uuid;
        m.marcarCambio();
      }
      await isar.writeTxn(() => isar.medicamentos.putAll(sinPerfil));
    }
    return principal;
  }

  Future<List<Perfil>> todos() =>
      isar.perfiles.where().sortByFechaCreacion().findAll();

  Future<Perfil?> porUuid(String uuid) =>
      isar.perfiles.filter().uuidEqualTo(uuid).findFirst();

  /// Crea un perfil nuevo (no principal)
  Future<Perfil> crear({
    required String nombre,
    required String emoji,
    required String color,
  }) async {
    final perfil = Perfil.nuevo(
      uuid: _uuid.v4(),
      nombre: nombre.trim(),
      emoji: emoji,
      color: color,
    )..marcarCambio();
    await isar.writeTxn(() => isar.perfiles.put(perfil));
    return perfil;
  }

  Future<void> guardar(Perfil perfil) {
    perfil.marcarCambio();
    return isar.writeTxn(() => isar.perfiles.put(perfil));
  }

  /// Uuids de los medicamentos de un perfil
  Future<List<Medicamento>> medicamentosDe(String perfilUuid) =>
      isar.medicamentos.filter().perfilUuidEqualTo(perfilUuid).findAll();

  /// Borra un perfil que no sea el principal junto con sus medicamentos y su
  /// historial. Quien llama debe cancelar después los avisos (sincronizando).
  ///
  /// En la nube: si es propio se borra para todos; si lo compartió otra
  /// persona, esta cuenta solo deja de verlo.
  Future<void> eliminar(String perfilUuid) async {
    final perfil = await porUuid(perfilUuid);
    if (perfil == null || perfil.esPrincipal) return;
    final uidNube = (await leerAjustes()).uidNube;
    final enLaNube = perfil.propietarioUid != null;
    final esPropio =
        perfil.propietarioUid == null || perfil.propietarioUid == uidNube;

    final medicamentos = await medicamentosDe(perfilUuid);
    final uuids = medicamentos.map((m) => m.uuid).toList();
    final dosis = uuids.isEmpty
        ? <Dosis>[]
        : await isar.dosis
            .filter()
            .anyOf(uuids, (q, uuid) => q.medicamentoUuidEqualTo(uuid))
            .findAll();

    await isar.writeTxn(() async {
      await isar.dosis.deleteAll(dosis.map((d) => d.id).toList());
      await isar.medicamentos.deleteAll(medicamentos.map((m) => m.id).toList());
      await isar.perfiles.delete(perfil.id);
      if (enLaNube) {
        await isar.eliminaciones.put(Eliminacion.de(
          coleccion: 'perfiles',
          docId: perfilUuid,
          perfilUuid: perfilUuid,
          salir: !esPropio,
        ));
      }
    });

    final ajustes = await leerAjustes();
    if (ajustes.perfilActivoUuid == perfilUuid) {
      ajustes.perfilActivoUuid = null;
      await guardarAjustes(ajustes);
    }
  }

  // ---------------------------------------------------------------------------
  // Ajustes
  // ---------------------------------------------------------------------------

  Future<Ajustes> leerAjustes() async => await isar.ajustes.get(0) ?? Ajustes();

  Future<void> guardarAjustes(Ajustes ajustes) =>
      isar.writeTxn(() => isar.ajustes.put(ajustes..id = 0));
}
