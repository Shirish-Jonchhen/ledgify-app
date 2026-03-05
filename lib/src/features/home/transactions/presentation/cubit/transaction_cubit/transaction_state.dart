import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/transaction_entity.dart';

part 'transaction_state.freezed.dart';

@freezed
class TransactionState with _$TransactionState {
  const TransactionState._();
  const factory TransactionState.initial() = TransactionStateInitial;
  const factory TransactionState.loading() = TransactionStateLoading;
  const factory TransactionState.success(
      {required List<TransactionEntity> transactions}) = TransactionStateSuccess;
  const factory TransactionState.failure({required String message}) =
      TransactionStateFailure;
}
