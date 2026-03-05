import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';

import '../../../domain/entities/wallet_entity.dart';
import '../../../domain/usecases/add_wallet_usecase.dart';
import '../../../domain/usecases/update_wallet_usecase.dart';
import 'add_wallet_state.dart';

@injectable
class AddWalletCubit extends Cubit<AddWalletState> {
  final AddWalletUseCase _addWalletUseCase;
  final UpdateWalletUseCase _updateWalletUseCase;

  AddWalletCubit(this._addWalletUseCase, this._updateWalletUseCase)
      : super(AddWalletState.initial());

  Future<void> addWallet(WalletEntity wallet) async {
    emit(state.copyWith(status: AddWalletStatus.loading));
    final result = await _addWalletUseCase(wallet);
    result.fold(
      (error) => emit(state.copyWith(
        status: AddWalletStatus.failure,
        message: _mapError(error),
      )),
      (_) => emit(state.copyWith(status: AddWalletStatus.success)),
    );
  }

  Future<void> updateWallet(WalletEntity wallet) async {
    emit(state.copyWith(status: AddWalletStatus.loading));
    final result = await _updateWalletUseCase(wallet);
    result.fold(
      (error) => emit(state.copyWith(
        status: AddWalletStatus.failure,
        message: _mapError(error),
      )),
      (_) => emit(state.copyWith(status: AddWalletStatus.success)),
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
