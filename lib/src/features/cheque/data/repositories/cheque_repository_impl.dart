import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/errors/app_error.dart';
import '../../../../core/helper/database_helper.dart';
import '../../../../core/helper/storage_helper.dart';
import '../../../../core/databse_repositories/sync_logger.dart';
import '../../domain/entities/cheque_entity.dart';
import '../../domain/repositories/cheque_repository.dart';

@LazySingleton(as: ChequeRepository)
class ChequeRepositoryImpl implements ChequeRepository {
  @override
  Future<Either<AppError, List<ChequeEntity>>> getAllCheques() async {
    try {
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) return const Right([]);

      const query = '''
        SELECT 
          c.*, 
          p.name as party_name,
          t.transaction_type,
          b1.name as deposited_bank_name,
          b2.name as issued_bank_name
        FROM cheques c
        JOIN transactions t ON c.transaction_id = t.id
        JOIN parties p ON t.party_id = p.id
        LEFT JOIN banks b1 ON c.deposited_bank_id = b1.id
        LEFT JOIN banks b2 ON c.issued_bank_id = b2.id
        WHERE p.organization_id = ?
        ORDER BY c.created_at DESC
      ''';

      final rows = await DatabaseHelper.rawQuery(query, [orgId]);

      final cheques = rows.map((row) {
        final isIssued = row['issued_bank_id'] != null;
        return ChequeEntity(
          id: row['id']?.toString() ?? '',
          transactionId: row['transaction_id']?.toString() ?? '',
          chequeNumber: row['cheque_number']?.toString() ?? '',
          chequeType: row['cheque_type']?.toString() ?? 'received',
          depositedBankId: row['deposited_bank_id']?.toString(),
          issuedBankId: row['issued_bank_id']?.toString(),
          issueDate: row['issue_date']?.toString() ?? '',
          dueDate: row['due_date']?.toString(),
          amount: (row['amount'] as num?)?.toDouble() ?? 0.0,
          status: row['status']?.toString() ?? '',
          transactionType: row['transaction_type']?.toString() ?? 'Unknown',
          partyName: row['party_name']?.toString(),
          bankName: isIssued
              ? row['issued_bank_name']?.toString()
              : row['deposited_bank_name']?.toString(),
          createdAt: row['created_at'] != null
              ? DateTime.tryParse(row['created_at'].toString())
              : null,
          updatedAt: row['updated_at'] != null
              ? DateTime.tryParse(row['updated_at'].toString())
              : null,
        );
      }).toList();

      return Right(cheques);
    } catch (e) {
      return Left(AppError.serverError(message: e.toString()));
    }
  }

  @override
  Future<Either<AppError, void>> processCheque(
    String chequeId, {
    required String action,
    String? destinationBankId,
  }) async {
    try {
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) {
        return Left(AppError.serverError(message: 'Organization ID not found'));
      }

      await DatabaseHelper.runTransaction((txn) async {
        final chequeRows = await txn.query(
          'cheques',
          where: 'id = ?',
          whereArgs: [chequeId],
        );
        if (chequeRows.isEmpty) throw Exception('Cheque not found');

        final cheque = chequeRows.first;
        final amount = (cheque['amount'] as num?)?.toDouble() ?? 0.0;
        final chequeType = cheque['cheque_type']?.toString().toLowerCase();
        final isReceived = chequeType == 'received';
        final isIssued = chequeType == 'issued';
        final now = DateTime.now().toIso8601String();

        if (isReceived) {
          if (action == 'deposit') {
            if (destinationBankId == null || destinationBankId.isEmpty) {
              throw Exception('Destination bank required for deposit');
            }

            final bankRows = await txn.query(
              'banks',
              where: 'id = ?',
              whereArgs: [destinationBankId],
            );
            if (bankRows.isNotEmpty) {
              final bankBal =
                  (bankRows.first['balance'] as num?)?.toDouble() ?? 0.0;
              final bankUpdate = {
                'balance': bankBal + amount,
                'updated_at': now,
              };
              await txn.update(
                'banks',
                bankUpdate,
                where: 'id = ?',
                whereArgs: [destinationBankId],
              );
              await SyncLogger.log(
                tableName: 'banks',
                operation: 'update',
                values: bankUpdate,
                whereArgs: {'id': destinationBankId},
                txn: txn,
                triggerSync: false,
              );
            }

            final chequeUpdate = {
              'status': 'Deposited',
              'deposited_bank_id': destinationBankId,
              'updated_at': now,
            };
            await txn.update(
              'cheques',
              chequeUpdate,
              where: 'id = ?',
              whereArgs: [chequeId],
            );
            await SyncLogger.log(
              tableName: 'cheques',
              operation: 'update',
              values: chequeUpdate,
              whereArgs: {'id': chequeId},
              txn: txn,
              triggerSync: false,
            );
          } else if (action == 'cash') {
            final cashRows = await txn.query(
              'wallets',
              where: 'organization_id = ? AND is_system = 1',
              whereArgs: [orgId],
            );
            if (cashRows.isNotEmpty) {
              final cashId = cashRows.first['id'];
              final cashBal =
                  (cashRows.first['balance'] as num?)?.toDouble() ?? 0.0;
              final cashUpdate = {
                'balance': cashBal + amount,
                'updated_at': now,
              };
              await txn.update(
                'wallets',
                cashUpdate,
                where: 'id = ?',
                whereArgs: [cashId],
              );
              await SyncLogger.log(
                tableName: 'wallets',
                operation: 'update',
                values: cashUpdate,
                whereArgs: {'id': cashId},
                txn: txn,
                triggerSync: false,
              );
            } else {
              final cashId = const Uuid().v4();
              final cashValues = {
                'id': cashId,
                'organization_id': orgId,
                'name': 'Cash in Hand',
                'balance': amount,
                'opening_balance': 0,
                'is_system': 1,
                'created_at': now,
                'updated_at': now,
              };
              await txn.insert('wallets', cashValues);
              await SyncLogger.log(
                tableName: 'wallets',
                operation: 'insert',
                values: cashValues,
                txn: txn,
                triggerSync: false,
              );
            }

            final chequeUpdate = {'status': 'Cleared', 'updated_at': now};
            await txn.update(
              'cheques',
              chequeUpdate,
              where: 'id = ?',
              whereArgs: [chequeId],
            );
            await SyncLogger.log(
              tableName: 'cheques',
              operation: 'update',
              values: chequeUpdate,
              whereArgs: {'id': chequeId},
              txn: txn,
              triggerSync: false,
            );
          }
        } else if (isIssued) {
          if (action == 'withdraw' || action == 'clear') {
            final issuedBankId = cheque['issued_bank_id']?.toString();
            if (issuedBankId == null || issuedBankId.isEmpty) {
              throw Exception('Issued bank not found for this cheque');
            }

            final bankRows = await txn.query(
              'banks',
              where: 'id = ?',
              whereArgs: [issuedBankId],
            );
            if (bankRows.isNotEmpty) {
              final bankBal =
                  (bankRows.first['balance'] as num?)?.toDouble() ?? 0.0;
              if (bankBal < amount) {
                throw Exception('Insufficient balance in issued bank');
              }
              final bankUpdate = {
                'balance': bankBal - amount,
                'updated_at': now,
              };
              await txn.update(
                'banks',
                bankUpdate,
                where: 'id = ?',
                whereArgs: [issuedBankId],
              );
              await SyncLogger.log(
                tableName: 'banks',
                operation: 'update',
                values: bankUpdate,
                whereArgs: {'id': issuedBankId},
                txn: txn,
                triggerSync: false,
              );
            }

            final chequeUpdate = {'status': 'Cleared', 'updated_at': now};
            await txn.update(
              'cheques',
              chequeUpdate,
              where: 'id = ?',
              whereArgs: [chequeId],
            );
            await SyncLogger.log(
              tableName: 'cheques',
              operation: 'update',
              values: chequeUpdate,
              whereArgs: {'id': chequeId},
              txn: txn,
              triggerSync: false,
            );
          }
        }
      });

      SyncLogger.triggerSync();
      return const Right(null);
    } catch (e) {
      return Left(AppError.serverError(message: e.toString()));
    }
  }
}
