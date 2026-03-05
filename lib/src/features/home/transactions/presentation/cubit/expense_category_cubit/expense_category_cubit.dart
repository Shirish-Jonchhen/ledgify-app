import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/home/transactions/domain/usecases/add_expense_category_usecase.dart';
import 'package:ledgify/src/features/home/transactions/domain/usecases/get_expense_categories_usecase.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/expense_category_entity.dart';
import 'expense_category_state.dart';

@injectable
class ExpenseCategoryCubit extends Cubit<ExpenseCategoryState> {
  final GetExpenseCategoriesUseCase _getUseCase;
  final AddExpenseCategoryUseCase _addUseCase;

  ExpenseCategoryCubit(this._getUseCase, this._addUseCase)
    : super(const ExpenseCategoryState.initial());

  Future<void> loadCategories() async {
    emit(const ExpenseCategoryState.loading());
    final result = await _getUseCase(const NoParams());
    emit(
      result.fold(
        (error) => ExpenseCategoryState.failure(message: _mapError(error)),
        (categories) => ExpenseCategoryState.success(categories: categories),
      ),
    );
  }

  Future<Either<AppError, Unit>> addCategory(
    ExpenseCategoryEntity category,
  ) async {
    final result = await _addUseCase(category);
    await result.fold((error) async {}, (_) async => loadCategories());
    return result;
  }

  String _mapError(AppError error) => error.when(
    serverError: (message) => message,
    noInternet: () => 'No internet connection',
  );
}
