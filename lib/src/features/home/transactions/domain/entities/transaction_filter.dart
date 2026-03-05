import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_filter.freezed.dart';

@freezed
class TransactionFilter with _$TransactionFilter {
  const factory TransactionFilter({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? transactionTypes,
    bool? isFullyPaid,
    List<String>? paymentModes,
    String? partyId,
    double? minAmount,
    double? maxAmount,
    List<String>? bankIds,
    List<String>? walletIds,
    String?
    dateRangePreset, // 'Today', 'Yesterday', 'This Week', 'This Month', 'Custom'
  }) = _TransactionFilter;

  factory TransactionFilter.empty() => const TransactionFilter();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
