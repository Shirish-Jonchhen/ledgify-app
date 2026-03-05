import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/usecase/usecase.dart';
import '../entities/expense_category_entity.dart';
import '../repositories/expense_category_repository.dart';

@injectable
class AddExpenseCategoryUseCase
    implements UseCase<Unit, ExpenseCategoryEntity> {
  final ExpenseCategoryRepository _repository;

  AddExpenseCategoryUseCase(this._repository);

  @override
  Future<Either<AppError, Unit>> call(ExpenseCategoryEntity category) async {
    return await _repository.addExpenseCategory(category);
  }
}
