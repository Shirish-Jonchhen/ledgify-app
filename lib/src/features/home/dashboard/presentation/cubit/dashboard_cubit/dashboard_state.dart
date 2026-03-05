import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/dashboard_data.dart';

part 'dashboard_state.freezed.dart';

@freezed
class DashboardState with _$DashboardState {
  const DashboardState._();
  const factory DashboardState.initial() = DashboardStateInitial;
  const factory DashboardState.loading() = DashboardStateLoading;
  const factory DashboardState.success({required DashboardData data}) =
      DashboardStateSuccess;
  const factory DashboardState.failure({required String message}) =
      DashboardStateFailure;
}
