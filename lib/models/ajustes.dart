import 'package:isar_community/isar.dart';

part 'ajustes.g.dart';

/// Preferencias de la app (una sola fila, id 0)
@Collection(accessor: 'ajustes')
class Ajustes {
  Id id = 0;

  /// Se completó la guía de bienvenida
  bool bienvenidaCompletada = false;

  /// Perfil que se está viendo; null = todos
  String? perfilActivoUuid;

  /// El usuario aceptó guardar sus datos en la nube
  bool consentimientoNube = false;
  DateTime? fechaConsentimiento;

  /// Cuenta con la que se sincronizaron los datos de este teléfono
  String? uidNube;
}
