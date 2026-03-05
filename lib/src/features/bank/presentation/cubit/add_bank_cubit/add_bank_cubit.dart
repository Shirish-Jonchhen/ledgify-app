import 'package:bloc/bloc.dart';
import 'package:ledgify/src/core/errors/app_error.dart';

import '../../../domain/entities/bank_entity.dart';
import '../../../domain/usecases/add_bank_usecase.dart';
import '../../../domain/usecases/update_bank_usecase.dart';
import 'add_bank_state.dart';

class AddBankCubit extends Cubit<AddBankState> {
  final AddBankUseCase _addBankUseCase;
  final UpdateBankUseCase _updateBankUseCase;

  AddBankCubit(this._addBankUseCase, this._updateBankUseCase)
      : super(AddBankState.initial());

  Future<void> addBank(BankEntity bank) async {
    print("cubit called");
    emit(state.copyWith(status: AddBankStatus.loading));
    final result = await _addBankUseCase(bank);
    result.fold(
      (error) => emit(state.copyWith(
        status: AddBankStatus.failure,
        message: _mapError(error),
      )),
      (_) => emit(state.copyWith(status: AddBankStatus.success)),
    );
  }

  Future<void> updateBank(BankEntity bank) async {
    emit(state.copyWith(status: AddBankStatus.loading));
    final result = await _updateBankUseCase(bank);
    result.fold(
      (error) => emit(state.copyWith(
        status: AddBankStatus.failure,
        message: _mapError(error),
      )),
      (_) => emit(state.copyWith(status: AddBankStatus.success)),
    );
  }

  String _mapError(AppError error) => error.when(
        serverError: (message) => message,
        noInternet: () => 'No internet connection',
      );
}
