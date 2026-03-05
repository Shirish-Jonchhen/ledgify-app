import 'package:dartz/dartz.dart';
import '../../../../../core/errors/app_error.dart';
import '../entities/expense_category_entity.dart';

abstract class ExpenseCategoryRepository {
  Future<Either<AppError, List<ExpenseCategoryEntity>>>
  fetchExpenseCategories();
  Future<Either<AppError, Unit>> addExpenseCategory(
    ExpenseCategoryEntity category,
  );
  Future<Either<AppError, Unit>> deleteExpenseCategory(String id);
}
