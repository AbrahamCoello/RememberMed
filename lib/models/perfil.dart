import 'package:isar_community/isar.dart';

part 'perfil.g.dart';

/// Persona a la que pertenecen unos medicamentos: el propio usuario (perfil
/// principal) o alguien a quien cuida (un familiar, una mascota…)
@Collection(accessor: 'perfiles')
class Perfil {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  late String nombre;

  /// Emoji que hace de foto
  late String emoji;

  /// Color de identificación (hexadecimal sin #)
  late String color;

  /// El perfil del dueño del teléfono. Siempre existe uno y no se puede borrar.
  @Index()
  late bool esPrincipal;

  late DateTime fechaCreacion;

  // --- Sincronización con la nube ---------------------------------------------

  /// Última modificación hecha en este teléfono (decide qué cambio gana si
  /// dos teléfonos editan lo mismo)
  DateTime? actualizado;

  /// Hay cambios que aún no se subieron a la nube
  @Index()
  bool pendienteSubir = false;

  /// Marca un cambio local para subirlo a la nube
  void marcarCambio([DateTime? ahora]) {
    actualizado = ahora ?? DateTime.now();
    pendienteSubir = true;
  }

  /// Cuenta dueña del perfil en la nube (null si nunca se subió)
  String? propietarioUid;

  /// Cuentas que pueden ver y editar este perfil (el dueño y con quien lo compartió)
  List<String> miembros = [];

  /// Cuenta para la que este perfil es "yo"
  String? principalDe;

  /// Última modificación del servidor ya descargada (para pedir solo lo nuevo)
  DateTime? marcaMedicamentos;
  DateTime? marcaDosis;

  /// Se compartió con otras cuentas
  @ignore
  bool get compartido => miembros.length > 1;

  Perfil();

  Perfil.nuevo({
    required this.uuid,
    required this.nombre,
    this.emoji = '🙂',
    this.color = '1288DC',
    this.esPrincipal = false,
  }) : fechaCreacion = DateTime.now();
}
