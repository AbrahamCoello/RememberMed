import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import '../database/database.dart';

/// Provider que proporciona acceso a la instancia de Isar
final isarProvider = FutureProvider<Isar>((ref) async {
  final db = AppDatabase();
  return await db.isar;
});
