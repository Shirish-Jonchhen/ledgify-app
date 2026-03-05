import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/databse_repositories/sync_logger.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/wallet_entity.dart';
import '../../domain/repositories/wallet_repository.dart';

@LazySingleton(as: WalletRepository)
class WalletRepositoryImpl implements WalletRepository {
  @override
  Future<List<WalletEntity>> getAllWallets() async {
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return [];
    final records = await DatabaseHelper.query(
      'wallets',
      where: 'organization_id = ?',
      whereArgs: [orgId],
    );
    var wallets = records
        .map((row) => WalletEntity(
              id: row['id']?.toString() ?? '',
              name: row['name']?.toString() ?? 'Unknown wallet',
              balance: (row['balance'] as num?)?.toDouble() ?? 0,
              openingBalance: (row['opening_balance'] as num?)?.toDouble() ?? 0,
              isSystem: _parseBool(row['is_system']),
              organizationId: row['organization_id']?.toString(),
              createdAt: _parseDate(row['created_at']),
              updatedAt: _parseDate(row['updated_at']),
            ))
        .toList();

    final hasCashInHand =
        wallets.any((wallet) => wallet.isSystem && wallet.name == 'Cash in Hand');
    if (!hasCashInHand) {
      final nowIso = DateTime.now().toIso8601String();
      final cashWallet = WalletEntity(
        id: const Uuid().v4(),
        name: 'Cash in Hand',
        balance: 0,
        openingBalance: 0,
        isSystem: true,
        organizationId: orgId,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      final values = {
        'organization_id': orgId,
        'id': cashWallet.id,
        'name': cashWallet.name,
        'balance': cashWallet.balance,
        'opening_balance': cashWallet.openingBalance,
        'is_system': 1,
        'created_at': nowIso,
        'updated_at': nowIso,
      };
      await DatabaseHelper.insert('wallets', values);
      await SyncLogger.log(
        tableName: 'wallets',
        operation: 'insert',
        values: values,
      );
      wallets = [...wallets, cashWallet];
    }

    return wallets;
  }

  @override
  Future<void> addWallet(WalletEntity wallet) async {
    final nowIso = DateTime.now().toIso8601String();
    final values = {
      'organization_id': wallet.organizationId,
      'id': wallet.id,
      'name': wallet.name,
      'balance': wallet.balance,
      'opening_balance': wallet.openingBalance,
      'is_system': wallet.isSystem ? 1 : 0,
      'created_at': nowIso,
      'updated_at': nowIso,
    };
    await DatabaseHelper.insert('wallets', values);
    await SyncLogger.log(
      tableName: 'wallets',
      operation: 'insert',
      values: values,
    );
  }

  @override
  Future<void> updateWallet(WalletEntity wallet) async {
    final values = {
      'organization_id': wallet.organizationId,
      'name': wallet.name,
      'updated_at': DateTime.now().toIso8601String(),
    };
    final updated = await DatabaseHelper.update(
      'wallets',
      values,
      where: 'id = ?',
      whereArgs: [wallet.id],
    );
    if (updated == 0) {
      throw Exception('Wallet not found');
    }
    await SyncLogger.log(
      tableName: 'wallets',
      operation: 'update',
      values: values,
      whereArgs: {'id': wallet.id},
    );
  }

  @override
  Future<void> deleteWallet(String id) async {
    final rows = await DatabaseHelper.query(
      'wallets',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (rows.isNotEmpty && _parseBool(rows.first['is_system'])) {
      throw Exception('System wallets cannot be deleted');
    }
    if (await _hasLinkedTransactions()) {
      throw Exception('Cannot delete wallet with existing transactions.');
    }
    final deleted = await DatabaseHelper.delete(
      'wallets',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (deleted == 0) {
      throw Exception('Wallet not found');
    }
    await SyncLogger.log(
      tableName: 'wallets',
      operation: 'delete',
      whereArgs: {'id': id},
    );
  }

  DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return null;
    }
  }

  bool _parseBool(dynamic value) {
    if (value == null) return false;
    if (value is bool) return value;
    if (value is num) return value != 0;
    return value.toString() == '1' || value.toString().toLowerCase() == 'true';
  }

  Future<bool> _hasLinkedTransactions() async {
    const query = '''
      SELECT COUNT(*) AS cnt
      FROM transactions
      WHERE payment_mode = 'wallet'
    ''';
    final result = await DatabaseHelper.rawQuery(query.replaceAll('\n', ' '));
    final count = int.tryParse(result.first['cnt']?.toString() ?? '0') ?? 0;
    return count > 0;
  }
}
