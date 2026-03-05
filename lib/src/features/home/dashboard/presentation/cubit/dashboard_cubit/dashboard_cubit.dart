import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/home/dashboard/domain/usecases/get_dashboard_data_usecase.dart';


import 'dashboard_state.dart';

@injectable
class DashboardCubit extends Cubit<DashboardState> {
  final GetDashboardDataUseCase _useCase;

  DashboardCubit(this._useCase) : super(const DashboardState.initial());

  Future<void> loadDashboardData() async {
    emit(const DashboardState.loading());
    final result = await _useCase(const NoParams());
    emit(
      result.fold(
        (error) => DashboardState.failure(message: _mapError(error)),
        (data) => DashboardState.success(data: data),
      ),
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
