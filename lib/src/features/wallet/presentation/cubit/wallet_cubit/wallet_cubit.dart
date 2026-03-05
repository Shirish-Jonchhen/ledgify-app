import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';

import '../../../domain/usecases/delete_wallet_usecase.dart';
import '../../../domain/usecases/get_wallets_usecase.dart';
import 'wallet_state.dart';

@injectable
class WalletCubit extends Cubit<WalletState> {
  final GetWalletsUseCase _getWalletsUseCase;
  final DeleteWalletUseCase _deleteWalletUseCase;

  WalletCubit(this._getWalletsUseCase, this._deleteWalletUseCase)
      : super(WalletState.initial());

  Future<void> loadWallets() async {
    emit(state.copyWith(status: WalletStatus.loading));
    final result = await _getWalletsUseCase(const NoParams());
    result.fold(
      (error) => emit(state.copyWith(
        status: WalletStatus.failure,
        message: _mapError(error),
      )),
      (wallets) => emit(state.copyWith(
        status: WalletStatus.success,
        wallets: wallets,
        message: null,
      )),
    );
  }

  Future<String?> deleteWallet(String id) async {
    final result = await _deleteWalletUseCase(id);
    return result.fold(
      (error) => _mapError(error),
      (_) {
        loadWallets();
        return null;
      },
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
