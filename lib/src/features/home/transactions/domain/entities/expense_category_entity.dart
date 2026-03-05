import 'package:freezed_annotation/freezed_annotation.dart';

part 'expense_category_entity.freezed.dart';

@freezed
class ExpenseCategoryEntity with _$ExpenseCategoryEntity {
  const ExpenseCategoryEntity._();
  const factory ExpenseCategoryEntity({
    required String id,
    String? organizationId,
    required String name,
    @Default(false) bool isSystem,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = ExpenseCategoryEntityModel;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
