import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/auth/domain/entities/usecase/logout_usecase.dart';

part 'logout_state.dart';
part 'logout_cubit.freezed.dart';

@injectable
class LogoutCubit extends Cubit<LogoutState> {
  final LogoutUseCase _logoutUseCase;

  LogoutCubit(this._logoutUseCase) : super(const LogoutState.initial());

  Future<void> logout() async {
    emit(const LogoutState.loading());
    final result = await _logoutUseCase(const NoParams());
    result.fold((error) {
      String message = "An unexpected error occurred";
      error.when(
        serverError: (msg) => message = msg,
        noInternet: () => message = "No Internet Connection",
      );
      emit(LogoutState.error(message));
    }, (success) => emit(LogoutState.success(success.message ?? "Logged out")));
  }
}
