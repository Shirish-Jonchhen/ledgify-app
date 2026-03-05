import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/databse_repositories/sync_logger.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/helper/database_helper.dart';
import '../../../../../core/helper/storage_helper.dart';
import '../../domain/entities/party_entity.dart';
import '../../domain/repositories/party_repository.dart';

@LazySingleton(as: PartyRepository)
class PartyRepositoryImpl implements PartyRepository {
  @override
  Future<Either<AppError, List<PartyEntity>>> fetchParties() async {
    try {
      print('PartyRepositoryImpl.fetchParties');
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) {
        return const Right([]);
      }
      final records = await DatabaseHelper.query(
        'parties',
        where: 'organization_id = ?',
        whereArgs: [orgId],
      );
      final parties = records.map((row) {
        return PartyEntity(
          id: row['id']?.toString() ?? '',
          name: row['name']?.toString() ?? 'Unknown',
          phoneNumber: row['phone_number']?.toString(),
          address: row['address']?.toString(),
          taxInfo: row['tax_info']?.toString(),
          balance: _parseAmount(row['balance']),
          openingBalance: _parseAmount(row['opening_balance']),
          isSystem: (row['is_system'] as num?) == 1,
          organizationId: row['organization_id']?.toString(),
        );
      }).toList();
      return Right(parties);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  double _parseAmount(dynamic value) {
    if (value == null) return 0;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0;
  }

  @override
  Future<Either<AppError, PartyEntity>> addParty(PartyEntity party) async {
    try {
      print('PartyRepositoryImpl.addParty ${party.name}');
      final orgId = party.organizationId ?? await StorageHelper.getCompanyId;
      final values = {
        'id': party.id,
        'organization_id': orgId,
        'name': party.name,
        'phone_number': party.phoneNumber,
        'address': party.address,
        'tax_info': party.taxInfo,
        'balance': party.balance,
        'opening_balance': party.openingBalance,
        'is_system': party.isSystem ? 1 : 0,
        'created_at': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      };
      await DatabaseHelper.insert('parties', values);
      await SyncLogger.log(
        tableName: 'parties',
        operation: 'insert',
        values: values,
      );
      return Right(party);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, PartyEntity>> updateParty(PartyEntity party) async {
    try {
      if (party.isSystem) {
        return Left(
          AppError.serverError(message: 'System parties cannot be updated.'),
        );
      }
      final values = {
        'organization_id': party.organizationId,
        'name': party.name,
        'phone_number': party.phoneNumber,
        'address': party.address,
        'tax_info': party.taxInfo,
        'balance': party.balance,
        'opening_balance': party.openingBalance,
        'updated_at': DateTime.now().toIso8601String(),
      };

      await DatabaseHelper.update(
        'parties',
        values,
        where: 'id = ?',
        whereArgs: [party.id],
      );
      await SyncLogger.log(
        tableName: 'parties',
        operation: 'update',
        values: values,
        whereArgs: {'id': party.id},
      );
      return Right(party);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, Unit>> deleteParty(String id) async {
    try {
      final partyRows = await DatabaseHelper.query(
        'parties',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (partyRows.isNotEmpty && (partyRows.first['is_system'] as num?) == 1) {
        return Left(
          AppError.serverError(message: 'System parties cannot be deleted.'),
        );
      }

      if (await _hasLinkedTransactions(id)) {
        return Left(
          AppError.serverError(
            message: 'Cannot delete party with existing transactions.',
          ),
        );
      }
      final deleted = await DatabaseHelper.delete(
        'parties',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (deleted > 0) {
        await SyncLogger.log(
          tableName: 'parties',
          operation: 'delete',
          whereArgs: {'id': id},
        );
      }
      if (deleted == 0) {
        return Left(AppError.serverError(message: 'Party not found'));
      }
      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  Future<bool> _hasLinkedTransactions(String partyId) async {
    const query = '''
      SELECT COUNT(*) AS cnt
      FROM transactions
      WHERE party_id = ?
    ''';
    final cleaned = query.replaceAll('\n', ' ');
    final result = await DatabaseHelper.rawQuery(cleaned, [partyId]);
    if (result.isEmpty) return false;
    final count = int.tryParse(result.first['cnt']?.toString() ?? '0') ?? 0;
    return count > 0;
  }
}
