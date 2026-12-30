import 'package:collection/collection.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import '../models/models.dart';
import '../services/services.dart';
import 'database_provider.dart';
import 'dosis_provider.dart';
import 'medicamento_provider.dart';

/// Ajustes leídos al arrancar (main.dart los inyecta con un override)
final ajustesInicialesProvider = Provider<Ajustes>((ref) => Ajustes());

final perfilServiceProvider = FutureProvider<PerfilService>((ref) async {
  final isar = await ref.watch(isarProvider.future);
  return PerfilService(isar);
});

/// Todas las personas, en orden de creación (la principal primero)
final perfilesProvider = StreamProvider<List<Perfil>>((ref) async* {
  final isar = await ref.watch(isarProvider.future);
  yield* isar.perfiles
      .where()
      .sortByFechaCreacion()
      .watch(fireImmediately: true);
});

/// Uuid de la persona que se está viendo, o null para ver a todas
class PerfilActivoNotifier extends StateNotifier<String?> {
  PerfilActivoNotifier(this.ref, String? inicial) : super(inicial);

  final Ref ref;

  Future<void> elegir(String? perfilUuid) async {
    state = perfilUuid;
    final servicio = await ref.read(perfilServiceProvider.future);
    final ajustes = await servicio.leerAjustes();
    ajustes.perfilActivoUuid = perfilUuid;
    await servicio.guardarAjustes(ajustes);
  }
}

final perfilActivoProvider =
    StateNotifierProvider<PerfilActivoNotifier, String?>((ref) {
  return PerfilActivoNotifier(
    ref,
    ref.read(ajustesInicialesProvider).perfilActivoUuid,
  );
});

/// Persona que se está viendo (null = todas, o si la elegida ya no existe)
final perfilActivoObjetoProvider = Provider<Perfil?>((ref) {
  final uuid = ref.watch(perfilActivoProvider);
  if (uuid == null) return null;
  final perfiles = ref.watch(perfilesProvider).valueOrNull ?? const [];
  return perfiles.firstWhereOrNull((p) => p.uuid == uuid);
});

/// Perfil principal (el del dueño del teléfono)
final perfilPrincipalProvider = Provider<Perfil?>((ref) {
  final perfiles = ref.watch(perfilesProvider).valueOrNull ?? const [];
  return perfiles.firstWhereOrNull((p) => p.esPrincipal);
});

/// Hay más de una persona: hace falta decir de quién es cada cosa
final variasPersonasProvider = Provider<bool>((ref) {
  return (ref.watch(perfilesProvider).valueOrNull?.length ?? 0) > 1;
});

/// Medicamentos que se ven según la persona elegida.
///
/// Tiene igualdad por valor para que las listas de dosis solo se recarguen si
/// cambia de verdad el conjunto de medicamentos visibles.
class FiltroPerfil {
  const FiltroPerfil.todos() : uuidsMedicamentos = null;
  const FiltroPerfil(Set<String> uuids) : uuidsMedicamentos = uuids;

  /// null = sin filtro
  final Set<String>? uuidsMedicamentos;

  bool incluye(String medicamentoUuid) =>
      uuidsMedicamentos == null || uuidsMedicamentos!.contains(medicamentoUuid);

  List<Dosis> aplicar(List<Dosis> dosis) => uuidsMedicamentos == null
      ? dosis
      : dosis
          .where((d) => uuidsMedicamentos!.contains(d.medicamentoUuid))
          .toList();

  @override
  bool operator ==(Object other) =>
      other is FiltroPerfil &&
      const SetEquality<String>()
          .equals(uuidsMedicamentos, other.uuidsMedicamentos);

  @override
  int get hashCode => const SetEquality<String>().hash(uuidsMedicamentos);
}

final filtroPerfilProvider = Provider<FiltroPerfil>((ref) {
  final perfil = ref.watch(perfilActivoObjetoProvider);
  if (perfil == null) return const FiltroPerfil.todos();
  final medicamentos =
      ref.watch(todosMedicamentosProvider).valueOrNull ?? const [];
  return FiltroPerfil({
    for (final m in medicamentos)
      if (m.perfilUuid == perfil.uuid) m.uuid,
  });
});

/// Crear, editar y borrar personas, dejando los avisos al día
class PerfilAcciones {
  PerfilAcciones(this.ref);

  final Ref ref;

  Future<void> _resincronizar() async {
    final dosis = await ref.read(doseServiceProvider.future);
    await dosis.sincronizarAvisos();
  }

  Future<Perfil> crear({
    required String nombre,
    required String emoji,
    required String color,
  }) async {
    final servicio = await ref.read(perfilServiceProvider.future);
    return servicio.crear(nombre: nombre, emoji: emoji, color: color);
  }

  /// Guarda cambios; el nombre aparece en los avisos, así que se reprograman
  Future<void> guardar(Perfil perfil) async {
    final servicio = await ref.read(perfilServiceProvider.future);
    await servicio.guardar(perfil);
    await _resincronizar();
  }

  /// Borra la persona con sus medicamentos e historial y quita sus avisos
  Future<void> eliminar(String perfilUuid) async {
    final servicio = await ref.read(perfilServiceProvider.future);
    if (ref.read(perfilActivoProvider) == perfilUuid) {
      await ref.read(perfilActivoProvider.notifier).elegir(null);
    }
    await servicio.eliminar(perfilUuid);
    await _resincronizar();
  }
}

final perfilAccionesProvider =
    Provider<PerfilAcciones>((ref) => PerfilAcciones(ref));
