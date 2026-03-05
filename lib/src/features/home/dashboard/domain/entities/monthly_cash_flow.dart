import 'package:freezed_annotation/freezed_annotation.dart';

part 'monthly_cash_flow.freezed.dart';

@freezed
class MonthlyCashFlow with _$MonthlyCashFlow {
  const MonthlyCashFlow._();
  const factory MonthlyCashFlow({
    required String month,
    required double credit,
    required double debit,
  }) = MonthlyCashFlowModel;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
