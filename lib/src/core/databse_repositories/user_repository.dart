import 'package:uuid/uuid.dart';
import 'package:sqflite/sqflite.dart';
import '../helper/database_helper.dart';
import '../utils/session_manager.dart';
import 'sync_logger.dart';

class UserRepository {
  static final _uuid = Uuid();

  /// Insert user (supports transaction)
  Future<bool> insertUser(Map<String, dynamic> user, {Transaction? txn}) async {
    user['id'] ??= _uuid.v4();
    user['created_at'] ??= DateTime.now().toIso8601String();
    user['updated_at'] ??= DateTime.now().toIso8601String();

    final db = txn ?? await SessionManager.database;
    final result = await db.insert('users', user);

    await SyncLogger.log(
      tableName: 'users',
      operation: 'insert',
      values: user,
      txn: txn,
    );

    return result > 0;
  }

  /// Update user
  Future<bool> updateUser(
      String userId,
      Map<String, dynamic> values, {
        Transaction? txn,
      }) async {
    values['updated_at'] ??= DateTime.now().toIso8601String();

    final db = txn ?? await SessionManager.database;
    final result = await db.update(
      'users',
      values,
      where: 'id = ?',
      whereArgs: [userId],
    );

    await SyncLogger.log(
      tableName: 'users',
      operation: 'update',
      whereArgs: {'id': userId},
      values: values,
      txn: txn,
    );

    return result > 0;
  }

  /// Delete user
  Future<bool> deleteUser(String userId, {Transaction? txn}) async {
    final db = txn ?? await SessionManager.database;
    final result = await db.delete(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
    );

    await SyncLogger.log(
      tableName: 'users',
      operation: 'delete',
      whereArgs: {'id': userId},
      txn: txn,
    );

    return result > 0;
  }

  /// Fetch all users
  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await SessionManager.database;
    return await db.query('users');
  }

  /// Fetch user by ID
  Future<Map<String, dynamic>?> getUserById(String userId) async {
    final db = await SessionManager.database;
    final result = await db.query(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
    );
    return result.isNotEmpty ? result.first : null;
  }
}
