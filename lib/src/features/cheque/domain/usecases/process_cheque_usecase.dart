import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/app_error.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/cheque_repository.dart';

class ProcessChequeParams {
  final String chequeId;
  final String action;
  final String? destinationBankId;

  ProcessChequeParams({
    required this.chequeId,
    required this.action,
    this.destinationBankId,
  });
}

@lazySingleton
class ProcessChequeUseCase extends UseCase<void, ProcessChequeParams> {
  final ChequeRepository _repository;

  ProcessChequeUseCase(this._repository);

  @override
  Future<Either<AppError, void>> call(ProcessChequeParams params) {
    return _repository.processCheque(
      params.chequeId,
      action: params.action,
      destinationBankId: params.destinationBankId,
    );
  }
}
