import 'package:freezed_annotation/freezed_annotation.dart';

part 'recent_transaction.freezed.dart';

@freezed
class RecentTransaction with _$RecentTransaction {
  const RecentTransaction._();
  const factory RecentTransaction({
    required String type,
    required String title,
    required double amount,
    required double totalAmount,
    required double serviceCharge,
    required bool isCredit,
    required DateTime? occurredAt,
  }) = RecentTransactionModel;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
