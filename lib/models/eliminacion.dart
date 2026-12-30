import 'package:isar_community/isar.dart';

part 'eliminacion.g.dart';

/// Borrado local pendiente de llevar a la nube. Al subirlo se deja en la nube
/// una marca de "borrado" para que los demás teléfonos también lo quiten.
@Collection(accessor: 'eliminaciones')
class Eliminacion {
  Id id = Isar.autoIncrement;

  /// perfiles, medicamentos o dosis
  late String coleccion;

  /// Id del documento en la nube
  late String docId;

  /// Perfil al que pertenece (ruta del documento)
  late String perfilUuid;

  /// En un perfil compartido por otra persona: salir de él en vez de borrarlo
  bool salir = false;

  late DateTime fecha;

  Eliminacion();

  Eliminacion.de({
    required this.coleccion,
    required this.docId,
    required this.perfilUuid,
    this.salir = false,
  }) : fecha = DateTime.now();
}
