import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/databse_repositories/sync_logger.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/helper/database_helper.dart';
import '../../domain/entities/unit_entity.dart';
import '../../domain/repositories/unit_repository.dart';

@LazySingleton(as: UnitRepository)
class UnitRepositoryImpl implements UnitRepository {
  @override
  Future<Either<AppError, List<UnitEntity>>> fetchUnits() async {
    try {
      print('UnitRepositoryImpl.fetchUnits');
      final records = await DatabaseHelper.getAll('units');
      final units = records.map((row) {
        return UnitEntity(
          id: row['id']?.toString() ?? '',
          name: row['name']?.toString() ?? 'Unknown unit',
          shortName: row['short_name']?.toString(),
          createdAt: _parseDate(row['created_at']),
          updatedAt: _parseDate(row['updated_at']),
        );
      }).toList();
      return Right(units);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, UnitEntity>> addUnit(UnitEntity unit) async {
    try {
      print('UnitRepositoryImpl.addUnit ${unit.name}');
      final now = DateTime.now().toIso8601String();
      final values = {
        'id': unit.id,
        'name': unit.name,
        'short_name': unit.shortName,
        'created_at': now,
        'updated_at': now,
      };
      await DatabaseHelper.insert('units', values);
      await SyncLogger.log(
        tableName: 'units',
        operation: 'insert',
        values: values,
      );
      return Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, Unit>> deleteUnit(String id) async {
    try {
      print('UnitRepositoryImpl.deleteUnit $id');
      if (await _hasLinkedTransactions(id)) {
        return Left(AppError.serverError(
          message: 'Cannot delete unit when transactions depend on it.',
        ));
      }
      final deleted = await DatabaseHelper.delete(
        'units',
        where: 'id = ?',
        whereArgs: [id],
      );
      if (deleted == 0) {
        return Left(AppError.serverError(message: 'Unit not found'));
      }
      await SyncLogger.log(
        tableName: 'units',
        operation: 'delete',
        whereArgs: {'id': id},
      );
      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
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

  Future<bool> _hasLinkedTransactions(String unitId) async {
    const query = '''
      SELECT COUNT(*) AS cnt
      FROM stock_ledgers sl
      JOIN product_units pu ON sl.product_id = pu.product_id
      WHERE pu.unit_id = ?
    ''';
    final cleaned = query.replaceAll('\n', ' ');
    final result = await DatabaseHelper.rawQuery(cleaned, [unitId]);
    if (result.isEmpty) return false;
    final count = int.tryParse(result.first['cnt']?.toString() ?? '0') ?? 0;
    return count > 0;
  }
}
