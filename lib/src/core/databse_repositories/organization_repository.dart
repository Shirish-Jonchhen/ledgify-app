import 'package:uuid/uuid.dart';
import 'package:sqflite/sqflite.dart';
import '../helper/database_helper.dart';
import '../utils/session_manager.dart';
import 'sync_logger.dart';

class OrganizationRepository {
  static final _uuid = Uuid();

  /// Insert organization (supports transaction)
  Future<bool> insertOrganization(
    Map<String, dynamic> org, {
    Transaction? txn,
  }) async {
    org['id'] ??= _uuid.v4();
    org['created_at'] ??= DateTime.now().toIso8601String();
    org['updated_at'] ??= DateTime.now().toIso8601String();

    final db = await SessionManager.database;

    return await db.transaction((transaction) async {
      final useTxn = txn ?? transaction;
      final result = await useTxn.insert('organizations', org);

      await SyncLogger.log(
        tableName: 'organizations',
        operation: 'insert',
        values: org,
        txn: useTxn,
      );

      // Create Default "Self" Party
      final selfParty = {
        'id': _uuid.v4(),
        'organization_id': org['id'],
        'name': 'SELF (Internal)',
        'balance': 0,
        'opening_balance': 0,
        'is_system': 1,
        'created_at': org['created_at'],
        'updated_at': org['updated_at'],
      };

      await useTxn.insert('parties', selfParty);
      await SyncLogger.log(
        tableName: 'parties',
        operation: 'insert',
        values: selfParty,
        txn: useTxn,
      );

      return result > 0;
    });
  }

  /// Update organization
  Future<bool> updateOrganization(
    String orgId,
    Map<String, dynamic> values, {
    Transaction? txn,
  }) async {
    values['updated_at'] ??= DateTime.now().toIso8601String();

    final db = txn ?? await SessionManager.database;
    final result = await db.update(
      'organizations',
      values,
      where: 'id = ?',
      whereArgs: [orgId],
    );

    await SyncLogger.log(
      tableName: 'organizations',
      operation: 'update',
      whereArgs: {'id': orgId},
      values: values,
      txn: txn,
    );

    return result > 0;
  }

  /// Delete organization
  Future<bool> deleteOrganization(String orgId, {Transaction? txn}) async {
    final db = txn ?? await SessionManager.database;
    final result = await db.delete(
      'organizations',
      where: 'id = ?',
      whereArgs: [orgId],
    );

    await SyncLogger.log(
      tableName: 'organizations',
      operation: 'delete',
      whereArgs: {'id': orgId},
      txn: txn,
    );

    return result > 0;
  }

  /// Fetch all organizations
  Future<List<Map<String, dynamic>>> getAllOrganizations() async {
    final db = await SessionManager.database;
    return await db.query('organizations');
  }

  /// Fetch organization by ID
  Future<Map<String, dynamic>?> getOrganizationById(String orgId) async {
    final db = await SessionManager.database;
    final result = await db.query(
      'organizations',
      where: 'id = ?',
      whereArgs: [orgId],
    );
    return result.isNotEmpty ? result.first : null;
  }

  /// Ensure "Self" party exists for an organization
  Future<void> ensureSelfPartyExists(String orgId) async {
    final db = await SessionManager.database;
    final results = await db.query(
      'parties',
      where: 'organization_id = ? AND is_system = 1',
      whereArgs: [orgId],
    );

    if (results.isEmpty) {
      final now = DateTime.now().toIso8601String();
      final selfParty = {
        'id': _uuid.v4(),
        'organization_id': orgId,
        'name': 'SELF (Internal)',
        'balance': 0,
        'opening_balance': 0,
        'is_system': 1,
        'created_at': now,
        'updated_at': now,
      };

      await db.insert('parties', selfParty);
      await SyncLogger.log(
        tableName: 'parties',
        operation: 'insert',
        values: selfParty,
      );
    }
  }
}
