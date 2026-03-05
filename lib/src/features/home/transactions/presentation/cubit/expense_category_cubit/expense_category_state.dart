import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ledgify/src/features/home/transactions/domain/entities/expense_category_entity.dart';

part 'expense_category_state.freezed.dart';

@freezed
class ExpenseCategoryState with _$ExpenseCategoryState {
  const factory ExpenseCategoryState.initial() = ExpenseCategoryStateInitial;
  const factory ExpenseCategoryState.loading() = ExpenseCategoryStateLoading;
  const factory ExpenseCategoryState.success({
    required List<ExpenseCategoryEntity> categories,
  }) = ExpenseCategoryStateSuccess;
  const factory ExpenseCategoryState.failure({required String message}) =
      ExpenseCategoryStateFailure;
}
