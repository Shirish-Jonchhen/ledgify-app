import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/expense_category_entity.dart';
import '../repositories/expense_category_repository.dart';

@injectable
class GetExpenseCategoriesUseCase
    implements UseCase<List<ExpenseCategoryEntity>, NoParams> {
  final ExpenseCategoryRepository _repository;

  GetExpenseCategoriesUseCase(this._repository);

  @override
  Future<Either<AppError, List<ExpenseCategoryEntity>>> call(
    NoParams params,
  ) async {
    return await _repository.fetchExpenseCategories();
  }
}
