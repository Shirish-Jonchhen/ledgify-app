import 'package:ledgify/src/core/databse_repositories/sync_logger.dart';
import 'package:ledgify/src/core/helper/database_helper.dart';
import 'package:ledgify/src/core/helper/storage_helper.dart';

import '../../domain/entities/bank_entity.dart';
import '../../domain/repositories/bank_repository.dart';

class BankRepositoryImpl implements BankRepository {
  @override
  Future<List<BankEntity>> getAllBanks() async {
    final orgId = await StorageHelper.getCompanyId;
    if (orgId == null) return [];
    final rows = await DatabaseHelper.query(
      'banks',
      where: 'organization_id = ?',
      whereArgs: [orgId],
    );
    return rows.map((row) {
        return BankEntity(
          id: row['id']?.toString() ?? '',
          name: row['name']?.toString() ?? 'Unknown',
          shortName: row['short_name']?.toString(),
          accountName: row['account_name']?.toString(),
          accountNumber: row['account_number']?.toString(),
          balance: (row['balance'] as num?)?.toDouble() ?? 0,
          organizationId: row['organization_id']?.toString(),
          openingBalance: (row['opening_balance'] as num?)?.toDouble() ?? 0,
        );
    }).toList();
  }

  @override
  Future<void> addBank(BankEntity bank) async {
    final values = {
      'organization_id': bank.organizationId,
      'id': bank.id,
      'name': bank.name,
      'short_name': bank.shortName,
      'account_name': bank.accountName,
      'account_number': bank.accountNumber,
      'balance': bank.balance,
      'opening_balance': bank.openingBalance,
      'created_at': DateTime.now().toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    };
    await DatabaseHelper.insert('banks', values);
    await SyncLogger.log(
      tableName: 'banks',
      operation: 'insert',
      values: values,
    );
  }

  @override
  Future<void> updateBank(BankEntity bank) async {
    final values = {
      'organization_id': bank.organizationId,
      'name': bank.name,
      'short_name': bank.shortName,
      'account_name': bank.accountName,
      'account_number': bank.accountNumber,
      'updated_at': DateTime.now().toIso8601String(),
    };

    final updated = await DatabaseHelper.update(
      'banks',
      values,
      where: 'id = ?',
      whereArgs: [bank.id],
    );

    if (updated == 0) {
      throw Exception('Bank not found');
    }

    await SyncLogger.log(
      tableName: 'banks',
      operation: 'update',
      values: values,
      whereArgs: {'id': bank.id},
    );
  }

  @override
  Future<void> deleteBank(String id) async {
    if (await _hasLinkedTransactions(id)) {
      throw Exception('Cannot delete bank with existing transactions.');
    }
    final deleted = await DatabaseHelper.delete(
      'banks',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (deleted == 0) {
      throw Exception('Bank not found');
    }

    await SyncLogger.log(
      tableName: 'banks',
      operation: 'delete',
      whereArgs: {'id': id},
    );
  }

  Future<bool> _hasLinkedTransactions(String bankId) async {
    const chequeQuery = '''
      SELECT COUNT(*) AS cnt
      FROM cheques
      WHERE deposited_bank_id = ? OR issued_bank_id = ?
    ''';
    final chequeResult =
        await DatabaseHelper.rawQuery(chequeQuery.replaceAll('\n', ' '), [
      bankId,
      bankId,
    ]);
    final chequeCount =
        int.tryParse(chequeResult.first['cnt']?.toString() ?? '0') ?? 0;
    if (chequeCount > 0) return true;

    const bankPaymentQuery = '''
      SELECT COUNT(*) AS cnt
      FROM transactions
      WHERE payment_mode = 'bank'
    ''';
    final paymentResult =
        await DatabaseHelper.rawQuery(bankPaymentQuery.replaceAll('\n', ' '));
    final paymentCount =
        int.tryParse(paymentResult.first['cnt']?.toString() ?? '0') ?? 0;
    return paymentCount > 0;
  }
}
