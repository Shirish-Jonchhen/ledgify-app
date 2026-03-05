import 'package:freezed_annotation/freezed_annotation.dart';

import 'monthly_cash_flow.dart';
import 'recent_transaction.dart';

part 'dashboard_data.freezed.dart';

@freezed
class DashboardData with _$DashboardData {
  const DashboardData._();
  const factory DashboardData({
    required double totalBalance,
    required double toReceive,
    required double toGive,
    required Map<String, double> analytics,
    required List<MonthlyCashFlow> cashFlow,
    required List<RecentTransaction> recentTransactions,
    required String analyticsMonthName,
    @Default(0.0) double growthPercentage,
  }) = DashboardDataModel;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
