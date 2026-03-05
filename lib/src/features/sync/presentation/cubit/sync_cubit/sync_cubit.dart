import 'package:bloc/bloc.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';
import 'package:ledgify/src/features/sync/domain/usecases/perform_sync_usecase.dart';

import 'sync_state.dart';

class SyncCubit extends Cubit<SyncState> {
  final PerformSyncUseCase _useCase;

  SyncCubit(this._useCase) : super(SyncState.initial);

  Future<void> syncDatabase() async {
    emit(SyncState(status: SyncStatus.syncing));
    final result = await _useCase(const NoParams());
    result.fold(
      (error) => emit(SyncState(
        status: SyncStatus.failure,
        message: _mapError(error),
      )),
      (response) => emit(SyncState(
        status: SyncStatus.success,
        timestamp: response.serverTimestamp,
      )),
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
