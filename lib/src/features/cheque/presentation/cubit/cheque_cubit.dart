import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/app_error.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/get_cheques_usecase.dart';
import '../../domain/usecases/process_cheque_usecase.dart';
import 'cheque_state.dart';

@injectable
class ChequeCubit extends Cubit<ChequeState> {
  final GetChequesUseCase _getChequesUseCase;
  final ProcessChequeUseCase _processChequeUseCase;

  ChequeCubit(this._getChequesUseCase, this._processChequeUseCase)
    : super(const ChequeState.initial());

  Future<void> loadCheques() async {
    emit(const ChequeState.loading());
    final result = await _getChequesUseCase(const NoParams());
    result.fold(
      (error) => emit(
        ChequeState.failure(
          message: error.when(
            serverError: (message) => message,
            noInternet: () => 'No internet connection',
          ),
        ),
      ),
      (cheques) => emit(ChequeState.success(cheques: cheques)),
    );
  }

  Future<bool> processCheque(
    String chequeId, {
    required String action,
    String? destinationBankId,
  }) async {
    emit(const ChequeState.loading());
    final result = await _processChequeUseCase(
      ProcessChequeParams(
        chequeId: chequeId,
        action: action,
        destinationBankId: destinationBankId,
      ),
    );

    return result.fold(
      (error) {
        emit(
          ChequeState.failure(
            message: error.when(
              serverError: (message) => message,
              noInternet: () => 'No internet connection',
            ),
          ),
        );
        return false;
      },
      (_) {
        loadCheques();
        return true;
      },
    );
  }
}
