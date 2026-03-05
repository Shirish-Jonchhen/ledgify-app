import 'package:bloc/bloc.dart';
import 'package:ledgify/src/core/errors/app_error.dart';
import 'package:ledgify/src/core/usecase/usecase.dart';

import '../../../domain/usecases/delete_bank_usecase.dart';
import '../../../domain/usecases/get_banks_usecase.dart';
import 'bank_state.dart';

class BankCubit extends Cubit<BankState> {
  final GetBanksUseCase _getBanksUseCase;
  final DeleteBankUseCase _deleteBankUseCase;

  BankCubit(this._getBanksUseCase, this._deleteBankUseCase)
      : super(BankState.initial());

  Future<void> loadBanks() async {
    emit(state.copyWith(status: BankStatus.loading));
    final result = await _getBanksUseCase(const NoParams());
    result.fold(
      (error) => emit(state.copyWith(
        status: BankStatus.failure,
        message: _mapError(error),
      )),
      (banks) => emit(state.copyWith(
        status: BankStatus.success,
        banks: banks,
        message: null,
      )),
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );

  Future<String?> deleteBank(String id) async {
    final result = await _deleteBankUseCase(id);
    return result.fold(
      (error) => _mapError(error),
      (_) {
        loadBanks();
        return null;
      },
    );
  }
}
