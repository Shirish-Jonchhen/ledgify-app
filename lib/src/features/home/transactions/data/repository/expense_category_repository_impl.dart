import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/databse_repositories/sync_logger.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/helper/database_helper.dart';
import '../../../../../core/helper/storage_helper.dart';
import '../../domain/entities/expense_category_entity.dart';
import '../../domain/repositories/expense_category_repository.dart';

@LazySingleton(as: ExpenseCategoryRepository)
class ExpenseCategoryRepositoryImpl implements ExpenseCategoryRepository {
  @override
  Future<Either<AppError, List<ExpenseCategoryEntity>>>
  fetchExpenseCategories() async {
    try {
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) return const Right([]);

      final rows = await DatabaseHelper.query(
        'expense_categories',
        where: 'organization_id = ? OR is_system = 1',
        whereArgs: [orgId],
      );

      final categories = rows.map((row) {
        return ExpenseCategoryEntity(
          id: row['id']?.toString() ?? '',
          organizationId: row['organization_id']?.toString(),
          name: row['name']?.toString() ?? '',
          isSystem: (row['is_system'] as num?) == 1,
          createdAt: DateTime.tryParse(row['created_at']?.toString() ?? ''),
          updatedAt: DateTime.tryParse(row['updated_at']?.toString() ?? ''),
        );
      }).toList();

      return Right(categories);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, Unit>> addExpenseCategory(
    ExpenseCategoryEntity category,
  ) async {
    try {
      final now = DateTime.now().toIso8601String();
      final orgId = await StorageHelper.getCompanyId;

      final values = {
        'id': category.id,
        'organization_id': orgId,
        'name': category.name,
        'is_system': category.isSystem ? 1 : 0,
        'created_at': category.createdAt?.toIso8601String() ?? now,
        'updated_at': now,
      };

      await DatabaseHelper.insert('expense_categories', values);
      await SyncLogger.log(
        tableName: 'expense_categories',
        operation: 'insert',
        values: values,
      );

      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, Unit>> deleteExpenseCategory(String id) async {
    try {
      await DatabaseHelper.delete(
        'expense_categories',
        where: 'id = ?',
        whereArgs: [id],
      );
      await SyncLogger.log(
        tableName: 'expense_categories',
        operation: 'delete',
        whereArgs: {'id': id},
      );

      return const Right(unit);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }
}
