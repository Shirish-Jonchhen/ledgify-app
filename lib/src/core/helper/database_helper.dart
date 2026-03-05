import 'package:sqflite/sqflite.dart';
import '../utils/session_manager.dart';

/// ---------------------------------------------------------------------------
/// 🧱 DatabaseHelper — handles CRUD operations
/// ---------------------------------------------------------------------------
class DatabaseHelper {
  static Future<T> runTransaction<T>(
    Future<T> Function(Transaction txn) action,
  ) async {
    final db = await SessionManager.database;
    return await db.transaction((txn) async {
      return await action(txn);
    });
  }

  /// INSERT — Add a record
  static Future<int> insert(String table, Map<String, dynamic> values) async {
    final db = await SessionManager.database;
    return await db.insert(
      table,
      values,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// SELECT ALL — Fetch all rows
  static Future<List<Map<String, dynamic>>> getAll(String table) async {
    final db = await SessionManager.database;
    return await db.query(table);
  }

  /// SELECT WHERE — Conditional fetch
  static Future<List<Map<String, dynamic>>> query(
    String table, {
    String? where,
    List<Object?>? whereArgs,
    String? orderBy,
    int? limit,
  }) async {
    final db = await SessionManager.database;
    return await db.query(
      table,
      where: where,
      whereArgs: whereArgs,
      orderBy: orderBy,
      limit: limit,
    );
  }

  /// UPDATE — Modify data
  static Future<int> update(
    String table,
    Map<String, dynamic> values, {
    required String where,
    required List<Object?> whereArgs,
  }) async {
    final db = await SessionManager.database;
    return await db.update(table, values, where: where, whereArgs: whereArgs);
  }

  /// DELETE — Remove data
  static Future<int> delete(
    String table, {
    required String where,
    required List<Object?> whereArgs,
  }) async {
    final db = await SessionManager.database;
    return await db.delete(table, where: where, whereArgs: whereArgs);
  }

  /// EXECUTE RAW QUERY (optional)
  static Future<List<Map<String, dynamic>>> rawQuery(
    String query, [
    List<Object?>? arguments,
  ]) async {
    final db = await SessionManager.database;
    return await db.rawQuery(query, arguments);
  }
}
