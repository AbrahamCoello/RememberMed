import 'package:flutter/foundation.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../models/models.dart';

/// Clase singleton para gestionar la base de datos Isar.
///
/// Cada isolate tiene su propio singleton. El isolate de segundo plano que
/// procesa los botones de las notificaciones abre la misma base de datos.
class AppDatabase {
  static final AppDatabase _instance = AppDatabase._internal();
  static const String nombre = 'recuerdamed_db';

  /// Habilita el inspector de Isar (solo en desarrollo y en el isolate principal)
  static bool inspector = kDebugMode;

  static Future<Isar>? _abriendo;

  factory AppDatabase() => _instance;

  AppDatabase._internal();

  /// Obtiene la instancia de Isar, abriéndola una sola vez aunque se pida
  /// desde varios sitios a la vez
  Future<Isar> get isar {
    final abierta = Isar.getInstance(nombre);
    if (abierta != null && abierta.isOpen) return Future.value(abierta);
    return _abriendo ??= _initDatabase().whenComplete(() => _abriendo = null);
  }

  Future<Isar> _initDatabase() async {
    final dir = await getApplicationDocumentsDirectory();
    return Isar.open(
      [
        MedicamentoSchema,
        DosisSchema,
        PerfilSchema,
        AjustesSchema,
        EliminacionSchema,
      ],
      directory: dir.path,
      name: nombre,
      inspector: inspector,
    );
  }

  /// Cierra la base de datos
  Future<void> close() async {
    await Isar.getInstance(nombre)?.close();
  }

  /// Limpia toda la base de datos (útil para testing o reset)
  Future<void> clearAll() async {
    final db = await isar;
    await db.writeTxn(() async {
      await db.clear();
    });
  }
}
